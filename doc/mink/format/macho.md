[mink](../README.md) / [format](README.md) / **macho**

# mink.format.macho

the Mach-O format and its registration

the exact revision of each specification the Mach-O modules implement, so
a change to any of them is a visible version bump. every header is the one
the stated SDK ships, read at the open source tag it is published under.
mink's Mach-O sources are written from these layouts and vendor none of them.
a thin file is a model beside the input it was read from, so a fileset's
members, the images its entries name, are cut from that input.

Source: [`src/format/macho.mach`](../../../src/format/macho.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Thin`](#thin) | `rec` | a thin model beside the input it was read from, nil for a model built from a neutral object |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `REVISION_COUNT` | `usize` | `14` | the revisions of the specifications the Mach-O tables were written from |
| `REVISIONS` | `[REVISION_COUNT]Revision` | `[REVISION_COUNT]Revision{...}` |  |
| `READER` | `Reader` | `Reader{...}` | how mink reads the format's files |
| `REGISTRATION` | `Registration` | `Registration{...}` | the format encodes the arm64e pointer authentication ABI in the cpusubtype through its trait rows |

## Types

### Thin

```mach
pub rec Thin {
    m:    MachO;
    data: *u8;
    len:  usize;
}
```

a thin model beside the input it was read from, nil for a model built
from a neutral object

