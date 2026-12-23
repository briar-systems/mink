[mink](../../README.md) / [format](../README.md) / **tbd**

# mink.format.tbd

the text stub format and its registration

a text-based dylib stub, a YAML file of the tbd versions 3 and 4, is the
interface of a Mach-O dylib an SDK ships in its place, the stub kind of
file a link binds against and no loader maps. it is read, dumped and
converted to the library it describes. mink writes no text stub.

The directory's root module is [`mink.format.tbd`](../tbd.md).

| Module | |
| :--- | :--- |
| [`dump`](dump.md) | the text form of a text stub |
| [`model`](model.md) | the model of a text-based dylib stub, as its documents state it |
| [`neutral`](neutral.md) | a text stub to the neutral object of the library it describes |
| [`read`](read.md) | the text stub reader: YAML documents to the model |

