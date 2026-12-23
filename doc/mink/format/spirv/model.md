[mink](../../README.md) / [format](../README.md) / [spirv](README.md) / **model**

# mink.format.spirv.model

the SPIR-V module model

a module is a header of five words and a stream of instructions, each a
word holding its word count and opcode followed by its operand words. the
model keeps every word as written, decoded to numbers, and the byte order
the module was written in, so writing it gives back the bytes it was read
from in either order. the operand words of every instruction lie in one
table in instruction order, so where an instruction lies in the module
follows from where its operands lie.

Source: [`src/format/spirv/model.mach`](../../../../src/format/spirv/model.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Header`](#header) | `rec` | the header words after the magic number |
| [`Instruction`](#instruction) | `rec` | opcode: its opcode, as written first:  where its first operand word lies among the module's words count:  how many operand words it holds |
| [`Module`](#module) | `rec` | a:            the allocator it lives in order:        the byte order it is written in header:       its header words:        the operand words of every instruction, in instruction order instructions: its instructions, in module order |

| Functions | |
| :--- | :--- |
| [`stated`](#stated) | what a module states in the field SPIR-V codes an architecture by, its magic number, which every module states and the reader reads in the module's byte order |
| [`init`](#init) | an empty module of `header` in `order`, given back with `dnit` |
| [`lead`](#lead) | the first word of an instruction `opcode` of `count` operand words, its word count and opcode, refused when the word count cannot state it |
| [`append`](#append) | append the instruction `opcode` of `count` operand words, zeroed for the caller to fill, and give back where they lie, valid until the module next grows |
| [`count`](#count) | how many instructions `m` holds |
| [`at`](#at) | the `index`th instruction |
| [`operands`](#operands) | the operand words of `i`, valid until the module next grows |
| [`offset`](#offset) | the byte offset in the module of the `index`th instruction, `i` |
| [`string`](#string) | the string the words of `words` from `from` up to `count` hold, its bytes decoded into `scratch` without the nul, valid until `scratch` next changes |
| [`string_words`](#string_words) | how many words a string of `len` bytes takes with its nul |
| [`dnit`](#dnit) | release the words and instructions of `m` and `m` itself |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `MAGIC` | `u32` | `0x0723_0203` | the magic number, the first word of every module |
| `MAGIC_SWAPPED` | `u32` | `0x0302_2307` | the magic number as a module of the other byte order reads |
| `HEADER_WORDS` | `usize` | `5` |  |
| `WORD` | `usize` | `4` |  |
| `MAX_WORDS` | `usize` | `0xFFFF` | the most words an instruction's word count states |

## Types

### Header

```mach
pub rec Header {
    version:   u32;
    generator: u32;
    bound:     u32;
    schema:    u32;
}
```

the header words after the magic number

| Field | Type | |
| :--- | :--- | :--- |
| `version` | `u32` | the version of the specification, as 0, major, minor, 0 |
| `generator` | `u32` | the tool that generated the module |
| `bound` | `u32` | every id of the module is below it |
| `schema` | `u32` | reserved for an instruction schema, zero |

### Instruction

```mach
pub rec Instruction {
    opcode: u16;
    first:  usize;
    count:  usize;
}
```

opcode: its opcode, as written
first:  where its first operand word lies among the module's words
count:  how many operand words it holds

### Module

```mach
pub rec Module {
    a:            *std.allocator.Allocator;
    order:        Order;
    header:       Header;
    words:        Vector[u32];
    instructions: Vector[Instruction];
}
```

a:            the allocator it lives in
order:        the byte order it is written in
header:       its header
words:        the operand words of every instruction, in instruction order
instructions: its instructions, in module order

## Functions

### stated

```mach
pub fun stated() Stated
```

what a module states in the field SPIR-V codes an architecture by, its
magic number, which every module states and the reader reads in the
module's byte order

### init

```mach
pub fun init(a: *std.allocator.Allocator, order: Order, header: Header) res[*Module, Fail]
```

an empty module of `header` in `order`, given back with `dnit`

### lead

```mach
pub fun lead(opcode: u16, count: usize) res[u32, Fail]
```

the first word of an instruction `opcode` of `count` operand words, its word
count and opcode, refused when the word count cannot state it

### append

```mach
pub fun append(m: *Module, opcode: u16, count: usize) res[*u32, Fail]
```

append the instruction `opcode` of `count` operand words, zeroed for the
caller to fill, and give back where they lie, valid until the module next
grows. refused when its word count cannot state it, and leaving the module
as it was on any refusal

### count

```mach
pub fun count(m: *Module) usize
```

how many instructions `m` holds

### at

```mach
pub fun at(m: *Module, index: usize) *Instruction
```

the `index`th instruction

### operands

```mach
pub fun operands(m: *Module, i: *Instruction) *u32
```

the operand words of `i`, valid until the module next grows

### offset

```mach
pub fun offset(index: usize, i: *Instruction) u64
```

the byte offset in the module of the `index`th instruction, `i`

### string

```mach
pub fun string(scratch: *Vector[u8], words: *u32, from: usize, count: usize) res[Bytes, Fail]
```

the string the words of `words` from `from` up to `count` hold, its bytes
decoded into `scratch` without the nul, valid until `scratch` next changes

### string_words

```mach
pub fun string_words(len: usize) usize
```

how many words a string of `len` bytes takes with its nul

### dnit

```mach
pub fun dnit(m: *Module) err[Fail]
```

release the words and instructions of `m` and `m` itself

| Parameter | |
| :--- | :--- |
| `m` | the module, invalid after the call |
| **returns** | the first failure of the releases, every release tried regardless |

