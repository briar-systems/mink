[mink](../../../README.md) / [format](../../README.md) / [elf](../README.md) / [reloc](README.md) / **kinds**

# mink.format.elf.reloc.kinds

the relocation kinds every ELF pair shares

the loader kinds the dynamic section's relocations carry and the kinds more
than one architecture's psABI defines alike. a kind of one architecture is a
row of its own pair module. a data word's thread-local offset, in the block
or from the thread pointer, is a value the link fixes in an executable and
in debugging information, and the kind a loader fills a slot by, so it is no
loader kind in an input.

Source: [`src/format/elf/reloc/kinds.mach`](../../../../../src/format/elf/reloc/kinds.mach)

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `COPY` | `Kind` | `Kind{...}` |  |
| `DTPMOD32` | `Kind` | `Kind{...}` |  |
| `DTPMOD64` | `Kind` | `Kind{...}` |  |
| `DTPOFF32_DYN` | `Kind` | `Kind{...}` |  |
| `DTPOFF64` | `Kind` | `Kind{...}` |  |
| `GLOB_DAT` | `Kind` | `Kind{...}` |  |
| `GOTPCREL32` | `Kind` | `Kind{...}` |  |
| `JUMP_SLOT` | `Kind` | `Kind{...}` |  |
| `PLT32` | `Kind` | `Kind{...}` |  |
| `RELATIVE` | `Kind` | `Kind{...}` |  |
| `TLSDESC` | `Kind` | `Kind{...}` |  |
| `TLSDESC_CALL` | `Kind` | `Kind{...}` |  |
| `TPOFF32_DYN` | `Kind` | `Kind{...}` |  |
| `TPOFF64` | `Kind` | `Kind{...}` |  |

