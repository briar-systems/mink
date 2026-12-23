[mink](../../../README.md) / [format](../../README.md) / [elf](../README.md) / [neutral](README.md) / **fact**

# mink.format.elf.neutral.fact

the facts only ELF states, and what they state for a file's header

a fact is keyed by one of ELF's own keys below. the header facts give the
e_flags bits no trait row maps, EI_OSABI, EI_ABIVERSION, and the e_entry,
e_version, EI_VERSION and EI_PAD a file states that are not the ones a
header is written with, and each GNU
property fact one property of the GNU property note. a header is built from
the facts in the order they are stated, then the traits are encoded over the
bits the facts give through the trait rows. an object's writer builds its
header from the object's facts and traits, and an image's writer from the
link's settled ones, both through this one builder.

Source: [`src/format/elf/neutral/fact.mach`](../../../../../src/format/elf/neutral/fact.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Header`](#header) | `rec` | what facts and traits state for a file's header and its GNU property note |

| Functions | |
| :--- | :--- |
| [`attribute`](#attribute) | whether `key` is the key of a build attribute no row knows |
| [`init`](#init) | an empty header, every field zero and no fact or trait taken |
| [`dnit`](#dnit) | give back the storage of a header, every vector even when one refuses |
| [`take`](#take) | take the fact `f`, whose data is `data` read in `order`, into the header: true for a header or GNU property fact, false for any other key, which the header leaves alone |
| [`encode`](#encode) | encode the traits `ts` of a file for `a` over the bits the facts give, so e_flags and the words hold every bit of e_flags and every one word property |
| [`properties`](#properties) | how many GNU properties the note holds once the traits are encoded |
| [`note`](#note) | write the GNU property note to `out`, in its byte order: the note header and every property, each padded to `pad` |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `FLAGS` | `u32` | `0` | the keys of the facts only ELF states |
| `OSABI` | `u32` | `1` |  |
| `ABIVERSION` | `u32` | `2` |  |
| `PROPERTY` | `u32` | `3` |  |
| `SECTION_TYPE` | `u32` | `4` |  |
| `SECTION_FLAGS` | `u32` | `5` |  |
| `SECTION_SYMBOLS` | `u32` | `6` |  |
| `SYMBOL_OTHER` | `u32` | `7` |  |
| `PROPERTY_NOTE` | `u32` | `8` |  |
| `ATTRIBUTE` | `u32` | `9` |  |
| `ATTRIBUTES` | `u32` | `10` |  |
| `IGNORABLE` | `u32` | `11` |  |
| `ENTRY` | `u32` | `12` |  |
| `VERSION` | `u32` | `13` |  |
| `IDENT_VERSION` | `u32` | `14` |  |
| `IDENT_PAD` | `u32` | `15` |  |
| `IMAGE_HEADER` | `u32` | `16` |  |
| `IMAGE_SEGMENT` | `u32` | `17` |  |
| `IMAGE_SECTION` | `u32` | `18` |  |
| `IMAGE_EXTENT` | `u32` | `19` |  |

## Types

### Header

```mach
pub rec Header {
    flags:         u32;
    osabi:         opt[u8];
    abiversion:    u8;
    entry:         u64;
    version:       opt[u32];
    ident_version: opt[u8];
    pad:           [7]u8;
    words:         Words;
    known:         Words;
    stated:        Vector[Stated];
    raws:          usize;
}
```

what facts and traits state for a file's header and its GNU property note

| Field | Type | |
| :--- | :--- | :--- |
| `flags` | `u32` | e_flags |
| `osabi` | `opt[u8]` | EI_OSABI, none when no fact states it |
| `abiversion` | `u8` | EI_ABIVERSION |
| `entry` | `u64` | e_entry |
| `version` | `opt[u32]` | e_version, none when no fact states it |
| `ident_version` | `opt[u8]` | EI_VERSION, none when no fact states it |
| `pad` | `[7]u8` | the bytes of EI_PAD |
| `words` | `Words` | e_flags and the one word GNU properties, the facts' and the traits' together |
| `known` | `Words` | the one word GNU properties the facts state |
| `stated` | `Vector[Stated]` | every GNU property the facts state, in the order they state them |
| `raws` | `usize` | how many of them are not one word |

## Functions

### attribute

```mach
pub fun attribute(key: u32) bool
```

whether `key` is the key of a build attribute no row knows

### init

```mach
pub fun init(a: *std.allocator.Allocator) Header
```

an empty header, every field zero and no fact or trait taken

| Parameter | |
| :--- | :--- |
| `a` | the allocator the words and the stated properties grow in |
| **returns** | the header, which the caller releases with dnit |

### dnit

```mach
pub fun dnit(h: *Header) err[Fail]
```

give back the storage of a header, every vector even when one refuses

| Parameter | |
| :--- | :--- |
| `h` | the header |
| **returns** | the first refusal of the releases, or ok |

### take

```mach
pub fun take(h: *Header, f: *Fact, data: Bytes, order: Order) res[bool, Fail]
```

take the fact `f`, whose data is `data` read in `order`, into the header:
true for a header or GNU property fact, false for any other key, which the
header leaves alone. the data of a property that is not one word stays
borrowed until the note is written

### encode

```mach
pub fun encode(h: *Header, a: *Arch, ts: *Vector[Trait]) err[Fail]
```

encode the traits `ts` of a file for `a` over the bits the facts give, so
e_flags and the words hold every bit of e_flags and every one word property

### properties

```mach
pub fun properties(h: *Header) usize
```

how many GNU properties the note holds once the traits are encoded

### note

```mach
pub fun note(h: *Header, out: *Sink, pad: usize) err[Fail]
```

write the GNU property note to `out`, in its byte order: the note header
and every property, each padded to `pad`. the properties the facts state
come first in their order, each one word property with the value the traits
left it, then the words the traits added, by type

