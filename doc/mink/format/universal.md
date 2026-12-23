[mink](../README.md) / [format](README.md) / **universal**

# mink.format.universal

the universal format and its registration

a fat Mach-O file is a container of thin files, one per architecture. its
model is the fat model, read and written by the Mach-O modules, and its
members are its slices, each named by the architecture row its entry codes
and handed over with that code, so whoever takes a member chooses it by the
exact row. the dump prints the header, the architecture table and every
slice as the thin file or archive it holds.

Source: [`src/format/universal.mach`](../../../src/format/universal.mach)

| Functions | |
| :--- | :--- |
| [`stated`](#stated) | what a slice's entry states in the fields Mach-O codes an architecture by |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `REVISION_COUNT` | `usize` | `1` | the revision of the specification the universal tables were written from |
| `REVISIONS` | `[REVISION_COUNT]Revision` | `[REVISION_COUNT]Revision{...}` |  |
| `READER` | `Reader` | `Reader{...}` | how mink reads the format's files |
| `REGISTRATION` | `Registration` | `Registration{...}` | what a registry takes to support universal files |

## Functions

### stated

```mach
pub fun stated(s: *Slice) Stated
```

what a slice's entry states in the fields Mach-O codes an architecture by

