[mink](../README.md) / [link](README.md) / **wasm**

# mink.link.wasm

how wasm links: the rules the wasm linking row names

a wasm image is laid out by index and by address at once. the assign phase
numbers every function, table, memory, global and type the image keeps, and
layout gives the data segments their addresses in linear memory, from the
link's image base up, the stack lying below it. function bodies and custom
sections are laid out too, but no segment loads them, so only their bytes
matter. a reference to a function's table index reaches the function's slot
in the function table, which the link reserves as an unloaded table of
one-byte entries from offset one, so a slot's address is the index an
indirect call reaches it by, index zero standing for no function. a weak
reference to a function nothing defines has table index zero, and a call of
it reaches a stub that traps. a table index relative to the table base is a
dynamic linking form, which is not built yet, and no wasm image binds a
symbol at load time. the format's facts are each read where they are stated,
by the neutral conversion or the image writer, and settle combines none of
them. the link's own object defines the memory, the table and the globals,
and the bound symbols name the start of the data and its end, the heap's
base and its end at the end of the memory.

Source: [`src/link/wasm.mach`](../../../src/link/wasm.mach)

Uses types from [`mink.catalog.merge`](../catalog/merge.md), [`mink.link.boundary`](boundary.md), [`mink.link.dynamic`](dynamic.md).

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `LAYOUT` | `Rules` | `Rules{...}` | no loader maps a wasm module, so a file offset means nothing and nothing aligns one |
| `DYNAMIC` | `mink.link.dynamic.Rules` | `dynamic.Rules{...}` |  |
| `FACTS` | `mink.catalog.merge.Rules` | `merge.Rules{...}` | the wasm fact rules settle combines the inputs' facts by |
| `TABLE` | `Declarer` | `Declarer{...}` |  |
| `BOUNDS` | `mink.link.boundary.Bounds` | `boundary.Bounds{...}` |  |

