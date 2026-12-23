[mink](../README.md) / [bytes](README.md) / **compress**

# mink.bytes.compress

the compression methods a format's compressed bytes are coded with

a method decompresses a whole stream into exactly the size its container
states, refusing a stream that holds more or fewer bytes, and compresses a
whole input onto a sink. a method whose library builds no encoder
states why and refuses to compress.

Source: [`src/bytes/compress.mach`](../../../src/bytes/compress.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Method`](#method) | `rec` | name:      how a command line and a refusal name it inflate:   the stream `src` decompressed into `dst`, which takes the stated            size, and how many bytes it wrote deflate:   the input `src` compressed onto `out` unwritten: why the method compresses nothing, nil where it compresses expands:   the most bytes each compressed byte can decompress to |

| Functions | |
| :--- | :--- |
| [`by_name`](#by_name) | the method named `name` |
| [`inflate`](#inflate) | the `n` bytes of `src` decompressed by `m` onto the end of `out`, refused unless they decompress to exactly `size` bytes, and before anything is allocated when `n` bytes cannot hold that many |
| [`writes`](#writes) | refused when `m` compresses nothing |
| [`deflate`](#deflate) | the `n` bytes of `src` compressed by `m` onto the end of `out` |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `ZLIB` | `Method` | `Method{...}` |  |
| `ZSTD` | `Method` | `Method{...}` |  |

## Types

### Method

```mach
pub rec Method {
    name:      str;
    inflate:   fun(*std.allocator.Allocator, *u8, usize, *u8, usize) res[usize, Fail];
    deflate:   fun(*std.allocator.Allocator, *u8, usize, *Sink) err[Fail];
    unwritten: str;
    expands:   usize;
}
```

name:      how a command line and a refusal name it
inflate:   the stream `src` decompressed into `dst`, which takes the stated
           size, and how many bytes it wrote
deflate:   the input `src` compressed onto `out`
unwritten: why the method compresses nothing, nil where it compresses
expands:   the most bytes each compressed byte can decompress to

## Functions

### by_name

```mach
pub fun by_name(name: str) res[*Method, Fail]
```

the method named `name`

### inflate

```mach
pub fun inflate(m: *Method, a: *std.allocator.Allocator, src: *u8, n: usize, size: usize, out: *Sink) err[Fail]
```

the `n` bytes of `src` decompressed by `m` onto the end of `out`, refused
unless they decompress to exactly `size` bytes, and before anything is
allocated when `n` bytes cannot hold that many

### writes

```mach
pub fun writes(m: *Method) err[Fail]
```

refused when `m` compresses nothing

### deflate

```mach
pub fun deflate(m: *Method, a: *std.allocator.Allocator, src: *u8, n: usize, out: *Sink) err[Fail]
```

the `n` bytes of `src` compressed by `m` onto the end of `out`

