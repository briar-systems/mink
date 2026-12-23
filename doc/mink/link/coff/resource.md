[mink](../../README.md) / [link](../README.md) / [coff](README.md) / **resource**

# mink.link.coff.resource

the resource tree of a PE image

an image holds one resource directory tree in .rsrc, built from every
resource the link's object inputs carry: the resource records of the
neutral objects, as a resource file states them, and the trees of the COFF
resource sections, as .rsrc$01 and .rsrc$02 hold them. a resource is its
type, its name and its language, and two of one type, name and language are
refused naming the inputs of both.

an input's tree starts its resource section of the first name in group
order, .rsrc$01 before .rsrc$02, its tables, strings and data entries in
that section by their offsets from its start, and each data entry's data
address is the target of the image-relative relocation of that field, a
place in one of the input's resource sections. a tree's types and names
lead to directories and its languages, numbers each, to data entries, whose
reserved field is zero (PE Format, The .rsrc Section).

the image's tree is laid out as the specification orders it: the directory
tables, each followed by its entries, breadth first from the type table,
then the directory strings, then the data entries, then the data. at each
level the entries named by a string come first, ascending by their code
units, then those named by a number, ascending. a table states no time and
no version, which nothing that states a resource gives, its
characteristics are zero as the specification reserves them, a data entry
of a resource that states no code page states zero, and each resource's
data starts on an eight byte boundary.

the image reserves .rsrc at the end of its read-only data, measured from the
tree, and the resource directory names it.

Source: [`src/link/coff/resource.mach`](../../../../src/link/coff/resource.mach)

Uses types from [`mink.link.reserve`](../reserve.md).

| Type | | |
| :--- | :--- | :--- |
| [`Key`](#key) | `tag` | a resource's type or name in the tree |
| [`Leaf`](#leaf) | `rec` | one resource of the image's tree |
| [`Tree`](#tree) | `rec` | the image's tree: its leaves in tree order, and where its parts lie |

| Functions | |
| :--- | :--- |
| [`holds`](#holds) | whether an object input of the link carries a resource, as a record or in a resource section |
| [`build`](#build) | the tree of every resource the object inputs carry, released with `dnit` |
| [`dnit`](#dnit) | give back the leaves and the plan of `t` |
| [`size`](#size) | the bytes the tree takes |
| [`write`](#write) | the bytes of the tree `t` laid at the image offset `rva`, into `out` |
| [`declare_resources`](#declare_resources) | reserve .rsrc, the resource tree, at the end of the read-only data of an image whose inputs carry resources |
| [`resource_tree`](#resource_tree) | the bytes the resource tree of the image `img` takes |
| [`resources_out`](#resources_out) | the resource tree the image reserved, as a piece of .rsrc, and the resource directory naming it, nothing for an image that reserved none |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `DATA_ALIGN` | `u64` | `8` | the alignment of each resource's data, which the tree's section takes too |
| `RESOURCES` | `mink.link.reserve.Measure` | `reserve.Measure{...}` | the resource tree of an image whose inputs carry resources, measured from them |

## Types

### Key

```mach
pub tag Key: u8 {
    number: u32;
    text:   Bytes;
}
```

a resource's type or name in the tree

| Case | Payload | |
| :--- | :--- | :--- |
| `number` | `u32` | an integer ID |
| `text` | `Bytes` | the code units of a directory string, little endian |

### Leaf

```mach
pub rec Leaf {
    type:      Key;
    name:      Key;
    language:  u32;
    data:      Bytes;
    code_page: u32;
    input:     Id[Input];
}
```

one resource of the image's tree

| Field | Type | |
| :--- | :--- | :--- |
| `type` | `Key` | its type |
| `name` | `Key` | its name |
| `language` | `u32` | its language |
| `data` | `Bytes` | its data, borrowed from the input |
| `code_page` | `u32` | the code page its data entry states |
| `input` | `Id[Input]` | the input that carries it |

### Tree

```mach
pub rec Tree {
    leaves: Vector[Leaf];
    plan:   Plan;
}
```

the image's tree: its leaves in tree order, and where its parts lie

| Field | Type | |
| :--- | :--- | :--- |
| `leaves` | `Vector[Leaf]` | the resources, in tree order |
| `plan` | `Plan` | where the parts of the tree lie |

## Functions

### holds

```mach
pub fun holds(inputs: *Inputs, resolved: *Resolved) bool
```

whether an object input of the link carries a resource, as a record or in
a resource section

| Parameter | |
| :--- | :--- |
| `inputs` | the inputs |
| `resolved` | what their names bind to |
| **returns** | whether any does |

### build

```mach
pub fun build(a: *std.allocator.Allocator, inputs: *Inputs, resolved: *Resolved) res[Tree, Fail]
```

the tree of every resource the object inputs carry, released with `dnit`

| Parameter | |
| :--- | :--- |
| `a` | the allocator of the tree, borrowed |
| `inputs` | the inputs |
| `resolved` | what their names bind to |
| **returns** | the tree, which `dnit` releases, or why the inputs were refused |

### dnit

```mach
pub fun dnit(t: *Tree) err[Fail]
```

give back the leaves and the plan of `t`

| Parameter | |
| :--- | :--- |
| `t` | the tree to release |
| **returns** | the first failure releasing any of its vectors |

### size

```mach
pub fun size(t: *Tree) u64
```

the bytes the tree takes

| Parameter | |
| :--- | :--- |
| `t` | the tree |
| **returns** | the bytes it takes |

### write

```mach
pub fun write(t: *Tree, rva: u64, out: *Sink) err[Fail]
```

the bytes of the tree `t` laid at the image offset `rva`, into `out`

| Parameter | |
| :--- | :--- |
| `t` | the tree |
| `rva` | the offset from the image base where it lies |
| `out` | the bytes, added to |
| **returns** | nothing, or why it was not written |

### declare_resources

```mach
pub fun declare_resources(in: *mink.link.reserve.In, out: *Reserved) err[Fail]
```

reserve .rsrc, the resource tree, at the end of the read-only data of an
image whose inputs carry resources

| Parameter | |
| :--- | :--- |
| `in` | what a declarer reads of the link |
| `out` | the reservations to add to |
| **returns** | nothing, or why the reservation was refused |

### resource_tree

```mach
pub fun resource_tree(img: *Image) res[u64, Fail]
```

the bytes the resource tree of the image `img` takes

| Parameter | |
| :--- | :--- |
| `img` | the laid out image |
| **returns** | the bytes its resource tree take, or why the image was refused |

### resources_out

```mach
pub fun resources_out(b: *Build) err[Fail]
```

the resource tree the image reserved, as a piece of .rsrc, and the
resource directory naming it, nothing for an image that reserved none

| Parameter | |
| :--- | :--- |
| `b` | the image being built |
| **returns** | nothing, or why the image was refused |

