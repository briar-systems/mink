[mink](../README.md) / [link](README.md) / **common**

# mink.link.common

common storage, the synthesizer that gives common symbols their bytes

resolution merges the commons of a name: the largest size and alignment any
of them asks for, a strong definition winning over them and a weak one not,
as the System V ABI states under symbol binding: "the link editor honors the
common definition and ignores the weak ones". the names still bound to a
common definition when resolution ends, those of archive members it pulled
in included, are read from its output, so no input is read again and no
format is known here. each gets one zero-fill section holding one symbol, as
large as the merged size and aligned to the merged alignment, at the stage
after resolve. the symbol is a strong definition whatever its commons were,
which is what makes it take the name over them when the input it joins is
resolved, so a name gets its storage exactly once.

Source: [`src/link/common.mach`](../../../src/link/common.mach)

| Functions | |
| :--- | :--- |
| [`make`](#make) | add to `out` one zero-fill section and one strong data symbol for each common the resolution left bound |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `ROW` | `Row` | `Row{...}` | the synthesizer that gives every common left bound its storage |

## Functions

### make

```mach
pub fun make(c: *Context, out: *Object) res[bool, Fail]
```

add to `out` one zero-fill section and one strong data symbol for each
common the resolution left bound

| Parameter | |
| :--- | :--- |
| `c` | the synthesizer context, whose resolution holds the commons and whose commons names the section the format lays them out in |
| `out` | the empty object the storage is added to |
| **returns** | true when any storage was made, false when there were no commons, or the failure of naming or adding a section or symbol, internal when the format names no section for common blocks |

