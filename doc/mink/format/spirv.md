[mink](../README.md) / [format](README.md) / **spirv**

# mink.format.spirv

the SPIR-V format and its registration

a SPIR-V module, read, written and dumped in either byte order, converted
to a neutral object and back. a module encodes its version,
addressing model and memory model as traits, and its instruction stream is
the one section it names.

Source: [`src/format/spirv.mach`](../../../src/format/spirv.mach)

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `READER` | `Reader` | `Reader{...}` | how mink reads the format's files |
| `REGISTRATION` | `Registration` | `Registration{...}` |  |

