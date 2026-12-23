[mink](../../README.md) / [link](../README.md) / [coff](README.md) / **imports**

# mink.link.coff.imports

the import tables of a PE image

an image that imports holds, per DLL by rank, one import descriptor, its run
of the import lookup table and of the import address table, each closed by an
empty slot, a hint/name entry per import by name and the DLL's name. the
import address table is the slot table the link reserves, and the
descriptors, the lookup table, the hint/name table and the DLL names are a
table the image reserves behind it, measured from the imports. both lie in
.rdata. the .idata$ sections a long import library's members hold lie there
too: their descriptors are copied into the image's own table, ahead of its
terminator, and their address slots, .idata$5, lie right ahead of the image's
import address table, so the one directory names every slot the loader fills.
a slot of either table holds the address of its import's hint/name entry, or
the ordinal flag and the ordinal for an import by ordinal, as its short
import object's name type says. an import whose input states no hint takes
hint zero, which the loader reads as none. the import and import address
table directories name the descriptors and the address table. a call to an
import goes through the import's thunk, which the link writes from its role's
template.

Source: [`src/link/coff/imports.mach`](../../../../src/link/coff/imports.mach)

Uses types from [`mink.catalog.slot`](../../catalog/slot.md), [`mink.link.dynamic`](../dynamic.md), [`mink.link.reserve`](../reserve.md).

| Type | | |
| :--- | :--- | :--- |
| [`Lookup`](#lookup) | `tag` | how the loader finds the import of one address slot |
| [`Run`](#run) | `rec` | the run of one DLL in the import address table |
| [`ImportKind`](#importkind) | `rec` | the tables of one kind of import: the imports a DLL's loading binds at start, or those of a delayed DLL, bound on their first call |
| [`Imports`](#imports) | `rec` | where each import table of one kind lies in the table the image reserves for them and what each address slot holds, one reading for the measure and the writer |

| Functions | |
| :--- | :--- |
| [`imports_dnit`](#imports_dnit) | give back what `im` holds |
| [`imports_of`](#imports_of) | the import tables of the kind `k` of the image `img`, laid out or not, whose address slots take `width` bytes |
| [`runs_of`](#runs_of) | a run per library a reference binds to into `runs`, of those the image delays loading where `delayed` and of the others otherwise, by rank, none started |
| [`import_tables`](#import_tables) | the bytes the import tables of the laid out image `img` take |
| [`tables_size`](#tables_size) | the bytes the import tables of the kind `k` of the laid out image `img` take |
| [`imports_out`](#imports_out) | the import tables and the import address table as pieces of the sections they lie in, and the directories naming them, nothing for an image that imports nothing |
| [`run_index`](#run_index) | where the run of the library `lib` lies among the runs of `im` |
| [`slot_values`](#slot_values) | what each import address slot holds before the loader binds it into `out`, which the import lookup table holds too: the image offset of its hint/name entry, or the ordinal flag and its ordinal, every slot that closes a run zero |
| [`names_tile`](#names_tile) | the hint/name entry of each import by name, each a hint, the name and a NUL, padded to an even length |
| [`dlls_tile`](#dlls_tile) | the name of each DLL by rank, each with its NUL |
| [`declare_imports`](#declare_imports) | reserve the import tables of an image that imports, in .rdata behind the import address table |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `IMPORT_TABLES` | `mink.link.reserve.Measure` | `reserve.Measure{...}` | the import tables an image lays in its read-only data beside its import address table: the descriptors, the import lookup table, the hint/name table and the DLL names, measured from the imports |

## Types

### Lookup

```mach
pub tag Lookup: u8 {
    named:   Hinted;
    ordinal: u16;
}
```

how the loader finds the import of one address slot

| Case | Payload | |
| :--- | :--- | :--- |
| `named` | `Hinted` | by the name of its hint/name entry |
| `ordinal` | `u16` | by this ordinal |

### Run

```mach
pub rec Run {
    library: Id[mink.link.dynamic.Library];
    first:   u64;
    name:    u64;
}
```

the run of one DLL in the import address table

| Field | Type | |
| :--- | :--- | :--- |
| `library` | `Id[mink.link.dynamic.Library]` | the DLL |
| `first` | `u64` | where its run starts in the table |
| `name` | `u64` | where its name lies among the DLL names |

### ImportKind

```mach
pub rec ImportKind {
    role:       *mink.catalog.slot.SlotRole;
    descriptor: u64;
    delayed:    bool;
    record:     str;
}
```

the tables of one kind of import: the imports a DLL's loading binds at
start, or those of a delayed DLL, bound on their first call

| Field | Type | |
| :--- | :--- | :--- |
| `role` | `*mink.catalog.slot.SlotRole` | the role of their address slots |
| `descriptor` | `u64` | the bytes a descriptor of one DLL takes |
| `delayed` | `bool` | they are the imports of delayed DLLs |
| `record` | `str` | the tables' name in a failure |

### Imports

```mach
pub rec Imports {
    kind:      *ImportKind;
    width:     u64;
    iat:       Id[Reservation];
    addressed: bool;
    slots:     u64;
    longs:     Vector[Ref];
    held:      u64;
    runs:      Vector[Run];
    lookups:   Vector[Lookup];
    lookup:    u64;
    names:     u64;
    dlls:      u64;
    size:      u64;
}
```

where each import table of one kind lies in the table the image reserves
for them and what each address slot holds, one reading for the measure and
the writer

| Field | Type | |
| :--- | :--- | :--- |
| `kind` | `*ImportKind` | which imports they are |
| `width` | `u64` | the bytes of an address slot |
| `iat` | `Id[Reservation]` | the address table, where `addressed` |
| `addressed` | `bool` | the image reserved an address table, which it does for every kind but imports only a GNU import library's members describe |
| `slots` | `u64` | the bytes it takes |
| `longs` | `Vector[Ref]` | the input sections holding import descriptors of their own, as a GNU import library's head member does, whose descriptors join the image's ahead of its terminator, none but for IMPORTED |
| `held` | `u64` | how many descriptors they hold |
| `runs` | `Vector[Run]` | the run of each DLL of the kind the image imports from, by rank |
| `lookups` | `Vector[Lookup]` | how the loader finds the import of each slot, by target |
| `lookup` | `u64` | where the lookup table starts, laid as the address table is |
| `names` | `u64` | where the hint/name table starts |
| `dlls` | `u64` | where the DLL names start |
| `size` | `u64` | the bytes the tables take |

## Functions

### imports_dnit

```mach
pub fun imports_dnit(im: *Imports) err[Fail]
```

give back what `im` holds

| Parameter | |
| :--- | :--- |
| `im` | the tables |
| **returns** | nothing, or the first failure releasing them |

### imports_of

```mach
pub fun imports_of(img: *Image, k: *ImportKind, width: u64) res[Imports, Fail]
```

the import tables of the kind `k` of the image `img`, laid out or not,
whose address slots take `width` bytes

| Parameter | |
| :--- | :--- |
| `img` | the image |
| `k` | which imports |
| `width` | the bytes of an address slot |
| **returns** | the tables, which `imports_dnit` releases, or why the image was refused |

### runs_of

```mach
pub fun runs_of(d: *Dynamic, delayed: bool, runs: *Vector[Run]) err[Fail]
```

a run per library a reference binds to into `runs`, of those the image
delays loading where `delayed` and of the others otherwise, by rank, none
started

| Parameter | |
| :--- | :--- |
| `d` | the image's dynamic record |
| `delayed` | whether to take the delayed libraries |
| `runs` | the runs, added to |
| **returns** | nothing, or why they were not added |

### import_tables

```mach
pub fun import_tables(img: *Image) res[u64, Fail]
```

the bytes the import tables of the laid out image `img` take

| Parameter | |
| :--- | :--- |
| `img` | the laid out image |
| **returns** | the bytes its import tables take, or why the image was refused |

### tables_size

```mach
pub fun tables_size(img: *Image, k: *ImportKind) res[u64, Fail]
```

the bytes the import tables of the kind `k` of the laid out image `img` take

| Parameter | |
| :--- | :--- |
| `img` | the laid out image |
| `k` | which imports |
| **returns** | the bytes their tables take, or why the image was refused |

### imports_out

```mach
pub fun imports_out(b: *Build) err[Fail]
```

the import tables and the import address table as pieces of the sections
they lie in, and the directories naming them, nothing for an image that
imports nothing

| Parameter | |
| :--- | :--- |
| `b` | the image being built |
| **returns** | nothing, or why the image was refused |

### run_index

```mach
pub fun run_index(im: *Imports, lib: Id[mink.link.dynamic.Library]) res[usize, Fail]
```

where the run of the library `lib` lies among the runs of `im`

| Parameter | |
| :--- | :--- |
| `im` | the tables |
| `lib` | the library |
| **returns** | its index, or an internal failure where it has no run |

### slot_values

```mach
pub fun slot_values(b: *Build, im: *Imports, base: u64, out: *Vector[u64]) err[Fail]
```

what each import address slot holds before the loader binds it into
`out`, which the import lookup table holds too: the image offset of its
hint/name entry, or the ordinal flag and its ordinal, every slot that
closes a run zero

| Parameter | |
| :--- | :--- |
| `b` | the image being built |
| `im` | the tables |
| `base` | the offset from the image base where they start |
| `out` | the value of each slot, filled |
| **returns** | nothing, or why the image was refused |

### names_tile

```mach
pub fun names_tile(b: *Build, im: *Imports, at: Placed) err[Fail]
```

the hint/name entry of each import by name, each a hint, the name and a
NUL, padded to an even length

| Parameter | |
| :--- | :--- |
| `b` | the image being built |
| `im` | the tables |
| `at` | where they lie |
| **returns** | nothing, or why the image was refused |

### dlls_tile

```mach
pub fun dlls_tile(b: *Build, im: *Imports, at: Placed) err[Fail]
```

the name of each DLL by rank, each with its NUL

| Parameter | |
| :--- | :--- |
| `b` | the image being built |
| `im` | the tables |
| `at` | where they lie |
| **returns** | nothing, or why the image was refused |

### declare_imports

```mach
pub fun declare_imports(in: *mink.link.reserve.In, out: *Reserved) err[Fail]
```

reserve the import tables of an image that imports, in .rdata behind the
import address table

| Parameter | |
| :--- | :--- |
| `in` | what a declarer reads of the link |
| `out` | the reservations to add to |
| **returns** | nothing, or why the reservation was refused |

