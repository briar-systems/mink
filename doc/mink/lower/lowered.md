[mink](../README.md) / [lower](README.md) / **lowered**

# mink.lower.lowered

what lowering an object's records adds to the file a format writes

a producer states records, such as line sequences, on the neutral object, and
the format the object is written or linked as lowers them, in its encoding,
into sections of bytes and relocations of those bytes. a lowering builds
this record first, leaving the object as it was, and `apply` then adds it to
the object: its relocations name the object's symbols, its sections'
symbols, or labels, places in the object's own sections, which become local
symbols, so a linker that moves code moves what they compute with it.

Source: [`src/lower/lowered.mach`](../../../src/lower/lowered.mach)

Uses types from [`mink.model.section`](../model/section.md).

| Type | | |
| :--- | :--- | :--- |
| [`Added`](#added) | `rec` | a section a lowering adds |
| [`Aim`](#aim) | `tag` | what a relocation of an added section computes from |
| [`Named`](#named) | `rec` | a local symbol of no type with a name at the start of an added section, as a mapping symbol marks where data starts |
| [`Defined`](#defined) | `rec` | a hidden global symbol named `name` at the start of the added section `section`, which a link binds to the copy it keeps of a section kept once in a group, so every object holding a copy names the one kept |
| [`Fixup`](#fixup) | `rec` | a relocation of an added section |
| [`Lowered`](#lowered) | `rec` | sections: the sections added, in the order a format writes them labels:   the places relocations name, each written as a local symbol fixups:   the relocations of the added sections named:    the named symbols in the added sections defined:  the defined symbols in the added sections lines:    the added section holding the line table, which a relocation of           the object naming the line table is pointed at, none when no           lowering made one |
| [`Mark`](#mark) | `rec` | how much a record held, to give back what a refused lowering added |

| Functions | |
| :--- | :--- |
| [`init`](#init) | an empty lowered record |
| [`is_empty`](#is_empty) | whether nothing was added |
| [`next_section`](#next_section) | the next id `add_section` gives, for fixups written before the section is |
| [`add_section`](#add_section) | add the section `s`, which the record owns from then on, even when adding it is refused |
| [`label`](#label) | a label at `p` |
| [`add_fixup`](#add_fixup) | add the relocation `f` of an added section |
| [`add_named`](#add_named) | a symbol named `name` at the start of the added section `s` |
| [`add_defined`](#add_defined) | a defined symbol named `name` at the start of the added section `s`, its index, which a fixup aims at by Aim.defined |
| [`section_at`](#section_at) | the added section `id` names, which must be one of `l` |
| [`label_at`](#label_at) | the label `id` names, which must be one of `l` |
| [`fixup_at`](#fixup_at) | the relocation `id` names, which must be one of `l` |
| [`mark`](#mark-1) | how much `l` holds now, for `truncate` to give back what is added after |
| [`truncate`](#truncate) | give back everything added since `mark` read `m`, each dropped section's bytes with it, so the record holds what it held then |
| [`apply`](#apply) | add what `l` holds to `o`: each section as a section of `o`, one kept with a leader in an associative group of its own name that the leader leads, one with an owner owned by it, one kept once in a group of its signature a link keeps one copy of, each label as a local symbol with no name at its place, each named symbol as a local symbol of no type at its section's start, each defined symbol as a hidden global symbol of no type there, a section symbol with no name, which a format names as it names a section's symbol, for each added section a fixup aims at and each section of `o` one aims at that has none, and each fixup as a relocation of its section naming those symbols |
| [`dnit`](#dnit) | give back every section's bytes and the tables, reporting the first refusal |

---

## Types

### Added

```mach
pub rec Added {
    name:        str;
    kind:        *mink.model.section.Kind;
    flags:       mink.model.section.Flags;
    align:       u64;
    disposition: *mink.model.section.Disposition;
    bytes:       Sink;
    leader:      opt[Id[Section]];
    owner:       opt[Id[Section]];
    once:        opt[Id[Name]];
}
```

a section a lowering adds

| Field | Type | |
| :--- | :--- | :--- |
| `name` | `str` | its name, static |
| `kind` | `*mink.model.section.Kind` | its kind |
| `flags` | `mink.model.section.Flags` | its flags |
| `align` | `u64` | its alignment |
| `disposition` | `*mink.model.section.Disposition` | how garbage collection treats it |
| `bytes` | `Sink` | its contents, owned by the record |
| `leader` | `opt[Id[Section]]` | the section of the object it is kept with, as unwind data of a function in a group is, none for a section kept on its own |
| `owner` | `opt[Id[Section]]` | the section of the object it lives exactly while, which each format ties it to its own way, none for a section of no owner |
| `once` | `opt[Id[Name]]` | the signature of a group of its own that a link keeps one copy of among every object's groups of that signature, none for a section in no such group |

### Aim

```mach
pub tag Aim: u8 {
    label:   Id[Place];
    symbol:  Id[Symbol];
    section: Id[Section];
    added:   Id[Added];
    defined: u32;
}
```

what a relocation of an added section computes from

| Case | Payload | |
| :--- | :--- | :--- |
| `label` | `Id[Place]` | a label, a place in the object's own sections |
| `symbol` | `Id[Symbol]` | a symbol of the object, as a handler routine another object defines |
| `section` | `Id[Section]` | the symbol of a section of the object, at its start |
| `added` | `Id[Added]` | the symbol of an added section, at its start |
| `defined` | `u32` | a defined symbol of the record, by its index |

### Named

```mach
pub rec Named {
    section: Id[Added];
    name:    str;
}
```

a local symbol of no type with a name at the start of an added section, as
a mapping symbol marks where data starts

### Defined

```mach
pub rec Defined {
    section: Id[Added];
    name:    Id[Name];
}
```

a hidden global symbol named `name` at the start of the added section
`section`, which a link binds to the copy it keeps of a section kept once in
a group, so every object holding a copy names the one kept

### Fixup

```mach
pub rec Fixup {
    section: Id[Added];
    offset:  u64;
    kind:    *Kind;
    target:  Aim;
    minus:   opt[Aim];
    addend:  i64;
}
```

a relocation of an added section

| Field | Type | |
| :--- | :--- | :--- |
| `section` | `Id[Added]` | the added section it patches |
| `offset` | `u64` | the place within it |
| `kind` | `*Kind` | what it computes |
| `target` | `Aim` | what it computes from |
| `minus` | `opt[Aim]` | what is subtracted, for a difference kind |
| `addend` | `i64` | the addend |

### Lowered

```mach
pub rec Lowered {
    sections: Table[Added];
    labels:   Table[Place];
    fixups:   Table[Fixup];
    named:    Vector[Named];
    defined:  Vector[Defined];
    lines:    opt[Id[Added]];
}
```

sections: the sections added, in the order a format writes them
labels:   the places relocations name, each written as a local symbol
fixups:   the relocations of the added sections
named:    the named symbols in the added sections
defined:  the defined symbols in the added sections
lines:    the added section holding the line table, which a relocation of
          the object naming the line table is pointed at, none when no
          lowering made one

### Mark

```mach
pub rec Mark {
    sections: usize;
    labels:   usize;
    fixups:   usize;
    named:    usize;
    defined:  usize;
}
```

how much a record held, to give back what a refused lowering added

## Functions

### init

```mach
pub fun init(a: *std.allocator.Allocator) Lowered
```

an empty lowered record

| Parameter | |
| :--- | :--- |
| `a` | the allocator its tables are held in |
| **returns** | the record, owned by the caller and freed with dnit |

### is_empty

```mach
pub fun is_empty(l: *Lowered) bool
```

whether nothing was added

### next_section

```mach
pub fun next_section(l: *Lowered) Id[Added]
```

the next id `add_section` gives, for fixups written before the section is

### add_section

```mach
pub fun add_section(l: *Lowered, s: Added) res[Id[Added], Fail]
```

add the section `s`, which the record owns from then on, even when adding it
is refused

### label

```mach
pub fun label(l: *Lowered, p: Place) res[Id[Place], Fail]
```

a label at `p`

### add_fixup

```mach
pub fun add_fixup(l: *Lowered, f: Fixup) res[Id[Fixup], Fail]
```

add the relocation `f` of an added section

| Parameter | |
| :--- | :--- |
| `l` | the record |
| `f` | the relocation |
| **returns** | its id, or the allocator's failure |

### add_named

```mach
pub fun add_named(l: *Lowered, s: Id[Added], name: str) err[Fail]
```

a symbol named `name` at the start of the added section `s`

### add_defined

```mach
pub fun add_defined(l: *Lowered, s: Id[Added], name: Id[Name]) res[u32, Fail]
```

a defined symbol named `name` at the start of the added section `s`, its
index, which a fixup aims at by Aim.defined

### section_at

```mach
pub fun section_at(l: *Lowered, id: Id[Added]) *Added
```

the added section `id` names, which must be one of `l`

### label_at

```mach
pub fun label_at(l: *Lowered, id: Id[Place]) *Place
```

the label `id` names, which must be one of `l`

### fixup_at

```mach
pub fun fixup_at(l: *Lowered, id: Id[Fixup]) *Fixup
```

the relocation `id` names, which must be one of `l`

### mark

```mach
pub fun mark(l: *Lowered) Mark
```

how much `l` holds now, for `truncate` to give back what is added after

### truncate

```mach
pub fun truncate(l: *Lowered, m: Mark)
```

give back everything added since `mark` read `m`, each dropped section's
bytes with it, so the record holds what it held then. a truncate undoes a
refused lowering, which reports that refusal, so a refused release of the
dropped bytes goes unreported

### apply

```mach
pub fun apply(o: *Object, l: *Lowered) err[Fail]
```

add what `l` holds to `o`: each section as a section of `o`, one kept with a
leader in an associative group of its own name that the leader leads, one
with an owner owned by it, one kept once in a group of its signature a link
keeps one copy of, each label as a local symbol with no name at its place,
each named symbol as a local symbol of no type at its section's start, each
defined symbol as a hidden global symbol of no type there, a section symbol
with no name, which a format names as it names a section's symbol, for each
added section a fixup aims at and each section of `o` one aims at that has
none, and each fixup as a relocation of its section naming those symbols. each
relocation of `o` naming the line table then names the symbol of the added
section `lines` holds, refused when there is none: malformed for an object
with no line sequences and unsupported for lines lowered to a form with no
line table. a refusal leaves `o` as it was, and an empty record adds
nothing

### dnit

```mach
pub fun dnit(l: *Lowered) err[Fail]
```

give back every section's bytes and the tables, reporting the first refusal

