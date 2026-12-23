[mink](../../README.md) / [format](../README.md) / [spirv](README.md) / **dump**

# mink.format.spirv.dump

the text form of a SPIR-V module

the header, then each instruction in module order with its offset, its
opcode named by the grammar where it knows it, its word count and its
operands one per line in word order, each under the name of its kind in the
grammar: an id as %N, a string quoted, an enumerant by its name and value, a
mask by the names of its bits, an opcode or an extended instruction by its
name in the grammar of its set and its value, and a literal as its words. the
operands of an extended instruction follow under its set's kinds. an instruction
whose operands the grammar does not read prints its operand words as
written and why.

Source: [`src/format/spirv/dump.mach`](../../../../src/format/spirv/dump.mach)

| Functions | |
| :--- | :--- |
| [`describe`](#describe) | describe the module `m` to `d`: its header, then each instruction in module order, any failure to release the walk kept as the dump's outcome |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `MODULE` | `u32` | `0` |  |
| `MAGIC` | `u32` | `1` |  |
| `BYTE_ORDER` | `u32` | `2` |  |
| `VERSION` | `u32` | `3` |  |
| `GENERATOR` | `u32` | `4` |  |
| `BOUND` | `u32` | `5` |  |
| `SCHEMA` | `u32` | `6` |  |
| `INSTRUCTION` | `u32` | `7` |  |
| `OFFSET` | `u32` | `8` |  |
| `OPCODE` | `u32` | `9` |  |
| `WORD_COUNT` | `u32` | `10` |  |
| `OPERANDS` | `u32` | `11` |  |
| `REASON` | `u32` | `12` |  |
| `FIELD_COUNT` | `usize` | `13` |  |
| `FIELDS` | `[13]str` | `[13]str{...}` |  |

## Functions

### describe

```mach
pub fun describe(m: *Module, d: *Dumper)
```

describe the module `m` to `d`: its header, then each instruction in module
order, any failure to release the walk kept as the dump's outcome

