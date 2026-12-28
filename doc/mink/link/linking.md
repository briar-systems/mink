[mink](../README.md) / [link](README.md) / **linking**

# mink.link.linking

how a format links: the one row the link's table of formats holds for each
format it builds images of

a link phase reads what the output format's row states and never asks which
format it is. the row names how the format's linker searches archives, its
resolution hooks, how it resolves an undefined weak reference, how it lays
an image out and binds it, whether it collects what nothing reaches, which
libraries its image loads, how settle combines the facts its objects carry,
the image writer, the table declarers and the measures of the tables they
measure, how it takes the sections that are not image content, the inputs
the link makes for it, what reruns its layout, the symbols it defines at
places of its layout and the code templates it writes.

Source: [`src/link/linking.mach`](../../../src/link/linking.mach)

Uses types from [`mink.catalog.merge`](../catalog/merge.md), [`mink.link.boundary`](boundary.md), [`mink.link.collect`](collect.md), [`mink.link.consume`](consume.md), [`mink.link.dynamic`](dynamic.md), [`mink.link.fold`](fold.md), [`mink.link.resolve`](resolve.md), [`mink.link.share`](share.md), [`mink.link.synthesizer`](synthesizer.md), [`mink.link.template`](template.md).

| Type | | |
| :--- | :--- | :--- |
| [`Caps`](#caps) | `def` | what a format's link does that a phase asks of it |
| [`Synthesizers`](#synthesizers) | `rec` | the rows the link makes inputs with, each running at its stage |
| [`Measured`](#measured) | `rec` | what one measure reads from the laid out image |
| [`Planner`](#planner) | `rec` | what a format's measures and writer read besides the image, derived once from the link's records before any table is measured |
| [`Measures`](#measures) | `rec` | the measures of a format, at most one per key |
| [`Linking`](#linking) | `rec` | caps:         the link capabilities the format declares search:       how its linker searches archives, and whether a common               definition pulls an archive member that defines its name as               data hooks:        its resolution rules weak:         how it resolves an undefined weak reference folds:        the sections that may fold and how two are decided equal layout:       how its images are laid out, none for a format that never               lays one out tails:        merged strings share the tail of a longer string ending in               the same elements, unless the options state otherwise collects:     sections nothing reaches from the roots are left out of the               image, unless the options state otherwise exports:      the output kinds, by their capabilities, whose image exports               the definitions its inputs choose, each a root of collection:               by directive where the caps say so, else by visibility dynamic:      its dynamic linking rules maker:        what lists the references its linker makes itself, none for               a format whose linker makes none loads_all:    its image loads every library the link takes, rather than               only those a reference binds to runtime:      the prefix of a loader name the loader resolves through the               image's runtime search paths, as Mach-O's `@rpath/`, nil               for a format whose loader names have none facts:        how settle combines the facts its objects carry writers:      its image writers, by the output kinds each builds declarers:    the rows that declare the tables its images hold measures:     the measures its measured tables are sized by planner:      what plans its tables before they are measured, none for a               format whose measures plan nothing uses:         how it takes each section that is not image content synthesizers: the inputs the link makes for it participants: what reruns its layout until nothing moves bounds:       the symbols it defines at places of its layout calls:        the functions its loader calls by name, each a root parts:        the sections whose contributions are parts of one body of code,               which are all kept and never fold, none for a format with none superseding:  what states the functions whose call frame record another of               its tables supersedes, none for a format that states none leaving:      the sections its images leave out beyond the excluded ones               every image does, none for a format whose images leave no               others out sharing:      how the format shares a space's entries, none where it shares               no space's templates:    the code templates it writes, per architecture, none for a               format that writes none delaying:     how its images load a library on the first call into it, none               for a format whose images load every library at start apart:        the sections a relocatable output keeps apart, none for a               format with none features:     the features its objects state by symbols, which a relocatable               output merges |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `INDEXED_LAYOUT` | `Caps` | `0x1` | the format lays an image out by index rather than by address, as a wasm module's function, table, memory and global spaces are, so the assign phase gives each definition its index |
| `WEAK_STUBS` | `Caps` | `0x2` | the format defines a stub that traps for an import of a weak reference nothing defines, so the image imports nothing for it |
| `DIRECTED_EXPORTS` | `Caps` | `0x4` | an image exports the definitions its inputs' export directives name, by the names they state, rather than every definition its visibility shows, as a PE DLL and a wasm module do |
| `SHARED_CIES` | `Caps` | `0x8` | identical CIEs of the inputs are kept once, the FDEs naming the rest pointed at the one kept |
| `UNBROKEN_FRAMES` | `Caps` | `0x10` | the unwind records of an image run unbroken from the start of their output section to any terminator, which only its end holds, as a zero length ends the table for whoever walks it |
| `ONE_DEFINITION` | `Caps` | `0x20` | the image holds one definition of each name: a definition that lost every name it has takes no index, its uses reach the definition that beat it and the image leaves it out whole, as a wasm module built entry by entry does, and a SPIR-V module, where two definitions of one id are invalid |
| `IMPORT_MODULES` | `Caps` | `0x40` | an import names the module its host supplies it from, as a wasm module's does, so a claim may name the module a symbol is imported from |

## Types

### Caps

```mach
pub def Caps: u64
```

what a format's link does that a phase asks of it

### Synthesizers

```mach
pub rec Synthesizers {
    rows:  **mink.link.synthesizer.Row;
    count: usize;
}
```

the rows the link makes inputs with, each running at its stage

### Measured

```mach
pub rec Measured {
    key:     *Measure;
    measure: fun(*Image) res[u64, Fail];
}
```

what one measure reads from the laid out image

| Field | Type | |
| :--- | :--- | :--- |
| `key` | `*Measure` | the measure a measured table names |
| `measure` | `fun(*Image) res[u64, Fail]` | the table's size in the image `img`, whose relocated bytes are not made yet |

### Planner

```mach
pub rec Planner {
    make: fun(*Image) res[ptr, Fail];
    free: fun(*std.allocator.Allocator, ptr) err[Fail];
}
```

what a format's measures and writer read besides the image, derived once
from the link's records before any table is measured

| Field | Type | |
| :--- | :--- | :--- |
| `make` | `fun(*Image) res[ptr, Fail]` | the record of the image `img`, on the heap of its inputs' allocator |
| `free` | `fun(*std.allocator.Allocator, ptr) err[Fail]` | release a record make returned |

### Measures

```mach
pub rec Measures {
    rows:  *Measured;
    count: usize;
}
```

the measures of a format, at most one per key

### Linking

```mach
pub rec Linking {
    caps:         Caps;
    search:       mink.link.resolve.Caps;
    hooks:        *Hooks;
    weak:         Weak;
    folds:        mink.link.fold.Rules;
    layout:       opt[*Rules];
    tails:        bool;
    collects:     bool;
    exports:      Axis;
    dynamic:      *mink.link.dynamic.Rules;
    maker:        opt[*mink.link.dynamic.Maker];
    loads_all:    bool;
    runtime:      str;
    facts:        *mink.catalog.merge.Rules;
    writers:      Writers;
    declarers:    Declarers;
    measures:     Measures;
    planner:      opt[*Planner];
    uses:         mink.link.consume.Uses;
    synthesizers: Synthesizers;
    participants: Participants;
    bounds:       mink.link.boundary.Bounds;
    calls:        mink.link.collect.Calls;
    parts:        mink.link.collect.Parts;
    superseding:  opt[*mink.link.collect.Superseding];
    leaving:      opt[*mink.link.collect.Leaving];
    sharing:      opt[*mink.link.share.Sharing];
    templates:    mink.link.template.Sets;
    delaying:     opt[*mink.link.resolve.Delaying];
    apart:        opt[*Unmerged];
    features:     Features;
}
```

caps:         the link capabilities the format declares
search:       how its linker searches archives, and whether a common
              definition pulls an archive member that defines its name as
              data
hooks:        its resolution rules
weak:         how it resolves an undefined weak reference
folds:        the sections that may fold and how two are decided equal
layout:       how its images are laid out, none for a format that never
              lays one out
tails:        merged strings share the tail of a longer string ending in
              the same elements, unless the options state otherwise
collects:     sections nothing reaches from the roots are left out of the
              image, unless the options state otherwise
exports:      the output kinds, by their capabilities, whose image exports
              the definitions its inputs choose, each a root of collection:
              by directive where the caps say so, else by visibility
dynamic:      its dynamic linking rules
maker:        what lists the references its linker makes itself, none for
              a format whose linker makes none
loads_all:    its image loads every library the link takes, rather than
              only those a reference binds to
runtime:      the prefix of a loader name the loader resolves through the
              image's runtime search paths, as Mach-O's `@rpath/`, nil
              for a format whose loader names have none
facts:        how settle combines the facts its objects carry
writers:      its image writers, by the output kinds each builds
declarers:    the rows that declare the tables its images hold
measures:     the measures its measured tables are sized by
planner:      what plans its tables before they are measured, none for a
              format whose measures plan nothing
uses:         how it takes each section that is not image content
synthesizers: the inputs the link makes for it
participants: what reruns its layout until nothing moves
bounds:       the symbols it defines at places of its layout
calls:        the functions its loader calls by name, each a root
parts:        the sections whose contributions are parts of one body of code,
              which are all kept and never fold, none for a format with none
superseding:  what states the functions whose call frame record another of
              its tables supersedes, none for a format that states none
leaving:      the sections its images leave out beyond the excluded ones
              every image does, none for a format whose images leave no
              others out
sharing:      how the format shares a space's entries, none where it shares
              no space's
templates:    the code templates it writes, per architecture, none for a
              format that writes none
delaying:     how its images load a library on the first call into it, none
              for a format whose images load every library at start
apart:        the sections a relocatable output keeps apart, none for a
              format with none
features:     the features its objects state by symbols, which a relocatable
              output merges

