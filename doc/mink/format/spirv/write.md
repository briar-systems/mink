[mink](../../README.md) / [format](../README.md) / [spirv](README.md) / **write**

# mink.format.spirv.write

the SPIR-V module writer

the header, then every instruction as its word count and opcode and its
operand words, each word in the module's byte order. a module read from
bytes writes back the same bytes.

Source: [`src/format/spirv/write.mach`](../../../../src/format/spirv/write.mach)

| Functions | |
| :--- | :--- |
| [`write`](#write) | the bytes of `m`, refused for an instruction whose word count cannot state it |

---

## Functions

### write

```mach
pub fun write(a: *std.allocator.Allocator, m: *Module) res[Sink, Fail]
```

the bytes of `m`, refused for an instruction whose word count cannot state
it

