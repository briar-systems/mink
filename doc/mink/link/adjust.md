[mink](../README.md) / [link](README.md) / **adjust**

# mink.link.adjust

what layout participants change of the inputs' bytes and relocations

a participant that relaxes code edits the bytes of input sections and
chooses the forms relocations take, and layout and relocate read what it
recorded: layout cuts what an edit deletes, moving every label after it in
that section, and relocate writes what an edit writes and applies each
relocation as the form chosen for it. an edit that restores the alignment
of the bytes after it, as a padding deletion does, lets layout remove
exactly the range a dropped atom leaves in that section rather than a
multiple of the section's alignment. a participant that lays veneers sends
a relocation whose target lies past its reach through one, and relocate
applies it to the veneer. a participant that drops a form it took, once its
range no longer holds, refuses it for that relocation from then on, so the
passes still settle. every record names the participant that made it,
which restates its own each pass and leaves the others'.

Source: [`src/link/adjust.mach`](../../../src/link/adjust.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Written`](#written) | `rec` | bytes an edit writes, `len` of the record's store from `first` |
| [`Change`](#change) | `tag` | what an edit does at its offset |
| [`Edit`](#edit) | `rec` | an edit of the bytes of an input section |
| [`Choice`](#choice) | `rec` | the form a relocation takes |
| [`Detour`](#detour) | `rec` | a relocation sent through a veneer, which leads on to its target |
| [`Adjusted`](#adjusted) | `rec` | what the layout participants recorded of their changes to the inputs |
| [`Taken`](#taken) | `rec` | the kind a relocation is applied as, the offset of its place, and the form layout rewrote it to, none for none |

| Functions | |
| :--- | :--- |
| [`init`](#init) | an empty record whose vectors allocate from `a` |
| [`edit`](#edit-1) | record the edit `e` |
| [`write`](#write) | record that `by` writes the `len` bytes at `data` at `offset` of the section `at` |
| [`written`](#written-1) | the bytes the write `w` writes |
| [`choose`](#choose) | record that the relocation of `c` takes its form |
| [`refuse`](#refuse) | record that the relocation of `c` never takes its form again |
| [`detour`](#detour-1) | record that the relocation of `d` goes through its veneer |
| [`kind_of`](#kind_of) | the kind the relocation of `c` becomes |
| [`taken`](#taken-1) | how the relocation `rel`, the `r`th of the input `in`, is applied: as the kind of the form chosen for it at the place the form moves it to, or as itself |
| [`seal`](#seal) | order the sections an edit restores alignment in, the forms chosen and refused, and the detours, so restores, choice_of, refused_of and detour_of can find them |
| [`restores`](#restores) | whether an edit restores alignment in the section `at`, the record sealed |
| [`choice_of`](#choice_of) | the form chosen for the relocation `r` of the input `in`, none when it keeps its own, the record sealed |
| [`refused_of`](#refused_of) | whether the form `f` was refused for the relocation `r` of the input `in`, the record sealed |
| [`detour_of`](#detour_of) | the detour of the relocation `r` of the input `in`, none when it goes to its target itself, the record sealed |
| [`same`](#same) | whether the records `by` made in `a` are exactly those of `next`, in order |
| [`restate`](#restate) | replace the records `by` made in `a` with those of `next`, keeping every other participant's |
| [`dnit`](#dnit) | release every vector of `a` |

---

## Types

### Written

```mach
pub rec Written {
    first: usize;
    len:   usize;
}
```

bytes an edit writes, `len` of the record's store from `first`

### Change

```mach
pub tag Change: u8 {
    write:  Written;
    delete: u64;
}
```

what an edit does at its offset

| Case | Payload | |
| :--- | :--- | :--- |
| `write` | `Written` | writes bytes over the section's |
| `delete` | `u64` | deletes this many bytes, so the bytes after move back |

### Edit

```mach
pub rec Edit {
    by:       str;
    at:       Ref;
    offset:   u64;
    change:   Change;
    restores: bool;
}
```

an edit of the bytes of an input section

| Field | Type | |
| :--- | :--- | :--- |
| `by` | `str` | the participant that made it, by name |
| `at` | `Ref` | the section |
| `offset` | `u64` | where in it the edit applies |
| `change` | `Change` | what it does there |
| `restores` | `bool` | the edit restores the alignment of the bytes after it |

### Choice

```mach
pub rec Choice {
    by:      str;
    input:   Id[Input];
    reloc:   Id[Reloc];
    rewrite: *Rewrite;
    nth:     u8;
}
```

the form a relocation takes

| Field | Type | |
| :--- | :--- | :--- |
| `by` | `str` | the participant that chose it, by name |
| `input` | `Id[Input]` | the input holding the relocation |
| `reloc` | `Id[Reloc]` | the relocation |
| `rewrite` | `*Rewrite` | the form chosen, from the row of the record that heads it |
| `nth` | `u8` | which record of the form the relocation is, zero for the head and one on for the partners it consumes |

### Detour

```mach
pub rec Detour {
    by:     str;
    input:  Id[Input];
    reloc:  Id[Reloc];
    veneer: u32;
}
```

a relocation sent through a veneer, which leads on to its target

| Field | Type | |
| :--- | :--- | :--- |
| `by` | `str` | the participant that sent it, by name |
| `input` | `Id[Input]` | the input holding the relocation |
| `reloc` | `Id[Reloc]` | the relocation |
| `veneer` | `u32` | the veneer, by its index among the link's veneers |

### Adjusted

```mach
pub rec Adjusted {
    edits:     Vector[Edit];
    chosen:    Vector[Choice];
    refused:   Vector[Choice];
    detours:   Vector[Detour];
    restoring: Vector[Ref];
    bytes:     Vector[u8];
}
```

what the layout participants recorded of their changes to the inputs

| Field | Type | |
| :--- | :--- | :--- |
| `edits` | `Vector[Edit]` | every edit, in the order the participants made them |
| `chosen` | `Vector[Choice]` | every form chosen, ascending by input and relocation once sealed |
| `refused` | `Vector[Choice]` | every form refused for a relocation, ascending by input and relocation once sealed |
| `detours` | `Vector[Detour]` | every relocation sent through a veneer, ascending by input and relocation once sealed |
| `restoring` | `Vector[Ref]` | the sections an edit restores alignment in, ascending once sealed |
| `bytes` | `Vector[u8]` | the bytes the edits write |

### Taken

```mach
pub rec Taken {
    kind:   *Kind;
    offset: u64;
    form:   opt[*Rewrite];
}
```

the kind a relocation is applied as, the offset of its place, and the
form layout rewrote it to, none for none

## Functions

### init

```mach
pub fun init(a: *std.allocator.Allocator) Adjusted
```

an empty record whose vectors allocate from `a`

| Parameter | |
| :--- | :--- |
| `a` | the allocator every vector of the record uses |
| **returns** | the record, which the caller releases with dnit |

### edit

```mach
pub fun edit(a: *Adjusted, e: Edit) err[Fail]
```

record the edit `e`

### write

```mach
pub fun write(a: *Adjusted, by: str, at: Ref, offset: u64, data: *u8, len: usize) err[Fail]
```

record that `by` writes the `len` bytes at `data` at `offset` of the
section `at`

### written

```mach
pub fun written(a: *Adjusted, w: Written) *u8
```

the bytes the write `w` writes

### choose

```mach
pub fun choose(a: *Adjusted, c: Choice) err[Fail]
```

record that the relocation of `c` takes its form

### refuse

```mach
pub fun refuse(a: *Adjusted, c: Choice) err[Fail]
```

record that the relocation of `c` never takes its form again

### detour

```mach
pub fun detour(a: *Adjusted, d: Detour) err[Fail]
```

record that the relocation of `d` goes through its veneer

### kind_of

```mach
pub fun kind_of(c: *Choice) *Kind
```

the kind the relocation of `c` becomes

### taken

```mach
pub fun taken(a: *Adjusted, in: Id[Input], r: Id[Reloc], rel: *Reloc) res[Taken, Fail]
```

how the relocation `rel`, the `r`th of the input `in`, is applied: as the
kind of the form chosen for it at the place the form moves it to, or as
itself

### seal

```mach
pub fun seal(a: *Adjusted)
```

order the sections an edit restores alignment in, the forms chosen and
refused, and the detours, so restores, choice_of, refused_of and detour_of
can find them

### restores

```mach
pub fun restores(a: *Adjusted, at: Ref) bool
```

whether an edit restores alignment in the section `at`, the record sealed

### choice_of

```mach
pub fun choice_of(a: *Adjusted, in: Id[Input], r: Id[Reloc]) opt[*Choice]
```

the form chosen for the relocation `r` of the input `in`, none when it
keeps its own, the record sealed

### refused_of

```mach
pub fun refused_of(a: *Adjusted, in: Id[Input], r: Id[Reloc], f: *Rewrite) bool
```

whether the form `f` was refused for the relocation `r` of the input
`in`, the record sealed

### detour_of

```mach
pub fun detour_of(a: *Adjusted, in: Id[Input], r: Id[Reloc]) opt[*Detour]
```

the detour of the relocation `r` of the input `in`, none when it goes to
its target itself, the record sealed

### same

```mach
pub fun same(a: *Adjusted, by: str, next: *Adjusted) bool
```

whether the records `by` made in `a` are exactly those of `next`, in order

### restate

```mach
pub fun restate(a: *Adjusted, by: str, next: *Adjusted) err[Fail]
```

replace the records `by` made in `a` with those of `next`, keeping every
other participant's

### dnit

```mach
pub fun dnit(a: *Adjusted) err[Fail]
```

release every vector of `a`

| Parameter | |
| :--- | :--- |
| `a` | the record to release |
| **returns** | ok, or the first failure releasing a vector, all of them released regardless |

