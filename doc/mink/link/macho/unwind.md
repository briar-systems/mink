[mink](../../README.md) / [link](../README.md) / [macho](README.md) / **unwind**

# mink.link.macho.unwind

the image's __unwind_info, built from the inputs' compact unwind entries

each object input's __compact_unwind holds one fixed entry per function: its
start and length, its encoding, its personality routine and its language
specific data. the link leaves those sections to this table, which reads
each entry's addresses through its relocations once the image is laid out,
so an entry of a function the link dropped is dropped with it. the entries
are sorted by address and folded, then laid out: the common encodings by how
often they occur, a first-level index of second-level pages, compressed
where the entries fit and regular where more of them fit that way, the
language specific data index, and a sentinel at the end of the last
function. a measure sizes the table from the laid out image and the image
writer fills it, each through the one builder here.

a function whose encoding defers to DWARF points at its FDE in the image's
__eh_frame, by the FDE's offset there, and a function with an FDE the link
kept and no compact entry takes an entry of that mode. the link keeps only
the FDEs such entries need: every function whose compact entry does not
defer to DWARF has its FDE superseded, which this table states for the
collection.

an entry runs to the next one's function, so code no record describes, such
as a leaf function written in assembly, a stub or a veneer, would unwind as
the function before it does. each such start takes an entry of encoding zero,
which mach-o/compact_unwind_encoding.h gives a function of no unwind
information.

an entry's personality routine is reached through the GOT
slot the dynamic phase gave the relocation naming it, the table's
personalities holding each slot's offset from the mach header and the
entry's encoding its index among them, at most three.

Source: [`src/link/macho/unwind.mach`](../../../../src/link/macho/unwind.mach)

Uses types from [`mink.link.dynamic`](../dynamic.md), [`mink.link.reserve`](../reserve.md).

| Functions | |
| :--- | :--- |
| [`personalities`](#personalities) | the relocation of each compact unwind entry of the object inputs that names its personality routine, which the image reaches through a GOT slot, none for an image that keeps no unwind records |
| [`build`](#build) | the image's table, every offset counted from the mach header at `base` |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `MEASURE` | `mink.link.reserve.Measure` | `reserve.Measure{...}` | the measure the table is sized by, which the image's linking row binds |
| `TABLE` | `Declarer` | `Declarer{...}` | the table, declared for a link whose inputs hold compact unwind entries |
| `SUPERSEDING` | `Superseding` | `Superseding{...}` | the functions whose FDE a compact entry supersedes |

## Functions

### personalities

```mach
pub fun personalities(in: *mink.link.dynamic.In, out: *Vector[mink.link.dynamic.Made]) err[Fail]
```

the relocation of each compact unwind entry of the object inputs that
names its personality routine, which the image reaches through a GOT slot,
none for an image that keeps no unwind records

### build

```mach
pub fun build(a: *std.allocator.Allocator, img: *Image, base: u64) res[UnwindInfo, Fail]
```

the image's table, every offset counted from the mach header at `base`

