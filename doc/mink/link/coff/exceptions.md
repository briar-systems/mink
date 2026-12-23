[mink](../../README.md) / [link](../README.md) / [coff](README.md) / **exceptions**

# mink.link.coff.exceptions

the function table of a PE image, .pdata

the inputs' function tables, .pdata, lie in one output section laid out and
relocated as any other, each entry living with the function it names. the
writer reads the relocated entries in the layout the machine's function
table row states, sorts them by the address their function starts at, as
the loader's binary search needs, and names them in the exception
directory. an ARM64 entry's unwind word is kept as written, packed or the
address of its .xdata. an image of two output sections of function tables,
or of a machine with no function table layout, is refused.

Source: [`src/link/coff/exceptions.mach`](../../../../src/link/coff/exceptions.mach)

| Functions | |
| :--- | :--- |
| [`exceptions_body`](#exceptions_body) | the function table of output section `m`, `id`, `raw` in the file, in the layout of `machine`: its relocated entries and the entries of the tail merges it ends with, sorted by where their functions start, then zeros |

---

## Functions

### exceptions_body

```mach
pub fun exceptions_body(b: *Build, id: Id[Merged], m: *Merged, raw: u64, machine: u16) res[Body, Fail]
```

the function table of output section `m`, `id`, `raw` in the file, in the
layout of `machine`: its relocated entries and the entries of the tail
merges it ends with, sorted by where their functions start, then zeros. an
ARM64EC image's native table is its x64 table's apart

| Parameter | |
| :--- | :--- |
| `b` | the image being built |
| `id` | the output section |
| `m` | its record |
| `raw` | the bytes it takes in the file |
| `machine` | the machine whose function table layout it has |
| **returns** | the section's body, or why the image was refused |

