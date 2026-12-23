[mink](../../README.md) / [link](../README.md) / [macho](README.md) / **made**

# mink.link.macho.made

the references the Mach-O linker makes itself

each compact unwind entry's personality routine is reached through a GOT
slot the entry's personality offset names, and where a lazy pointer leads
to the stub helper, the helper's head calls the loader's lazy binder
through a GOT slot of its own. each thread-local variable descriptor binds
the accessor the system's loader provides at its first word.

Source: [`src/link/macho/made.mach`](../../../../src/link/macho/made.mach)

Uses types from [`mink.link.dynamic`](../dynamic.md).

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `MAKER` | `mink.link.dynamic.Maker` | `dynamic.Maker{...}` |  |

