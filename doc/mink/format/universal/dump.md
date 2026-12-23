[mink](../../README.md) / [format](../README.md) / [universal](README.md) / **dump**

# mink.format.universal.dump

the text form of a universal file

the header and architecture table, then each slice as what it holds: a thin
Mach-O file, or an archive of them, as a universal static library has. a
slice is told apart by its magic, and each prints through its own format's
dump under its own field names.

Source: [`src/format/universal/dump.mach`](../../../../src/format/universal/dump.mach)

Uses types from [`mink.reloc.row`](../../reloc/row.md).

| Functions | |
| :--- | :--- |
| [`describe`](#describe) | the header and architecture table of `f`, then every slice in table order |

---

## Functions

### describe

```mach
pub fun describe(a: *std.allocator.Allocator, f: *Fat, file: str, rows: *mink.reloc.row.Registry, d: *Dumper)
```

the header and architecture table of `f`, then every slice in table order

| Parameter | |
| :--- | :--- |
| `a` | the allocator the slices are read into, released after each |
| `f` | the fat model to print |
| `file` | the name of the file, for every failure |
| `rows` | the relocation rows a slice's dump names its relocations through |
| `d` | the dumper that prints it |

