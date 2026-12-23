[mink](../README.md) / [link](README.md) / **fold**

# mink.link.fold

the fold phase: equal input atoms folded into one

the output format's linking row names the section kinds whose atoms may
fold and how two of them are decided equal, as type and constant
deduplication decides it. an atom is a range collection kept or dropped
whole: a section kept whole is one atom, and a section cut into one atom
per symbol, as a Mach-O object's __text is, folds atom by atom. two atoms
fold when they are of one row and their sections hold the same flags and
alignment, they hold the same size and bytes, their relocation fields
aside, the same constant-time ranges, and the same relocations at the same
offsets, each with the same row and addend and reaching one definition, one
name where the loader may preempt what the image defines, or places in atoms
that fold together at the same offset, and the entries whose definitions
they hold state the same signatures at the same offsets, as a wasm call
checks the type of the function it reaches, a signature of a space the
format shares compared by its class (`share`). so an atom that refers to
another folds once the one it refers to does, however deep the references
nest, and atoms that refer to each other fold together. the phase refines
classes of the candidate atoms until no class splits, a fixed point no order
of the inputs or of their sections changes, and keeps the first atom of each
class in input order.

two atoms of code also unwind alike before they fold. the live unwind
records of each (`collect.Live.records`), an FDE, a compact unwind entry or
a function table entry, take part in the refinement with the CIE an FDE
names and the section of language specific data a record names. each is only
compared: it never folds itself. one names another by its contents, and an
atom outside them names one by its place. code that a section of records the
link could not read describes folds with no other.

an atom of a section the program reads as a run of its contributions, a part
of .init or a section bounded by name, folds with no other.

a section that depends on another, as a decoration does on the id it
decorates, is part of what that section is: two sections fold only when the
sections depending on them fold together one for one, and one with a
dependent that may not fold folds with no other. only a section kept whole
as one atom has dependents or depends on another this way. a format with no
fold rows folds nothing.

a row the format always folds, as a SPIR-V link holds each type once, folds
in every link. an asked row is identical code folding, which folds only as
the link's folding mode asks, and a mode that keeps significance leaves
out every atom whose address is significant, so two different functions
never compare equal. an address is significant when the atom defines an
exported definition, the entry or a name the link keeps, or when an object
takes it as a value. an object that states which of its symbols' addresses
are significant (`object.Object.significance`), as an address significance
table does, is read from that: each symbol it marks is significant where it
is defined. the relocations of every other object are read instead: a
reference of a live section that does not only describe code takes the
address it reaches by any relocation but one that transfers control to it.

Source: [`src/link/fold.mach`](../../../src/link/fold.mach)

Uses types from [`mink.catalog.output`](../catalog/output.md), [`mink.link.dynamic`](dynamic.md), [`mink.model.section`](../model/section.md).

| Type | | |
| :--- | :--- | :--- |
| [`Equality`](#equality) | `tag` | how two atoms of a fold row are decided equal |
| [`Rule`](#rule) | `rec` | the atoms of sections of kind `kind` may fold, decided equal by `equal`, always or, when `asked`, as the link's folding mode asks |
| [`Rules`](#rules) | `rec` | the fold rows of a format, at most one per section kind |
| [`In`](#in) | `rec` | inputs:         the input set resolved:       where every name is defined, which a relocation's target reaches live:           the sections and atoms that survived collection, whose atoms                 alone may fold rows:           the rows each object's relocations are read through, which say                 where a relocation's field lies and what its addend is arch:           the architecture, whose byte order the fields are in rules:          the output format's fold rows folding:        how far the link folds the asked rows names:          the link's names, which the entry and the kept names are found in entry:          the entry symbol, nil for none keep:           the names the link keeps count:          how many exports:        the image exports the definitions its format's link chooses directed:       the format's link exports by directive rather than visibility sharing:        how the format shares a space's entries, which a signature in                 that space is compared by, none where it shares no space's parts:          the sections whose contributions are parts of one body of code dynamic:        the format's dynamic linking rules, which say with the output                 kind whose definitions the loader may preempt kind:           the output kind one_definition: the image holds one definition of each name, so a definition                 its name lost is left out, and no atom of one is kept for another |

| Functions | |
| :--- | :--- |
| [`run`](#run) | fold the atoms that may fold to a fixed point |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `CONTENTS` | `Equality` | `Equality.contents{...}` | atoms are equal by their contents |
| `NONE` | `Rules` | `Rules{...}` | the rows of a format whose sections never fold |

## Types

### Equality

```mach
pub tag Equality: u8 {
    contents;
}
```

how two atoms of a fold row are decided equal

| Case | Payload | |
| :--- | :--- | :--- |
| `contents` |  | by their bytes, flags, alignment and size, their constant-time ranges, and their relocations, each reaching one definition or places in atoms that fold together |

### Rule

```mach
pub rec Rule {
    kind:  *mink.model.section.Kind;
    equal: *Equality;
    asked: bool;
}
```

the atoms of sections of kind `kind` may fold, decided equal by `equal`,
always or, when `asked`, as the link's folding mode asks

### Rules

```mach
pub rec Rules {
    rows:  *Rule;
    count: usize;
}
```

the fold rows of a format, at most one per section kind

### In

```mach
pub rec In {
    inputs:         *Inputs;
    resolved:       *Resolved;
    live:           *Live;
    rows:           *Rows;
    arch:           *Arch;
    rules:          *Rules;
    folding:        *Folding;
    names:          *Interner;
    entry:          str;
    keep:           *str;
    count:          usize;
    exports:        bool;
    directed:       bool;
    sharing:        opt[*Sharing];
    parts:          Parts;
    dynamic:        *mink.link.dynamic.Rules;
    kind:           *mink.catalog.output.Kind;
    one_definition: bool;
}
```

inputs:         the input set
resolved:       where every name is defined, which a relocation's target reaches
live:           the sections and atoms that survived collection, whose atoms
                alone may fold
rows:           the rows each object's relocations are read through, which say
                where a relocation's field lies and what its addend is
arch:           the architecture, whose byte order the fields are in
rules:          the output format's fold rows
folding:        how far the link folds the asked rows
names:          the link's names, which the entry and the kept names are found in
entry:          the entry symbol, nil for none
keep:           the names the link keeps
count:          how many
exports:        the image exports the definitions its format's link chooses
directed:       the format's link exports by directive rather than visibility
sharing:        how the format shares a space's entries, which a signature in
                that space is compared by, none where it shares no space's
parts:          the sections whose contributions are parts of one body of code
dynamic:        the format's dynamic linking rules, which say with the output
                kind whose definitions the loader may preempt
kind:           the output kind
one_definition: the image holds one definition of each name, so a definition
                its name lost is left out, and no atom of one is kept for another

## Functions

### run

```mach
pub fun run(in: *In, out: *Folded) err[Fail]
```

fold the atoms that may fold to a fixed point. running again starts
afresh, and a refusal leaves no fold

