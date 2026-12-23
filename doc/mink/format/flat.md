[mink](../README.md) / [format](README.md) / **flat**

# mink.format.flat

the flat format and its registration

a flat image is the loaded bytes of an image from its base and nothing
else, so mink writes it and never reads one: it has no codec, no objects,
no sections and no pairs. it links as ELF, as mink.link.formats states.

Source: [`src/format/flat.mach`](../../../src/format/flat.mach)

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `REGISTRATION` | `Registration` | `Registration{...}` |  |

