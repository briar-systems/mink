[mink](../README.md) / [link](README.md) / **flat**

# mink.link.flat

the flat image writer: the loaded bytes of an image

a flat image is what a loader of the image would put in memory, from the
first byte a segment loads to the last byte a segment loads from the file,
with every byte between segments the link's fill, zero where it states none.
the format links as ELF, so the image is the one the ELF image build
makes, and each PT_LOAD of its model projects its file bytes to its load
address, its p_paddr, less the lowest load address, as GNU objcopy -O binary
does. an image laid out from its base starts at the base, and one laid into
memory regions at the lowest address a region loads, so no byte below what
the regions place is written. a stated size is a ceiling, which layout
holds the loaded bytes within, and an image the link asks to pad is padded
with the fill to exactly that size. a flat image has no header, no section
and no note, so it carries no mink note. two loaded segments whose bytes
overlap where they load are refused, naming both, and so is an image past
its stated size.

Source: [`src/link/flat.mach`](../../../src/link/flat.mach)

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `WRITER` | `Writer` | `Writer{...}` | the writer of flat images: the loaded bytes alone, from the base up |

