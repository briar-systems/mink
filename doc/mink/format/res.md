[mink](../README.md) / [format](README.md) / **res**

# mink.format.res

the resource file format and its registration

a 32-bit resource file, as a resource compiler writes one, holds the
resources a program carries, which a PE link builds into the image's
resource tree. it is read, dumped and converted to the neutral object of
its resources, a relocatable object that names no architecture. mink writes
no resource file.

Source: [`src/format/res.mach`](../../../src/format/res.mach)

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `REVISION_COUNT` | `usize` | `1` |  |
| `REVISIONS` | `[REVISION_COUNT]Revision` | `[REVISION_COUNT]Revision{...}` |  |
| `READER` | `Reader` | `Reader{...}` | how mink reads the format's files |
| `REGISTRATION` | `Registration` | `Registration{...}` |  |

