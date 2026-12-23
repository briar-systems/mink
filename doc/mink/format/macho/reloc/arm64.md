[mink](../../../README.md) / [format](../../README.md) / [macho](../README.md) / [reloc](README.md) / **arm64**

# mink.format.macho.reloc.arm64

the Mach-O relocation table of the arm64 and arm64e pairs

every relocation type mach-o/arm64/reloc.h defines has a row for each
length and pcrel form it takes, keyed as key.mach composes them. a data
field holds its addend, and an instruction field holds none: the addend of a
BRANCH26, PAGE21 or PAGEOFF12 record is the ADDEND record before it, its
partner, and the GOT and TLVP forms take none. a type that serves several
instructions has a row per instruction form, told apart by the
instruction's own bits: BRANCH26 reads a branch as a jump and a branch with
link as a call, and PAGEOFF12 reads an add as the unscaled page offset and
a load or store as the page offset of its access size, so each reads back
as the neutral kind a format naming the size states. the GOT and TLV page
offsets are eight-byte loads through the GOT slot or the descriptor's
pointer, or an add, which reads under the load's row and takes its add
form, with the page its adrp takes, as forms.mach couples them. a
difference is a SUBTRACTOR record then an UNSIGNED record at one place, the
adding record applied first and the subtracting one taking its target from
the field, and a section offset is that difference less the start of the
output section that holds the target, which the link binds to a symbol of
its own. a branch and a page reference name their target by a symbol
only, a target in a section by the symbol of the atom that holds it, and a
GOT or TLV load and a pointer to a GOT slot by a symbol at exactly their
target.
arm64e adds the authenticated pointer, whose field holds the addend in its
low word beside the key and diversity the loader signs with.

Source: [`src/format/macho/reloc/arm64.mach`](../../../../../src/format/macho/reloc/arm64.mach)

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `UNSIGNED64` | `u32` | `0x30` | the keys, as key.mach composes them from the type, the length and the pcrel bit, which the walk below holds every row to |
| `UNSIGNED32` | `u32` | `0x20` |  |
| `SUBTRACTOR64` | `u32` | `0x31` |  |
| `SUBTRACTOR32` | `u32` | `0x21` |  |
| `ADDEND` | `u32` | `0x2a` |  |
| `POINTER_TO_GOT_PC32` | `u32` | `0x67` |  |
| `BRANCH26` | `u32` | `0x62` |  |
| `PAGEOFF12` | `u32` | `0x24` |  |
| `SET` | `Set` | `Set{...}` | the relocations of arm64 and arm64e, which share every table |
| `SET_E` | `Set` | `Set{...}` |  |

