[mink](../README.md) / [link](README.md) / **boundary**

# mink.link.boundary

the symbols a link defines at a place of its own layout

a bound symbol is a name the link itself defines, whose value is an address
only layout knows: the start or end of the image's loaded data, of an output
section class or of one output section where it runs or where its bytes load,
or a cell of a reserved table. a format's linking row lists them as data,
each a name and a place, with the alignment the format rounds the value up
to. resolve takes a reference to a listed name as defined by the link, a
definition with no section yet that any input's definition of the name
displaces, so nothing refuses it as undefined. once collection has run, a
name only collected code refers to is no longer defined, as a reference only
collected code makes is no part of the image, unless its row defines it
whatever reaches it. after layout each bound symbol takes its place's
address, absolute for a place in the loaded data as a whole and relative to
its output section for a place at a class or a section, and a writer writes
it as it writes any other symbol, with the binding, visibility and kind its
row states. a place inside a reserved table lies relative to the output
section holding the table, at the table's offset there and the place's own. a
row that names a section by the rest of the referenced name is a prefix row,
as __start_ and __stop_ name an output section by what follows them, and any
other row at a section names the section itself, as __init_array_start names
.init_array. a row may lie past its place, as __global_pointer$ lies as far
into .sdata as a signed displacement reaches back. a row may hold only where
a loader maps the image's headers, as __ehdr_start names them, only on the
architectures of some capabilities, or only in the output kinds of some, as
_DYNAMIC names what only an image a loader binds holds. a section whose bytes
load where it runs has its load address at its run address. a name at an
output section no kept section is laid into stays undefined when only weak
references reach it, as the gABI resolves an undefined weak reference. a
strong reference to it binds the output section the link makes of that name,
else an empty range where layout would lay that section, of the kind the row
states or the format's naming gives its name, and is refused where neither
gives one. a row may name the output kinds the link defines its name for
whether or not a reference reaches it, as a Mach-O executable always defines
__mh_execute_header at its mach header, and an input's definition displaces
it all the same. a prefix row may respell one byte of the section's name, as
a Mach-O name joins segment and section with `$` where the section's name
holds a comma. a prefix row may keep its section: a live reference to one of
its names keeps every input section of the name it gives the output section,
as an ELF `__start_` or `__stop_` does.

Source: [`src/link/boundary.mach`](../../../src/link/boundary.mach)

Uses types from [`mink.model.section`](../model/section.md), [`mink.model.symbol`](../model/symbol.md).

| Type | | |
| :--- | :--- | :--- |
| [`Place`](#place) | `tag` | where a bound symbol lies |
| [`Anchor`](#anchor) | `rec` | a key a reserved table names so a bound symbol can lie inside it |
| [`Cell`](#cell) | `rec` | a place inside a reserved table |
| [`Bound`](#bound) | `rec` | one bound symbol of a format |
| [`Respell`](#respell) | `rec` | a byte a name writes for another of the section name it spells |
| [`Bounds`](#bounds) | `rec` | the bound symbols of a format |

| Functions | |
| :--- | :--- |
| [`by_section`](#by_section) | whether the place `p` names an output section |
| [`bases_block`](#bases_block) | whether the place `p` is the start of the image's thread-local block, the module base a target there stands for |
| [`relative`](#relative) | whether the place `p` lies relative to an output section, moving with the image where a loader relocates it, rather than in the loaded data as a whole |
| [`defines`](#defines) | whether the link defines the name of row `r` in an output of kind `k` whether or not a reference reaches it |
| [`find`](#find) | the row of `b` that defines the name `text` in an image, none when no row does |
| [`section_name`](#section_name) | the output section the row `r` names by the name `name`, interned into `names`: the section the row states, or for a prefix row the rest of the name, each byte the row respells read as the byte it stands for |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `NONE` | `Bounds` | `Bounds{...}` | the rows of a format whose link defines no name itself |

## Types

### Place

```mach
pub tag Place: u8 {
    loaded_start;
    loaded_end;
    class_start: str;
    class_end:   str;
    section_start;
    section_end;
    load_start;
    load_end;
    cell: Cell;
    got_base;
    block_start;
    image_start;
}
```

where a bound symbol lies

| Case | Payload | |
| :--- | :--- | :--- |
| `loaded_start` |  | the start of the image's loaded data, the image base when nothing is loaded |
| `loaded_end` |  | the end of the image's loaded data |
| `class_start` | `str` | the start of the first loaded output section of the class of this name in the format's layout rules |
| `class_end` | `str` | the end of the last loaded output section of the class a class that holds no section lies empty at the end of the classes ahead of it |
| `section_start` |  | the start of the output section the row names |
| `section_end` |  | the end of that output section |
| `load_start` |  | where the bytes of the output section the row names load, its run address unless it loads in a region of its own |
| `load_end` |  | where those bytes end |
| `cell` | `Cell` | a place inside the reserved table that names the cell's anchor |
| `got_base` |  | where the link's GOT-relative computations count from, the start of the output section its pair's GOT base names |
| `block_start` |  | the start of the image's thread-local block, the base a descriptor access counts a module's offsets from |
| `image_start` |  | the start of the image's first segment, where a format whose headers load with the image holds them, as the mach header lies at the start of __TEXT, moving with the image |

### Anchor

```mach
pub rec Anchor {
    name: str;
}
```

a key a reserved table names so a bound symbol can lie inside it

| Field | Type | |
| :--- | :--- | :--- |
| `name` | `str` | what a refusal calls the table |

### Cell

```mach
pub rec Cell {
    anchor: *Anchor;
    offset: u64;
}
```

a place inside a reserved table

| Field | Type | |
| :--- | :--- | :--- |
| `anchor` | `*Anchor` | the key the table names |
| `offset` | `u64` | where in the table the place lies |

### Bound

```mach
pub rec Bound {
    name:       str;
    prefix:     bool;
    section:    str;
    missing:    *mink.model.section.Kind;
    place:      Place;
    past:       u64;
    align:      u64;
    binding:    *mink.model.symbol.Binding;
    visibility: *mink.model.symbol.Visibility;
    kind:       *mink.model.symbol.Kind;
    kinds:      **Kind;
    kind_count: usize;
    output:     Axis;
    mapped:     bool;
    arch:       Axis;
    joined:     bool;
    respell:    opt[*Respell];
    keeps:      bool;
    unlisted:   bool;
}
```

one bound symbol of a format

| Field | Type | |
| :--- | :--- | :--- |
| `name` | `str` | the symbol's name, or for a prefix row the start of every name it defines |
| `prefix` | `bool` | the row defines every name that starts with its name and names an output section by the rest |
| `section` | `str` | the output section a row that is no prefix row lies at, nil where its place names none |
| `missing` | `*mink.model.section.Kind` | the kind of that section where the image does not hold it, nil where the format's naming gives it by its name |
| `place` | `Place` | where the symbol lies |
| `past` | `u64` | how far past its place it lies, zero where it lies at it |
| `align` | `u64` | what the value rounds up to, one where the format rounds nothing |
| `binding` | `*mink.model.symbol.Binding` | the binding the image's symbol table writes the symbol with |
| `visibility` | `*mink.model.symbol.Visibility` | the visibility it writes |
| `kind` | `*mink.model.symbol.Kind` | the kind it writes |
| `kinds` | `**Kind` | the output kinds the link defines the name for whether or not a reference reaches it, none for a row only a reference makes the link define, which every prefix row is |
| `kind_count` | `usize` | how many |
| `output` | `Axis` | the capabilities the output kinds the name exists in declare and lack |
| `mapped` | `bool` | only an image whose headers a loader maps holds the name |
| `arch` | `Axis` | the capabilities the architectures the name exists on declare and lack |
| `joined` | `bool` | only an image of an architecture that joins another's code holds the name, as an ARM64EC image holds its helper cells |
| `respell` | `opt[*Respell]` | the byte a prefix row's names write in place of another of the section's name, none where they spell it as it is named |
| `keeps` | `bool` | a live reference to one of a prefix row's names keeps every input section of the name the row gives the output section |
| `unlisted` | `bool` | the image's symbol table leaves the name out, as a name only the image itself refers to can be, the link defining it all the same |

### Respell

```mach
pub rec Respell {
    written: u8;
    named:   u8;
}
```

a byte a name writes for another of the section name it spells

| Field | Type | |
| :--- | :--- | :--- |
| `written` | `u8` | the byte the name writes |
| `named` | `u8` | the byte of the section's name it stands for |

### Bounds

```mach
pub rec Bounds {
    rows:  *Bound;
    count: usize;
}
```

the bound symbols of a format

| Field | Type | |
| :--- | :--- | :--- |
| `rows` | `*Bound` | the rows, the first that matches a name defining it |
| `count` | `usize` | how many |

## Functions

### by_section

```mach
pub fun by_section(p: Place) bool
```

whether the place `p` names an output section

### bases_block

```mach
pub fun bases_block(p: Place) bool
```

whether the place `p` is the start of the image's thread-local block, the
module base a target there stands for

### relative

```mach
pub fun relative(p: Place) bool
```

whether the place `p` lies relative to an output section, moving with the
image where a loader relocates it, rather than in the loaded data as a whole

### defines

```mach
pub fun defines(r: *Bound, k: *Kind) bool
```

whether the link defines the name of row `r` in an output of kind `k`
whether or not a reference reaches it

### find

```mach
pub fun find(b: *Bounds, a: *Arch, s: *System, k: *Kind, text: View) opt[*Bound]
```

the row of `b` that defines the name `text` in an image, none when no row
does

| Parameter | |
| :--- | :--- |
| `b` | the format's rows |
| `a` | the image's architecture |
| `s` | the system it runs on |
| `k` | its output kind |
| `text` | the name |
| **returns** | the row |

### section_name

```mach
pub fun section_name(r: *Bound, name: Id[Name], names: *Interner, a: *std.allocator.Allocator) res[Id[Name], Fail]
```

the output section the row `r` names by the name `name`, interned into
`names`: the section the row states, or for a prefix row the rest of the
name, each byte the row respells read as the byte it stands for. a refused
allocation leaves `names` as it was

| Parameter | |
| :--- | :--- |
| `r` | the row, whose place names an output section |
| `name` | the name a reference spells |
| `names` | the names it is interned into |
| `a` | the allocator of the scratch the rest of the name is respelled in |
| **returns** | the section's name |

