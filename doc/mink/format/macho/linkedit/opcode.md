[mink](../../../README.md) / [format](../../README.md) / [macho](../README.md) / [linkedit](README.md) / **opcode**

# mink.format.macho.linkedit.opcode

the rebase and bind opcode streams of LC_DYLD_INFO

a decoder runs a stream through the machine dyld runs and yields one entry
per location, and an encoder turns entries back into the stream. the
encoder picks the compact opcodes ld64 picks, so the stream ld64 wrote for
a set of locations comes back byte for byte, its terminating DONE and its
zero padding included. a stream another linker compacted differently decodes
to the same entries and encodes to ld64's choice of bytes, so a reader holds
the entries only when encoding them gives the stream back.

both codecs are pure functions over bytes and entries. the reader spans
exactly the stream and starts at its first byte, so a symbol name's offset is
its position in the reader.

Source: [`src/format/macho/linkedit/opcode.mach`](../../../../../src/format/macho/linkedit/opcode.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Flavor`](#flavor) | `tag` | which of the three bind streams |

| Functions | |
| :--- | :--- |
| [`decode_rebases`](#decode_rebases) | the locations a rebase stream rebases |
| [`encode_rebases`](#encode_rebases) | the stream for `entries`, in the order given, the way ld64 compacts it, ended by DONE and zero padded to `align` |
| [`decode_binds`](#decode_binds) | the locations a bind stream of `flavor` binds |
| [`pool_names`](#pool_names) | the symbol names the entries index, copied from `stream` into `s` one NUL-terminated name at a time, and the entries pointed at the copies |
| [`encode_binds`](#encode_binds) | the stream for `entries` in the order given, ended by DONE and zero padded to `align` |
| [`lazy_starts`](#lazy_starts) | where each entry of a lazy bind stream of `entries` starts in it, into `out`, as a stub helper entry names the binding of its lazy pointer |

---

## Types

### Flavor

```mach
pub tag Flavor: u8 {
    regular;
    lazy;
    weak;
}
```

which of the three bind streams

| Case | Payload | |
| :--- | :--- | :--- |
| `regular` |  | the binds dyld resolves at load, each naming its dylib |
| `lazy` |  | the binds a stub resolves on first call, each ended by its own DONE |
| `weak` |  | the weak definitions and the locations that coalesce on them, with no dylib |

## Functions

### decode_rebases

```mach
pub fun decode_rebases(a: *std.allocator.Allocator, r: *Reader, ptr: u64) res[Vector[Rebase], Fail]
```

the locations a rebase stream rebases. `ptr` is the width of a pointer in bytes

### encode_rebases

```mach
pub fun encode_rebases(s: *Sink, a: *std.allocator.Allocator, entries: *Vector[Rebase], ptr: u64, align: usize) err[Fail]
```

the stream for `entries`, in the order given, the way ld64 compacts it,
ended by DONE and zero padded to `align`

### decode_binds

```mach
pub fun decode_binds(a: *std.allocator.Allocator, r: *Reader, flavor: Flavor, ptr: u64) res[Vector[Bind], Fail]
```

the locations a bind stream of `flavor` binds. `ptr` is the width of a pointer in bytes

### pool_names

```mach
pub fun pool_names(s: *Sink, entries: *Vector[Bind], stream: Bytes) err[Fail]
```

the symbol names the entries index, copied from `stream` into `s` one
NUL-terminated name at a time, and the entries pointed at the copies. an
entry that names the same offset in the stream as the entry before it shares
that entry's copy

### encode_binds

```mach
pub fun encode_binds(s: *Sink, a: *std.allocator.Allocator, entries: *Vector[Bind], names: Bytes, flavor: Flavor, ptr: u64, align: usize) err[Fail]
```

the stream for `entries` in the order given, ended by DONE and zero padded
to `align`. `names` holds the bytes the entries' name offsets index. the
way ld64 compacts a regular or weak stream, and the way it writes a lazy
one, entry by entry

### lazy_starts

```mach
pub fun lazy_starts(a: *std.allocator.Allocator, entries: *Vector[Bind], names: Bytes, out: *Vector[u64]) err[Fail]
```

where each entry of a lazy bind stream of `entries` starts in it, into
`out`, as a stub helper entry names the binding of its lazy pointer

