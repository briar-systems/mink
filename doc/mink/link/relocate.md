[mink](../README.md) / [link](README.md) / **relocate**

# mink.link.relocate

the relocate phase: every relocation of a surviving section is applied to
the bytes of the output section it landed in

the bytes of every surviving input section are copied to where layout put
them, the atoms collection dropped cut out, and each kept piece of a merged
section to its place in its group's block. each relocation then finds its row
in the set of the output format and architecture by its neutral kind, takes
its addresses from the layout, the addresses of the GOT slot, PLT entry or
copy its decision reaches, the thread-local anchors and the index of its
target's output section from the records that publish them, the index of its
target from the assign phase where it computes one, and is applied through
the relocation engine. a relocation the loader binds is left alone, one it
moves is patched with its static value, and one whose target lies in dropped
code or has no address in the image is refused, unless it is in debug
information, which only describes code and is left as it is, or given the
tombstone its section, row and image take (`tombstone.of`) where it writes an
absolute address alone, so a consumer skips what it describes. a pair whose
one half is left so leaves its other half as well, as their field holds one
value of both. a relocation to an index space entry takes the entry's index
in the output. a function table slot stands for its target, so a reference
that reaches one takes the slot's address as its target's. an undefined weak
reference resolves by its row or else the format's rule. a reference by a
section symbol names the byte its addend counts to as the format holds it, so
one into a merged section reaches that byte of the copy kept for it. a
relocation of a merged piece is applied only where the piece is kept, the
copy that holds another piece carrying its own.

each slot of a table the format states as holding its target's address is
written with that address, unless the loader binds it, whose image writer
encodes the bind. each entry of a table of code is its role's template,
patched through the pair's relocation rows with its own address and the
address of the entry it lands in. a relocation a layout participant sent
through a veneer reaches the veneer, and each veneer is its table's
template led to where it leads. the address of every loader relocation
site is filled in last.

the padding alignment leaves between two sections of unwind records reads
as a terminator, so the record before it is restated to run across it, its
zero bytes being call frame no-ops.

Source: [`src/link/relocate.mach`](../../../src/link/relocate.mach)

Uses types from [`mink.link.dynamic`](dynamic.md), [`mink.link.template`](template.md), [`mink.model.section`](../model/section.md).

| Type | | |
| :--- | :--- | :--- |
| [`In`](#in) | `rec` | inputs:    the link's inputs, whose relocations are applied resolved:  what each reference binds to reserved:  the tables the link made, whose slots and veneers this phase            writes dynamic:   what each relocation needs, which says whether the loader            applies it assigned:  the index every entry and symbol reaches, which a relocation            that computes an index reads pieces:    the pieces of the merged sections and the copies kept layout:    where every section, table and name landed adjusted:  what layout's participants changed of the inputs' bytes and            relocations kind:      the output kind arch:      the architecture relocs:    the relocation rows of the output pair rows:      the rows each object's relocations are read through templates: the code templates of the output pair, which fill the code            entries, none for a pair with none traits:    the settled traits, which choose each template's form weak:      how the format resolves an undefined weak reference live:      what collection kept, whose kept FDEs name their CIEs sites:     the loader relocation sites, whose addresses this phase fills in crew:      the threads the inputs are patched on |
| [`Dead`](#dead) | `rec` | a debug relocation whose target lies in dropped code or has no address in the image, left as it was or given the tombstone |
| [`Relocated`](#relocated) | `rec` | bytes: the contents of the output sections, relocated, each at its file        offset dead:  the relocations of debug information whose target lies in dropped        code or has no address in the image |

| Functions | |
| :--- | :--- |
| [`init`](#init) | an empty relocated record, before the phase runs |
| [`run`](#run) | copy the surviving bytes to their places and apply every relocation of the surviving sections |
| [`dnit`](#dnit) | release the relocated bytes and the dead relocations |
| [`address_of`](#address_of) | the address in the image of what `aim` names: its definition's, or the place a name the link defines puts it at |

---

## Types

### In

```mach
pub rec In {
    inputs:    *Inputs;
    resolved:  *Resolved;
    reserved:  *Reserved;
    dynamic:   *Dynamic;
    assigned:  *Assigned;
    pieces:    *Pieces;
    layout:    *Layout;
    adjusted:  *Adjusted;
    kind:      *Kind;
    arch:      *Arch;
    relocs:    *Lookup;
    rows:      *Rows;
    templates: opt[*mink.link.template.Set];
    traits:    *Vector[Trait];
    weak:      Weak;
    live:      *Live;
    sites:     *Sites;
    crew:      *Crew;
    notes:     *Sink;
}
```

inputs:    the link's inputs, whose relocations are applied
resolved:  what each reference binds to
reserved:  the tables the link made, whose slots and veneers this phase
           writes
dynamic:   what each relocation needs, which says whether the loader
           applies it
assigned:  the index every entry and symbol reaches, which a relocation
           that computes an index reads
pieces:    the pieces of the merged sections and the copies kept
layout:    where every section, table and name landed
adjusted:  what layout's participants changed of the inputs' bytes and
           relocations
kind:      the output kind
arch:      the architecture
relocs:    the relocation rows of the output pair
rows:      the rows each object's relocations are read through
templates: the code templates of the output pair, which fill the code
           entries, none for a pair with none
traits:    the settled traits, which choose each template's form
weak:      how the format resolves an undefined weak reference
live:      what collection kept, whose kept FDEs name their CIEs
sites:     the loader relocation sites, whose addresses this phase fills in
crew:      the threads the inputs are patched on

### Dead

```mach
pub rec Dead {
    input:   Id[Input];
    section: Id[Section];
    offset:  u64;
    kind:    *mink.model.section.Kind;
}
```

a debug relocation whose target lies in dropped code or has no address in
the image, left as it was or given the tombstone

| Field | Type | |
| :--- | :--- | :--- |
| `input` | `Id[Input]` | the input holding it |
| `section` | `Id[Section]` | the section it patches |
| `offset` | `u64` | its offset in that section |
| `kind` | `*mink.model.section.Kind` | the debug section's kind |

### Relocated

```mach
pub rec Relocated {
    bytes: Vector[u8];
    dead:  Vector[Dead];
}
```

bytes: the contents of the output sections, relocated, each at its file
       offset
dead:  the relocations of debug information whose target lies in dropped
       code or has no address in the image

## Functions

### init

```mach
pub fun init(a: *std.allocator.Allocator) Relocated
```

an empty relocated record, before the phase runs

| Parameter | |
| :--- | :--- |
| `a` | the allocator its bytes grow in |
| **returns** | the record, owned by the caller and released with dnit |

### run

```mach
pub fun run(in: *In, out: *Relocated) err[Fail]
```

copy the surviving bytes to their places and apply every relocation of the
surviving sections. running again starts afresh

### dnit

```mach
pub fun dnit(r: *Relocated) err[Fail]
```

release the relocated bytes and the dead relocations

| Parameter | |
| :--- | :--- |
| `r` | the record |
| **returns** | the first failure releasing them, after both are released |

### address_of

```mach
pub fun address_of(l: *Layout, r: *Resolved, aim: mink.link.dynamic.Aim) opt[u64]
```

the address in the image of what `aim` names: its definition's, or the
place a name the link defines puts it at. none for an aim that names no
place of the image, as an import or a dropped definition

