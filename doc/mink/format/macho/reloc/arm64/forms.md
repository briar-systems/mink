[mink](../../../../README.md) / [format](../../../README.md) / [macho](../../README.md) / [reloc](../README.md) / [arm64](README.md) / **forms**

# mink.format.macho.reloc.arm64.forms

the forms the arm64 Mach-O GOT and TLV page references take before layout

mach-o/arm64/reloc.h states GOT_LOAD_PAGE21 and TLVP_LOAD_PAGE21 as the
page of the GOT entry or the TLV pointer an adrp reaches, and the
PAGEOFF12 of each as its offset in that page. the page offset an add takes
in place of the load is the add form, which takes the address the load
would read: the target's for a GOT reference and the descriptor's for a TLV
one. an adrp and the instruction after it compute one address, the page
from one and the low bits from the other, so the page reference of a
target whose offsets take the add form takes the page of that same address.
the two are coupled through their uniform forms: a target's records in a
section take the add form and the add's page all or none, and a page
offset that is an add where another of its target's in the section is a
load is refused, as one adrp may serve both. no form changes a byte, so
each keeps the constant-time class of its code.

Source: [`src/format/macho/reloc/arm64/forms.mach`](../../../../../../src/format/macho/reloc/arm64/forms.mach)

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `GOT_PAGE_COUNT` | `usize` | `1` | the forms of ARM64_RELOC_GOT_LOAD_PAGE21 and ARM64_RELOC_GOT_LOAD_PAGEOFF12 |
| `GOT_PAGE_FORMS` | `[GOT_PAGE_COUNT]*Rewrite` | `[GOT_PAGE_COUNT]*Rewrite{...}` |  |
| `GOT_OFFSET_COUNT` | `usize` | `1` |  |
| `GOT_OFFSET_FORMS` | `[GOT_OFFSET_COUNT]*Rewrite` | `[GOT_OFFSET_COUNT]*Rewrite{...}` |  |
| `TLV_PAGE_COUNT` | `usize` | `1` | the forms of ARM64_RELOC_TLVP_LOAD_PAGE21 and ARM64_RELOC_TLVP_LOAD_PAGEOFF12 |
| `TLV_PAGE_FORMS` | `[TLV_PAGE_COUNT]*Rewrite` | `[TLV_PAGE_COUNT]*Rewrite{...}` |  |
| `TLV_OFFSET_COUNT` | `usize` | `1` |  |
| `TLV_OFFSET_FORMS` | `[TLV_OFFSET_COUNT]*Rewrite` | `[TLV_OFFSET_COUNT]*Rewrite{...}` |  |

