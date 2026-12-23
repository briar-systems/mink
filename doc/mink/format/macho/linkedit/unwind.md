[mink](../../../README.md) / [format](../../README.md) / [macho](../README.md) / [linkedit](README.md) / **unwind**

# mink.format.macho.linkedit.unwind

the compact unwind data of a Mach-O file

`__compact_unwind` holds one fixed record per function in an object, and
`__unwind_info` the table dyld and libunwind read at run time: the common
encodings, the personalities, a first-level index of pages, the language
specific data areas and the second-level pages, regular or compressed. both
codecs are pure functions over bytes and entries, and the second reads and
writes every part at the offset the entries state, zero between, so a table
comes back byte for byte.

Source: [`src/format/macho/linkedit/unwind.mach`](../../../../../src/format/macho/linkedit/unwind.mach)

| Functions | |
| :--- | :--- |
| [`record_size`](#record_size) | the width of a __compact_unwind record for a pointer of `ptr` bytes |
| [`decode_compact`](#decode_compact) | the records of the __compact_unwind section the reader spans |
| [`encode_compact`](#encode_compact) | the __compact_unwind records for `entries`, `ptr` bytes to a pointer |
| [`decode`](#decode) | the table of the section the reader spans |
| [`encode`](#encode) | the section for `info`, each part at the offset it states and zeros between |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `HEADER_SIZE` | `usize` | `28` | the width of the __unwind_info header, of a first-level index entry, of a language specific data entry and of a regular page entry, and of the header of a regular and of a compressed second-level page |
| `INDEX_SIZE` | `usize` | `12` |  |
| `LSDA_SIZE` | `usize` | `8` |  |
| `REGULAR_ENTRY` | `usize` | `8` |  |
| `REGULAR_HEADER` | `usize` | `8` |  |
| `COMPRESSED_HEADER` | `usize` | `12` |  |
| `PAGE_REGULAR` | `u32` | `2` | the kind of a second-level page |
| `PAGE_COMPRESSED` | `u32` | `3` |  |
| `COMPRESSED_OFFSET_BITS` | `u32` | `24` | a compressed entry packs a function offset in its low bits and the index of its encoding in the rest |
| `COMPRESSED_OFFSET_MASK` | `u32` | `0x00ff_ffff` |  |

## Functions

### record_size

```mach
pub fun record_size(ptr: usize) usize
```

the width of a __compact_unwind record for a pointer of `ptr` bytes

### decode_compact

```mach
pub fun decode_compact(a: *std.allocator.Allocator, r: *Reader, ptr: usize) res[Vector[Unwind], Fail]
```

the records of the __compact_unwind section the reader spans. `ptr` is the
width of a pointer in bytes

### encode_compact

```mach
pub fun encode_compact(s: *Sink, entries: *Vector[Unwind], ptr: usize) err[Fail]
```

the __compact_unwind records for `entries`, `ptr` bytes to a pointer

### decode

```mach
pub fun decode(a: *std.allocator.Allocator, r: *Reader) res[UnwindInfo, Fail]
```

the table of the section the reader spans. `r` starts at the header

### encode

```mach
pub fun encode(s: *Sink, a: *std.allocator.Allocator, info: *UnwindInfo) err[Fail]
```

the section for `info`, each part at the offset it states and zeros between

