[mink](../../README.md) / [link](../README.md) / [macho](README.md) / **templates**

# mink.link.macho.templates

the code templates a Mach-O link writes, per architecture

a stub jumps through its target's slot, and the stub helper's head pushes
the lazy binder's cache cell and jumps to the binder through its GOT slot,
each entry naming where its lazy pointer's binding starts in the lazy bind
stream and jumping to the head. each patch point is applied through the
pair's relocation rows.

Source: [`src/link/macho/templates.mach`](../../../../src/link/macho/templates.mach)

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `X86_64` | `Set` | `Set{...}` |  |
| `ARM64` | `Set` | `Set{...}` |  |
| `SETS` | `Sets` | `Sets{...}` |  |

