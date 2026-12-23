[mink](../../README.md) / [link](../README.md) / [coff](README.md) / **base_reloc**

# mink.link.coff.base_reloc

the base relocations of a PE image, .reloc

.reloc is a table the image reserves before layout, measured from the link's
loader relocation sites where layout puts them, and laid out last in a
segment of its own: one block per 4 KiB page, in address order, each padded
to a multiple of four bytes. the writer fills it from the same sites at the
addresses relocate filled in, which take the bytes layout left. an image the
loader may place anywhere and that holds no address to relocate still states
dynamic base and not relocations stripped, with no .reloc and a zero base
relocation directory, as there is nothing to fix up wherever the loader
places it (PE Format, The .reloc Section).

Source: [`src/link/coff/base_reloc.mach`](../../../../src/link/coff/base_reloc.mach)

Uses types from [`mink.link.reserve`](../reserve.md).

| Functions | |
| :--- | :--- |
| [`holds_reloc`](#holds_reloc) | whether output section `id` is .reloc |
| [`base_relocations`](#base_relocations) | the bytes the base relocations of the laid out image `img` take, its sites grouped by page |
| [`reloc_of`](#reloc_of) | the output section layout put .reloc in, none when the image reserved none |
| [`reloc_body`](#reloc_body) | the bytes of .reloc, `raw` in the file: the blocks of the link's loader relocation sites at the addresses relocate filled in, which are the size layout left for them, then zeros |
| [`declare_base_relocations`](#declare_base_relocations) | reserve .reloc in an image the loader may place anywhere, measured once addresses are known and laid out last, in a segment of its own |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `RELOC_CHARACTERISTICS` | `u64` | `tables.IMAGE_SCN_CNT_INITIALIZED_DATA.value \| tables.IMAGE_SCN_MEM_DISCARDABLE.value \| tables.IMAGE_SCN_MEM_READ.value` |  |
| `BASE_RELOCATIONS` | `mink.link.reserve.Measure` | `reserve.Measure{...}` | the bytes the base relocations take, which follow the pages their sites lie on once the image is laid out |

## Functions

### holds_reloc

```mach
pub fun holds_reloc(b: *Build, id: Id[Merged]) bool
```

whether output section `id` is .reloc

| Parameter | |
| :--- | :--- |
| `b` | the image being built |
| `id` | the output section |
| **returns** | whether layout put .reloc in it |

### base_relocations

```mach
pub fun base_relocations(img: *Image) res[u64, Fail]
```

the bytes the base relocations of the laid out image `img` take, its sites
grouped by page

| Parameter | |
| :--- | :--- |
| `img` | the laid out image |
| **returns** | the bytes its base relocations take, or why the image was refused |

### reloc_of

```mach
pub fun reloc_of(img: *Image) res[opt[Id[Merged]], Fail]
```

the output section layout put .reloc in, none when the image reserved none

| Parameter | |
| :--- | :--- |
| `img` | the laid out image |
| **returns** | the output section, or why the image was refused |

### reloc_body

```mach
pub fun reloc_body(b: *Build, m: *Merged, raw: u64) res[Body, Fail]
```

the bytes of .reloc, `raw` in the file: the blocks of the link's loader
relocation sites at the addresses relocate filled in, which are the size
layout left for them, then zeros

| Parameter | |
| :--- | :--- |
| `b` | the image being built |
| `m` | the output section of .reloc |
| `raw` | the bytes it takes in the file |
| **returns** | the section's body, or why the image was refused |

### declare_base_relocations

```mach
pub fun declare_base_relocations(in: *mink.link.reserve.In, out: *Reserved) err[Fail]
```

reserve .reloc in an image the loader may place anywhere, measured once
addresses are known and laid out last, in a segment of its own

| Parameter | |
| :--- | :--- |
| `in` | what a declarer reads of the link |
| `out` | the reservations to add to |
| **returns** | nothing, or why the reservation was refused |

