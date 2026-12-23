[mink](../README.md) / [reloc](README.md) / **aarch64**

# mink.reloc.aarch64

the AArch64 instruction forms a relocation row chooses its field by

a format whose one code serves several instructions, as a page offset serves
an add and a load or store of any size and a branch serves a jump and a
call, reads each instruction as its own neutral kind through one row per
kind, and these are the instruction bits each row chooses by. a load or
store of an unsigned offset scales it by its access size: the size bits
31:30 of a general register load or store, and of a SIMD one (bit 26) the
same unless opc bit 23 marks a 128-bit access of size zero. any other SIMD
form of opc bit 23 is unallocated, so no form holds for it. the fields are
bit ranges of a 32-bit little endian word.

Source: [`src/reloc/aarch64.mach`](../../../src/reloc/aarch64.mach)

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `ADD` | `[1]FieldChoice` | `[1]FieldChoice{...}` |  |
| `LDST8` | `[2]FieldChoice` | `[2]FieldChoice{...}` |  |
| `LDST16` | `[2]FieldChoice` | `[2]FieldChoice{...}` |  |
| `LDST32` | `[2]FieldChoice` | `[2]FieldChoice{...}` |  |
| `LDST64` | `[2]FieldChoice` | `[2]FieldChoice{...}` |  |
| `LDST64_ADD` | `[3]FieldChoice` | `[3]FieldChoice{...}` | a 64-bit load or store or an add, as a format whose slot load an add may take the address of in place of the load reads both under one code |
| `LDST128` | `[1]FieldChoice` | `[1]FieldChoice{...}` |  |
| `LDST_FORMS` | `usize` | `2` | how many forms each load or store size has |
| `LDST128_FORMS` | `usize` | `1` |  |
| `LDST64_ADD_FORMS` | `usize` | `3` |  |
| `BRANCH26` | `[1]FieldChoice` | `[1]FieldChoice{...}` | a branch of either form, and a plain branch and a branch with link |
| `JUMP` | `[1]FieldChoice` | `[1]FieldChoice{...}` |  |
| `CALL` | `[1]FieldChoice` | `[1]FieldChoice{...}` |  |

