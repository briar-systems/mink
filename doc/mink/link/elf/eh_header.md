[mink](../../README.md) / [link](../README.md) / [elf](README.md) / **eh_header**

# mink.link.elf.eh_header

the table a runtime unwinder finds an image's FDEs through

.eh_frame_hdr, as the LSB's exception frames define it: a version byte of 1,
the bytes that state how the next three fields are encoded, the address of
.eh_frame, the count of FDEs and a binary search table of one pair per FDE,
its initial location and its own address, both relative to the start of the
header, sorted by initial location. every field is four bytes whatever the
width of the architecture's pointers, so one layout serves every row.

the table is read from the relocated image: each kept FDE where layout put
it, through the encoding its own CIE states, so inputs that encode their
pointers differently share a table and nothing here assumes one encoding. a
value the image cannot state in four bytes, two FDEs covering one byte and a
function the table cannot place are refused.

Source: [`src/link/elf/eh_header.mach`](../../../../src/link/elf/eh_header.mach)

| Functions | |
| :--- | :--- |
| [`size_of`](#size_of) | the bytes the header of `count` FDEs takes, refused for a count past what its four-byte field holds |
| [`write`](#write) | write the header of the relocated image `img` to `out`, the header lying at the address `at` |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `SECTION` | `str` | `".eh_frame_hdr"` | the section's name |
| `ALIGN` | `u64` | `4` | the alignment of the section, whose fields are four bytes each |

## Functions

### size_of

```mach
pub fun size_of(count: u64) res[u64, Fail]
```

the bytes the header of `count` FDEs takes, refused for a count past what
its four-byte field holds

### write

```mach
pub fun write(a: *std.allocator.Allocator, img: *Image, at: u64, out: *Sink) err[Fail]
```

write the header of the relocated image `img` to `out`, the header lying at
the address `at`

