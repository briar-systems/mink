[mink](../../../../README.md) / [format](../../../README.md) / [elf](../../README.md) / [reloc](../README.md) / [aarch64](README.md) / **forms**

# mink.format.elf.reloc.aarch64.forms

the forms the AArch64 ELF rows relax to once layout gives addresses

an ADRP with the ADD or the GOT load after it that completes its address
becomes NOP and ADR where the target lies within the ADR's reach, and an
ADRP and GOT load of a symbol the image defines becomes ADRP and ADD where
the ADRP's page reach holds, or NOP and ADR where the ADR's does, the
second taken over the first. an ADRP and ADD of a name nothing defines are
kept, as they compute zero and an ADR of one computes its own place. each
pair is two consecutive records of one target and no addend over two
adjacent instructions of one register, as the ABI's relocation optimization
asks, and a symbol's GOT loads in a section relax all or none, as an
unpaired load may read the slot through an ADRP a pair shares. every form is
chosen by the range of its value, so the GOT slot the load reaches is laid
before layout and stays filled when a form drops the load. none applies
inside a constant-time range, as each drops an instruction's dependency.

Source: [`src/format/elf/reloc/aarch64/forms.mach`](../../../../../../src/format/elf/reloc/aarch64/forms.mach)

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `PAGE_COUNT` | `usize` | `1` | the forms of R_AARCH64_ADR_PREL_PG_HI21 |
| `PAGE_FORMS` | `[PAGE_COUNT]*Rewrite` | `[PAGE_COUNT]*Rewrite{...}` |  |
| `GOT_PAGE_COUNT` | `usize` | `4` | the forms of R_AARCH64_ADR_GOT_PAGE |
| `GOT_PAGE_FORMS` | `[GOT_PAGE_COUNT]*Rewrite` | `[GOT_PAGE_COUNT]*Rewrite{...}` |  |
| `TLSDESC_PAGE_COUNT` | `usize` | `2` | the forms of R_AARCH64_TLSDESC_ADR_PAGE21 |
| `TLSDESC_PAGE_FORMS` | `[TLSDESC_PAGE_COUNT]*Rewrite` | `[TLSDESC_PAGE_COUNT]*Rewrite{...}` |  |
| `TLSDESC_LD_COUNT` | `usize` | `2` | the forms of R_AARCH64_TLSDESC_LD64_LO12 |
| `TLSDESC_LD_FORMS` | `[TLSDESC_LD_COUNT]*Rewrite` | `[TLSDESC_LD_COUNT]*Rewrite{...}` |  |
| `TLSDESC_ADD_COUNT` | `usize` | `2` | the forms of R_AARCH64_TLSDESC_ADD_LO12 |
| `TLSDESC_ADD_FORMS` | `[TLSDESC_ADD_COUNT]*Rewrite` | `[TLSDESC_ADD_COUNT]*Rewrite{...}` |  |
| `TLSDESC_CALL_COUNT` | `usize` | `2` | the forms of R_AARCH64_TLSDESC_CALL |
| `TLSDESC_CALL_FORMS` | `[TLSDESC_CALL_COUNT]*Rewrite` | `[TLSDESC_CALL_COUNT]*Rewrite{...}` |  |
| `TLSDESC_KEPT_COUNT` | `usize` | `1` | the forms of the descriptor records with no transition |
| `TLSDESC_KEPT_FORMS` | `[TLSDESC_KEPT_COUNT]*Rewrite` | `[TLSDESC_KEPT_COUNT]*Rewrite{...}` |  |
| `TLSIE_PAGE_COUNT` | `usize` | `1` | the forms of R_AARCH64_TLSIE_ADR_GOTTPREL_PAGE21 |
| `TLSIE_PAGE_FORMS` | `[TLSIE_PAGE_COUNT]*Rewrite` | `[TLSIE_PAGE_COUNT]*Rewrite{...}` |  |
| `TLSIE_LO12_COUNT` | `usize` | `1` | the forms of R_AARCH64_TLSIE_LD64_GOTTPREL_LO12_NC |
| `TLSIE_LO12_FORMS` | `[TLSIE_LO12_COUNT]*Rewrite` | `[TLSIE_LO12_COUNT]*Rewrite{...}` |  |
| `TLSLE_HI12_COUNT` | `usize` | `1` | the forms of R_AARCH64_TLSLE_ADD_TPREL_HI12 |
| `TLSLE_HI12_FORMS` | `[TLSLE_HI12_COUNT]*Rewrite` | `[TLSLE_HI12_COUNT]*Rewrite{...}` |  |

