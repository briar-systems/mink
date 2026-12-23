[mink](../../README.md) / [format](../README.md) / **macho**

# mink.format.macho

the Mach-O format and its registration

the exact revision of each specification the Mach-O modules implement, so
a change to any of them is a visible version bump. every header is the one
the stated SDK ships, read at the open source tag it is published under.
mink's Mach-O sources are written from these layouts and vendor none of them.
a thin file is a model beside the input it was read from, so a fileset's
members, the images its entries name, are cut from that input.

The directory's root module is [`mink.format.macho`](../macho.md).

| Module | |
| :--- | :--- |
| [`dump`](dump.md) | the text form of a Mach-O model |
| [`pairs`](pairs.md) | the (Mach-O, architecture) pairs: what Mach-O states for each architecture it names, which the Mach-O registration lists |
| [`read`](read.md) | the Mach-O reader, bytes into the Mach-O model |
| [`traits`](traits.md) | the Mach-O encoding of trait axes |
| [`write`](write.md) | the Mach-O writer, the Mach-O model into bytes |

| Directory | |
| :--- | :--- |
| [`linkedit/`](linkedit/README.md) |  |
| [`model/`](model/README.md) |  |
| [`neutral/`](neutral/README.md) |  |
| [`reloc/`](reloc/README.md) |  |

