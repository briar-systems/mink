[mink](../../README.md) / [link](../README.md) / [wasm](README.md) / **made**

# mink.link.wasm.made

the link's own object for a wasm image

a wasm image holds what no input defines: the linear memory, the function
table, the stack pointer, the globals position independent code reads the
memory base and the thread-local block's start from, and the function that
calls the init functions. the link makes them as one object before
resolution, each an entry defined by a symbol of the name the conventions
give it, so an input's import of that name resolves to it, and exports the
memory. the stack pointer starts at the link's image base,
where the stack ends and the data begins, and the memory base is the image
base too, as a relative memory address counts from it. facts of the format
name the entries whose value the image writer gives once the image is laid
out: the table's size, the memory's pages, the start of the thread-local
block and the calls of the init functions.

Source: [`src/link/wasm/made.mach`](../../../../src/link/wasm/made.mach)

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `MEMORY_NAME` | `str` | `"__linear_memory"` | the names the conventions give what the link defines |
| `TABLE_NAME` | `str` | `"__indirect_function_table"` |  |
| `STACK_NAME` | `str` | `"__stack_pointer"` |  |
| `BASE_NAME` | `str` | `"__memory_base"` |  |
| `TLS_NAME` | `str` | `"__tls_base"` |  |
| `CTORS_NAME` | `str` | `"__wasm_call_ctors"` |  |
| `ROW` | `Row` | `Row{...}` | the synthesizer of the entries a wasm link defines itself |

