[mink](../README.md) / [link](README.md) / **rows**

# mink.link.rows

the relocation rows a link reads each object's relocations through

an object's relocations are of its own architecture's pair, so an image
whose architecture joins another, as an ARM64EC image takes x64 objects,
reads the joined architecture's objects through that architecture's rows.
what the link makes itself, its tables and templates, is of the output
pair and reads the output pair's rows.

Source: [`src/link/rows.mach`](../../../src/link/rows.mach)

Uses types from [`mink.reloc.row`](../reloc/row.md).

| Type | | |
| :--- | :--- | :--- |
| [`Rows`](#rows) | `rec` | own:    the rows of the output pair, nil before of makes them joined: the rows of the output format for the architecture the link's own         joins, none for an architecture that joins none |

| Functions | |
| :--- | :--- |
| [`of`](#of) | the rows of the link of the format `f` for the architecture `a`, through the registry `g`, each indexed by kind on the heap of `alloc`, which dnit releases |
| [`dnit`](#dnit) | release the rows of made, nothing for rows never made |
| [`for_object`](#for_object) | the rows the relocations of `o` are read through, refused for an object of an architecture the link takes no objects of, which settle refuses first |
| [`for_arch`](#for_arch) | the rows the relocations of an object of the architecture `a` are read through, the output pair's or the joined architecture's |

---

## Types

### Rows

```mach
pub rec Rows {
    own:    *Lookup;
    joined: opt[*Lookup];
}
```

own:    the rows of the output pair, nil before of makes them
joined: the rows of the output format for the architecture the link's own
        joins, none for an architecture that joins none

## Functions

### of

```mach
pub fun of(alloc: *std.allocator.Allocator, g: *mink.reloc.row.Registry, f: *Format, a: *Arch) res[Rows, Fail]
```

the rows of the link of the format `f` for the architecture `a`, through
the registry `g`, each indexed by kind on the heap of `alloc`, which dnit
releases

| Parameter | |
| :--- | :--- |
| `alloc` | what the indexed lookups are made on |
| `g` | the registry |
| `f` | the output format |
| `a` | the link's architecture |
| **returns** | the rows, or why a pair has none or could not be indexed |

### dnit

```mach
pub fun dnit(alloc: *std.allocator.Allocator, r: *Rows) err[Fail]
```

release the rows of made, nothing for rows never made

| Parameter | |
| :--- | :--- |
| `alloc` | the allocator of took |
| `r` | the rows, left empty |
| **returns** | the first failure releasing them |

### for_object

```mach
pub fun for_object(r: *Rows, o: *Object) res[*Lookup, Fail]
```

the rows the relocations of `o` are read through, refused for an object of
an architecture the link takes no objects of, which settle refuses first

### for_arch

```mach
pub fun for_arch(r: *Rows, a: *Arch) res[*Lookup, Fail]
```

the rows the relocations of an object of the architecture `a` are read
through, the output pair's or the joined architecture's

| Parameter | |
| :--- | :--- |
| `r` | the link's rows |
| `a` | the architecture of the object |
| **returns** | the matching rows, or an internal failure for an architecture neither pair is of |

