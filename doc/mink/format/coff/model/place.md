[mink](../../../README.md) / [format](../../README.md) / [coff](../README.md) / [model](README.md) / **place**

# mink.format.coff.model.place

where each extent of a PE/COFF file lies, and the record that holds a byte

the reader's extents tile the file in file order, so the offset of each extent is the
sum of the lengths before it. the index is built for each lookup and searched by binary
search over the offsets it holds. a byte no extent holds has no record.

Source: [`src/format/coff/model/place.mach`](../../../../../src/format/coff/model/place.mach)

| Functions | |
| :--- | :--- |
| [`locate_parsed`](#locate_parsed) | the location of byte `offset` of a file read as `p` |
| [`locate_import`](#locate_import) | the record of a short import object that holds byte `offset`: its header, then its symbol name, its DLL name, its third name when the name type takes one, and the rest |
| [`locate`](#locate) | the location of byte `offset` of the file, its record and its offset in that record, or no record when no extent holds the byte |

---

## Functions

### locate_parsed

```mach
pub fun locate_parsed(p: *Parsed, offset: u64) res[Location, Fail]
```

the location of byte `offset` of a file read as `p`

### locate_import

```mach
pub fun locate_import(i: *Import, offset: u64) Location
```

the record of a short import object that holds byte `offset`: its header, then its
symbol name, its DLL name, its third name when the name type takes one, and the rest

### locate

```mach
pub fun locate(m: *Coff, offset: u64) res[Location, Fail]
```

the location of byte `offset` of the file, its record and its offset in that record,
or no record when no extent holds the byte

