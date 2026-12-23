[mink](../../README.md) / [format](../README.md) / [ar](README.md) / **write**

# mink.format.ar.write

the archive writer

a model is written by replaying its members as they were read. a new
archive is built from members and their neutral objects in one of the
variants below, with a symbol table of the defined global symbols and a long
name table where the variant needs one. a symbol table holds 64 bit offsets
when a member header lies past 4 GiB. the symbols of ARM64EC and x64 members
go to the EC symbol map, which only a variant with a second linker member
has.

Source: [`src/format/ar/write.mach`](../../../../src/format/ar/write.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Variant`](#variant) | `rec` | an archive variant a new archive is written in |
| [`Source`](#source) | `rec` | a member to write |
| [`Layout`](#layout) | `rec` | the placement of an archive |

| Functions | |
| :--- | :--- |
| [`write`](#write) | the model written as it was read |
| [`build`](#build) | an archive of the `count` sources in the variant `v` |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `GNU_AR` | `Variant` | `Variant{...}` | the variants a new archive is written in: GNU, BSD as darwin reads it, its members 8 byte aligned for 64 bit ones, and the Windows one with its second linker member |
| `BSD_AR` | `Variant` | `Variant{...}` | the BSD variant, its members 8 byte aligned as darwin reads them |
| `WINDOWS_AR` | `Variant` | `Variant{...}` | the Windows variant, with a second linker member and an EC symbol map |
| `SYMBOL_MAP` | `u8` | `0` | which of an archive's symbol indexes list a member's symbols: the symbol table, the EC symbol map, or both, as the descriptor members of an ARM64EC import library are in |
| `EC_MAP` | `u8` | `1` | a member listed in the EC symbol map |
| `BOTH_MAPS` | `u8` | `2` | a member listed in both |

## Types

### Variant

```mach
pub rec Variant {
    name:    str;
    bsd:     bool;
    narrow:  *Role;
    wide:    *Role;
    order:   Order;
    linker2: bool;
    term:    u8;
    slashed: bool;
    align:   usize;
}
```

an archive variant a new archive is written in

| Field | Type | |
| :--- | :--- | :--- |
| `name` | `str` | how it is spelled |
| `bsd` | `bool` | whether names too long for the header travel inline and the symbol table is a ranlib one |
| `narrow` | `*Role` | the role of its symbol table with 32 bit offsets |
| `wide` | `*Role` | the role of its symbol table with 64 bit offsets |
| `order` | `Order` | the byte order of its symbol tables |
| `linker2` | `bool` | whether a second linker member follows the symbol table, which then is the first linker member. the second holds the symbols sorted by name, each with the 1 based index of its member, little endian, and both take 32 bit offsets only |
| `term` | `u8` | the byte that ends each name of the long name table |
| `slashed` | `bool` | whether a slash closes each name of the long name table before its terminator |
| `align` | `usize` | what each member's contents are aligned to, its name then inline and padded and its body padded, both inside the size its header states. zero where members start at even offsets and no more |

### Source

```mach
pub rec Source {
    name:   Bytes;
    data:   Bytes;
    object: *Object;
    names:  *Bytes;
    count:  usize;
    map:    u8;
}
```

a member to write

| Field | Type | |
| :--- | :--- | :--- |
| `name` | `Bytes` | the member's name |
| `data` | `Bytes` | its bytes |
| `object` | `*Object` | the neutral object read from the bytes, nil when the member defines no symbols or names them itself |
| `names` | `*Bytes` | the symbols the member defines, for a member with no neutral object |
| `count` | `usize` | how many names there are |
| `map` | `u8` | where its symbols are listed, SYMBOL_MAP, EC_MAP or BOTH_MAPS |

### Layout

```mach
pub rec Layout {
    wide:        bool;
    body:        u64;
    symtab:      u64;
    second:      u64;
    second_body: u64;
    longs:       u64;
    ec:          u64;
}
```

the placement of an archive

| Field | Type | |
| :--- | :--- | :--- |
| `wide` | `bool` | whether the symbol table holds 64 bit offsets |
| `body` | `u64` | the size of the symbol table, without its inline name |
| `symtab` | `u64` | the size of the symbol table member, its header and pad included |
| `second` | `u64` | the size of the second linker member, header and pad included, zero when the variant has none |
| `second_body` | `u64` | the size of its body |
| `longs` | `u64` | the size of the long name member, zero when there is none |
| `ec` | `u64` | the size of the EC symbol map member, header and pad included, zero when there is none |

## Functions

### write

```mach
pub fun write(a: *std.allocator.Allocator, arch: *Archive) res[Sink, Fail]
```

the model written as it was read

### build

```mach
pub fun build(a: *std.allocator.Allocator, v: *Variant, sources: *Source, count: usize) res[Sink, Fail]
```

an archive of the `count` sources in the variant `v`

