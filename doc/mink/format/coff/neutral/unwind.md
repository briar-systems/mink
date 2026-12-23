[mink](../../../README.md) / [format](../../README.md) / [coff](../README.md) / [neutral](README.md) / **unwind**

# mink.format.coff.neutral.unwind

a COFF object's frames as its .pdata function table and .xdata unwind data

each frame is written in the form its machine's function table row names,
its unwind data to .xdata and an entry per region of its function to .pdata,
as the row's entry layout has it, every address in them image relative, one
in a function's code named as the row's anchor names it and one in .xdata by
.xdata's section symbol. the frames of the functions of each section get a
.pdata and an .xdata of their own, associative to that section, as clang and
MSVC write them, so a link keeps a function's table entries exactly while it
keeps the function.

Source: [`src/format/coff/neutral/unwind.mach`](../../../../../src/format/coff/neutral/unwind.mach)

| Functions | |
| :--- | :--- |
| [`lower`](#lower) | add to `low` the .pdata and .xdata of the frames of `o`, for the machine whose function table row is `t` and whose relocations `set` writes |

---

## Functions

### lower

```mach
pub fun lower(o: *Object, t: *FunctionTable, set: *Lookup, low: *Lowered) err[Fail]
```

add to `low` the .pdata and .xdata of the frames of `o`, for the machine
whose function table row is `t` and whose relocations `set` writes. an
object with no frames adds nothing. a refusal leaves `low` as it was, and
is unsupported for a machine whose form is not built and for a target with
no image relative relocation

