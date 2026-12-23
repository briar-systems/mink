[mink](../../README.md) / [link](../README.md) / [coff](README.md) / **delay**

# mink.link.coff.delay

the delay import tables of a PE image

an image that delay loads a DLL holds the delay import descriptors, the
name tables, the hint/name entries and the DLL names in its read-only data,
the delay import address table and a module handle cell per DLL in .data,
each address slot holding its delay load thunk's address, a base
relocation site, until the binder writes over it, and the thunks and a
tail merge per DLL at the end of the code, which the delay import
directory names. each tail merge ends the function table with an entry of
its own, so an exception the binder raises unwinds through it: on x64 the
entries share one unwind record in the read-only data, and on ARM64 each
holds a packed unwind word. the binder is the definition an object input
holds, and an import of data, which no call binds, is refused.

Source: [`src/link/coff/delay.mach`](../../../../src/link/coff/delay.mach)

Uses types from [`mink.link.reserve`](../reserve.md), [`mink.link.template`](../template.md).

| Type | | |
| :--- | :--- | :--- |
| [`Tails`](#tails) | `rec` | the tail merge template of the image `img` and the bytes one takes in the table of them |

| Functions | |
| :--- | :--- |
| [`delay_tables`](#delay_tables) | the bytes the delay import tables of the laid out image `img` take |
| [`declare_delays`](#declare_delays) | reserve the delay import tables of an image that delays loading a DLL: the descriptors and the tables they name in read-only data, a module handle cell per DLL in written data and a tail merge per DLL in the code |
| [`delayed_count`](#delayed_count) | how many delayed DLLs the image `img` imports from |
| [`delay_handles`](#delay_handles) | the bytes the module handle cells of the laid out image `img` take, a cell as wide as an address per delayed DLL |
| [`tails_of`](#tails_of) | the tail merge template the image `img` takes, and its stride in their table |
| [`delay_tails`](#delay_tails) | the bytes the tail merges of the laid out image `img` take |
| [`delay_functions`](#delay_functions) | the bytes the function table entries of the tail merges of the laid out image `img` take, one per delayed DLL |
| [`delay_unwind`](#delay_unwind) | the bytes the unwind information of the tail merges of the laid out image `img` takes, none where there is no tail merge or its entries are packed |
| [`delay_sites`](#delay_sites) | the address of each delay import address slot of `img` into `out`, each holding the address of its delay load thunk, which moves with the image |
| [`delays_needed`](#delays_needed) | refuse delay loading the image `img` cannot do: an import of data, which is read through its address slot and never called, so no first call binds it, and delayed imports where no object input defines the binder |
| [`delays_out`](#delays_out) | the delay import tables, the delay import address table, the module handle cells, the delay load thunks and the tail merges as pieces of the sections they lie in, and the directory naming the descriptors, nothing for an image that delays loading no DLL |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `DELAY_TABLES` | `mink.link.reserve.Measure` | `reserve.Measure{...}` | the delay import tables an image lays in its read-only data: the delay import descriptors, the name table, the hint/name table and the DLL names, measured from the imports of its delayed DLLs |
| `DELAY_HANDLES` | `mink.link.reserve.Measure` | `reserve.Measure{...}` | the module handle cell of each delayed DLL, where the binder keeps the handle of the DLL once it loads it, in written data |
| `DELAY_TAILS` | `mink.link.reserve.Measure` | `reserve.Measure{...}` | the tail merge of each delayed DLL, at the end of the code |
| `DELAY_FUNCTIONS` | `mink.link.reserve.Measure` | `reserve.Measure{...}` | the function table entry of each tail merge, at the end of the function table, so an exception the binder raises unwinds through it |
| `DELAY_UNWIND` | `mink.link.reserve.Measure` | `reserve.Measure{...}` | the unwind information the tail merges' function table entries name, in read-only data, none where the entries hold packed unwind words |

## Types

### Tails

```mach
pub rec Tails {
    template: *mink.link.template.Template;
    stride:   u64;
}
```

the tail merge template of the image `img` and the bytes one takes in the
table of them

| Field | Type | |
| :--- | :--- | :--- |
| `template` | `*mink.link.template.Template` | the template |
| `stride` | `u64` | the bytes from one tail merge to the next |

## Functions

### delay_tables

```mach
pub fun delay_tables(img: *Image) res[u64, Fail]
```

the bytes the delay import tables of the laid out image `img` take

| Parameter | |
| :--- | :--- |
| `img` | the laid out image |
| **returns** | the bytes its delay import tables take, or why the image was refused |

### declare_delays

```mach
pub fun declare_delays(in: *mink.link.reserve.In, out: *Reserved) err[Fail]
```

reserve the delay import tables of an image that delays loading a DLL: the
descriptors and the tables they name in read-only data, a module handle
cell per DLL in written data and a tail merge per DLL in the code

| Parameter | |
| :--- | :--- |
| `in` | what a declarer reads of the link |
| `out` | the reservations to add to |
| **returns** | nothing, or why the reservation was refused |

### delayed_count

```mach
pub fun delayed_count(img: *Image) res[usize, Fail]
```

how many delayed DLLs the image `img` imports from

| Parameter | |
| :--- | :--- |
| `img` | the image |
| **returns** | the count, or why it was not taken |

### delay_handles

```mach
pub fun delay_handles(img: *Image) res[u64, Fail]
```

the bytes the module handle cells of the laid out image `img` take, a cell
as wide as an address per delayed DLL

| Parameter | |
| :--- | :--- |
| `img` | the laid out image |
| **returns** | the bytes its module handle cells take, or why the image was refused |

### tails_of

```mach
pub fun tails_of(img: *Image) res[Tails, Fail]
```

the tail merge template the image `img` takes, and its stride in their table

| Parameter | |
| :--- | :--- |
| `img` | the image |
| **returns** | the template and stride, or why the image was refused |

### delay_tails

```mach
pub fun delay_tails(img: *Image) res[u64, Fail]
```

the bytes the tail merges of the laid out image `img` take

| Parameter | |
| :--- | :--- |
| `img` | the laid out image |
| **returns** | the bytes its tail merges take, or why the image was refused |

### delay_functions

```mach
pub fun delay_functions(img: *Image) res[u64, Fail]
```

the bytes the function table entries of the tail merges of the laid out
image `img` take, one per delayed DLL

| Parameter | |
| :--- | :--- |
| `img` | the laid out image |
| **returns** | the bytes its tail merges' function table entries take, or why the image was refused |

### delay_unwind

```mach
pub fun delay_unwind(img: *Image) res[u64, Fail]
```

the bytes the unwind information of the tail merges of the laid out image
`img` takes, none where there is no tail merge or its entries are packed

| Parameter | |
| :--- | :--- |
| `img` | the laid out image |
| **returns** | the bytes its tail merges' unwind information take, or why the image was refused |

### delay_sites

```mach
pub fun delay_sites(img: *Image, out: *Vector[u64]) err[Fail]
```

the address of each delay import address slot of `img` into `out`, each
holding the address of its delay load thunk, which moves with the image

| Parameter | |
| :--- | :--- |
| `img` | the laid out image |
| `out` | the addresses, added to |
| **returns** | nothing, or why they were not gathered |

### delays_needed

```mach
pub fun delays_needed(img: *Image) err[Fail]
```

refuse delay loading the image `img` cannot do: an import of data, which
is read through its address slot and never called, so no first call binds
it, and delayed imports where no object input defines the binder

| Parameter | |
| :--- | :--- |
| `img` | the image |
| **returns** | nothing, or the refusal |

### delays_out

```mach
pub fun delays_out(b: *Build) err[Fail]
```

the delay import tables, the delay import address table, the module handle
cells, the delay load thunks and the tail merges as pieces of the sections
they lie in, and the directory naming the descriptors, nothing for an
image that delays loading no DLL

| Parameter | |
| :--- | :--- |
| `b` | the image being built |
| **returns** | nothing, or why the image was refused |

