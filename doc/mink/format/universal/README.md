[mink](../../README.md) / [format](../README.md) / **universal**

# mink.format.universal

the universal format and its registration

a fat Mach-O file is a container of thin files, one per architecture. its
model is the fat model, read and written by the Mach-O modules, and its
members are its slices, each named by the architecture row its entry codes
and handed over with that code, so whoever takes a member chooses it by the
exact row. the dump prints the header, the architecture table and every
slice as the thin file or archive it holds.

The directory's root module is [`mink.format.universal`](../universal.md).

| Module | |
| :--- | :--- |
| [`dump`](dump.md) | the text form of a universal file |
| [`model`](model.md) | the fat Mach-O model, every byte of a universal file |

