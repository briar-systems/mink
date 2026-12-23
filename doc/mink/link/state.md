[mink](../README.md) / [link](README.md) / **state**

# mink.link.state

the link state and the phases that fill it, behind the one entry of a link

`link` takes a link's options and its inputs in the one form a caller names
them in, the requests of mink.link.input in link order, as a tool's command
line and a compiler's driver both state them. it resolves them through the
search, then runs the phases over the sources found, or archives them where
the output kind is an archive. `observed` is the same link told to a watcher
of mink.link.readout: each phase runs in one stage of the readout, a stage
closing when the first phase of the next runs.

one record owns everything a link builds: the input set, the link's names,
each phase's output record and the image's bytes, with the options and the
rows they name. the state is the one link module that holds the registry,
borrowed beside the options: it reads the output format's registration
once, its linking row and the pair of the link's architecture, and hands
each phase what it reads. the resolution view is the resolve and layout
records: where every name is defined, the dynamic imports, the output
sections and where every input section landed. the state is released in one
place by one function, however far the link got, and no phase frees what
another phase built.

the phases run in one fixed order, each a function from one input record to
one output record. the synthesize phase has a row for each moment the link
makes inputs, before resolve, after resolve and after collect, each running
the rows of its stage. a phase that needs capabilities the architecture, the
output format's link or the output kind does not declare is inapplicable and
does not run, so nothing asks which format or architecture a link is for.
layout runs again while a measured table's size changes. every record is
plain data indexed by ids, so a relink can keep the records whose inputs did
not change.

Source: [`src/link/state.mach`](../../../src/link/state.mach)

Uses types from [`mink.catalog.arch`](../catalog/arch.md), [`mink.catalog.output`](../catalog/output.md), [`mink.link.linking`](linking.md), [`mink.link.rows`](rows.md), [`mink.link.template`](template.md), [`mink.reloc.row`](../reloc/row.md).

| Type | | |
| :--- | :--- | :--- |
| [`Need`](#need) | `rec` | what a phase needs to apply |
| [`Phase`](#phase) | `rec` | one phase of a link |
| [`State`](#state) | `rec` | a link under way: what the caller asked for, how the formats answer it, and what each phase has made so far |

| Functions | |
| :--- | :--- |
| [`applies`](#applies) | whether the link of `st` declares everything the phase `p` needs |
| [`link`](#link) | link the `count` requests at `requests` through the formats of `g` in one call, the one entry of a link |
| [`observed`](#observed) | link as `link` does, telling `watcher` each stage of the link as it closes and each item a stage finished, on this thread and in order |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `PHASE_COUNT` | `usize` | `16` | how many phases a link runs |

## Types

### Need

```mach
pub rec Need {
    arch:   mink.catalog.arch.Caps;
    link:   mink.link.linking.Caps;
    output: mink.catalog.output.Caps;
    deny:   mink.catalog.output.Caps;
}
```

what a phase needs to apply

| Field | Type | |
| :--- | :--- | :--- |
| `arch` | `mink.catalog.arch.Caps` | the architecture capabilities |
| `link` | `mink.link.linking.Caps` | the capabilities of the output format's link |
| `output` | `mink.catalog.output.Caps` | the output kind's capabilities |
| `deny` | `mink.catalog.output.Caps` | the output kind's capabilities it applies without, as a phase that builds an image does not run for an object a later link takes |

### Phase

```mach
pub rec Phase {
    name:  str;
    stage: Stage;
    needs: Need;
    run:   fun(*State) err[Fail];
}
```

one phase of a link

| Field | Type | |
| :--- | :--- | :--- |
| `name` | `str` | the phase's spelling in a diagnostic |
| `stage` | `Stage` | the stage of the readout it runs in |
| `needs` | `Need` | what it needs to apply |
| `run` | `fun(*State) err[Fail]` | the phase over the state, from its input record to its output record |

### State

```mach
pub rec State {
    a:            *std.allocator.Allocator;
    options:      Options;
    registry:     *Registry;
    target:       Target;
    registration: *Registration;
    linking:      *Linking;
    writers:      *Writers;
    writer:       opt[*Writer];
    pair:         *Pair;
    templates:    opt[*mink.link.template.Set];
    relocs:       *mink.reloc.row.Lookup;
    rows:         mink.link.rows.Rows;
    entry:        str;
    sources:      *Source;
    count:        usize;
    notes:        *Sink;
    watch:        *Watch;
    claimant:     *Claimant;
    names:        Interner;
    inputs:       Inputs;
    settled:      Settled;
    resolved:     Resolved;
    live:         Live;
    folded:       Folded;
    dynamic:      Dynamic;
    assigned:     Assigned;
    merging:      Pieces;
    reserved:     Reserved;
    placing:      Constraints;
    adjusted:     Adjusted;
    layout:       Layout;
    sites:        Sites;
    relocated:    Relocated;
    image:        Image;
    plan:         ptr;
    output:       Written;
    crew:         Crew;
}
```

a link under way: what the caller asked for, how the formats answer it, and
what each phase has made so far

| Field | Type | |
| :--- | :--- | :--- |
| `a` | `*std.allocator.Allocator` | the allocator everything the link makes takes |
| `options` | `Options` | what the caller stated |
| `registry` | `*Registry` | the formats, borrowed for as long as the state lives |
| `target` | `Target` | what the image is for, as the options describe it |
| `registration` | `*Registration` | the registration of the format whose link builds the image: the output format's, or the one it links as |
| `linking` | `*Linking` | how that format links |
| `writers` | `*Writers` | the output format's image writers |
| `writer` | `opt[*Writer]` | the one of them that builds the output kind, none where none is built |
| `pair` | `*Pair` | what the linking format states for the architecture |
| `templates` | `opt[*mink.link.template.Set]` | the code templates its link writes for the architecture, none where it writes none |
| `relocs` | `*mink.reloc.row.Lookup` | the pair's relocation rows, in the registry's index |
| `rows` | `mink.link.rows.Rows` | the rows each object's relocations are read through: the pair's, and those of the architecture the link's joins |
| `entry` | `str` | the target host's entry symbol for the output kind spelled with the pair's prefix, owned, nil where the options name the entry or the host names none |
| `sources` | `*Source` | what the caller handed over, borrowed |
| `count` | `usize` | how many |
| `notes` | `*Sink` | the caller's sink for what a refusal cannot carry, borrowed |
| `watch` | `*Watch` | the stage the caller's watcher has open, borrowed |
| `claimant` | `*Claimant` | what finds the files the inputs' link claims name, borrowed |
| `names` | `Interner` | the link's names |
| `inputs` | `Inputs` | the gather phase's output, which synthesized inputs join |
| `settled` | `Settled` | the settle phase's output |
| `resolved` | `Resolved` | the resolve phase's output |
| `live` | `Live` | the collect phase's output |
| `folded` | `Folded` | the fold phase's output |
| `dynamic` | `Dynamic` | the dynamic phase's output |
| `assigned` | `Assigned` | the assign phase's output |
| `merging` | `Pieces` | the merge phase's output |
| `reserved` | `Reserved` | the reserve phase's output |
| `placing` | `Constraints` | where the link states its sections go |
| `adjusted` | `Adjusted` | what layout's participants changed of the inputs' bytes |
| `layout` | `Layout` | the layout phase's output |
| `sites` | `Sites` | the loader relocation sites, listed by the layout phase |
| `relocated` | `Relocated` | the relocate phase's output |
| `image` | `Image` | the image record the measures and the writer last read |
| `plan` | `ptr` | what the format's planner made for them, nil before the layout and for a format with none |
| `output` | `Written` | the image's bytes, and its interface file where it has one |
| `crew` | `Crew` | the threads the divisible steps run on, as the options ask |

## Functions

### applies

```mach
pub fun applies(st: *State, p: *Phase) bool
```

whether the link of `st` declares everything the phase `p` needs

### link

```mach
pub fun link(found: *Found, g: *Registry, o: Options, requests: *Request, count: usize, notes: *Sink) res[Written, Fail]
```

link the `count` requests at `requests` through the formats of `g` in one
call, the one entry of a link. the requests are resolved in order to the
sources they name, what the search makes held in `found`, and the sources
linked, or for an output kind that is an archive the files they name are
archived. the image's bytes and its interface file are returned and the
link's report is appended to `notes`, or when the link is refused, what its
refusal cannot carry. the names a refusal carries may be the link's own,
so they are kept in `found` before the link's state is released, and the
refusal holds until `found` is released

### observed

```mach
pub fun observed(found: *Found, g: *Registry, o: Options, requests: *Request, count: usize, notes: *Sink, watcher: *Watcher) res[Written, Fail]
```

link as `link` does, telling `watcher` each stage of the link as it closes
and each item a stage finished, on this thread and in order. a nil watcher
watches nothing, and the link reads no clock for it

