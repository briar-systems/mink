[mink](../README.md) / [format](README.md) / **elf**

# mink.format.elf

the ELF format and its registration

the exact revision of each specification the ELF modules implement, so a
change to any of them is a visible version bump, and the rows the ELF
modules declare, named once.

Source: [`src/format/elf.mach`](../../../src/format/elf.mach)

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `REVISION_COUNT` | `usize` | `5` |  |
| `REVISIONS` | `[REVISION_COUNT]Revision` | `[REVISION_COUNT]Revision{...}` |  |
| `READER` | `Reader` | `Reader{...}` | how mink reads the format's files |
| `REGISTRATION` | `Registration` | `Registration{...}` |  |

