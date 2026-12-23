[mink](../../../README.md) / [format](../../README.md) / [macho](../README.md) / [model](README.md) / **place**

# mink.format.macho.model.place

where each piece of a thin Mach-O file lies, and the record that holds a byte

the file is its header, its load commands and the extents after them, which
the reader emits in file order so that they tile the file. this module lays
those pieces out by their sizes, one after the other from the header, and
checks that each extent with a declared offset lies where the layout puts it.
a declared offset the layout does not reach names a defect in the reader, and
the index is refused rather than answered. the index is built for each lookup
and searched by binary search over the offsets it holds.

Source: [`src/format/macho/model/place.mach`](../../../../../src/format/macho/model/place.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Holder`](#holder) | `tag` | what a piece of the file is |
| [`Place`](#place) | `rec` | one piece of the file and where it lies |

| Functions | |
| :--- | :--- |
| [`index`](#index) | lay every piece of the file out, in file order, and check each declared offset |
| [`locate`](#locate) | where byte `offset` of the file lies, the record that holds it, and the offset that lies in it |

---

## Types

### Holder

```mach
pub tag Holder: u8 {
    header;
    command: u64;
    section: u64;
    relocs:  u64;
    blob:    u64;
    raw;
}
```

what a piece of the file is

| Case | Payload | |
| :--- | :--- | :--- |
| `header` |  | the file header |
| `command` | `u64` | a load command, by its index |
| `section` | `u64` | a section's bytes, by its index over every section of the file |
| `relocs` | `u64` | a section's relocations, by the same index |
| `blob` | `u64` | a link-edit blob, by its index |
| `raw` |  | bytes no record covers |

### Place

```mach
pub rec Place {
    offset: u64;
    size:   u64;
    holder: Holder;
}
```

one piece of the file and where it lies

| Field | Type | |
| :--- | :--- | :--- |
| `offset` | `u64` | the byte it starts at |
| `size` | `u64` | how many bytes it holds |
| `holder` | `Holder` | what it is |

## Functions

### index

```mach
pub fun index(m: *MachO) res[Vector[Place], Fail]
```

lay every piece of the file out, in file order, and check each declared offset

### locate

```mach
pub fun locate(m: *MachO, offset: u64) res[Location, Fail]
```

where byte `offset` of the file lies, the record that holds it, and the
offset that lies in it. a byte past the last piece is in no record

