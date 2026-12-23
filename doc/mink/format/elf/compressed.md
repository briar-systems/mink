[mink](../../README.md) / [format](../README.md) / [elf](README.md) / **compressed**

# mink.format.elf.compressed

the compression types of SHF_COMPRESSED sections and the methods that code
them

a compressed section's bytes decompress to exactly the size its compression
header states, and a type no row names is unsupported. a compressed body
made here aligns its header to the class's address size, and states the
alignment of the bytes it holds in the header.

Source: [`src/format/elf/compressed.mach`](../../../../src/format/elf/compressed.mach)

| Functions | |
| :--- | :--- |
| [`method_of`](#method_of) | the method of compression type `code` |
| [`code_of`](#code_of) | the compression type of method `m` |
| [`inflate`](#inflate) | the bytes of compressed body `z` of model `m`, decompressed onto `out` |
| [`deflate`](#deflate) | the `n` bytes at `src` compressed by `method` into a body held by model `m`, of bytes aligned to `align` |

---

## Functions

### method_of

```mach
pub fun method_of(code: u32) res[*Method, Fail]
```

the method of compression type `code`

### code_of

```mach
pub fun code_of(m: *Method) res[u32, Fail]
```

the compression type of method `m`

### inflate

```mach
pub fun inflate(a: *std.allocator.Allocator, m: *Elf, z: *Compressed, out: *Sink) err[Fail]
```

the bytes of compressed body `z` of model `m`, decompressed onto `out`

### deflate

```mach
pub fun deflate(a: *std.allocator.Allocator, m: *Elf, method: *Method, src: *u8, n: usize, align: u64) res[Compressed, Fail]
```

the `n` bytes at `src` compressed by `method` into a body held by model
`m`, of bytes aligned to `align`

