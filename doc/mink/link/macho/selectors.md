[mink](../../README.md) / [link](../README.md) / [macho](README.md) / **selectors**

# mink.link.macho.selectors

the Objective-C selector stubs a Mach-O link makes

a compiler may call a method through a stub named for its selector, the
dispatcher's name then the selector, and leave the stub to the link, as
clang does for arm64 Apple targets. the stub loads its selector from a
selector reference that points at the method's name, then jumps to the
dispatcher through its GOT slot. each name still undefined once resolution
ends that carries the stub prefix the system states gets one stub, one
selector reference and one method name, each its own section, so garbage
collection drops what no kept code reaches. the references and the names
are merged pointers and merged strings, so a reference or name an input
already holds for the selector is kept once with the link's own. the
stub's code is the architecture's template of the selector stub role.

Source: [`src/link/macho/selectors.mach`](../../../../src/link/macho/selectors.mach)

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `ROW` | `Row` | `Row{...}` |  |

