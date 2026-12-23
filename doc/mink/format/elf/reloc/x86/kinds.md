[mink](../../../../README.md) / [format](../../../README.md) / [elf](../../README.md) / [reloc](../README.md) / [x86](README.md) / **kinds**

# mink.format.elf.reloc.x86.kinds

the relocation kinds only the x86-64 and i386 ELF pairs state

the handles a producer names an x86 relocation by. the rows that apply them
are the pair module's.

Source: [`src/format/elf/reloc/x86/kinds.mach`](../../../../../../src/format/elf/reloc/x86/kinds.mach)

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `GOT32` | `Kind` | `Kind{...}` |  |
| `GOTPC32` | `Kind` | `Kind{...}` |  |
| `GOTPCREL32_RELAXABLE` | `Kind` | `Kind{...}` |  |
| `GOTPCREL64` | `Kind` | `Kind{...}` |  |
| `TPOFF32` | `Kind` | `Kind{...}` |  |
| `GOTTPOFF32` | `Kind` | `Kind{...}` |  |
| `TLSGD32` | `Kind` | `Kind{...}` |  |
| `TLSLD32` | `Kind` | `Kind{...}` |  |
| `DTPOFF32` | `Kind` | `Kind{...}` |  |
| `RELATIVE64` | `Kind` | `Kind{...}` |  |
| `GOT64` | `Kind` | `Kind{...}` |  |
| `GOTOFF64` | `Kind` | `Kind{...}` |  |
| `GOTPC64` | `Kind` | `Kind{...}` |  |
| `GOTPLT64` | `Kind` | `Kind{...}` |  |
| `PLTOFF64` | `Kind` | `Kind{...}` |  |
| `SIZE32` | `Kind` | `Kind{...}` |  |
| `SIZE64` | `Kind` | `Kind{...}` |  |
| `GOTPC32_TLSDESC` | `Kind` | `Kind{...}` |  |
| `REX_GOTPCREL32_RELAXABLE` | `Kind` | `Kind{...}` |  |
| `CODE_4_GOTPCREL32_RELAXABLE` | `Kind` | `Kind{...}` |  |
| `CODE_5_GOTPCREL32_RELAXABLE` | `Kind` | `Kind{...}` |  |
| `CODE_6_GOTPCREL32_RELAXABLE` | `Kind` | `Kind{...}` |  |
| `CODE_4_GOTTPOFF32` | `Kind` | `Kind{...}` |  |
| `CODE_5_GOTTPOFF32` | `Kind` | `Kind{...}` |  |
| `CODE_6_GOTTPOFF32` | `Kind` | `Kind{...}` |  |
| `CODE_4_GOTPC32_TLSDESC` | `Kind` | `Kind{...}` |  |
| `CODE_5_GOTPC32_TLSDESC` | `Kind` | `Kind{...}` |  |
| `CODE_6_GOTPC32_TLSDESC` | `Kind` | `Kind{...}` |  |
| `GOTOFF32` | `Kind` | `Kind{...}` |  |
| `PLT_ABS32` | `Kind` | `Kind{...}` |  |
| `GOT32_RELAXABLE` | `Kind` | `Kind{...}` |  |
| `GOT32_ABSOLUTE` | `Kind` | `Kind{...}` | the absolute address of a GOT slot, G+A, which an i386 GOT32 operand with no base register computes |
| `TPOFF32_REV` | `Kind` | `Kind{...}` |  |
| `TPOFF32_REV_DYN` | `Kind` | `Kind{...}` |  |
| `TLS_IE` | `Kind` | `Kind{...}` |  |
| `TLS_GOTIE` | `Kind` | `Kind{...}` |  |
| `TLS_IE_32` | `Kind` | `Kind{...}` |  |
| `TLS_GD` | `Kind` | `Kind{...}` |  |
| `TLS_GD_32` | `Kind` | `Kind{...}` |  |
| `TLS_GD_PUSH` | `Kind` | `Kind{...}` |  |
| `TLS_GD_CALL` | `Kind` | `Kind{...}` |  |
| `TLS_GD_POP` | `Kind` | `Kind{...}` |  |
| `TLS_LDM` | `Kind` | `Kind{...}` |  |
| `TLS_LDM_32` | `Kind` | `Kind{...}` |  |
| `TLS_LDM_PUSH` | `Kind` | `Kind{...}` |  |
| `TLS_LDM_CALL` | `Kind` | `Kind{...}` |  |
| `TLS_LDM_POP` | `Kind` | `Kind{...}` |  |
| `TLS_GOTDESC` | `Kind` | `Kind{...}` |  |
| `TLS_DESC_CALL` | `Kind` | `Kind{...}` |  |

