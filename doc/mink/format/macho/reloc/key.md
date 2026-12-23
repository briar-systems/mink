[mink](../../../README.md) / [format](../../README.md) / [macho](../README.md) / [reloc](README.md) / **key**

# mink.format.macho.reloc.key

the key of a Mach-O relocation row

a relocation_info entry states its type, the log2 of the bytes it patches
and whether it is place-relative, and one type takes different meanings
under different lengths and pcrel bits, as UNSIGNED patches a word or a
quad and POINTER_TO_GOT holds an address or a distance. a row's key
composes the three, so one key names one meaning, and a record is written
back from its key. whether the record names a symbol or a section is not
in the key, as both forms carry one meaning.

Source: [`src/format/macho/reloc/key.mach`](../../../../../src/format/macho/reloc/key.mach)

| Functions | |
| :--- | :--- |
| [`make`](#make) | the key of a record of type `type`, length `length` and pcrel `pcrel` |
| [`of`](#of) | the key the record's fields `c` compose, for a pair |
| [`type_of`](#type_of) | the relocation type the key `key` composes |
| [`length_of`](#length_of) | the length, the log2 of the bytes patched, the key `key` composes |
| [`pcrel_of`](#pcrel_of) | whether the key `key` composes a place-relative record |

---

## Functions

### make

```mach
pub fun make(type: u32, length: u32, pcrel: bool) u32
```

the key of a record of type `type`, length `length` and pcrel `pcrel`

### of

```mach
pub fun of(c: *Coded) u32
```

the key the record's fields `c` compose, for a pair

### type_of

```mach
pub fun type_of(key: u32) u32
```

the relocation type the key `key` composes

### length_of

```mach
pub fun length_of(key: u32) u32
```

the length, the log2 of the bytes patched, the key `key` composes

### pcrel_of

```mach
pub fun pcrel_of(key: u32) bool
```

whether the key `key` composes a place-relative record

