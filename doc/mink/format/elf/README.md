[mink](../../README.md) / [format](../README.md) / **elf**

# mink.format.elf

the ELF format and its registration

the exact revision of each specification the ELF modules implement, so a
change to any of them is a visible version bump, and the rows the ELF
modules declare, named once.

The directory's root module is [`mink.format.elf`](../elf.md).

| Module | |
| :--- | :--- |
| [`attributes`](attributes.md) | the build attributes section of an ELF object |
| [`chain`](chain.md) | where the records of a version section lie |
| [`compressed`](compressed.md) | the compression types of SHF_COMPRESSED sections and the methods that code them |
| [`dump`](dump.md) | the text form of an ELF model |
| [`pairs`](pairs.md) | the (ELF, architecture) pairs: what ELF states for each architecture it names, which the ELF registration lists |
| [`property`](property.md) | the GNU properties of an ELF file as one set |
| [`raise`](raise.md) | the traits a section of an ELF object holds, raised from its bytes |
| [`read`](read.md) | the ELF reader, bytes into the ELF model |
| [`traits`](traits.md) | the ELF encoding of trait axes |
| [`write`](write.md) | the ELF writer, the ELF model into bytes |

| Directory | |
| :--- | :--- |
| [`model/`](model/README.md) |  |
| [`neutral/`](neutral/README.md) |  |
| [`reloc/`](reloc/README.md) |  |

