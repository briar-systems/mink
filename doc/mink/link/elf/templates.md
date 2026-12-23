[mink](../../README.md) / [link](../README.md) / [elf](README.md) / **templates**

# mink.link.elf.templates

the code templates an ELF link writes, per architecture

a PLT heads its entries with the code that pushes the image's state and
jumps to the loader's lazy binder through the GOT of the PLT, and each entry
jumps through its slot there, which first leads back to the entry's lazy
path on x86 and to the head elsewhere. the GOT of the PLT heads its slots
with the words the loader keeps its state in, the first holding the dynamic
section's address on x86. the rows are the lazy x86-64 PLT of the psABI, the
i386 PLT of its psABI in its absolute form for a fixed image and its
position-independent form, which reaches the GOT of the PLT through %ebx,
otherwise, the AArch64 PLT of aaelf64 with `bti c` leading each entry an
indirect branch reaches where every input marks BTI, and the RISC-V PLT of
its psABI. where every input marks IBT, the x86-64 psABI lays each entry's
jump through its slot in .plt.sec and its lazy path in .plt, each leading
with `endbr64`. a veneer takes
a branch past its reach on to its destination: adrp, add and br through x16
on AArch64, and the tail sequence through t1 on RISC-V. where every input
marks BTI, the AArch64 veneer's br lands on a `bti c` or `bti jc` at its
destination, which a guarded page asks of an indirect branch through x16,
as aaelf64 and the Arm architecture state, and a destination that starts
with neither is reached through a landing pad, `bti c` and a direct b to
it. each patch point is applied through the pair's relocation rows.

Source: [`src/link/elf/templates.mach`](../../../../src/link/elf/templates.mach)

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `NO_IBT` | `Condition` | `Condition{...}` | where not every input marks IBT, and where every input does |
| `IBT` | `Condition` | `Condition{...}` |  |
| `X86_64` | `Set` | `Set{...}` |  |
| `X86` | `Set` | `Set{...}` |  |
| `AARCH64` | `Set` | `Set{...}` |  |
| `RV64` | `Set` | `Set{...}` |  |
| `RV32` | `Set` | `Set{...}` |  |
| `SETS` | `Sets` | `Sets{...}` |  |

