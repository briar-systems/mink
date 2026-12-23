[mink](../../README.md) / [format](../README.md) / **coff**

# mink.format.coff

the COFF format

the exact revision of each specification the COFF modules implement, so a
change to any of them is a visible version bump. one registration covers the
regular object, the bigobj, the PE image and the short import object, which the
reader returns as its own record and the registration models alongside the others.
a short import object converts to the neutral object describing its library.

The directory's root module is [`mink.format.coff`](../coff.md).

| Module | |
| :--- | :--- |
| [`dump`](dump.md) | the text form of a PE/COFF model |
| [`pairs`](pairs.md) | the (COFF, architecture) pairs: what COFF states for each machine it names, which the COFF registration lists |
| [`read`](read.md) | the PE/COFF reader, bytes into the PE/COFF model |
| [`write`](write.md) | the PE/COFF writer, the PE/COFF model into bytes |

| Directory | |
| :--- | :--- |
| [`import/`](import/README.md) |  |
| [`model/`](model/README.md) |  |
| [`neutral/`](neutral/README.md) |  |
| [`reloc/`](reloc/README.md) |  |

