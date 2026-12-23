[mink](../../README.md) / [format](../README.md) / **res**

# mink.format.res

the resource file format and its registration

a 32-bit resource file, as a resource compiler writes one, holds the
resources a program carries, which a PE link builds into the image's
resource tree. it is read, dumped and converted to the neutral object of
its resources, a relocatable object that names no architecture. mink writes
no resource file.

The directory's root module is [`mink.format.res`](../res.md).

| Module | |
| :--- | :--- |
| [`dump`](dump.md) | the text form of a resource file |
| [`model`](model.md) | the model of a 32-bit resource file, as a resource compiler writes one |
| [`neutral`](neutral.md) | a resource file to the neutral object of the resources it carries |
| [`read`](read.md) | the reader of a 32-bit resource file |

