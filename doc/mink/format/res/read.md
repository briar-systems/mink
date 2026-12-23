[mink](../../README.md) / [format](../README.md) / [res](README.md) / **read**

# mink.format.res.read

the reader of a 32-bit resource file

the reader walks the resources from the start of the file, each header on a
four byte boundary after the data before it. it refuses a header whose two
sizes, or whose data, run past the end of the file, and a header too small
to hold its two sizes, as they stop it from bounding the file. it holds raw
a header whose fields after its two sizes do not parse within the size it
states, or do not fill it exactly. the file may end right after the last
resource's data, before the padding to the next boundary (Win32
RESOURCEHEADER).

Source: [`src/format/res/read.mach`](../../../../src/format/res/read.mach)

| Functions | |
| :--- | :--- |
| [`read`](#read) | read `in` as a resource file |

---

## Functions

### read

```mach
pub fun read(a: *std.allocator.Allocator, in: *Input) res[Res, Fail]
```

read `in` as a resource file. the model borrows the bytes of `in` and its
table lives in `a`, so give it back with model.dnit

| Parameter | |
| :--- | :--- |
| `a` | the allocator of the model's table |
| `in` | the input, which the model borrows |
| **returns** | the model, or the refusal placed in the file |

