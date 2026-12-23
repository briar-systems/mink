[mink](../../README.md) / [format](../README.md) / [wasm](README.md) / **reloc**

# mink.format.wasm.reloc

the wasm relocation kinds, rows and pairs

every relocation the linking convention defines has a row, keyed by its type
code, and so have the halves of a difference under codes of mink's own,
each with one kind, so a code maps back to itself: a memory address word or
its distance from the place is the neutral absolute or place-relative kind
of its width, a section offset the neutral 32-bit section offset, and every
other code a kind of its own. the rows are the same
for wasm32 and wasm64, as the convention gives each width its own codes, and
each pair lists them under its architecture. a LEB field is a run of padded
LEB128 bytes, five for a 32-bit value and ten for a 64-bit one, whose length
is that of the encoding already there, and a word field is a plain little
endian word. an index kind writes the target's index in its space, a table
index kind the index of the target's function table slot, which the link
places at that index of an unloaded table so the slot's address is the
index, a memory address kind the target's address in linear memory, a
relative kind the distance from the memory or table base, a thread-local
kind the target's offset from the start of the thread-local block, which
__tls_base holds at run time, and an offset kind the target's offset in its
section or in the code section.

Source: [`src/format/wasm/reloc.mach`](../../../../src/format/wasm/reloc.mach)

| Functions | |
| :--- | :--- |
| [`code_offset`](#code_offset) | the function offset kind an absolute word of the kind `k` is written as when it names a place in a function body, refused for a kind that is no absolute word of a width a function offset holds |
| [`of`](#of) | the pair of `a` |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `FUNCTION_INDEX_LEB` | `Kind` | `Kind{...}` |  |
| `TABLE_INDEX_SLEB` | `Kind` | `Kind{...}` |  |
| `TABLE_INDEX_I32` | `Kind` | `Kind{...}` |  |
| `MEMORY_ADDR_LEB` | `Kind` | `Kind{...}` |  |
| `MEMORY_ADDR_SLEB` | `Kind` | `Kind{...}` |  |
| `TYPE_INDEX_LEB` | `Kind` | `Kind{...}` |  |
| `GLOBAL_INDEX_LEB` | `Kind` | `Kind{...}` |  |
| `FUNCTION_OFFSET_I32` | `Kind` | `Kind{...}` |  |
| `TAG_INDEX_LEB` | `Kind` | `Kind{...}` |  |
| `MEMORY_ADDR_REL_SLEB` | `Kind` | `Kind{...}` |  |
| `TABLE_INDEX_REL_SLEB` | `Kind` | `Kind{...}` |  |
| `GLOBAL_INDEX_I32` | `Kind` | `Kind{...}` |  |
| `MEMORY_ADDR_LEB64` | `Kind` | `Kind{...}` |  |
| `MEMORY_ADDR_SLEB64` | `Kind` | `Kind{...}` |  |
| `MEMORY_ADDR_REL_SLEB64` | `Kind` | `Kind{...}` |  |
| `TABLE_INDEX_SLEB64` | `Kind` | `Kind{...}` |  |
| `TABLE_INDEX_I64` | `Kind` | `Kind{...}` |  |
| `TABLE_NUMBER_LEB` | `Kind` | `Kind{...}` |  |
| `MEMORY_ADDR_TLS_SLEB` | `Kind` | `Kind{...}` |  |
| `FUNCTION_OFFSET_I64` | `Kind` | `Kind{...}` |  |
| `TABLE_INDEX_REL_SLEB64` | `Kind` | `Kind{...}` |  |
| `MEMORY_ADDR_TLS_SLEB64` | `Kind` | `Kind{...}` |  |
| `FUNCTION_INDEX_I32` | `Kind` | `Kind{...}` |  |
| `ROW_COUNT` | `usize` | `32` |  |
| `ROWS` | `[ROW_COUNT]Row` | `[ROW_COUNT]Row{...}` | the rows, keyed by the relocation type, in the order of the type codes |
| `WASM32_SET` | `Set` | `Set{...}` | the rows under each architecture, as a set names the architecture whose bytes it patches |
| `WASM64_SET` | `Set` | `Set{...}` |  |
| `PAIR_COUNT` | `usize` | `2` | every relocation names a target, so no symbol reference stands for none, and a C symbol's name carries no prefix |
| `PAIRS` | `[PAIR_COUNT]Pair` | `[PAIR_COUNT]Pair{...}` |  |

## Functions

### code_offset

```mach
pub fun code_offset(k: *Kind) res[*Kind, Fail]
```

the function offset kind an absolute word of the kind `k` is written as
when it names a place in a function body, refused for a kind that is no
absolute word of a width a function offset holds

### of

```mach
pub fun of(a: *Arch) res[*Pair, Fail]
```

the pair of `a`

