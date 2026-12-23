[mink](../README.md) / [link](README.md) / **tombstone**

# mink.link.tombstone

the tombstone a dead absolute address in debug information takes

a debug relocation whose target lies in dropped code or has no address in
the image leaves an address no image holds, and its field is given a value
its consumers read as one. dwarf up to 5 states none, so three facts key it,
the first that states one deciding.

the section: the pre-5 range and location lists end at a 0, 0 pair and read
every bit set as a base address selection, so those sections take 1 in every
image, leaving an empty entry. a list section names its dwarf version.

the relocation: a row whose value counts from the start of the code, as a
wasm function offset does, states its own, as 0 there names live code in
every image.

the image: consumers read 0 as an address that describes nothing where the
image loads nothing there, so a field takes 0 in an image that does not load
address 0, and every bit set in one that does, as a firmware image with its
vector table at 0.

the value is written signed at the field's width.

Source: [`src/link/tombstone.mach`](../../../src/link/tombstone.mach)

Uses types from [`mink.reloc.row`](../reloc/row.md).

| Functions | |
| :--- | :--- |
| [`of`](#of) | the tombstone of a dead absolute address the row `r` writes in the debug section `s` of `o`, linked into the image `l` lays out |
| [`named`](#named) | the tombstone of a dead absolute address the row `r` writes in the debug section `s` of `o` in an object a later link takes: what a final link gives it in an image that does not load address 0 |

---

## Functions

### of

```mach
pub fun of(r: *mink.reloc.row.Row, o: *Object, s: *Section, l: *Layout) i64
```

the tombstone of a dead absolute address the row `r` writes in the debug
section `s` of `o`, linked into the image `l` lays out

| Parameter | |
| :--- | :--- |
| `r` | the relocation's row |
| `o` | the object holding the section |
| `s` | the section |
| `l` | the image's layout |
| **returns** | the tombstone, signed at the field's width |

### named

```mach
pub fun named(r: *mink.reloc.row.Row, o: *Object, s: *Section) i64
```

the tombstone of a dead absolute address the row `r` writes in the debug
section `s` of `o` in an object a later link takes: what a final link gives
it in an image that does not load address 0

