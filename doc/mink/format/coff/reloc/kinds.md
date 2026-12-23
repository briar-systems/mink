[mink](../../../README.md) / [format](../../README.md) / [coff](../README.md) / [reloc](README.md) / **kinds**

# mink.format.coff.reloc.kinds

the relocation kinds of COFF

a kind every machine's set shares, as the image-relative and section index
forms, and a kind only one machine's set holds. the 32-bit section offset is
the neutral model's, which every pair shares, and the ARM64 kinds are the
neutral model's, which every AArch64 pair shares. the codes
no linker gives a value, the span-dependent forms and the i386 segment
selector, are kinds whose rows refuse a link.

Source: [`src/format/coff/reloc/kinds.mach`](../../../../../src/format/coff/reloc/kinds.mach)

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `IMAGE32` | `Kind` | `Kind{...}` |  |
| `SECREL7` | `Kind` | `Kind{...}` |  |
| `SECTION16` | `Kind` | `Kind{...}` |  |
| `TOKEN` | `Kind` | `Kind{...}` |  |
| `SREL32` | `Kind` | `Kind{...}` |  |
| `SSPAN32` | `Kind` | `Kind{...}` |  |
| `PAIR` | `Kind` | `Kind{...}` | the record after a span-dependent one, whose symbol field holds a number |
| `SEG12` | `Kind` | `Kind{...}` |  |

