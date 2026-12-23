[mink](../../README.md) / [format](../README.md) / [elf](README.md) / **pairs**

# mink.format.elf.pairs

the (ELF, architecture) pairs: what ELF states for each architecture it
names, which the ELF registration lists

a record's row key is its r_type, written back as it is. every pair writes
symbol table index 0 for a relocation that names no target, and C symbol
names carry no prefix. the thread pointer of x86 ends the thread-local
block, as the variant II layout of the TLS ABI has it, and the others lead
the block with their control block, as variant I has it. an image keeps the
assembler's local labels on x86 and AArch64, and RISC-V, whose relaxation
makes many, leaves them out. AArch64 and RISC-V mark code and data with `$x`
and `$d`, and x86 marks neither. the GOT base starts the GOT of the PLT on
x86 and the GOT elsewhere, where the psABIs place `_GLOBAL_OFFSET_TABLE_`.

Source: [`src/format/elf/pairs.mach`](../../../../src/format/elf/pairs.mach)

| Functions | |
| :--- | :--- |
| [`of`](#of) | the pair of `a` |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `COUNT` | `usize` | `7` |  |
| `PAIRS` | `[COUNT]Pair` | `[COUNT]Pair{...}` |  |

## Functions

### of

```mach
pub fun of(a: *Arch) res[*Pair, Fail]
```

the pair of `a`

