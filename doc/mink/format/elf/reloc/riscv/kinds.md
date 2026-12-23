[mink](../../../../README.md) / [format](../../../README.md) / [elf](../../README.md) / [reloc](../README.md) / [riscv](README.md) / **kinds**

# mink.format.elf.reloc.riscv.kinds

the relocation kinds only the RISC-V ELF pair states

the handles a producer names a RISC-V relocation by, for RV32 and RV64
alike. the rows that apply them are the pair module's.

Source: [`src/format/elf/reloc/riscv/kinds.mach`](../../../../../../src/format/elf/reloc/riscv/kinds.mach)

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `HI20` | `Kind` | `Kind{...}` |  |
| `LO12_I` | `Kind` | `Kind{...}` |  |
| `LO12_S` | `Kind` | `Kind{...}` |  |
| `PCREL_HI20` | `Kind` | `Kind{...}` |  |
| `PCREL_LO12_I` | `Kind` | `Kind{...}` |  |
| `PCREL_LO12_S` | `Kind` | `Kind{...}` |  |
| `GOT_PCREL_HI20` | `Kind` | `Kind{...}` |  |
| `CALL_PAIR` | `Kind` | `Kind{...}` |  |
| `JAL20` | `Kind` | `Kind{...}` |  |
| `BRANCH12` | `Kind` | `Kind{...}` |  |
| `RELAX` | `Kind` | `Kind{...}` |  |
| `ALIGN` | `Kind` | `Kind{...}` |  |
| `CALL_PLT_PAIR` | `Kind` | `Kind{...}` |  |
| `TLS_GOT_PCREL_HI20` | `Kind` | `Kind{...}` |  |
| `TLS_GD_PCREL_HI20` | `Kind` | `Kind{...}` |  |
| `TPREL_HI20` | `Kind` | `Kind{...}` |  |
| `TPREL_LO12_I` | `Kind` | `Kind{...}` |  |
| `TPREL_LO12_S` | `Kind` | `Kind{...}` |  |
| `TPREL_ADD` | `Kind` | `Kind{...}` |  |
| `HI20_RELAXED` | `Kind` | `Kind{...}` | the upper half of an address or a thread-pointer offset whose instruction relaxation deleted, as the low half alone reaches its target |
| `TPREL_RELAXED` | `Kind` | `Kind{...}` |  |
| `ADD8` | `Kind` | `Kind{...}` | the halves of a difference, each setting, adding or subtracting one symbol, whose sum does not move with the image |
| `ADD16` | `Kind` | `Kind{...}` |  |
| `ADD32` | `Kind` | `Kind{...}` |  |
| `ADD64` | `Kind` | `Kind{...}` |  |
| `SUB8` | `Kind` | `Kind{...}` |  |
| `SUB16` | `Kind` | `Kind{...}` |  |
| `SUB32` | `Kind` | `Kind{...}` |  |
| `SUB64` | `Kind` | `Kind{...}` |  |
| `DIFF6` | `Kind` | `Kind{...}` | a 6-bit difference, a SET6 record of the target and a SUB6 record of the symbol subtracted, as an advance's operand in call frame information |
| `SET6` | `Kind` | `Kind{...}` |  |
| `SUB6` | `Kind` | `Kind{...}` |  |
| `SET8` | `Kind` | `Kind{...}` |  |
| `SET16` | `Kind` | `Kind{...}` |  |
| `SET32` | `Kind` | `Kind{...}` |  |
| `SET_ULEB128` | `Kind` | `Kind{...}` |  |
| `SUB_ULEB128` | `Kind` | `Kind{...}` |  |
| `RVC_BRANCH` | `Kind` | `Kind{...}` |  |
| `RVC_JUMP` | `Kind` | `Kind{...}` |  |
| `TLSDESC_HI20` | `Kind` | `Kind{...}` |  |
| `TLSDESC_PCREL_LOAD_LO12` | `Kind` | `Kind{...}` |  |
| `TLSDESC_PCREL_ADD_LO12` | `Kind` | `Kind{...}` |  |
| `TLSDESC_PCREL_CALL` | `Kind` | `Kind{...}` |  |
| `VENDOR` | `Kind` | `Kind{...}` |  |
| `JAL20_PLT` | `Kind` | `Kind{...}` | a call relaxation's jal and c.j, which reach the target's PLT entry where it has one, as the call they relax does |
| `RVC_JUMP_PLT` | `Kind` | `Kind{...}` |  |

