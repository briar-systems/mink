[mink](../../README.md) / [link](../README.md) / [wasm](README.md) / **image**

# mink.link.wasm.image

the wasm image writer

a linked module is built as a module model from the image record and written
by the codec's writer. each index space holds the entries the assign phase
numbered, in index order: an import the image keeps is written from its
field and the module a claim names for its symbol, else the one its object
names explicitly, else the host's, and a type, table, memory, global or
function from its input's facts, a function's body as the relocate phase
left it. every loaded output section that holds bytes is an active data
segment at its address, zero fill left to the memory's own zeros.

the function table's slots are one active element segment from index one. an
object's own active segment of the function table, which lists the functions
whose table index it takes, is left out, as their relocations make the
table, and every other segment is kept in the image's indices. a passive one
whose own index would change is refused, as no relocation states where code
names it.

the types are written as the assign phase shared them, in the image's type
indices, and every reference type a table, a global or an initializer holds
takes the image's index through the same map functions and globals do.

the link's own object names the function table, whose size the slots give,
the linear memory, whose pages cover the loaded data, the global the
thread-local block starts at, and the function that calls the init
functions, whose body the writer builds: a call of every init function the
image keeps, the lowest priority first and then in input order, and a stub
for a weak function nothing defines traps.

where nothing the image keeps calls that function, the function a runtime
calls first does its work: the entry, or in a module of none `_initialize`,
which WASI's application ABI has a runtime call before any other export. the
export of that name is then a function of the writer's own, which calls the
init functions and goes on to the function the name was of, if any.

the exports are the entry and every export directive, and the target
features the settled trait. an export names an entry of an index space, so a
data symbol is exported as an immutable global of the memory's address type
that holds its address, after the globals the image keeps. an import whose
signature differs from what it reaches is refused.

each output section of debugging information is a custom section of its
name, its bytes as the relocate phase left them and each function offset the
function's body offset in the code section plus its addend, as the tool
conventions' DWARF document gives code addresses. a function offset whose
function the link dropped is left as it was, as the link leaves every
relocation of debugging information into dropped code, and one naming
anything else the code section holds no body of is refused. the writer
writes no name section and no producers.

Source: [`src/link/wasm/image.mach`](../../../../src/link/wasm/image.mach)

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `PAGE` | `u64` | `0x1_0000` | the size of a page of linear memory |
| `WRITER` | `Writer` | `Writer{...}` | the writer of wasm modules, whose stack lies in linear memory below the data |

