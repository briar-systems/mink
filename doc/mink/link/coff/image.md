[mink](../../README.md) / [link](../README.md) / [coff](README.md) / **image**

# mink.link.coff.image

the PE image writer: an executable or DLL from the image record of a link

every address, file offset and size of an output section comes from the
layout record, and every byte from the relocated record. the writer builds
the PE/COFF model the PE/COFF writer turns into bytes. the headers are the
MS-DOS header and program every PE linker writes, the PE signature, the file
header, the optional header with its sixteen data directories and a section
header for each section of the image, which the header measure sizes from
the laid out image. the optional header layout is the one whose address is
as wide as the architecture's, the machine is the architecture's COFF code,
the image base the link's, the section and file alignment the layout rules',
the subsystem the target's or else the host's, and the system version the
target's, else the host's, else SYSTEM. the characteristics follow the
layout and the output kind: an image the loader may place anywhere is
dynamic base, and high entropy where its addresses are 64 bits wide. every
executable is NX compatible and terminal server aware. the checksum is PE
Format's, of the bytes written once stamped.

the DWARF debugging sections load last, in the segment the layout gives
them, each a discardable section whose name, where it is longer than eight
bytes or starts with a slash, lies in a string table after every section's
bytes, the file header naming it through a symbol table of no symbols. a
section no segment loads is no section of the image and is left out, as are
output sections that hold no byte.

each PE table has a module of its own, which reserves what the table takes
before layout, measures it and lays it in the image after, and PARTS lists
those that reserve or lay something of their own. the function table is the
inputs', and the section pass writes it (mink.link.coff.exceptions).

a DLL is an image of a kind a loader maps into another image: its file
header states IMAGE_FILE_DLL, it starts at no entry, so its entry point is
zero (PE Format, Optional Header Standard Fields), and it states no
terminal server awareness, which describes an application. a DLL binds
every reference at link time or through an import, so one that refers to
what nothing defines is refused. its exports are the export table
(mink.link.coff.export).

Source: [`src/link/coff/image.mach`](../../../../src/link/coff/image.mach)

Uses types from [`mink.link.boundary`](../boundary.md), [`mink.link.collect`](../collect.md).

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `WRITER` | `Writer` | `Writer{...}` | the PE image writer, whose interface file is a DLL's import library |
| `BOUNDS` | `mink.link.boundary.Bounds` | `boundary.Bounds{...}` | the names the PE link defines at places of its layout |
| `TABLES` | `Declarer` | `Declarer{...}` | the PE tables the linker makes |
| `MEASURES` | `Measures` | `Measures{...}` | the measures of the PE image's headers and tables |
| `UNREFERENCED` | `Identity` | `Identity{...}` | the refusal of a DLL a PE image would load and imports nothing from, about the DLL by its loader name |
| `CALLS` | `mink.link.collect.Calls` | `coff_supplied.CALLS` | the loader reads the load configuration and the TLS directory through the image's data directories, so the section holding the one an input supplies stays whatever reaches it, under the spelling of a machine with a C prefix or without (coff_supplied) |

