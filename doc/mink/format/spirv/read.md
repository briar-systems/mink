[mink](../../README.md) / [format](../README.md) / [spirv](README.md) / **read**

# mink.format.spirv.read

the SPIR-V module reader

the magic number tells the byte order, and every word after it is read in
that order. the reader bounds the module by the word count each
instruction states and by nothing else, so an opcode the grammar does not
know is kept as written. what it refuses stops it bounding the module, each
failure placed at its offset:
- malformed: a module that is not a whole number of words, a magic number
  that is not SPIR-V's in either byte order, a schema word other than zero,
  since an instruction schema would change how instructions are bounded,
  and an instruction stating a word count of zero, which bounds nothing
- truncated: a module shorter than its header, and an instruction whose
  word count runs past the end of the module

Source: [`src/format/spirv/read.mach`](../../../../src/format/spirv/read.mach)

| Functions | |
| :--- | :--- |
| [`read`](#read) | the module `in` holds, given back with model.dnit |

---

## Functions

### read

```mach
pub fun read(a: *std.allocator.Allocator, in: *Input) res[*Module, Fail]
```

the module `in` holds, given back with model.dnit

