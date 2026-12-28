[mink](../README.md) / [link](README.md) / **marks**

# mink.link.marks

the mapping symbols that mark the islands a link lays

a pair that marks code and data with mapping symbols reads the bytes from
one up to the next as what it marks, so an island the link lays among the
input sections is marked as code at its start, and the bytes after it are
marked again with the mapping in effect where the island now lies: the
last mapping symbol of the input sections laid before it in its output
section. a section that marks its own start needs no mark after an island
laid right before it, a code mapping in effect needs none either, and where
no mapping is in effect the bytes after an island stay as the island
leaves them.

Source: [`src/link/marks.mach`](../../../src/link/marks.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Mark`](#mark) | `rec` | a mapping symbol the link adds |

| Functions | |
| :--- | :--- |
| [`islands`](#islands) | the marks of every island `r` holds as `l` laid it out into `out`, in output order, the symbols of the object inputs of `inputs` that `resolved` does not take from a library naming the mapping in effect, none for a pair that expects no mapping symbols |

---

## Types

### Mark

```mach
pub rec Mark {
    merged:  Id[Merged];
    address: u64;
    name:    View;
}
```

a mapping symbol the link adds

| Field | Type | |
| :--- | :--- | :--- |
| `merged` | `Id[Merged]` | the output section it lies in |
| `address` | `u64` | where it lies |
| `name` | `View` | its name |

## Functions

### islands

```mach
pub fun islands(a: *std.allocator.Allocator, inputs: *Inputs, resolved: *Resolved, l: *Layout, r: *Reserved, mapping: opt[*Mapping], out: *Vector[Mark]) err[Fail]
```

the marks of every island `r` holds as `l` laid it out into `out`, in output
order, the symbols of the object inputs of `inputs` that `resolved` does not
take from a library naming the mapping in effect, none for a pair that
expects no mapping symbols

