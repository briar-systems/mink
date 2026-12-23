[mink](../README.md) / **lower**

# mink.lower

the encodings a format lowers a neutral object's records in

a producer states records on the neutral object, line sequences and frames,
and the format the object is written or linked as encodes them as sections
of bytes and relocations, as line and frame tables are tied to the final
offsets of the code and a linker consumes and rewrites them. a format's
registration names its row here, which encoding of each kind of record it
writes, and its conversion and the link read the row, never the format's
identity. the modules under src/lower own the bytes of each encoding, and
lower.encode picks the one the row names. a format's row offers frames one
or more destinations, and an object states which of them its frames lower
to. debug records, the source types and variables a debugger reads, lower
to DWARF debugging information where a format's row names it.

The directory's root module is [`mink.lower`](../lower.md).

| Module | |
| :--- | :--- |
| [`difference`](difference.md) | distances over code the linker may resize, one owner for every lowering |
| [`encode`](encode.md) | the records of a neutral object in the encodings a format's lowering names |
| [`lowered`](lowered.md) | what lowering an object's records adds to the file a format writes |
| [`mark`](mark.md) | the payload of the mink note, which carries an object's constant-time ranges across files |
| [`sites`](sites.md) | what a relocated table states of its own fields, for a reader decoding it |

| Directory | |
| :--- | :--- |
| [`codeview/`](codeview/README.md) |  |
| [`dwarf/`](dwarf/README.md) |  |
| [`unwind/`](unwind/README.md) |  |

