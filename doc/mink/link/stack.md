[mink](../README.md) / [link](README.md) / **stack**

# mink.link.stack

the stack an image holds as a section of its own

an image no loader maps gets its stack from nothing but itself. where the
writer states that it lays the stack out and the link states a reserve, the
link makes one zero-fill section of that size, kept whether a reference
reaches it or not. the entry sets its stack pointer from the section's end,
the bound name `__run_stop_.stack`.

Source: [`src/link/stack.mach`](../../../src/link/stack.mach)

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `SECTION` | `str` | `".stack"` | the section the stack is laid in |
| `ALIGN` | `u64` | `16` | the alignment of the section, which its size is a multiple of so that its end keeps it, the strictest any psABI asks of a stack pointer |
| `ROW` | `Row` | `Row{...}` | the synthesizer of the stack, which makes it before resolution binds the section's bounds |

