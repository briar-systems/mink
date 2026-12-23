[mink](../README.md) / [reloc](README.md) / **compute**

# mink.reloc.compute

the value computations of relocations

a row of a relocation table names the computation that gives its value, a
member of this table. a computation reads the addresses of one relocation
and gives an exact value, wider than any field, that the engine then holds
to the field's range, reading the value of an address computation modulo the
address width. a new computation is a new member, never a branch.

Source: [`src/reloc/compute.mach`](../../../src/reloc/compute.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Inputs`](#inputs) | `rec` | the addresses and numbers one relocation is computed from |
| [`Fn`](#fn) | `def` | computes a relocation's value from its inputs |
| [`Needs`](#needs) | `def` | the anchors a computation reads, a set of the bits below |
| [`Computation`](#computation) | `rec` | name:    the computation, spelled as its psABI formula value:   the computation needs:   the anchors it reads, which the linker publishes and a relocation          takes from its reach |

| Functions | |
| :--- | :--- |
| [`needs`](#needs-1) | whether `c` reads every input of `n` |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `NEEDS_S` | `Needs` | `0x1` | the target's address |
| `NEEDS_G` | `Needs` | `0x2` | the address of the entry the relocation loads from |
| `NEEDS_GOT` | `Needs` | `0x4` | the GOT's address |
| `NEEDS_L` | `Needs` | `0x8` | the address of the target's PLT entry, its anchor of the plt role |
| `NEEDS_INDEX` | `Needs` | `0x10` | the target's index in its index space |
| `NEEDS_TP` | `Needs` | `0x20` | the address thread pointer offsets count from |
| `NEEDS_DTP` | `Needs` | `0x40` | the address dynamic thread vector offsets count from |
| `NEEDS_CUR` | `Needs` | `0x80` | the value the field holds before the relocation |
| `NEEDS_OUT_SECTION` | `Needs` | `0x100` | the index of the output section holding the target |
| `NEEDS_E` | `Needs` | `0x200` | the address of the entry the reach lands in that holds what stands for the target |
| `NONE` | `Computation` | `Computation{...}` | the computations a relocation row names, each spelled as its formula |
| `ABS` | `Computation` | `Computation{...}` |  |
| `PC` | `Computation` | `Computation{...}` |  |
| `PAGE` | `Computation` | `Computation{...}` |  |
| `SYMBOL` | `Computation` | `Computation{...}` |  |
| `BASE` | `Computation` | `Computation{...}` |  |
| `SIZE` | `Computation` | `Computation{...}` |  |
| `GOT` | `Computation` | `Computation{...}` |  |
| `HELD` | `Computation` | `Computation{...}` |  |
| `HELD_PAGE` | `Computation` | `Computation{...}` |  |
| `GOT_PC` | `Computation` | `Computation{...}` |  |
| `GOT_PAGE` | `Computation` | `Computation{...}` |  |
| `GOT_SLOT` | `Computation` | `Computation{...}` |  |
| `GOT_PAGE_OFF` | `Computation` | `Computation{...}` |  |
| `GOT_BASE` | `Computation` | `Computation{...}` |  |
| `GOT_OFF` | `Computation` | `Computation{...}` |  |
| `PLT` | `Computation` | `Computation{...}` |  |
| `PLT_ABS` | `Computation` | `Computation{...}` |  |
| `PLT_OFF` | `Computation` | `Computation{...}` |  |
| `IMAGE` | `Computation` | `Computation{...}` |  |
| `SECREL` | `Computation` | `Computation{...}` |  |
| `INDEX` | `Computation` | `Computation{...}` |  |
| `OUT_SECTION` | `Computation` | `Computation{...}` |  |
| `DIFF` | `Computation` | `Computation{...}` |  |
| `TPOFF` | `Computation` | `Computation{...}` |  |
| `DTPOFF` | `Computation` | `Computation{...}` |  |
| `TPOFF_REV` | `Computation` | `Computation{...}` |  |
| `ADD` | `Computation` | `Computation{...}` | the computations over the value a field holds, and over a partner's value |
| `SUB` | `Computation` | `Computation{...}` |  |
| `LINKED` | `Computation` | `Computation{...}` |  |
| `UNDEFINED` | `Computation` | `Computation{...}` | the computation of a code a format lists without defining its value, which refuses every relocation of it |

## Types

### Inputs

```mach
pub rec Inputs {
    s:           u64;
    a:           i64;
    p:           u64;
    b:           u64;
    anchors:     [slot.SLOT_ROLES]u64;
    g:           u64;
    e:           u64;
    got:         u64;
    base:        u64;
    section:     u64;
    out_section: u64;
    index:       u64;
    tp:          u64;
    dtp:         u64;
    page:        u64;
    z:           u64;
    cur:         i64;
    partner:     i64;
    width:       opt[u8];
}
```

the addresses and numbers one relocation is computed from

| Field | Type | |
| :--- | :--- | :--- |
| `s` | `u64` | the target's address |
| `a` | `i64` | the addend |
| `p` | `u64` | the place's address |
| `b` | `u64` | the subtracted symbol's address |
| `anchors` | `[slot.SLOT_ROLES]u64` | the address of the target's entry of each slot role, by the role's index, as the link reserved them |
| `g` | `u64` | the address of the entry the relocation loads from: its target's GOT slot, or the slot of another role its reach lands in, as an initial exec load lands in its thread pointer offset |
| `e` | `u64` | the address of the entry the relocation's reach lands in that holds what stands for its target, as a thread-local variable descriptor does, which an add takes the address of |
| `got` | `u64` | the GOT's address |
| `base` | `u64` | the image base |
| `section` | `u64` | the address of the target's section |
| `out_section` | `u64` | the index of the output section holding the target in the format's section table |
| `index` | `u64` | the target's index in its index space |
| `tp` | `u64` | the address thread pointer offsets count from |
| `dtp` | `u64` | the address dynamic thread vector offsets count from |
| `page` | `u64` | the page granule of page computations, a power of two |
| `z` | `u64` | the size of the target symbol |
| `cur` | `i64` | the value the field holds before the relocation, as the forms that add to or subtract from it read it |
| `partner` | `i64` | the value the relocation's partner computed, as a split low half takes it from its upper half |
| `width` | `opt[u8]` | the bytes of an address, which the value of an address computation is read modulo, none where the architecture states no address width |

### Fn

```mach
pub def Fn: fun(*Inputs) res[i128, Fail]
```

computes a relocation's value from its inputs

### Needs

```mach
pub def Needs: u64
```

the anchors a computation reads, a set of the bits below

### Computation

```mach
pub rec Computation {
    name:    str;
    value:   Fn;
    needs:   Needs;
    address: bool;
}
```

name:    the computation, spelled as its psABI formula
value:   the computation
needs:   the anchors it reads, which the linker publishes and a relocation
         takes from its reach. an input a computation does not read is not
         looked for
address: whether its value is address arithmetic, which wraps to the
         address width as the architecture's addresses do

## Functions

### needs

```mach
pub fun needs(c: *Computation, n: Needs) bool
```

whether `c` reads every input of `n`

