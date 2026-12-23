[mink](../README.md) / [link](README.md) / **warning**

# mink.link.warning

the warnings the linked objects carry, reported as notes

an ignored linker option is warned of once a link, naming the first object
that states it.

a warning directive about no symbol warns when its object is linked, and one
about a symbol warns for each linked object that refers to the symbol, as
GNU ld reports a `.gnu.warning` and a `.gnu.warning.<symbol>` section. the
reader drops the section and what is placed in it, so the image holds
neither.

Source: [`src/link/warning.mach`](../../../src/link/warning.mach)

| Functions | |
| :--- | :--- |
| [`report`](#report) | append to `out` a note for each warning the linked objects of `inputs` carry: one about its object for a warning about no symbol, and one about each referring object for a warning about a symbol |

---

## Functions

### report

```mach
pub fun report(inputs: *Inputs, resolved: *Resolved, names: *Interner, out: *Sink) err[Fail]
```

append to `out` a note for each warning the linked objects of `inputs`
carry: one about its object for a warning about no symbol, and one about
each referring object for a warning about a symbol

