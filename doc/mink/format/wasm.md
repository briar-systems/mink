[mink](../README.md) / [format](README.md) / **wasm**

# mink.format.wasm

the wasm format and its registration

the exact revision of each specification the wasm modules implement, so a
change to any of them is a visible version bump, and the rows the wasm
modules declare, named once: the codec, the neutral conversion, the
lowering of records, the trait codec and the wasm32 and wasm64 pairs.

Source: [`src/format/wasm.mach`](../../../src/format/wasm.mach)

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `REVISION_COUNT` | `usize` | `6` |  |
| `REVISIONS` | `[REVISION_COUNT]Revision` | `[REVISION_COUNT]Revision{...}` |  |
| `READER` | `Reader` | `Reader{...}` | how mink reads the format's files |
| `REGISTRATION` | `Registration` | `Registration{...}` | the wasm format's one registration |

