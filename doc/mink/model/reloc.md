[mink](../README.md) / [model](README.md) / **reloc**

# mink.model.reloc

the relocation kinds of the neutral model

a kind is what a relocation computes and asks of the linker. a format reads
each of its relocation codes as one kind and writes each kind it maps as one
code, and how a kind is applied to the bytes of one architecture is that
pair's relocation table, whose rows state the direction of each mapping. this
module holds the kind type, its capability vocabulary and the kinds every
pair shares, the absolute, place-relative and difference forms of each
width, a branch the link may route through a stub, a sign-extended
absolute, the offset of the target within its output section of each width
a DWARF section offset takes, and the kinds the pairs of one architecture
family share, which each format of the family maps or refuses. a kind of
one format or architecture is a row of the pair module that uses it, which
lists it in its set.

whether a kind reaches a linker-made entry and of which role is its slot,
and which thread-local access model it serves is its tls. the GOT, PLT, TLS
and model capabilities are read from those two, never stated beside them.

Source: [`src/model/reloc.mach`](../../../src/model/reloc.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Caps`](#caps) | `def` |  |
| [`Takes`](#takes) | `rec` | whether a relocation of a kind refers to a target, its symbol or section |
| [`Tls`](#tls) | `tag` | the thread-local access model a kind serves |
| [`Kind`](#kind) | `rec` | name:  the kind's spelling caps:  what it computes and asks of the linker, the slot's and tls's        capabilities aside takes: whether it refers to a target tls:   the thread-local access model it serves slot:  the role of the linker-made entry it reaches, none for a kind that        reaches its target itself |
| [`Shared`](#shared) | `rec` | the kinds the pairs of one architecture family share besides the kinds every pair shares, each of which every pair of the family maps or refuses |

| Functions | |
| :--- | :--- |
| [`caps`](#caps-1) | every capability of `k`: its stated ones, GOT, PLT or HELD as its slot is loaded from, called or holds the target, and TLS and its model's capability when it serves a thread-local access |
| [`has`](#has) | whether `k` has every capability of `c`, its slot's and tls's included |
| [`consistent`](#consistent) | one basis, a second symbol only for differences, the linker-made entries only for values that reach a target by address, a marker carrying only what a marker may, a target for every value computed from one, and no capability stated that the slot or tls owns |
| [`absolute_of`](#absolute_of) | the absolute kind of a field of `bytes` bytes, refused for a width no absolute kind holds |
| [`relative_of`](#relative_of) | the place-relative kind of a field of `bytes` bytes, refused for a width no place-relative kind holds |
| [`allows_target`](#allows_target) | whether a relocation of kind `k` may refer to a target, or to none when `nameless`, as the kind's row states |
| [`shared_by`](#shared_by) | the kinds the family of `a` shares besides every pair's, none when it shares no more |
| [`neutral_for`](#neutral_for) | whether every pair of the architecture `a` maps or refuses `k`: a kind every pair shares, or one its family shares |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `ABS` | `Caps` | `0x1` | the value a kind computes is relative to exactly one basis |
| `PC` | `Caps` | `0x2` |  |
| `IMAGE` | `Caps` | `0x4` |  |
| `SECREL` | `Caps` | `0x8` |  |
| `SECIDX` | `Caps` | `0x10` |  |
| `DIFF` | `Caps` | `0x20` |  |
| `INDEX` | `Caps` | `0x40` |  |
| `MARKER` | `Caps` | `0x80` |  |
| `SIZE` | `Caps` | `0x4000` |  |
| `GOTREL` | `Caps` | `0x4000000` |  |
| `LOADER` | `Caps` | `0x8000` | applied by the dynamic loader or start code, never patched by the linker |
| `GOT` | `Caps` | `0x100` | the target is reached through an entry the linker reserves and the code loads from, read from the kind's slot and never stated |
| `PLT` | `Caps` | `0x200` | the target may be reached through a PLT entry or a stub, read from the kind's slot and never stated |
| `TLS` | `Caps` | `0x400` | the value is a thread-local offset or descriptor, read from the kind's tls and never stated |
| `HELD` | `Caps` | `0x40000` | the target is reached through an entry that holds it or stands for it, as a function table slot does, read from the kind's slot and never stated |
| `TLS_GD` | `Caps` | `0x80000` | the thread-local access model the value serves, one per model, read from the kind's tls and never stated |
| `TLS_LD` | `Caps` | `0x100000` |  |
| `TLS_IE` | `Caps` | `0x200000` |  |
| `TLS_LE` | `Caps` | `0x400000` |  |
| `TLS_DESC` | `Caps` | `0x800000` |  |
| `TLS_TLV` | `Caps` | `0x1000000` |  |
| `TLS_WIN` | `Caps` | `0x2000000` |  |
| `PAGE` | `Caps` | `0x800` | the value is taken at page granularity |
| `PAIR` | `Caps` | `0x1000` | the relocation names a second symbol to subtract |
| `PARTNER` | `Caps` | `0x2000` | the relocation needs a partner relocation at another place |
| `RESIZES` | `Caps` | `0x10000` | the linker may change the length of the code at the place, as relaxation deletes bytes, so a distance across it is known only once the link lays the section out |
| `AUTH` | `Caps` | `0x20000` | the value is a pointer signed with a pointer authentication code |
| `DETOURS` | `Caps` | `0x8000000` | the place is a branch the link may send through a veneer it lays within the branch's reach, as it does for a target past that reach |
| `TRANSFERS` | `Caps` | `0x10000000` | the place transfers control to the target, as a call or a branch does, and takes no address of it, so the target's address is not significant through it and identical code folding may fold the target |
| `TLS_MODELS` | `Caps` | `TLS_GD \| TLS_LD \| TLS_IE \| TLS_LE \| TLS_DESC \| TLS_TLV \| TLS_WIN` | every thread-local access model's capability |
| `NAMED` | `Takes` | `Takes{...}` | the value is computed from the target, so there is one |
| `NAMELESS` | `Takes` | `Takes{...}` | the value is computed from the place or the image alone, or the relocation marks its place, and it refers to nothing |
| `EITHER` | `Takes` | `Takes{...}` | the target is optional: a marker that may name the symbol it keeps alive, or a loader value that stands for the image itself when it names none |
| `NONE` | `Kind` | `Kind{...}` |  |
| `ABS8` | `Kind` | `Kind{...}` |  |
| `ABS16` | `Kind` | `Kind{...}` |  |
| `ABS32` | `Kind` | `Kind{...}` |  |
| `ABS64` | `Kind` | `Kind{...}` |  |
| `PC8` | `Kind` | `Kind{...}` |  |
| `PC16` | `Kind` | `Kind{...}` |  |
| `PC32` | `Kind` | `Kind{...}` |  |
| `PC64` | `Kind` | `Kind{...}` |  |
| `DIFF8` | `Kind` | `Kind{...}` |  |
| `DIFF16` | `Kind` | `Kind{...}` |  |
| `DIFF32` | `Kind` | `Kind{...}` |  |
| `DIFF64` | `Kind` | `Kind{...}` |  |
| `BRANCH32` | `Kind` | `Kind{...}` | a place-relative 32-bit branch or call the link may route through a stub it makes, as for a target another image defines or may interpose |
| `ABS32S` | `Kind` | `Kind{...}` | a 32-bit absolute the processor sign-extends to a wider address, as a displacement or an immediate of 64-bit code |
| `SECREL32` | `Kind` | `Kind{...}` | the offset of the target within the output section that holds it, whatever address the image gives that section, as a DWARF section offset names a place in another debug section in the 32-bit and the 64-bit DWARF format |
| `SECREL64` | `Kind` | `Kind{...}` |  |
| `ADDING32` | `Kind` | `Kind{...}` | the halves of a difference a pair writes whose format has no record that subtracts a symbol, under codes of mink's own: one adds the target and the addend to the field, the other subtracts the second symbol from it, and their sum does not move with the image |
| `ADDING64` | `Kind` | `Kind{...}` |  |
| `SUBTRACTING32` | `Kind` | `Kind{...}` |  |
| `SUBTRACTING64` | `Kind` | `Kind{...}` |  |
| `PAGE21` | `Kind` | `Kind{...}` | the kinds the AArch64 pairs share |
| `LO12_ADD` | `Kind` | `Kind{...}` |  |
| `LO12_LDST8` | `Kind` | `Kind{...}` |  |
| `LO12_LDST16` | `Kind` | `Kind{...}` |  |
| `LO12_LDST32` | `Kind` | `Kind{...}` |  |
| `LO12_LDST64` | `Kind` | `Kind{...}` |  |
| `LO12_LDST128` | `Kind` | `Kind{...}` |  |
| `JUMP26` | `Kind` | `Kind{...}` |  |
| `CALL26` | `Kind` | `Kind{...}` |  |
| `BRANCH19` | `Kind` | `Kind{...}` |  |
| `BRANCH14` | `Kind` | `Kind{...}` |  |
| `LD_PREL_LO19` | `Kind` | `Kind{...}` |  |
| `ADR_PREL_LO21` | `Kind` | `Kind{...}` |  |
| `GOT_PAGE21` | `Kind` | `Kind{...}` | the page of the target's GOT slot, and the slot's offset in it as an eight-byte load takes it |
| `GOT_LO12` | `Kind` | `Kind{...}` |  |
| `TLSDESC_LD_PREL19` | `Kind` | `Kind{...}` | the TLS descriptor forms |
| `TLSDESC_ADR_PREL21` | `Kind` | `Kind{...}` |  |
| `TLSDESC_ADR_PAGE21` | `Kind` | `Kind{...}` |  |
| `TLSDESC_LD64_LO12` | `Kind` | `Kind{...}` |  |
| `TLSDESC_ADD_LO12` | `Kind` | `Kind{...}` |  |
| `TLSDESC_OFF_G1` | `Kind` | `Kind{...}` |  |
| `TLSDESC_OFF_G0_NC` | `Kind` | `Kind{...}` |  |
| `TLSDESC_LDR` | `Kind` | `Kind{...}` |  |
| `TLSDESC_ADD` | `Kind` | `Kind{...}` |  |
| `TLSIE_MOVW_GOTTPREL_G1` | `Kind` | `Kind{...}` | the initial exec forms, which load the thread pointer offset from its slot |
| `TLSIE_MOVW_GOTTPREL_G0_NC` | `Kind` | `Kind{...}` |  |
| `TLSIE_ADR_GOTTPREL_PAGE21` | `Kind` | `Kind{...}` |  |
| `TLSIE_LD64_GOTTPREL_LO12_NC` | `Kind` | `Kind{...}` |  |
| `TLSIE_LD_GOTTPREL_PREL19` | `Kind` | `Kind{...}` |  |
| `TLV_PAGE21` | `Kind` | `Kind{...}` | the page of a thread-local variable's descriptor, and its offset in it as an eight-byte load takes it |
| `TLV_LO12` | `Kind` | `Kind{...}` |  |
| `SECREL_HI12` | `Kind` | `Kind{...}` | the offset of a thread-local variable in its section, which the Windows model adds to the thread's block: the upper twelve bits as an add takes them, and the lower twelve per access as the page offsets are |
| `SECREL_LO12_ADD` | `Kind` | `Kind{...}` |  |
| `SECREL_LO12_LDST8` | `Kind` | `Kind{...}` |  |
| `SECREL_LO12_LDST16` | `Kind` | `Kind{...}` |  |
| `SECREL_LO12_LDST32` | `Kind` | `Kind{...}` |  |
| `SECREL_LO12_LDST64` | `Kind` | `Kind{...}` |  |
| `SECREL_LO12_LDST128` | `Kind` | `Kind{...}` |  |
| `NEUTRAL_COUNT` | `usize` | `17` | the kinds every pair shares, each of which every pair maps or refuses |
| `NEUTRAL` | `[NEUTRAL_COUNT]*Kind` | `[NEUTRAL_COUNT]*Kind{...}` |  |
| `SHARED_COUNT` | `usize` | `1` |  |
| `SHARED` | `[SHARED_COUNT]Shared` | `[SHARED_COUNT]Shared{...}` |  |

## Types

### Caps

```mach
pub def Caps: u64
```

### Takes

```mach
pub rec Takes {
    name:     str;
    named:    bool;
    nameless: bool;
}
```

whether a relocation of a kind refers to a target, its symbol or section

| Field | Type | |
| :--- | :--- | :--- |
| `name` | `str` | the spelling in a dump |
| `named` | `bool` | whether it may refer to one |
| `nameless` | `bool` | whether it may refer to none |

### Tls

```mach
pub tag Tls: u8 {
    none;
    gd;
    ld;
    ie;
    le;
    desc;
    tlv;
    win;
}
```

the thread-local access model a kind serves

| Case | Payload | |
| :--- | :--- | :--- |
| `none` |  | it is no thread-local access |
| `gd` |  | general dynamic, a module and offset pair resolved at run time |
| `ld` |  | local dynamic, the module of the image and an offset within its block |
| `ie` |  | initial exec, a thread pointer offset loaded from a slot |
| `le` |  | local exec, a thread pointer offset the link fixes |
| `desc` |  | a descriptor whose resolver gives the offset |
| `tlv` |  | a Mach-O thread-local variable descriptor |
| `win` |  | the Windows TLS index and offset |

### Kind

```mach
pub rec Kind {
    name:  str;
    caps:  Caps;
    takes: *Takes;
    tls:   Tls;
    slot:  opt[*SlotRole];
}
```

name:  the kind's spelling
caps:  what it computes and asks of the linker, the slot's and tls's
       capabilities aside
takes: whether it refers to a target
tls:   the thread-local access model it serves
slot:  the role of the linker-made entry it reaches, none for a kind that
       reaches its target itself

### Shared

```mach
pub rec Shared {
    family: *Family;
    kinds:  **Kind;
    count:  usize;
}
```

the kinds the pairs of one architecture family share besides the kinds
every pair shares, each of which every pair of the family maps or refuses

| Field | Type | |
| :--- | :--- | :--- |
| `family` | `*Family` | the architecture family |
| `kinds` | `**Kind` | the kinds, static |
| `count` | `usize` | how many |

## Functions

### caps

```mach
pub fun caps(k: *Kind) Caps
```

every capability of `k`: its stated ones, GOT, PLT or HELD as its slot is
loaded from, called or holds the target, and TLS and its model's capability
when it serves a thread-local access

### has

```mach
pub fun has(k: *Kind, c: Caps) bool
```

whether `k` has every capability of `c`, its slot's and tls's included

### consistent

```mach
pub fun consistent(k: *Kind) bool
```

one basis, a second symbol only for differences, the linker-made
entries only for values that reach a target by address, a marker carrying
only what a marker may, a target for every value computed from one, and no
capability stated that the slot or tls owns

### absolute_of

```mach
pub fun absolute_of(bytes: u8) res[*Kind, Fail]
```

the absolute kind of a field of `bytes` bytes, refused for a width no
absolute kind holds

### relative_of

```mach
pub fun relative_of(bytes: u8) res[*Kind, Fail]
```

the place-relative kind of a field of `bytes` bytes, refused for a width
no place-relative kind holds

### allows_target

```mach
pub fun allows_target(k: *Kind, nameless: bool) err[Fail]
```

whether a relocation of kind `k` may refer to a target, or to none when
`nameless`, as the kind's row states

### shared_by

```mach
pub fun shared_by(a: *Arch) opt[*Shared]
```

the kinds the family of `a` shares besides every pair's, none when it
shares no more

### neutral_for

```mach
pub fun neutral_for(a: *Arch, k: *Kind) bool
```

whether every pair of the architecture `a` maps or refuses `k`: a kind every
pair shares, or one its family shares

