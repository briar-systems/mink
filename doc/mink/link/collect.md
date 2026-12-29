[mink](../README.md) / [link](README.md) / **collect**

# mink.link.collect

the garbage collection phase: only what is reachable from the roots survives

a section whose kind's use is not image content is never placed, as settle
took it, and one whose use marks is cut by its disposition and marked through
like a placed one, so its live records keep what they name, while collection
never reports it as kept. a link whose format shares CIEs keeps one of each
set of identical live CIEs and points their FDEs at it, and one whose image
runs its records unbroken keeps a terminator only where no record follows it.
every section a link places starts from the disposition its format chose for
it, a row: kept whole, one atom, one atom per defined symbol, living with the
section it belongs to, or cut into unwind records living with the functions
they describe. a disposition that cannot be honoured falls back to the row it
names. the roots are the entry, the names the caller keeps, the functions the
format's loader calls by name, the atom every retained symbol reaches, every
exported definition of an output that exports, every definition a shared
library binds to the image, every section whose flags or roles retain it, and
every section of debug information that does not live with another section,
as nothing can reach one: its relocations into dropped code are left dead. a
link that does not collect also roots every atom that lives through nothing
else, so only a group copy resolution discarded and what lives through one
are left out. marking walks relocations from live atoms, except those of
debug information, which only describes code. an atom of a section that
supports what it names is marked once something it refers to is live, and
marking goes on from it. an image that keeps no unwind
records leaves out every section whose kind unwinds, whatever reaches it. a
bridge keeps its thunk as its role says: an entry thunk lives once the
section of the function it enters does, and an exit thunk lives once the
callee it leaves for binds to a shared library, as the import's check leaves
through it. the output is the sections that survived, their live atoms and
the ranges each dropped atom leaves, and the sections it left out.

Source: [`src/link/collect.mach`](../../../src/link/collect.mach)

Uses types from [`mink.link.resolve`](resolve.md).

| Type | | |
| :--- | :--- | :--- |
| [`In`](#in) | `rec` | names:       the link's names kind:        the output kind, whose capabilities say what is a root entry:       the entry symbol, a root, nil where the link has none keep:        the names the caller asks to keep keep_count:  how many calls:       the functions the format's loader calls by name, each a root              of an output its row holds for parts:       the sections whose contributions are parts of one body of code,              each a root delaying:    how the format's image loads a library on the first call into              it, whose binder is a root of a link that delays a library collects:    sections nothing reaches from the roots are left out |
| [`Called`](#called) | `rec` | a function a format's loader calls by name in an output whose kind's capabilities `output` holds, as an ELF loader calls the function DT_INIT names at start |
| [`Calls`](#calls) | `rec` | the functions a format's loader calls by name |
| [`Parts`](#parts) | `rec` | the sections, by name, whose contributions are the parts of one body of code laid end to end in link order, control running on from each part into the next, so every part is kept and none stands in for another |
| [`Leaving`](#leaving) | `rec` | the input sections a format's image leaves out whatever reaches them, as a PE image leaves out the CodeView sections a program database holds: those whose flags `flags` holds and whose stated name starts with `named`, any name where it is nil, in an output whose kind's capabilities `output` holds |
| [`Superseding`](#superseding) | `rec` | what a format states of the functions whose call frame record another of its tables supersedes, as a Mach-O __compact_unwind entry whose encoding does not defer to DWARF supersedes the function's FDE |
| [`Ref`](#ref) | `rec` | a section of an input |
| [`Fold`](#fold) | `rec` | an atom folded into another |
| [`Folded`](#folded) | `rec` | folds: every atom folded, by its input, then its section, then its start |
| [`Kept`](#kept) | `rec` | a place of the atom kept for a folded one |
| [`Range`](#range) | `rec` | the bytes from start up to end of a section |
| [`Framing`](#framing) | `rec` | a kept FDE and the field that names its CIE by the distance back to it, which the link restates once both are laid out, since dropping a record between them moves one against the other |
| [`Tail`](#tail) | `rec` | a section of unwind records as collection left it |
| [`Cited`](#cited) | `rec` | the CIE an FDE names |
| [`Record`](#record) | `rec` | a live record of an unwind table that says how the code of an atom unwinds, as an FDE, a compact unwind entry or a function table entry does |
| [`Live`](#live) | `rec` | kept:      every section that survived, in input order collected: every section the link would place that collection left out,            in input order atoms:     every live atom that holds bytes dropped:   every byte range a dropped atom leaves, those of one section            together and in order of start frames:    every kept FDE tails:     per kept section of records, in input order, where its records            end, for an image that runs them unbroken unread:    every kept section of an image cut into records by its format            that was kept whole, so its FDEs are not among `frames` records:   every live record of the code of an atom, by input, then section,            then start, for a caller that reads what describes the code imports:   per link name, whether a live relocation names it and reaches            nothing the link places, as an import: an import the link keeps            exactly when it is named here (`imported`) reached:   per link name, whether a relocation of a live atom of a placed            or marked section names it by either operand, debug            information's too, or            a root names it, so a name the link defines itself is kept            exactly when it is named here (resolve.unreached) referred:  per undefined reference of the resolution, in its order, whether            a live relocation of its input names it, which resolve.judge            refuses, a reference only collected code makes being dropped |

| Functions | |
| :--- | :--- |
| [`part`](#part) | whether the section `s` of `o` contributes a part to a body `p` names |
| [`folds_init`](#folds_init) | an empty fold result, which the fold phase fills, whose folds allocate in `a` |
| [`kept_at`](#kept_at) | the place a place `offset` of the section `at` reaches when it lies in a folded atom, or at the end of one that ends its section |
| [`folds_dnit`](#folds_dnit) | release the folds of a fold result |
| [`init`](#init) | an empty live record whose storage is drawn from `a` |
| [`run`](#run) | collect the inputs of `in` from its roots, filling `out` with what is kept and what is left out |
| [`adopt`](#adopt) | keep whole every section of image content of the inputs `made` appended after collection, which were made from what survived and are not collected again |
| [`dnit`](#dnit) | give back the storage of `l` |
| [`imported`](#imported) | whether a live relocation names the link name `name` and reaches nothing the link places, so the import that stands for it is kept |

---

## Types

### In

```mach
pub rec In {
    inputs:      *Inputs;
    names:       *Interner;
    resolved:    *Resolved;
    kind:        *Kind;
    entry:       str;
    keep:        *str;
    keep_count:  usize;
    calls:       Calls;
    parts:       Parts;
    delaying:    opt[*mink.link.resolve.Delaying];
    collects:    bool;
    superseding: opt[*Superseding];
    leaving:     opt[*Leaving];
    exports:     bool;
    directed:    bool;
    interposes:  bool;
    shares:      bool;
    unbroken:    bool;
    unwinds:     bool;
    describes:   bool;
    folded:      *Folded;
}
```

names:       the link's names
kind:        the output kind, whose capabilities say what is a root
entry:       the entry symbol, a root, nil where the link has none
keep:        the names the caller asks to keep
keep_count:  how many
calls:       the functions the format's loader calls by name, each a root
             of an output its row holds for
parts:       the sections whose contributions are parts of one body of code,
             each a root
delaying:    how the format's image loads a library on the first call into
             it, whose binder is a root of a link that delays a library
collects:    sections nothing reaches from the roots are left out. a link
             that does not collect keeps every section it places, all but
             what is always left out: a group copy resolution discarded, a
             section depending on one, an unwind record of a function in one
             and the unwind data only such records name
superseding: what states the functions whose frame record another table
             supersedes, none for a format that states none
leaving:     the sections the format's image leaves out beyond the excluded
             ones every image does, none for a format whose image leaves
             no others out
exports:     the image exports the definitions its format's link chooses,
             each a root
directed:    the format's link exports the definitions export directives
             name rather than those their visibility shows
interposes:  one image's definition preempts another's of the same name
shares:      identical CIEs of the inputs are kept once
unbroken:    the image's unwind records run unbroken up to any terminator
unwinds:     the image keeps the inputs' unwind records. without them it
             leaves out every section whose kind unwinds, so it builds no
             table from them
describes:   the caller reads what describes the live code (`Live.records`)
folded:      the atoms the fold phase folded, none before it runs. a
             folded atom never lives, nor does what lives through it, and a
             reference into it reaches the same place of the atom kept for
             it, but for an unwind record's or a description's naming of
             the code it describes

### Called

```mach
pub rec Called {
    name:   str;
    output: Axis;
}
```

a function a format's loader calls by name in an output whose kind's
capabilities `output` holds, as an ELF loader calls the function DT_INIT
names at start

### Calls

```mach
pub rec Calls {
    rows:  **Called;
    count: usize;
}
```

the functions a format's loader calls by name

### Parts

```mach
pub rec Parts {
    names: *str;
    count: usize;
}
```

the sections, by name, whose contributions are the parts of one body of
code laid end to end in link order, control running on from each part into
the next, so every part is kept and none stands in for another

| Field | Type | |
| :--- | :--- | :--- |
| `names` | `*str` | the names of the sections, one per body |
| `count` | `usize` | how many there are |

### Leaving

```mach
pub rec Leaving {
    flags:  Axis;
    named:  str;
    output: Axis;
}
```

the input sections a format's image leaves out whatever reaches them, as a
PE image leaves out the CodeView sections a program database holds: those
whose flags `flags` holds and whose stated name starts with `named`, any
name where it is nil, in an output whose kind's capabilities `output`
holds. none is placed and none of their relocations is applied

### Superseding

```mach
pub rec Superseding {
    superseded: fun(*Object, *Table[Place]) err[Fail];
}
```

what a format states of the functions whose call frame record another of
its tables supersedes, as a Mach-O __compact_unwind entry whose encoding
does not defer to DWARF supersedes the function's FDE. the record of such a
function is never kept, whatever keeps its function

| Field | Type | |
| :--- | :--- | :--- |
| `superseded` | `fun(*Object, *Table[Place]) err[Fail]` | push onto `out` the place of each function of `o` whose record another table supersedes, in any order |

### Ref

```mach
pub rec Ref {
    input:   Id[Input];
    section: Id[Section];
}
```

a section of an input

### Fold

```mach
pub rec Fold {
    folded: Range;
    kept:   Range;
    last:   bool;
}
```

an atom folded into another

| Field | Type | |
| :--- | :--- | :--- |
| `folded` | `Range` | the atom no longer laid out |
| `kept` | `Range` | the atom every reference to it reaches instead, at the same offset from its start |
| `last` | `bool` | the folded atom ends its section, so the place at its end, which a record of its code may name, is one of its own |

### Folded

```mach
pub rec Folded {
    folds: Vector[Fold];
}
```

folds: every atom folded, by its input, then its section, then its start

### Kept

```mach
pub rec Kept {
    at:     Ref;
    offset: u64;
}
```

a place of the atom kept for a folded one

| Field | Type | |
| :--- | :--- | :--- |
| `at` | `Ref` | the section of the kept atom |
| `offset` | `u64` | the place within that section |

### Range

```mach
pub rec Range {
    at:    Ref;
    start: u64;
    end:   u64;
}
```

the bytes from start up to end of a section

### Framing

```mach
pub rec Framing {
    at:    Ref;
    start: u64;
    field: u64;
    holds: Ref;
    cie:   u64;
}
```

a kept FDE and the field that names its CIE by the distance back to it,
which the link restates once both are laid out, since dropping a record
between them moves one against the other

| Field | Type | |
| :--- | :--- | :--- |
| `at` | `Ref` | the section holding the FDE |
| `start` | `u64` | the offset of the FDE |
| `field` | `u64` | the offset of the field |
| `holds` | `Ref` | the section holding the CIE it names, which sharing may have moved to another input's |
| `cie` | `u64` | the offset of that CIE |

### Tail

```mach
pub rec Tail {
    at:   Ref;
    last: opt[u64];
}
```

a section of unwind records as collection left it

| Field | Type | |
| :--- | :--- | :--- |
| `at` | `Ref` | the section |
| `last` | `opt[u64]` | the offset of its last record, none where a terminator is all it keeps |

### Cited

```mach
pub rec Cited {
    field: u64;
    cie:   Range;
}
```

the CIE an FDE names

| Field | Type | |
| :--- | :--- | :--- |
| `field` | `u64` | the offset, in the FDE's section, of the field naming it by a distance back |
| `cie` | `Range` | the CIE |

### Record

```mach
pub rec Record {
    at:     Range;
    field:  u64;
    code:   Ref;
    offset: u64;
    names:  opt[Cited];
}
```

a live record of an unwind table that says how the code of an atom unwinds,
as an FDE, a compact unwind entry or a function table entry does

| Field | Type | |
| :--- | :--- | :--- |
| `at` | `Range` | the record |
| `field` | `u64` | the offset, in its section, of the relocation naming the code |
| `code` | `Ref` | the section of the code |
| `offset` | `u64` | where in that section the code it names starts |
| `names` | `opt[Cited]` | the CIE it names, none for a record of another kind |

### Live

```mach
pub rec Live {
    kept:      Vector[Ref];
    collected: Vector[Ref];
    atoms:     Vector[Range];
    dropped:   Vector[Range];
    frames:    Vector[Framing];
    tails:     Vector[Tail];
    unread:    Vector[Ref];
    records:   Vector[Record];
    imports:   Vector[bool];
    reached:   Vector[bool];
    referred:  Vector[bool];
}
```

kept:      every section that survived, in input order
collected: every section the link would place that collection left out,
           in input order
atoms:     every live atom that holds bytes
dropped:   every byte range a dropped atom leaves, those of one section
           together and in order of start
frames:    every kept FDE
tails:     per kept section of records, in input order, where its records
           end, for an image that runs them unbroken
unread:    every kept section of an image cut into records by its format
           that was kept whole, so its FDEs are not among `frames`
records:   every live record of the code of an atom, by input, then section,
           then start, for a caller that reads what describes the code
imports:   per link name, whether a live relocation names it and reaches
           nothing the link places, as an import: an import the link keeps
           exactly when it is named here (`imported`)
reached:   per link name, whether a relocation of a live atom of a placed
           or marked section names it by either operand, debug
           information's too, or
           a root names it, so a name the link defines itself is kept
           exactly when it is named here (resolve.unreached)
referred:  per undefined reference of the resolution, in its order, whether
           a live relocation of its input names it, which resolve.judge
           refuses, a reference only collected code makes being dropped

## Functions

### part

```mach
pub fun part(p: *Parts, o: *Object, s: *Section) bool
```

whether the section `s` of `o` contributes a part to a body `p` names

| Parameter | |
| :--- | :--- |
| `p` | the sections that hold parts |
| `o` | the object |
| `s` | a section of it |
| **returns** | whether its name is one of those |

### folds_init

```mach
pub fun folds_init(a: *std.allocator.Allocator) Folded
```

an empty fold result, which the fold phase fills, whose folds allocate in `a`

| Parameter | |
| :--- | :--- |
| `a` | the allocator the folds take |
| **returns** | the empty result, which the caller releases with dnit |

### kept_at

```mach
pub fun kept_at(f: *Folded, at: Ref, offset: u64) opt[Kept]
```

the place a place `offset` of the section `at` reaches when it lies in a
folded atom, or at the end of one that ends its section

| Parameter | |
| :--- | :--- |
| `f` | the folds |
| `at` | the section |
| `offset` | the place within it |
| **returns** | the same offset from the start of the atom kept for the folded one, none when no folded atom holds the place |

### folds_dnit

```mach
pub fun folds_dnit(f: *Folded) err[Fail]
```

release the folds of a fold result

| Parameter | |
| :--- | :--- |
| `f` | the result, made by init |
| **returns** | the failure releasing them, if any |

### init

```mach
pub fun init(a: *std.allocator.Allocator) Live
```

an empty live record whose storage is drawn from `a`

### run

```mach
pub fun run(in: *In, out: *Live) err[Fail]
```

collect the inputs of `in` from its roots, filling `out` with what is kept
and what is left out

| Parameter | |
| :--- | :--- |
| `in` | the inputs, their resolution and the format's rules for what is a root |
| `out` | the record the kept and collected sections, the live and dropped atoms, the frames, tails and imports are written to |
| **returns** | the first failure of collecting, as a malformed input, an internal failure or a refused allocation, else the first failure releasing the phase's own storage |

### adopt

```mach
pub fun adopt(l: *Live, s: *Inputs, made: Appended) err[Fail]
```

keep whole every section of image content of the inputs `made` appended
after collection, which were made from what survived and are not collected
again. each takes
the whole disposition and, holding bytes, one live atom spanning it, as a
section collection kept whole does

### dnit

```mach
pub fun dnit(l: *Live) err[Fail]
```

give back the storage of `l`

| Parameter | |
| :--- | :--- |
| `l` | the record to release |
| **returns** | the first failure releasing any of its tables |

### imported

```mach
pub fun imported(l: *Live, name: Id[Name]) bool
```

whether a live relocation names the link name `name` and reaches nothing the
link places, so the import that stands for it is kept

