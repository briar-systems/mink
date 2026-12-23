[mink](../../../README.md) / [format](../../README.md) / [macho](../README.md) / [reloc](README.md) / **kinds**

# mink.format.macho.reloc.kinds

the relocation kinds only the Mach-O pairs state

the handles a producer names a Mach-O relocation by. the x86_64 and arm64
rows that apply them are the pair modules', and the kinds every pair shares,
the absolute, place-relative and difference forms of each width, and the
kinds every AArch64 pair shares are the neutral model's own. a call reaches its target through the format's stub,
which the linker's plt role makes, and a GOT load through its got role.

Source: [`src/format/macho/reloc/kinds.mach`](../../../../../src/format/macho/reloc/kinds.mach)

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `GOT_LOAD_PC32` | `Kind` | `Kind{...}` |  |
| `GOT_PC32` | `Kind` | `Kind{...}` |  |
| `TLV_PC32` | `Kind` | `Kind{...}` |  |
| `SUBTRACTOR64` | `Kind` | `Kind{...}` | the subtracting record of a difference, which takes the field written by the adding record and subtracts its target |
| `SUBTRACTOR32` | `Kind` | `Kind{...}` |  |
| `POINTER_TO_GOT_PC32` | `Kind` | `Kind{...}` |  |
| `POINTER_TO_GOT64` | `Kind` | `Kind{...}` |  |
| `GOT_LOAD_PAGEOFF12_ADD` | `Kind` | `Kind{...}` | the page offset an add takes of the address a GOT or TLV load would read, the target's or the descriptor's, in place of the load, and the page of that same address the adrp it completes takes |
| `TLVP_LOAD_PAGEOFF12_ADD` | `Kind` | `Kind{...}` |  |
| `GOT_LOAD_PAGE21_ADD` | `Kind` | `Kind{...}` |  |
| `TLVP_LOAD_PAGE21_ADD` | `Kind` | `Kind{...}` |  |
| `ADDEND` | `Kind` | `Kind{...}` | the record that carries the addend of the record after it |
| `AUTH_POINTER64` | `Kind` | `Kind{...}` | a pointer signed with a pointer authentication code, its key and diversity in the field beside the addend |

