[mink](../README.md) / [lower](README.md) / **mark**

# mink.lower.mark

the payload of the mink note, which carries an object's constant-time
ranges across files

every format that carries the ranges embeds this payload, so the codec is
written once here and a format states only where its files hold it, the
width of its fields and its byte order. the payload is a version word, the
number of ranges, then each range as two fields, its start and its end. a
format with no flag of its own for a section the link drops carries those
sections here too: the second version states their number after the
ranges' and holds after the ranges one field per section, at its start,
so the reader marks each excluded. a payload with none is the first
version, byte for byte.
each field is the place of one relocation of the absolute kind of its
width, computed from a label at the start of the range's section with the
range's offset as its addend, so the section a range names comes from the
relocation's target and never from an index in the bytes. a tool that
renumbers or merges sections keeps a relocation on its target, and the
range follows its code. what a field holds is what its relocation leaves
there, the addend for a format that keeps it in the field. a format whose
relocations name no such label, one that relocates from a whole section
holding many ranges' sections, resolves each field's place itself and
hands the decoder its anchors. the count is stated, so a payload cut short
at a range's edge is refused rather than read as fewer ranges, and payloads
a linker concatenated are read one after another by that length.
a format with no section groups carries the copies an object holds as atoms
too, a copy being the atoms whose symbols one group holds, as a function's
code and its jump tables: the third version states the number of sections
dropped, then the number of such atoms, and holds after the dropped
sections per atom a field at the symbol starting it, a field at the copy's
symbol, the one defining the merged name, and the copy's identity in eight
bytes not relocated. the reader puts each atom in the group of its copy,
signed by the name's copy signature (model/merged). a range in a copy is
relocated from the symbol starting it rather than from a label of the
section, so a linker that drops the copy never names a section it dropped.

Source: [`src/lower/mark.mach`](../../../src/lower/mark.mach)

Uses types from [`mink.model.object`](../model/object.md).

| Type | | |
| :--- | :--- | :--- |
| [`Run`](#run) | `rec` | the relocations of the payload that starts at `at` in its holder: where the first lies among the holder's, and how many |
| [`Anchors`](#anchors) | `rec` | the relocations of a holder that anchor its payloads' fields, as a format resolves them |
| [`Decoded`](#decoded) | `rec` | a decoded payload: the relocations it took and the bytes it spans |

| Functions | |
| :--- | :--- |
| [`copy_symbol`](#copy_symbol) | the symbol of `o` whose name's copy signature signs group `g` and that defines its copy: in a section of the group, or starting an atom the group holds |
| [`copying`](#copying) | the atoms of copies `o` holds that the payload carries: every one when `atoms`, the format having no section groups, none otherwise |
| [`dropped`](#dropped) | the sections of `o` the payload carries as dropped: those the link drops when `carries`, the format stating no flag of its own, none otherwise |
| [`size`](#size) | the bytes of the payload of `o`'s ranges, of the sections the link drops when `carries` and of the copies held as atoms when `atoms`, in fields of `width` bytes |
| [`write`](#write) | append the payload of `o`'s ranges, of the sections the link drops when `carries` and of the copies held as atoms when `atoms`, in fields of `width` bytes, to `out`, the bytes of the section `holder` of `low`, and add to `low` the label at the start of each section a field names and the relocation of each field |
| [`order`](#order) | how a holder's relocations order: by the offset they patch |
| [`decode`](#decode) | mark on `o` the constant-time ranges, and the sections the link drops, of the payload `data`, which starts at `at` in the section holding it and at `base` in its file, its fields `width` bytes in the byte order `order` |
| [`decode_all`](#decode_all) | mark on `o` the constant-time ranges of every payload in `data`, the bytes of a holder at `base` in its file, read one after another by the length each payload's head states until the bytes end, as a linker that merges holders leaves them |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `VERSION` | `u32` | `1` | the payload version of the ranges alone |
| `EXCLUDING` | `u32` | `2` | the payload version of the ranges and the sections the link drops |
| `HEAD` | `u64` | `12` | the bytes ahead of the first field of the first version: the version and the count |
| `EXCLUDING_HEAD` | `u64` | `20` | the bytes ahead of the first field of the second version: the version and the two counts |
| `COPYING` | `u32` | `3` | the payload version of the ranges, the sections the link drops and the copies held as atoms |
| `COPYING_HEAD` | `u64` | `28` | the bytes ahead of the first field of the third version: the version and the three counts |
| `IDENTITY` | `u64` | `8` | the bytes of a copy's identity after its two fields |

## Types

### Run

```mach
pub rec Run {
    first: usize;
    count: usize;
}
```

the relocations of the payload that starts at `at` in its holder: where
the first lies among the holder's, and how many

### Anchors

```mach
pub rec Anchors {
    ctx:    ptr;
    count:  usize;
    offset: fun(ptr, usize) u64;
    place:  fun(ptr, usize, u64) res[Place, Fail];
}
```

the relocations of a holder that anchor its payloads' fields, as a format
resolves them

| Field | Type | |
| :--- | :--- | :--- |
| `ctx` | `ptr` | what the two functions read |
| `count` | `usize` | how many relocations the holder has |
| `offset` | `fun(ptr, usize) u64` | where relocation `i` patches the holder, ascending in `i` |
| `place` | `fun(ptr, usize, u64) res[Place, Fail]` | the place relocation `i` computes, refused at `at`, its field's offset in the file |

### Decoded

```mach
pub rec Decoded {
    run: Run;
    len: u64;
}
```

a decoded payload: the relocations it took and the bytes it spans

## Functions

### copy_symbol

```mach
pub fun copy_symbol(o: *Object, g: Id[mink.model.object.Group]) opt[Id[Symbol]]
```

the symbol of `o` whose name's copy signature signs group `g` and that
defines its copy: in a section of the group, or starting an atom the group
holds

### copying

```mach
pub fun copying(o: *Object, atoms: bool) usize
```

the atoms of copies `o` holds that the payload carries: every one when
`atoms`, the format having no section groups, none otherwise. an atom of a
group with no copy symbol states nothing to anchor its fields

### dropped

```mach
pub fun dropped(o: *Object, carries: bool) usize
```

the sections of `o` the payload carries as dropped: those the link drops
when `carries`, the format stating no flag of its own, none otherwise

### size

```mach
pub fun size(o: *Object, width: u8, carries: bool, atoms: bool) res[u64, Fail]
```

the bytes of the payload of `o`'s ranges, of the sections the link drops
when `carries` and of the copies held as atoms when `atoms`, in fields of
`width` bytes

### write

```mach
pub fun write(o: *Object, width: u8, out: *Sink, low: *Lowered, holder: Id[Added], carries: bool, atoms: bool) err[Fail]
```

append the payload of `o`'s ranges, of the sections the link drops when
`carries` and of the copies held as atoms when `atoms`,
in fields of `width` bytes, to `out`, the bytes of the section `holder` of
`low`, and add to `low` the label at the start of each section a field
names and the relocation of each field. the ranges and the copies are sets,
so they are written in a canonical order and not in the order the producer
stated them, and two producers stating the same sets write the same bytes.
`o` keeps its own order, which a producer may pair with its own records. a
refusal leaves `low` as it was, and `out` is the caller's to drop

### order

```mach
pub fun order(a: *Reloc, b: *Reloc) i64
```

how a holder's relocations order: by the offset they patch

### decode

```mach
pub fun decode(o: *Object, data: Bytes, at: u64, base: u64, width: u8, order: Order, relocs: *Reloc, n: usize) res[Run, Fail]
```

mark on `o` the constant-time ranges, and the sections the link drops, of
the payload `data`, which starts at `at` in the section holding it and at
`base` in its file, its fields `width` bytes in the byte order `order`.
`relocs` are the holder's `n` relocations, ascending by offset, as `order`
sorts them, each naming a symbol of `o`. refused, at its offset in the
file: a payload cut short, one of a version this codec does not read,
bytes past its last field, a field with no relocation, a relocation of the
payload on no field or of a kind not the absolute one of the width, a
range whose fields relocate from different sections or from a symbol
defined in none, a range `object.ct_fits` refuses, a field naming a
section the link drops that computes a place past its start, and a copy
whose fields name a place no fitting symbol starts or an atom in a section
of a group. answers which of `relocs` the payload took. a refusal leaves
`o` as it was

### decode_all

```mach
pub fun decode_all(o: *Object, data: Bytes, base: u64, width: u8, order: Order, anchors: *Anchors) err[Fail]
```

mark on `o` the constant-time ranges of every payload in `data`, the bytes
of a holder at `base` in its file, read one after another by the length
each payload's head states until the bytes end, as a linker that merges
holders leaves them. the fields are `width` bytes in the byte order `order`
and `anchors` the holder's relocations. refused as `decode` refuses, and
besides: a tail too short for the payload its head states, and a
relocation of the holder that patches no payload. a refusal leaves `o` as
it was

