[mink](../../README.md) / [link](../README.md) / [coff](README.md) / **debug**

# mink.link.coff.debug

the debug directory of a PE image

the debug directory names one CodeView RSDS record of no path, as the link
writes no PDB, whose GUID the PE/COFF writer stamps with a hash of the bytes
written (mink.bytes.stamp), the build id an ELF image carries.

Source: [`src/link/coff/debug.mach`](../../../../src/link/coff/debug.mach)

Uses types from [`mink.link.reserve`](../reserve.md).

| Functions | |
| :--- | :--- |
| [`declare_debug`](#declare_debug) | reserve the debug directory and its CodeView record in read-only data |
| [`debug_out`](#debug_out) | the debug directory the image reserved, its CodeView record's GUID the stamp the writer fills with a hash of the image (mink.bytes.stamp) |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `DEBUG` | `Anchor` | `Anchor{...}` | the debug directory's one entry and the CodeView record it names, whose path is empty, as the link writes no PDB, and whose GUID identifies the image as an ELF build id does |

## Functions

### declare_debug

```mach
pub fun declare_debug(in: *mink.link.reserve.In, out: *Reserved) err[Fail]
```

reserve the debug directory and its CodeView record in read-only data

| Parameter | |
| :--- | :--- |
| `in` | what a declarer reads of the link |
| `out` | the reservations to add to |
| **returns** | nothing, or why the reservation was refused |

### debug_out

```mach
pub fun debug_out(b: *Build) err[Fail]
```

the debug directory the image reserved, its CodeView record's GUID the
stamp the writer fills with a hash of the image (mink.bytes.stamp)

| Parameter | |
| :--- | :--- |
| `b` | the image being built |
| **returns** | nothing, or why the image was refused |

