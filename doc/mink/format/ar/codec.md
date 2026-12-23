[mink](../../README.md) / [format](../README.md) / [ar](README.md) / **codec**

# mink.format.ar.codec

the archive codec and container, the rows the ar registration names

an archive is a container whose members convert through their own formats,
so it has no neutral form. its members are the files it holds, and its
symbol table, when it has one, is the index of the members defining each
symbol.

Source: [`src/format/ar/codec.mach`](../../../../src/format/ar/codec.mach)

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `CODEC` | `Codec` | `Codec{...}` | the archive codec, which reads, writes and dumps a model |
| `CONTAINER` | `Container` | `Container{...}` | the archive's members and the index of them by symbol |

