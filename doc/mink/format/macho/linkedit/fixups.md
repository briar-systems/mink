[mink](../../../README.md) / [format](../../README.md) / [macho](../README.md) / [linkedit](README.md) / **fixups**

# mink.format.macho.linkedit.fixups

the chained fixups of LC_DYLD_CHAINED_FIXUPS

the decoder reads the header, the starts in image, the starts in each
segment, the imports and the symbol pool of the payload. the encoder writes
them back at the offsets the entries state, zero between, so a payload dyld
laid out comes back byte for byte. the pool is held as the bytes from its
offset to the end of the payload, padding included, compressed or not.

the chain walk reads the pointers a segment's page starts name through one
table of pointer formats: a format says how wide a pointer is, how far a step
of `next` reaches and where every field lies. both are pure functions over
bytes and entries.

Source: [`src/format/macho/linkedit/fixups.mach`](../../../../../src/format/macho/linkedit/fixups.mach)

| Functions | |
| :--- | :--- |
| [`decode`](#decode) | the chained fixups the reader spans |
| [`encode`](#encode) | the payload for `c` in the byte order of the sink, each part at the offset it states and zeros between |
| [`pointer_addend`](#pointer_addend) | the bits the pointer form `form` of format `f` holds `addend` in, none where its addend field cannot hold it |
| [`import_addend`](#import_addend) | the field the import format `f` holds `addend` in, none where it holds no such addend |
| [`encode_pointer`](#encode_pointer) | the pointer `p` packed through format `f`, or the field its format has no room for |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `HEADER_SIZE` | `usize` | `28` | the width of the dyld_chained_fixups_header |
| `SEGMENT_STARTS_SIZE` | `usize` | `22` | the width of a dyld_chained_starts_in_segment before its page starts |

## Functions

### decode

```mach
pub fun decode(a: *std.allocator.Allocator, r: *Reader) res[Chained, Fail]
```

the chained fixups the reader spans. `r` starts at the header

### encode

```mach
pub fun encode(s: *Sink, a: *std.allocator.Allocator, c: *Chained, bytes: Bytes) err[Fail]
```

the payload for `c` in the byte order of the sink, each part at the offset it
states and zeros between

| Parameter | |
| :--- | :--- |
| `s` | the sink the payload is written to |
| `a` | the allocator of the scratch plan of parts, given back before return |
| `c` | the chained fixups |
| `bytes` | the symbol pool, the bytes `c.symbols` holds |
| **returns** | ok, or a failure when the import format is unknown, the counts disagree with the tables, the plan cannot grow, two parts overlap, a segment starts size disagrees with its page starts, an import does not fit its format, or the sink fails |

### pointer_addend

```mach
pub fun pointer_addend(f: *PointerFormat, form: *Form, addend: i64) opt[u64]
```

the bits the pointer form `form` of format `f` holds `addend` in, none
where its addend field cannot hold it

### import_addend

```mach
pub fun import_addend(f: *ImportFormat, addend: i64) opt[u64]
```

the field the import format `f` holds `addend` in, none where it holds no
such addend. a format of a signed addend holds it in two's complement, and
a 64-bit addend field holds any addend modulo 2^64, as the loader adds it

### encode_pointer

```mach
pub fun encode_pointer(f: *PointerFormat, p: *Pointer) res[u64, Fail]
```

the pointer `p` packed through format `f`, or the field its format has no
room for

