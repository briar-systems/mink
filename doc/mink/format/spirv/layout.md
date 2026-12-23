[mink](../../README.md) / [format](../README.md) / [spirv](README.md) / **layout**

# mink.format.spirv.layout

the logical layout of a SPIR-V module

the specification lays a module out in blocks, each holding instructions
of its own opcodes, in a fixed order: capabilities, extensions, extended
set imports, the memory model, entry points, execution modes, the three
blocks of debug instructions, annotations, then types, constants and
global variables, then function declarations and function definitions. a
module-scope instruction whose opcode no block below claims is a global,
and a function is a declaration when it has no body. a link keeps this
order, block by block. each instruction becomes, or joins, a section of a
link, whose kind and garbage collection disposition its opcode's row
names: a decoration, a name or an execution mode lives with what it is
about, a forward pointer with the pointer type it declares, an entry point,
a source or a string is a root, as debug information marks nothing it
names, and the rest is kept while something refers to it. an instruction
that continues another is part of its section.

Source: [`src/format/spirv/layout.mach`](../../../../src/format/spirv/layout.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Block`](#block) | `rec` | name: the block's spelling in a diagnostic rank: where it lies in the layout, lower first |
| [`Placed`](#placed) | `rec` | where an opcode's instructions go at module scope |

| Functions | |
| :--- | :--- |
| [`placed`](#placed-1) | where an instruction of `opcode` goes at module scope, outside a function |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `CAPABILITIES` | `Block` | `Block{...}` |  |
| `EXTENSIONS` | `Block` | `Block{...}` |  |
| `IMPORTS` | `Block` | `Block{...}` |  |
| `MEMORY_MODEL` | `Block` | `Block{...}` |  |
| `ENTRY_POINTS` | `Block` | `Block{...}` |  |
| `EXECUTION_MODES` | `Block` | `Block{...}` |  |
| `SOURCES` | `Block` | `Block{...}` |  |
| `NAMES` | `Block` | `Block{...}` |  |
| `PROCESSES` | `Block` | `Block{...}` |  |
| `ANNOTATIONS` | `Block` | `Block{...}` |  |
| `GLOBALS` | `Block` | `Block{...}` |  |
| `DECLARATIONS` | `Block` | `Block{...}` |  |
| `DEFINITIONS` | `Block` | `Block{...}` |  |
| `RANKS` | `usize` | `14` | every rank below this, zero ranking a run of no instruction ahead of every block |
| `FUNCTION` | `Placed` | `Placed{...}` | a function with a body, from OpFunction to OpFunctionEnd |
| `DECLARATION` | `Placed` | `Placed{...}` | a function without a body, which a module defines elsewhere or imports |

## Types

### Block

```mach
pub rec Block {
    name: str;
    rank: u8;
}
```

name: the block's spelling in a diagnostic
rank: where it lies in the layout, lower first

### Placed

```mach
pub rec Placed {
    opcode:      u32;
    block:       *Block;
    kind:        *Kind;
    disposition: *Disposition;
    joins:       bool;
    defines:     bool;
}
```

where an opcode's instructions go at module scope

| Field | Type | |
| :--- | :--- | :--- |
| `opcode` | `u32` | the opcode |
| `block` | `*Block` | the block they take |
| `kind` | `*Kind` | the kind of section they become |
| `disposition` | `*Disposition` | how garbage collection treats it. a dependent one lives with the section defining the id of its first operand |
| `joins` | `bool` | it continues the instruction before it, whose section it joins |
| `defines` | `bool` | only an instruction with a result id takes the row, as nothing could refer to or own another |

## Functions

### placed

```mach
pub fun placed(opcode: u32) *Placed
```

where an instruction of `opcode` goes at module scope, outside a function

