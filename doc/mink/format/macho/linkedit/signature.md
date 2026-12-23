[mink](../../../README.md) / [format](../../README.md) / [macho](../README.md) / [linkedit](README.md) / **signature**

# mink.format.macho.linkedit.signature

the code signature superblob of LC_CODE_SIGNATURE

a superblob is a blob index and the blobs it names. the decoder reads the
code directory, the requirements and the plain blobs into entries, and holds
every byte string they point at borrowed from the payload. the encoder writes
each part at the offset the entries state, zero between, so a signature comes
back byte for byte. a signature holding bytes no field covers is refused,
since the entries could not give them back. everything in a signature is big
endian whatever the image is, so both codecs take the byte order from here.

code slot hashes are digests of each page of the image up to the code limit,
the page size read from the directory and the last page only as long as the
image is. special slot hashes are digests of the blobs the superblob holds,
by slot. each directory hashes in its own type, a row of the hash types.

Source: [`src/format/macho/linkedit/signature.mach`](../../../../../src/format/macho/linkedit/signature.mach)

| Functions | |
| :--- | :--- |
| [`header_end`](#header_end) | where the fields of a directory of `version` end |
| [`decode`](#decode) | the signature the reader spans, which starts at the superblob's magic |
| [`encode`](#encode) | the signature in big endian, whatever order `s` writes in |
| [`code_limit`](#code_limit) | the bytes of the image the code slots cover, which end at the code limit |
| [`page_bytes`](#page_bytes) | how many bytes a code slot covers: a page, or the whole image when the page size is zero |
| [`slot_count`](#slot_count) | how many code slots cover the image |
| [`hash_pages`](#hash_pages) | append the code slot hashes of the `len` bytes of the image at `data`: one digest in the directory's hash type per page of the page size it states, the last covering only what remains up to the code limit |
| [`encode_signed`](#encode_signed) | the signature `sig` encoded into `s` with the slots of every code directory made again, each in its own hash type: its special slots from the blobs `sig` holds and its code slots hashed over the `len` bytes of the image at `data` |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `BLOB_HEADER_SIZE` | `usize` | `8` | the width of a blob's magic and length |
| `SUPER_HEADER_SIZE` | `usize` | `12` | the width of a superblob's magic, length and count |
| `INDEX_SIZE` | `usize` | `8` | the width of a blob index entry and of a scatter entry |

## Functions

### header_end

```mach
pub fun header_end(version: u32) u64
```

where the fields of a directory of `version` end

### decode

```mach
pub fun decode(a: *std.allocator.Allocator, r: *Reader) res[Signature, Fail]
```

the signature the reader spans, which starts at the superblob's magic. `a`
holds its tables

### encode

```mach
pub fun encode(s: *Sink, a: *std.allocator.Allocator, st: *Store, sig: *Signature) err[Fail]
```

the signature in big endian, whatever order `s` writes in. byte strings are
read through `st`

### code_limit

```mach
pub fun code_limit(d: *Directory) u64
```

the bytes of the image the code slots cover, which end at the code limit

### page_bytes

```mach
pub fun page_bytes(d: *Directory) res[u64, Fail]
```

how many bytes a code slot covers: a page, or the whole image when the page
size is zero

### slot_count

```mach
pub fun slot_count(d: *Directory) res[u64, Fail]
```

how many code slots cover the image

### hash_pages

```mach
pub fun hash_pages(s: *Sink, d: *Directory, data: *u8, len: usize) err[Fail]
```

append the code slot hashes of the `len` bytes of the image at `data`: one
digest in the directory's hash type per page of the page size it states, the
last covering only what remains up to the code limit

### encode_signed

```mach
pub fun encode_signed(s: *Sink, a: *std.allocator.Allocator, st: *Store, sig: *Signature, data: *u8, len: usize) err[Fail]
```

the signature `sig` encoded into `s` with the slots of every code directory
made again, each in its own hash type: its special slots from the blobs `sig`
holds and its code slots hashed over the `len` bytes of the image at `data`. a
nil image sizes the signature with the code slots zeroed. the directories hold
their own slots again when this returns

