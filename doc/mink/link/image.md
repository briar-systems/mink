[mink](../README.md) / [link](README.md) / **image**

# mink.link.image

the image record and the image writer table

a format's image writer, which its linking row names, receives one image
record, the whole of a link as its phases left it, and returns the image's
bytes. a writer row names the output kinds it builds, so a kind the writer
does not build yet is refused by the link before the writer runs. the link
resolves the entry once, so a writer reads where the image starts and
computes no address of its own.

Source: [`src/link/image.mach`](../../../src/link/image.mach)

Uses types from [`mink.catalog.merge`](../catalog/merge.md), [`mink.link.template`](template.md), [`mink.reloc.row`](../reloc/row.md).

| Type | | |
| :--- | :--- | :--- |
| [`Image`](#image) | `rec` | what a writer reads, every record borrowed from the link |
| [`Entry`](#entry) | `tag` | where an image starts |
| [`Start`](#start) | `rec` | the entry symbol as the link resolved it |
| [`At`](#at) | `tag` | where the entry symbol lies |
| [`Sizing`](#sizing) | `tag` | what a writer makes of a stated size, which layout holds the loaded bytes within whenever it is stated, as a ceiling |
| [`Stack`](#stack) | `tag` | what an image makes of the sizes of its stack |
| [`Stacking`](#stacking) | `rec` | what an image records of its stack |
| [`Interfacer`](#interfacer) | `def` | the bytes of the file a later link binds against an image through in its place, as a DLL's import library, in a sink in the format's own byte order, none for an image a later link has nothing in to bind against |
| [`Writer`](#writer) | `rec` | kinds:      the output kinds it builds kind_count: how many compresses: whether it compresses debug sections offsets:    whether it places a section at a stated offset, as a flat image             does sizing:     what it makes of a stated size and fill headerless: whether it writes an executable without a section header table             when the link asks, as an ELF image locates its loaded bytes by             its program headers alone |
| [`Unmerged`](#unmerged) | `rec` | the sections an object written from several inputs keeps apart, as CodeView's are: each section whose name starts with `alone` stays a section of its own, as a reader takes each such section whole, and the sections named `owned`, which the others index into, are held for one input at most, as an object holds one set of them |
| [`Feature`](#feature) | `rec` | the features of a whole object that each object of a format states as the bits of one local absolute symbol's value, so an object written from several inputs holds one such symbol |
| [`Features`](#features) | `rec` | the features a format's objects state by symbols, each name once |
| [`Writers`](#writers) | `rec` | the writers a format's link names, each building the kinds its row lists, no two the same kind |

| Functions | |
| :--- | :--- |
| [`entry_of`](#entry_of) | where an image of kind `k` starts, `name` being the entry symbol the link names for the kind, nil for none, and `absent` the host's optional entry symbol where the link takes it and nothing defines it, nil otherwise |
| [`address_of`](#address_of) | the address the image starts at, refused for one that starts at no entry symbol or at an entry of an index space, as no writer that reads it builds such an image |
| [`file_name`](#file_name) | the file name of the path the image is written to, which names the image where its format records a name, refused when the link states none |
| [`dropped`](#dropped) | whether the local symbol `s` of `o`, named `v`, is one the image leaves out: a temporary, of those the image drops |
| [`stack_of`](#stack_of) | what an image `w` builds makes of the sizes of its stack |
| [`stacks`](#stacks) | whether `w` takes the stack `img` states, refused where the image or its kind takes no stack size, a commit where the image takes only the reserve, and a reserve that leaves the end of a laid stack unaligned |
| [`builds`](#builds) | whether `w` builds images of kind `k` |
| [`writer_of`](#writer_of) | the writer of `ws` that builds images of kind `k`, none where none does |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `NO_WRITERS` | `Writers` | `Writers{...}` | the writers of a format no writer is built for yet |

## Types

### Image

```mach
pub rec Image {
    kind:      *Kind;
    format:    *Format;
    target:    *Target;
    host:      *Host;
    entry:     Entry;
    exports:   bool;
    inputs:    *Inputs;
    names:     *Interner;
    settled:   *Settled;
    resolved:  *Resolved;
    live:      *Live;
    folded:    *Folded;
    dynamic:   *Dynamic;
    assigned:  *Assigned;
    pieces:    *Pieces;
    reserved:  *Reserved;
    layout:    *Layout;
    sites:     *Sites;
    relocated: *Relocated;
    relocs:    *mink.reloc.row.Lookup;
    rows:      *Rows;
    templates: opt[*mink.link.template.Set];
    mapping:   opt[*Mapping];
    temporary: opt[Temporaries];
    prefix:    str;
    output:    str;
    compress:  opt[*Method];
    size:      opt[u64];
    pad:       bool;
    symbols:   bool;
    headers:   bool;
    fill:      opt[u8];
    reserve:   opt[u64];
    commit:    opt[u64];
    notes:     *Sink;
    registry:  *Registry;
    facts:     *mink.catalog.merge.Rules;
    apart:     opt[*Unmerged];
    features:  Features;
    plan:      ptr;
}
```

what a writer reads, every record borrowed from the link

| Field | Type | |
| :--- | :--- | :--- |
| `kind` | `*Kind` | the output kind |
| `format` | `*Format` | the output format |
| `target` | `*Target` | what the image is for |
| `host` | `*Host` | what the system says for the architecture |
| `entry` | `Entry` | where the image starts, as the link resolved it |
| `exports` | `bool` | whether the image exports the definitions its inputs choose, as the output format's link says an image of its kind does |
| `inputs` | `*Inputs` | the input set |
| `names` | `*Interner` | the link's names |
| `settled` | `*Settled` | the settled facts |
| `resolved` | `*Resolved` | where every name is defined, and the dynamic imports |
| `live` | `*Live` | the sections that survived |
| `folded` | `*Folded` | the atoms folded into others, which the image holds once, as the atoms they were folded into |
| `dynamic` | `*Dynamic` | the libraries, imports and exports, and what each reference needs across the image's boundary |
| `assigned` | `*Assigned` | the index of every entry the image keeps in its space, what each entry and symbol reaches, and for an image with no addresses the bytes of each section it keeps with its index relocations applied |
| `pieces` | `*Pieces` | the pieces of the merged sections and the copies the image keeps of them |
| `reserved` | `*Reserved` | the linker-made tables |
| `layout` | `*Layout` | the output sections and where every input section landed |
| `sites` | `*Sites` | the loader relocation sites |
| `relocated` | `*Relocated` | the relocated bytes of the output sections |
| `relocs` | `*mink.reloc.row.Lookup` | the relocation rows of the output pair, which a writer emitting a code template patches it through |
| `rows` | `*Rows` | the rows each object's relocations are read through |
| `templates` | `opt[*mink.link.template.Set]` | the code templates of the output pair, none for a pair with none |
| `mapping` | `opt[*Mapping]` | the mapping symbols of the output pair, none where it marks code and data with none |
| `temporary` | `opt[Temporaries]` | the temporary symbols, with which of them the image leaves out, none when the pair names none |
| `prefix` | `str` | the prefix the format gives a C symbol's name |
| `output` | `str` | the path the caller writes the image to, nil where it states none |
| `compress` | `opt[*Method]` | the method the non-alloc debug sections are compressed with, none to keep them as they are |
| `size` | `opt[u64]` | the most bytes the image loads from its base, a ceiling on every format, none where the link states none |
| `pad` | `bool` | the image is padded with the fill to exactly its size |
| `symbols` | `bool` | the image carries its symbol table. without it the image keeps only the symbols a loader binds by |
| `headers` | `bool` | an executable carries its section header table. without it the image leaves out the table and every section only it locates |
| `fill` | `opt[u8]` | the byte every byte of the image no segment loads holds, none where the link states none |
| `reserve` | `opt[u64]` | the bytes the image reserves for its stack, none for the format's default, or for no stack where the image holds its own |
| `commit` | `opt[u64]` | the bytes of the reserved stack the image commits at start, none for the format's default |
| `notes` | `*Sink` | the caller's sink for what a refusal cannot carry, borrowed |
| `registry` | `*Registry` | the formats, which a writer of objects converts through |
| `facts` | `*mink.catalog.merge.Rules` | how settle combined the output format's facts, so a writer of objects moves a local fact with what it names |
| `apart` | `opt[*Unmerged]` | the sections a writer of objects keeps apart, none for a format with none |
| `features` | `Features` | the features the output format's objects state by symbols |
| `plan` | `ptr` | what the format's planner made of the link, nil for a format with none or before the layout |

### Entry

```mach
pub tag Entry: u8 {
    none;
    points;
    absent: str;
    symbol: Start;
}
```

where an image starts

| Case | Payload | |
| :--- | :--- | :--- |
| `none` |  | the output kind starts at no entry, as a library or an object does |
| `points` |  | the output names its own entry points, as a SPIR-V module does, which its writer states by its format's own rule |
| `absent` | `str` | the output kind starts at the entry symbol of this spelling, which the host leaves optional and the link defines nowhere, so the output starts at none |
| `symbol` | `Start` | the output starts at the entry symbol |

### Start

```mach
pub rec Start {
    name: str;
    at:   At;
}
```

the entry symbol as the link resolved it

| Field | Type | |
| :--- | :--- | :--- |
| `name` | `str` | its spelling |
| `at` | `At` | where it lies |

### At

```mach
pub tag At: u8 {
    address: u64;
    index:   *Index;
}
```

where the entry symbol lies

| Case | Payload | |
| :--- | :--- | :--- |
| `address` | `u64` | at the address the layout gave it |
| `index` | `*Index` | at an entry of an index space, which the image reaches by the index the assigned record gave it |

### Sizing

```mach
pub tag Sizing: u8 {
    refused;
    ceiling;
    pads;
}
```

what a writer makes of a stated size, which layout holds the loaded bytes
within whenever it is stated, as a ceiling

| Case | Payload | |
| :--- | :--- | :--- |
| `refused` |  | the format has no image a size bounds, so a size or a fill is refused |
| `ceiling` |  | the size bounds the loaded bytes alone, as an image the loader maps by its segments loads no byte outside them, so a fill and a pad are refused |
| `pads` |  | the image is its loaded bytes, the fill standing between its segments, and padded with the fill to exactly the size when the link asks for a pad |

### Stack

```mach
pub tag Stack: u8 {
    none;
    reserve;
    both;
    based;
    laid;
}
```

what an image makes of the sizes of its stack

| Case | Payload | |
| :--- | :--- | :--- |
| `none` |  | no size, so a stated reserve or commit is refused |
| `reserve` |  | the size it reserves, so a stated commit is refused |
| `both` |  | the size it reserves and the size it commits |
| `based` |  | no size: the image lays its stack out in its own memory below its base, from the base down to address zero, so a stated reserve is the base, and the stack is laid out whole, so a commit is refused |
| `laid` |  | no size: the image holds its stack as a section of its own, which the link makes of a stated reserve, a multiple of the section's alignment, and which is laid out whole, so a commit is refused |

### Stacking

```mach
pub rec Stacking {
    records:  Stack;
    unmapped: Stack;
    needs:    Caps;
}
```

what an image records of its stack

| Field | Type | |
| :--- | :--- | :--- |
| `records` | `Stack` | what an image a loader maps makes of the sizes |
| `unmapped` | `Stack` | what an image no loader maps makes of them, where the loader that would size its stack is missing |
| `needs` | `Caps` | the capabilities an output kind declares for its image to take them, none where every kind the writer builds does |

### Interfacer

```mach
pub def Interfacer: fun(*std.allocator.Allocator, *Image) res[opt[Sink], Fail]
```

the bytes of the file a later link binds against an image through in its
place, as a DLL's import library, in a sink in the format's own byte order,
none for an image a later link has nothing in to bind against

### Writer

```mach
pub rec Writer {
    kinds:      **Kind;
    kind_count: usize;
    compresses: bool;
    offsets:    bool;
    sizing:     Sizing;
    headerless: bool;
    stack:      Stacking;
    write:      fun(*std.allocator.Allocator, *Image) res[Sink, Fail];
    interface:  opt[Interfacer];
}
```

kinds:      the output kinds it builds
kind_count: how many
compresses: whether it compresses debug sections
offsets:    whether it places a section at a stated offset, as a flat image
            does
sizing:     what it makes of a stated size and fill
headerless: whether it writes an executable without a section header table
            when the link asks, as an ELF image locates its loaded bytes by
            its program headers alone. a format whose loader reads its
            sections refuses the ask
stack:      what it makes of a stated stack reserve and commit
write:      the image's bytes, in a sink in the format's own byte order
interface:  the interface file of an image that exports, none for a
            format whose links bind against the image itself

### Unmerged

```mach
pub rec Unmerged {
    alone:       str;
    owned:       *str;
    owned_count: usize;
}
```

the sections an object written from several inputs keeps apart, as
CodeView's are: each section whose name starts with `alone` stays a
section of its own, as a reader takes each such section whole, and the
sections named `owned`, which the others index into, are held for one
input at most, as an object holds one set of them

### Feature

```mach
pub rec Feature {
    name:  str;
    merge: *mink.catalog.merge.Merge;
}
```

the features of a whole object that each object of a format states as the bits
of one local absolute symbol's value, so an object written from several
inputs holds one such symbol

| Field | Type | |
| :--- | :--- | :--- |
| `name` | `str` | the symbol's name |
| `merge` | `*mink.catalog.merge.Merge` | how the inputs' values combine, a rule that merges flags. an input without the symbol has none of them |

### Features

```mach
pub rec Features {
    rows:  *Feature;
    count: usize;
}
```

the features a format's objects state by symbols, each name once

### Writers

```mach
pub rec Writers {
    rows:  **Writer;
    count: usize;
}
```

the writers a format's link names, each building the kinds its row lists,
no two the same kind

## Functions

### entry_of

```mach
pub fun entry_of(k: *Kind, name: str, absent: str, inputs: *Inputs, names: *Interner, resolved: *Resolved, assigned: *Assigned, l: *Layout) res[Entry, Fail]
```

where an image of kind `k` starts, `name` being the entry symbol the link
names for the kind, nil for none, and `absent` the host's optional entry
symbol where the link takes it and nothing defines it, nil otherwise. a
kind that starts at an entry symbol is refused when the link names none
and leaves none absent, and naming it when the image defines it nowhere:
no input defines it, a library does, or the layout or the assigned record
gives its definition no place

### address_of

```mach
pub fun address_of(e: *Entry) res[u64, Fail]
```

the address the image starts at, refused for one that starts at no entry
symbol or at an entry of an index space, as no writer that reads it builds
such an image

### file_name

```mach
pub fun file_name(img: *Image) res[View, Fail]
```

the file name of the path the image is written to, which names the image
where its format records a name, refused when the link states none

### dropped

```mach
pub fun dropped(img: *Image, o: *Object, s: *Symbol, v: View) bool
```

whether the local symbol `s` of `o`, named `v`, is one the image leaves out:
a temporary, of those the image drops

### stack_of

```mach
pub fun stack_of(w: *Writer, sys: *System) Stack
```

what an image `w` builds makes of the sizes of its stack

| Parameter | |
| :--- | :--- |
| `w` | the writer that builds the image |
| `sys` | the system the image runs on |
| **returns** | the writer's answer for an image a loader of the system maps, or for one none does |

### stacks

```mach
pub fun stacks(w: *Writer, img: *Image) err[Fail]
```

whether `w` takes the stack `img` states, refused where the image or its
kind takes no stack size, a commit where the image takes only the reserve,
and a reserve that leaves the end of a laid stack unaligned

### builds

```mach
pub fun builds(w: *Writer, k: *Kind) bool
```

whether `w` builds images of kind `k`

### writer_of

```mach
pub fun writer_of(ws: *Writers, k: *Kind) opt[*Writer]
```

the writer of `ws` that builds images of kind `k`, none where none does

