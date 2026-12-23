[mink](../README.md) / [format](README.md) / **tbd**

# mink.format.tbd

the text stub format and its registration

a text-based dylib stub, a YAML file of the tbd versions 3 and 4, is the
interface of a Mach-O dylib an SDK ships in its place, the stub kind of
file a link binds against and no loader maps. it is read, dumped and
converted to the library it describes. mink writes no text stub.

Source: [`src/format/tbd.mach`](../../../src/format/tbd.mach)

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `REVISION_COUNT` | `usize` | `1` |  |
| `REVISIONS` | `[REVISION_COUNT]Revision` | `[REVISION_COUNT]Revision{...}` |  |
| `READER` | `Reader` | `Reader{...}` | how mink reads the format's files |
| `REGISTRATION` | `Registration` | `Registration{...}` |  |

