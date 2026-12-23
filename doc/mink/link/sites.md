[mink](../README.md) / [link](README.md) / **sites**

# mink.link.sites

the loader relocation sites of a link: every place the loader rebases or
binds, listed once from the dynamic phase's decisions

a site is the field of a relocation whose decision has the loader move it
with the image or bind it to its target's name, where the copy the image
keeps of its place holds it, or a slot of a table the format states as
holding its target's address, whose entry the loader moves or binds, or its
thread pointer offset, module and offset or descriptor, whose entry the
loader binds or fills from the image's own thread-local block at the offset
in it the link writes, each word the loader writes a site of its own, or a
word of a reserved table the format stated when it reserved the table. the
list is built once the tables are reserved and before layout, so a measure
sizing a table of the sites reads it while layout runs, through the one
position layout gives each site, and relocate fills in each site's address
for the image writer. no measure or writer decides again which places are
sites.

Source: [`src/link/sites.mach`](../../../src/link/sites.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Kind`](#kind) | `tag` | what the loader does at a site |
| [`Patched`](#patched) | `rec` | the field a relocation patches |
| [`Slotted`](#slotted) | `rec` | a slot of a table the link reserved |
| [`Tabled`](#tabled) | `rec` | a word at an offset in a table the link reserved |
| [`Place`](#place) | `tag` | where a site lies |
| [`Site`](#site) | `rec` | a place the loader rebases or binds |
| [`Sites`](#sites) | `rec` | list:   every site, the relocations' input by input in relocation order,         then the slots role by role in the order the entries were made,         then the words of the tables in the order the format stated them filled: relocate filled in every site's address |
| [`In`](#in) | `rec` | inputs:   the link's inputs, whose relocations the sites are read from dynamic:  what each relocation and each entry needs pieces:   the copies the image keeps of the merged sections' pieces reserved: the slot tables, whose format rows say how their slots are           written arch:     the architecture, whose pointers a slot's words are |

| Functions | |
| :--- | :--- |
| [`init`](#init) | an empty site list |
| [`dnit`](#dnit) | release the site list |
| [`run`](#run) | list every site of the link |
| [`fill`](#fill) | fill in the address of every site from where layout put it |
| [`addressed`](#addressed) | refused unless relocate filled in the address of every site |
| [`position`](#position) | where layout put the site `s` |

---

## Types

### Kind

```mach
pub tag Kind: u8 {
    rebase;
    bind;
}
```

what the loader does at a site

| Case | Payload | |
| :--- | :--- | :--- |
| `rebase` |  | moves the address it holds with the image, or for a thread-local slot, fills it from the image's own thread-local block: adds the image's thread pointer offset to the offset in its block the slot holds, writes the image's module index, or fills a descriptor of the offset in its block the link wrote |
| `bind` |  | writes the address, thread pointer offset, module index, offset or descriptor of the name it aims at, as the loader resolves it |

### Patched

```mach
pub rec Patched {
    input:   Id[Input];
    section: Id[Section];
    offset:  u64;
    reloc:   Id[Reloc];
}
```

the field a relocation patches

| Field | Type | |
| :--- | :--- | :--- |
| `input` | `Id[Input]` | the input holding the relocation |
| `section` | `Id[Section]` | the section it patches |
| `offset` | `u64` | its offset in that section |
| `reloc` | `Id[Reloc]` | the relocation, which states the addend a bind adds |

### Slotted

```mach
pub rec Slotted {
    role:   *SlotRole;
    index:  u32;
    within: u64;
}
```

a slot of a table the link reserved

| Field | Type | |
| :--- | :--- | :--- |
| `role` | `*SlotRole` | the slot role of its table |
| `index` | `u32` | the target it is held for, among the entries of its role |
| `within` | `u64` | how many bytes into its slot the site lies, as the offset of a module and offset pair lies a pointer past its module index |

### Tabled

```mach
pub rec Tabled {
    table:  Id[Reservation];
    offset: u64;
}
```

a word at an offset in a table the link reserved

| Field | Type | |
| :--- | :--- | :--- |
| `table` | `Id[Reservation]` | the table |
| `offset` | `u64` | where in the table it lies |

### Place

```mach
pub tag Place: u8 {
    patched: Patched;
    slotted: Slotted;
    tabled:  Tabled;
}
```

where a site lies

### Site

```mach
pub rec Site {
    place:   Place;
    kind:    Kind;
    aim:     Aim;
    thread:  bool;
    address: u64;
}
```

a place the loader rebases or binds

| Field | Type | |
| :--- | :--- | :--- |
| `place` | `Place` | where it lies |
| `kind` | `Kind` | what the loader does there |
| `aim` | `Aim` | what it aims at, the name the loader resolves for a bind, and nothing the loader resolves for a word of a table it rebases |
| `thread` | `bool` | it holds a thread pointer offset rather than an address |
| `address` | `u64` | its address in the image, which relocate fills in |

### Sites

```mach
pub rec Sites {
    list:   Vector[Site];
    filled: bool;
}
```

list:   every site, the relocations' input by input in relocation order,
        then the slots role by role in the order the entries were made,
        then the words of the tables in the order the format stated them
filled: relocate filled in every site's address

### In

```mach
pub rec In {
    inputs:   *Inputs;
    dynamic:  *Dynamic;
    pieces:   *Pieces;
    reserved: *Reserved;
    arch:     *Arch;
}
```

inputs:   the link's inputs, whose relocations the sites are read from
dynamic:  what each relocation and each entry needs
pieces:   the copies the image keeps of the merged sections' pieces
reserved: the slot tables, whose format rows say how their slots are
          written
arch:     the architecture, whose pointers a slot's words are

## Functions

### init

```mach
pub fun init(a: *std.allocator.Allocator) Sites
```

an empty site list

| Parameter | |
| :--- | :--- |
| `a` | the allocator the list grows in |
| **returns** | the sites, owned by the caller and released with dnit |

### dnit

```mach
pub fun dnit(s: *Sites) err[Fail]
```

release the site list

| Parameter | |
| :--- | :--- |
| `s` | the sites |
| **returns** | a failure when the list cannot be released |

### run

```mach
pub fun run(in: *In, out: *Sites) err[Fail]
```

list every site of the link. running again starts afresh

### fill

```mach
pub fun fill(s: *Sites, l: *Layout, p: *Pieces, r: *Reserved) err[Fail]
```

fill in the address of every site from where layout put it

### addressed

```mach
pub fun addressed(s: *Sites) err[Fail]
```

refused unless relocate filled in the address of every site

### position

```mach
pub fun position(l: *Layout, p: *Pieces, r: *Reserved, s: *Site) res[Position, Fail]
```

where layout put the site `s`

