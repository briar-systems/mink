[mink](../../README.md) / [format](../README.md) / [ar](README.md) / **read**

# mink.format.ar.read

the archive reader

members are scanned first, each header checked and each body bounded by its
declared size, then names are resolved against the long name table, roles
are told by name and position, and symbol tables are decoded. every number
the input declares is bounded before it is used. a name that cannot be
resolved stays as its header field holds it, a symbol table out of place is
an ordinary member, and a symbol table that does not decode keeps its bytes
as the member body and has no entries.

Source: [`src/format/ar/read.mach`](../../../../src/format/ar/read.mach)

| Functions | |
| :--- | :--- |
| [`read`](#read) | the archive `in` holds |

---

## Functions

### read

```mach
pub fun read(a: *std.allocator.Allocator, in: *Input) res[*Archive, Fail]
```

the archive `in` holds. the model borrows its bodies and names from `in`

