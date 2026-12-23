[mink](../../README.md) / [link](../README.md) / [coff](README.md) / **build**

# mink.link.coff.build

the PE image being built, which the image writer and its tables share

the writer builds the model of one image from the layout and relocated
records. each table finds where layout put what it reserved, lays the pieces
that take the place of an output section's bytes and states its data
directories. this module holds the image being built, those places and those
pieces.

Source: [`src/link/coff/build.mach`](../../../../src/link/coff/build.mach)

Uses types from [`mink.format.coff.model.model`](../../format/coff/model/model.md), [`mink.link.reserve`](../reserve.md).

| Type | | |
| :--- | :--- | :--- |
| [`Width`](#width) | `rec` | an optional header layout and what an image of it states by its address width |
| [`Build`](#build) | `rec` | the image being built |
| [`Long`](#long) | `rec` | a section whose name lies in the string table |
| [`Tile`](#tile) | `rec` | a piece the writer lays in an output section in place of its bytes |

| Functions | |
| :--- | :--- |
| [`width_of`](#width_of) | the optional header layout of an image for `a`, the one as wide as its addresses |
| [`relocatable`](#relocatable) | whether the loader may place an image of kind `k` anywhere, so it holds base relocations |
| [`kept`](#kept) | whether output section `m` is a section of the image: loaded, and holding a byte |
| [`rva_of`](#rva_of) | the offset of `address` from the image base, which a 32-bit field holds |
| [`narrow`](#narrow) | `v` as the 32-bit count a section header holds |
| [`zeros`](#zeros) | `n` zero bytes the model holds |
| [`measured_of`](#measured_of) | the table the image reserved measured by `key`, none when it reserved none |
| [`placed_of`](#placed_of) | where layout put the reserved table `t`, which lies in an output section |
| [`padding`](#padding) | `n` zeros after the pieces `tiles`, none when `n` is zero |
| [`order_u32`](#order_u32) | the order of two 32-bit words, ascending |
| [`machine_of`](#machine_of) | the COFF machine of architecture `a` |
| [`header_machine`](#header_machine) | the machine an image for `a` states in its file header: the machine of the architecture it joins where it joins one, as an ARM64EC image states AMD64 so a loader that knows no ARM64EC loads it as x64, else its own ("ARM64EC binaries", overview of ARM64EC ABI conventions) |
| [`spanned`](#spanned) | the offset from the image base of the `size` bytes at `at`, all of which lie in the 4 GiB above it |
| [`raw_tile`](#raw_tile) | the bytes `out` holds, which `w` wrote, as a piece at `offset` of the output section `merged` that takes `size` bytes, nothing when it is empty |
| [`tile`](#tile-1) | lay the piece `p` of `size` bytes at `offset` of the output section `merged`, which the build releases when no section takes it |
| [`order_tile`](#order_tile) | tiles by output section, then by where they start in it |
| [`tiled`](#tiled) | whether the writer lays a piece in output section `id` |
| [`tiled_body`](#tiled_body) | the bytes of output section `m`, `raw` in the file: the pieces the writer lays in it where they lie, the relocated bytes between them, then zeros |
| [`address_of`](#address_of) | the address of the link name `nm`, `missing` when the image gives it none |
| [`table_address`](#table_address) | the address of the reserved table `t` |
| [`anchored_address`](#anchored_address) | the address of the table anchored by `key`, none where the image reserved none |
| [`forwards_address`](#forwards_address) | the address of the fast-forward sequences |
| [`forwarded`](#forwarded) | the fast-forward sequence an emulated caller enters the native function at `address` through, the address itself where none enters it |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `DIRECTORIES` | `usize` | `16` | the data directories every PE linker writes, the last of them reserved |

## Types

### Width

```mach
pub rec Width {
    shape:           *ImageShape;
    characteristics: u64;
    randomized:      u64;
    based:           *Constant;
}
```

an optional header layout and what an image of it states by its address
width

| Field | Type | |
| :--- | :--- | :--- |
| `shape` | `*ImageShape` | the layout |
| `characteristics` | `u64` | the file characteristics an image of it states |
| `randomized` | `u64` | the DLL characteristics beyond dynamic base an image of it the loader may place anywhere states |
| `based` | `*Constant` | the base relocation type of an address of its width |

### Build

```mach
pub rec Build {
    a:        *std.allocator.Allocator;
    img:      *Image;
    width:    *Width;
    machine:  u16;
    m:        Coff;
    base:     u64;
    file:     u64;
    align:    u64;
    size:     u64;
    end:      u64;
    tail:     u64;
    reloc:    opt[Id[Merged]];
    dirs:     [DIRECTORIES]DataDirectory;
    tiles:    Vector[Tile];
    pieces:   Table[Piece];
    names:    Strtab;
    long:     Vector[Long];
    forwards: Forwards;
}
```

the image being built

| Field | Type | |
| :--- | :--- | :--- |
| `a` | `*std.allocator.Allocator` | the allocator, borrowed |
| `img` | `*Image` | the image record |
| `width` | `*Width` | its optional header layout |
| `machine` | `u16` | the architecture's COFF machine |
| `m` | `Coff` | the model |
| `base` | `u64` | the image base |
| `file` | `u64` | the file alignment |
| `align` | `u64` | the section alignment |
| `size` | `u64` | the bytes the headers take |
| `end` | `u64` | the end of the last section in memory, an address |
| `tail` | `u64` | the end of the last section's bytes in the file |
| `reloc` | `opt[Id[Merged]]` | the output section of .reloc, none in an image at a fixed address |
| `dirs` | `[DIRECTORIES]DataDirectory` | the data directories by their index, each zero until what it names is laid |
| `tiles` | `Vector[Tile]` | where each piece the writer lays in place of an output section's bytes lies, by output section and offset |
| `pieces` | `Table[Piece]` | those pieces, until a section takes them |
| `names` | `Strtab` | the string table of the section names a header cannot hold |
| `long` | `Vector[Long]` | the sections whose names lie in it |
| `forwards` | `Forwards` | the fast-forward sequences of an ARM64EC image, none for any other |

### Long

```mach
pub rec Long {
    section: Id[mink.format.coff.model.model.Section];
    name:    Id[Name];
}
```

a section whose name lies in the string table

| Field | Type | |
| :--- | :--- | :--- |
| `section` | `Id[mink.format.coff.model.model.Section]` | the section |
| `name` | `Id[Name]` | its name there |

### Tile

```mach
pub rec Tile {
    merged: Id[Merged];
    offset: u64;
    size:   u64;
    piece:  u32;
}
```

a piece the writer lays in an output section in place of its bytes

| Field | Type | |
| :--- | :--- | :--- |
| `merged` | `Id[Merged]` | the output section |
| `offset` | `u64` | where in it the piece starts |
| `size` | `u64` | the bytes it takes |
| `piece` | `u32` | its index among the pieces |

## Functions

### width_of

```mach
pub fun width_of(a: *Arch) res[*Width, Fail]
```

the optional header layout of an image for `a`, the one as wide as its
addresses

| Parameter | |
| :--- | :--- |
| `a` | the architecture |
| **returns** | the layout, or a refusal where PE has none as wide |

### relocatable

```mach
pub fun relocatable(k: *Kind) bool
```

whether the loader may place an image of kind `k` anywhere, so it holds
base relocations

| Parameter | |
| :--- | :--- |
| `k` | the output kind |
| **returns** | whether it does |

### kept

```mach
pub fun kept(m: *Merged) bool
```

whether output section `m` is a section of the image: loaded, and holding a
byte

| Parameter | |
| :--- | :--- |
| `m` | the output section |
| **returns** | whether it is |

### rva_of

```mach
pub fun rva_of(b: *Build, address: u64, record: str, index: u64) res[u32, Fail]
```

the offset of `address` from the image base, which a 32-bit field holds

| Parameter | |
| :--- | :--- |
| `b` | the image being built |
| `address` | an address of the image |
| `record` | what names it in a failure |
| `index` | which of them |
| **returns** | the offset, or a refusal outside those 4 GiB |

### narrow

```mach
pub fun narrow(v: u64, record: str, index: u64) res[u32, Fail]
```

`v` as the 32-bit count a section header holds

| Parameter | |
| :--- | :--- |
| `v` | the count |
| `record` | what names it in a failure |
| `index` | which of them |
| **returns** | the count, or a refusal past 4 GiB |

### zeros

```mach
pub fun zeros(b: *Build, n: u64) res[Held, Fail]
```

`n` zero bytes the model holds

| Parameter | |
| :--- | :--- |
| `b` | the image being built |
| `n` | how many |
| **returns** | the bytes, or why they were not made |

### measured_of

```mach
pub fun measured_of(img: *Image, key: *mink.link.reserve.Measure) opt[Id[Reservation]]
```

the table the image reserved measured by `key`, none when it reserved none

| Parameter | |
| :--- | :--- |
| `img` | the image |
| `key` | the measure of the table |
| **returns** | its reservation |

### placed_of

```mach
pub fun placed_of(img: *Image, t: Id[Reservation]) res[Placed, Fail]
```

where layout put the reserved table `t`, which lies in an output section

| Parameter | |
| :--- | :--- |
| `img` | the laid out image |
| `t` | the reservation |
| **returns** | its output section and offset, or an internal failure |

### padding

```mach
pub fun padding(b: *Build, tiles: *Table[Piece], n: u64) err[Fail]
```

`n` zeros after the pieces `tiles`, none when `n` is zero

| Parameter | |
| :--- | :--- |
| `b` | the image being built |
| `tiles` | the pieces of a section |
| `n` | how many zeros |
| **returns** | nothing, or why they were not added |

### order_u32

```mach
pub fun order_u32(x: u32, y: u32) i64
```

the order of two 32-bit words, ascending

| Parameter | |
| :--- | :--- |
| `x` | one word |
| `y` | the other |
| **returns** | -1, 0 or 1 |

### machine_of

```mach
pub fun machine_of(a: *Arch) res[u16, Fail]
```

the COFF machine of architecture `a`

| Parameter | |
| :--- | :--- |
| `a` | the architecture |
| **returns** | the machine, or a refusal where COFF has none |

### header_machine

```mach
pub fun header_machine(a: *Arch) res[u16, Fail]
```

the machine an image for `a` states in its file header: the machine of the
architecture it joins where it joins one, as an ARM64EC image states
AMD64 so a loader that knows no ARM64EC loads it as x64, else its own
("ARM64EC binaries", overview of ARM64EC ABI conventions)

| Parameter | |
| :--- | :--- |
| `a` | the architecture |
| **returns** | the machine, or a refusal where COFF has none |

### spanned

```mach
pub fun spanned(b: *Build, at: Placed, size: u64, record: str) res[u32, Fail]
```

the offset from the image base of the `size` bytes at `at`, all of which
lie in the 4 GiB above it

| Parameter | |
| :--- | :--- |
| `b` | the image being built |
| `at` | where the bytes lie |
| `size` | how many |
| `record` | what names them in a failure |
| **returns** | the offset, or a refusal past 4 GiB |

### raw_tile

```mach
pub fun raw_tile(b: *Build, out: *Sink, w: err[Fail], merged: Id[Merged], offset: u64, size: u64) err[Fail]
```

the bytes `out` holds, which `w` wrote, as a piece at `offset` of the
output section `merged` that takes `size` bytes, nothing when it is empty

| Parameter | |
| :--- | :--- |
| `b` | the image being built |
| `out` | the bytes, released here |
| `w` | what writing them gave |
| `merged` | the output section |
| `offset` | where in it they start |
| `size` | the bytes they were measured to take |
| **returns** | nothing, or why the image was refused |

### tile

```mach
pub fun tile(b: *Build, merged: Id[Merged], offset: u64, size: u64, p: Piece) err[Fail]
```

lay the piece `p` of `size` bytes at `offset` of the output section
`merged`, which the build releases when no section takes it

| Parameter | |
| :--- | :--- |
| `b` | the image being built |
| `merged` | the output section |
| `offset` | where in it the piece starts |
| `size` | the bytes it takes |
| `p` | the piece, owned by the build from here |
| **returns** | nothing, or why it was not added |

### order_tile

```mach
pub fun order_tile(x: *Tile, y: *Tile) i64
```

tiles by output section, then by where they start in it

| Parameter | |
| :--- | :--- |
| `x` | one tile |
| `y` | the other |
| **returns** | -1, 0 or 1 |

### tiled

```mach
pub fun tiled(b: *Build, id: Id[Merged]) bool
```

whether the writer lays a piece in output section `id`

| Parameter | |
| :--- | :--- |
| `b` | the image being built, its tiles sorted |
| `id` | the output section |
| **returns** | whether it does |

### tiled_body

```mach
pub fun tiled_body(b: *Build, id: Id[Merged], m: *Merged, raw: u64) res[Body, Fail]
```

the bytes of output section `m`, `raw` in the file: the pieces the writer
lays in it where they lie, the relocated bytes between them, then zeros

| Parameter | |
| :--- | :--- |
| `b` | the image being built, its tiles sorted |
| `id` | the output section, which holds a tile |
| `m` | its record |
| `raw` | the bytes it takes in the file |
| **returns** | the section's body, or why the image was refused |

### address_of

```mach
pub fun address_of(img: *Image, nm: Id[Name], missing: Fail) res[u64, Fail]
```

the address of the link name `nm`, `missing` when the image gives it none

| Parameter | |
| :--- | :--- |
| `img` | the laid out image |
| `nm` | the link name |
| `missing` | the failure to give where it has no address |
| **returns** | the address, or `missing` |

### table_address

```mach
pub fun table_address(img: *Image, t: Id[Reservation]) res[u64, Fail]
```

the address of the reserved table `t`

| Parameter | |
| :--- | :--- |
| `img` | the laid out image |
| `t` | the reservation |
| **returns** | the address, or an internal failure |

### anchored_address

```mach
pub fun anchored_address(img: *Image, key: *Anchor) res[opt[u64], Fail]
```

the address of the table anchored by `key`, none where the image reserved
none

| Parameter | |
| :--- | :--- |
| `img` | the laid out image |
| `key` | the anchor |
| **returns** | the address, or why it has none |

### forwards_address

```mach
pub fun forwards_address(img: *Image) res[u64, Fail]
```

the address of the fast-forward sequences

| Parameter | |
| :--- | :--- |
| `img` | the laid out image |
| **returns** | the address, or an internal failure where none were reserved |

### forwarded

```mach
pub fun forwarded(b: *Build, address: u64) res[u64, Fail]
```

the fast-forward sequence an emulated caller enters the native function at
`address` through, the address itself where none enters it

| Parameter | |
| :--- | :--- |
| `b` | the image being built |
| `address` | a native function's address |
| **returns** | the sequence's address, or `address` |

