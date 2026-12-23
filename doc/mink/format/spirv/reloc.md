[mink](../../README.md) / [format](../README.md) / [spirv](README.md) / **reloc**

# mink.format.spirv.reloc

the SPIR-V relocation row and its pair

a SPIR-V module has no addresses: every reference is an id, one word, and
a link renumbers them. so the pair has one row, an id word that holds the
index its target takes in the id space, written in the module's words.

Source: [`src/format/spirv/reloc.mach`](../../../../src/format/spirv/reloc.mach)

Uses types from [`mink.reloc.row`](../../reloc/row.md).

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `ID` | `Kind` | `Kind{...}` | an id word, the index of its target in the id space |
| `ID_KEY` | `u32` | `0` | the key the id row is written and read by |
| `RELOCS` | `mink.reloc.row.Set` | `row.Set{...}` |  |
| `PAIR_COUNT` | `usize` | `1` |  |
| `PAIRS` | `[PAIR_COUNT]Pair` | `[PAIR_COUNT]Pair{...}` |  |

