[mink](../../README.md) / [format](../README.md) / [universal](README.md) / **model**

# mink.format.universal.model

the fat Mach-O model, every byte of a universal file

a fat file is a container: a big-endian header, a table of architecture
entries and the thin files they point at, each a slice of the file. fat32
and fat64 differ only in the width of an entry's offset and size and in
fat64's reserved field. the extents tile the file from its first byte to
its last, so a writer gives back every input byte for byte. a slice is held
as its bytes, which are a thin Mach-O file of their own.

Source: [`src/format/universal/model.mach`](../../../../src/format/universal/model.mach)

| Type | | |
| :--- | :--- | :--- |
| [`HeaderShape`](#headershape) | `rec` | where the fields of the fat header lie |
| [`ArchShape`](#archshape) | `rec` | fat_arch and fat_arch_64 |
| [`Slice`](#slice) | `rec` | an architecture entry and the thin file it points at |
| [`Extent`](#extent) | `tag` | one extent of the file, in file order |
| [`Fat`](#fat) | `rec` | a whole fat file |

| Functions | |
| :--- | :--- |
| [`init`](#init) | an empty fat model whose tables live in `a`, given back with dnit |
| [`dnit`](#dnit) | give everything the model owns back, reporting the first refusal |
| [`bytes`](#bytes) | the bytes of `h` |
| [`slice_at`](#slice_at) | the slice `id` names |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `HEADER` | `HeaderShape` | `HeaderShape{...}` |  |
| `FAT32` | `ArchShape` | `ArchShape{...}` |  |
| `FAT64` | `ArchShape` | `ArchShape{...}` |  |

## Types

### HeaderShape

```mach
pub rec HeaderShape {
    size:      usize;
    magic:     Slot;
    nfat_arch: Slot;
}
```

where the fields of the fat header lie

| Field | Type | |
| :--- | :--- | :--- |
| `size` | `usize` | the header's size in bytes |
| `magic` | `Slot` | the slot of the magic, FAT_MAGIC or FAT_MAGIC_64 |
| `nfat_arch` | `Slot` | the slot of the entry count |

### ArchShape

```mach
pub rec ArchShape {
    size:       usize;
    cputype:    Slot;
    cpusubtype: Slot;
    offset:     Slot;
    length:     Slot;
    align:      Slot;
    reserved:   Slot;
}
```

fat_arch and fat_arch_64. a fat_arch has no reserved field

### Slice

```mach
pub rec Slice {
    cputype:    u32;
    cpusubtype: u32;
    offset:     u64;
    length:     u64;
    align:      u32;
    reserved:   u32;
    bytes:      Held;
    name:       [21]u8;
}
```

an architecture entry and the thin file it points at. `length` is size,
`align` a power of two and `name` the cputype and cpusubtype in hex, the
name the slice takes when the catalog has no row for them

### Extent

```mach
pub tag Extent: u8 {
    header;
    arches;
    slice: Id[Slice];
    raw:   Held;
}
```

one extent of the file, in file order

| Case | Payload | |
| :--- | :--- | :--- |
| `header` |  | the fat header |
| `arches` |  | the architecture table |
| `slice` | `Id[Slice]` | a slice's thin file |
| `raw` | `Held` | bytes no record covers, such as the padding before a slice |

### Fat

```mach
pub rec Fat {
    a:         *std.allocator.Allocator;
    arch:      *ArchShape;
    magic:     u32;
    nfat_arch: u32;
    slices:    Table[Slice];
    extents:   Vector[Extent];
    store:     Store;
}
```

a whole fat file

| Field | Type | |
| :--- | :--- | :--- |
| `a` | `*std.allocator.Allocator` | the allocator every table lives in |
| `arch` | `*ArchShape` | the shape of an entry, FAT32 or FAT64 by the magic |
| `magic` | `u32` | FAT_MAGIC or FAT_MAGIC_64 |
| `nfat_arch` | `u32` | the entry count as written |
| `slices` | `Table[Slice]` | the entries, in table order |
| `extents` | `Vector[Extent]` | the file, in file order |
| `store` | `Store` | the bytes the model owns |

## Functions

### init

```mach
pub fun init(a: *std.allocator.Allocator, arch: *ArchShape) Fat
```

an empty fat model whose tables live in `a`, given back with dnit

| Parameter | |
| :--- | :--- |
| `a` | the allocator every table lives in |
| `arch` | the shape of an entry, FAT32 or FAT64 |
| **returns** | the empty model, its magic and entry count zero |

### dnit

```mach
pub fun dnit(m: *Fat) err[Fail]
```

give everything the model owns back, reporting the first refusal

### bytes

```mach
pub fun bytes(m: *Fat, h: *Held) Bytes
```

the bytes of `h`

### slice_at

```mach
pub fun slice_at(m: *Fat, id: Id[Slice]) *Slice
```

the slice `id` names

| Parameter | |
| :--- | :--- |
| `m` | the model |
| `id` | a slice of the model |
| **returns** | the slice |

