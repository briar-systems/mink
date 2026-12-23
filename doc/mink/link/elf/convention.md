[mink](../../README.md) / [link](../README.md) / [elf](README.md) / **convention**

# mink.link.elf.convention

the linking rules of ELF: how an image is laid out and bound

output sections load by class: code, read-only data, data read-only after
relocation, thread-local data, then data with its zero fill last, an input
section merging into the output section its name stems from, as .text.hot
into .text. the thread-local zero fill closes the segment that loads
read-only after relocation, so no data the file holds follows it there and
it takes no file space. the headers and program headers load at the start
of the first segment.

one lookup is flat across every image, so a default definition in a shared
library may be preempted, an executable, fixed or position independent,
copies a library's data it refers to directly and names a library's function
whose address it takes at its PLT entry, and symbols carry versions. a copy
or PLT entry stands in for the library's definition in every image, which only
the executable that starts the lookup may do, so an output another image loads
does neither. the rows follow the System V gABI and the psABIs, and are disjoint.

a weak name nothing defines stays bound, so a library present at run time
may answer it, except where a fixed address executable reaches it directly
in code or read-only data: no loader relocation can stand there, so that
reference takes the value the ABI gives an undefined weak one.

a shared library holds thread-local references of the initial exec model
only, each through a slot the loader fills with the target's thread pointer
offset, bound by name or set from the library's own block. a general
dynamic, local dynamic or descriptor reference is refused in every shared
library, naming the site. an initial exec slot places its
block in the static thread-local area, which the loader sizes when the
program starts, so a library that holds one loads at startup or by
dlopen only while that area has room, and a dlopen it cannot fit fails.

Source: [`src/link/elf/convention.mach`](../../../../src/link/elf/convention.mach)

Uses types from [`mink.catalog.merge`](../../catalog/merge.md), [`mink.link.dynamic`](../dynamic.md).

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `LAYOUT` | `Rules` | `Rules{...}` | the ELF layout rules: the output section stems, the classes above, and segments that open at a file offset agreeing with their address modulo the page |
| `SLOTS` | `Declarer` | `Declarer{...}` | the ELF slot tables the dynamic phase's entries reach |
| `DYNAMIC` | `mink.link.dynamic.Rules` | `dynamic.Rules{...}` |  |
| `FACTS` | `mink.catalog.merge.Rules` | `merge.Rules{...}` | the ELF fact rules settle combines the inputs' facts by |

