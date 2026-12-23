[mink](../../README.md) / [link](../README.md) / [coff](README.md) / **export**

# mink.link.coff.export

the exports of a PE image, a DLL or an executable, and the layout of its
export table

an image exports what its object inputs' export directives state: the name
the image exports it by, the definition it names or the export of another
DLL it forwards to, its ordinal, whether it is found by ordinal alone and
whether an import library leaves it out. it is data where the definition's
kind names data, or for a forwarder where its directive states data. one export stated twice alike is
one, and two exports of one name that differ, or two of one ordinal, are
refused. an export that states no ordinal takes the lowest one no other
export takes, in name order. a machine whose C symbols carry a prefix
spells export names otherwise, which the link does not hold yet, so its
exports are refused.

the export table (PE Format, The .edata Section) is the export directory,
the export address table from the lowest ordinal to the highest, a slot per
ordinal and zero where none is taken, the name pointer table and the
ordinal table over the exports found by name, sorted by name as the
loader's binary search needs, then each such export's name, the DLL's name
and each forwarder's text, each with its NUL.

the image reserves the table as .edata at the end of the read-only data, the
export directory names it, and the import library a later link binds against
the DLL through is its interface file, a short import object per export no
PRIVATE leaves out.

Source: [`src/link/coff/export.mach`](../../../../src/link/coff/export.mach)

Uses types from [`mink.link.reserve`](../reserve.md).

| Type | | |
| :--- | :--- | :--- |
| [`Target`](#target) | `tag` | what an export exports |
| [`Export`](#export) | `rec` | one export of the DLL |
| [`Exports`](#exports) | `rec` | the exports of a DLL and where each part of its export table lies, each from the table's start |

| Functions | |
| :--- | :--- |
| [`dnit`](#dnit) | give back the export list of `e` |
| [`declared`](#declared) | whether an object input of `inputs` states an export directive |
| [`of`](#of) | the exports of the DLL `dll` the object inputs of `inputs` state, on a machine whose C symbols carry `prefix` |
| [`declare_exports`](#declare_exports) | reserve .edata, the export table, at the end of the read-only data of an image that exports and whose inputs state exports |
| [`export_table`](#export_table) | the bytes the export table of the image `img` takes |
| [`exports_out`](#exports_out) | the export table the image reserved, as pieces of .edata, and the export directory naming it, nothing for an image that reserved none |
| [`import_library`](#import_library) | the import library of the image `img`, none for an executable whose inputs state no export, as a later link has nothing in it to bind against |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `EXPORT_TABLE` | `mink.link.reserve.Measure` | `reserve.Measure{...}` | the export table of a DLL whose inputs state exports, measured from them |

## Types

### Target

```mach
pub tag Target: u8 {
    bound:   Id[Binding];
    forward: View;
}
```

what an export exports

| Case | Payload | |
| :--- | :--- | :--- |
| `bound` | `Id[Binding]` | a definition of the image |
| `forward` | `View` | the export of another DLL, `dll.name` or `dll.#ordinal` |

### Export

```mach
pub rec Export {
    name:       View;
    target:     Target;
    stated:     opt[u16];
    ordinal:    u16;
    noname:     bool;
    data:       bool;
    private:    bool;
    hint:       u16;
    name_at:    u64;
    forward_at: u64;
}
```

one export of the DLL

| Field | Type | |
| :--- | :--- | :--- |
| `name` | `View` | the name the DLL exports it by |
| `target` | `Target` | what it exports |
| `stated` | `opt[u16]` | the ordinal its spec states, none where it states none |
| `ordinal` | `u16` | its ordinal |
| `noname` | `bool` | it is found by its ordinal alone |
| `data` | `bool` | it is data |
| `private` | `bool` | an import library leaves it out |
| `hint` | `u16` | its index in the name pointer table, for one found by name |
| `name_at` | `u64` | where its name lies in the table, for one found by name |
| `forward_at` | `u64` | where its forwarder's text lies in the table, for a forwarder |

### Exports

```mach
pub rec Exports {
    list:      Vector[Export];
    dll:       View;
    base:      u16;
    slots:     u32;
    named:     u32;
    addresses: u64;
    pointers:  u64;
    ordinals:  u64;
    names:     u64;
    dll_at:    u64;
    size:      u64;
}
```

the exports of a DLL and where each part of its export table lies, each
from the table's start

| Field | Type | |
| :--- | :--- | :--- |
| `list` | `Vector[Export]` | the exports, by name |
| `dll` | `View` | the DLL's name |
| `base` | `u16` | the lowest ordinal |
| `slots` | `u32` | the export address table's slots, from the lowest ordinal to the highest |
| `named` | `u32` | the exports found by name |
| `addresses` | `u64` | where the export address table lies |
| `pointers` | `u64` | where the name pointer table lies |
| `ordinals` | `u64` | where the ordinal table lies |
| `names` | `u64` | where the names start |
| `dll_at` | `u64` | where the DLL's name lies |
| `size` | `u64` | the bytes the table takes |

## Functions

### dnit

```mach
pub fun dnit(e: *Exports) err[Fail]
```

give back the export list of `e`

| Parameter | |
| :--- | :--- |
| `e` | the exports to release |
| **returns** | the failure releasing the list, if any |

### declared

```mach
pub fun declared(inputs: *Inputs, resolved: *Resolved) bool
```

whether an object input of `inputs` states an export directive

| Parameter | |
| :--- | :--- |
| `inputs` | the inputs |
| `resolved` | what their names bind to |
| **returns** | whether any does |

### of

```mach
pub fun of(a: *std.allocator.Allocator, inputs: *Inputs, names: *Interner, resolved: *Resolved, prefix: str, dll: View) res[Exports, Fail]
```

the exports of the DLL `dll` the object inputs of `inputs` state, on a
machine whose C symbols carry `prefix`

| Parameter | |
| :--- | :--- |
| `a` | the allocator of the exports, borrowed |
| `inputs` | the inputs |
| `names` | the link's names |
| `resolved` | what they bind to |
| `prefix` | the machine's C symbol prefix |
| `dll` | the DLL's name |
| **returns** | the exports, which `dnit` releases, or why the image was refused |

### declare_exports

```mach
pub fun declare_exports(in: *mink.link.reserve.In, out: *Reserved) err[Fail]
```

reserve .edata, the export table, at the end of the read-only data of an
image that exports and whose inputs state exports

| Parameter | |
| :--- | :--- |
| `in` | what a declarer reads of the link |
| `out` | the reservations to add to |
| **returns** | nothing, or why the reservation was refused |

### export_table

```mach
pub fun export_table(img: *Image) res[u64, Fail]
```

the bytes the export table of the image `img` takes

| Parameter | |
| :--- | :--- |
| `img` | the laid out image |
| **returns** | the bytes its export table take, or why the image was refused |

### exports_out

```mach
pub fun exports_out(b: *Build) err[Fail]
```

the export table the image reserved, as pieces of .edata, and the export
directory naming it, nothing for an image that reserved none

| Parameter | |
| :--- | :--- |
| `b` | the image being built |
| **returns** | nothing, or why the image was refused |

### import_library

```mach
pub fun import_library(a: *std.allocator.Allocator, img: *Image) res[opt[Sink], Fail]
```

the import library of the image `img`, none for an executable whose inputs
state no export, as a later link has nothing in it to bind against. a DLL
has one even with no export, as a later link names the DLL through it

| Parameter | |
| :--- | :--- |
| `a` | the allocator of the library, borrowed |
| `img` | the laid out image |
| **returns** | the library, which the caller releases, none where there is nothing to bind against, or why it was not written |

