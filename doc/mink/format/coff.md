[mink](../README.md) / [format](README.md) / **coff**

# mink.format.coff

the COFF format

the exact revision of each specification the COFF modules implement, so a
change to any of them is a visible version bump. one registration covers the
regular object, the bigobj, the PE image and the short import object, which the
reader returns as its own record and the registration models alongside the others.
a short import object converts to the neutral object describing its library.

Source: [`src/format/coff.mach`](../../../src/format/coff.mach)

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `REVISION_COUNT` | `usize` | `2` |  |
| `REVISIONS` | `[REVISION_COUNT]Revision` | `[REVISION_COUNT]Revision{...}` |  |
| `READER` | `Reader` | `Reader{...}` | how mink reads the format's files |
| `REGISTRATION` | `Registration` | `Registration{...}` |  |

