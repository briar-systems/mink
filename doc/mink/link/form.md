[mink](../README.md) / [link](README.md) / **form**

# mink.link.form

the forms a relocation may take by the facts known before layout

a form of a relocation's row may be taken where its target's binding, the
output kind and the architecture meet its axes, the link's traits and those
of the input holding the relocation hold its settings, the relocation
states the addend it asks, the records after the relocation lie where the
partners it consumes do, with their kinds and, where it asks, the
relocation's target and addend, and the bytes at the place, read from the
input, hold its patterns and its equal runs of bits. a form that does not
keep the constant-time class of its code may not be taken where its bytes
meet a constant-time range of the input, which a file carries in the mink
note, and one that must apply there is refused. a relocation a required
form is selected for whose records and bytes meet no selected form is
refused, and so is one whose records and bytes meet a form that must apply
where its target, the output, the architecture or the traits bar it. none
of this moves with layout, so the dynamic phase weighs it once, before any
table is reserved. a form's range is weighed by the relaxation participant
alone, from the addresses of each pass.

Source: [`src/link/form.mach`](../../../src/link/form.mach)

Uses types from [`mink.model.reloc`](../model/reloc.md), [`mink.reloc.row`](../reloc/row.md).

| Type | | |
| :--- | :--- | :--- |
| [`Facts`](#facts) | `rec` | what every form of a link is weighed against |
| [`Constant`](#constant) | `rec` | a constant-time range of a section of one object, the ranges of one section joined where they meet |
| [`At`](#at) | `rec` | a relocation whose forms are weighed |
| [`Local`](#local) | `rec` | what the forms of one object's relocations are weighed against besides the link's facts |

| Functions | |
| :--- | :--- |
| [`constants`](#constants) | every constant-time range of `o` in `out`, ordered, those of one section that meet joined |
| [`local`](#local-1) | an empty local state whose vectors allocate in `a` |
| [`dnit`](#dnit) | release the vectors of a local state |
| [`uniform_partners`](#uniform_partners) | the kinds the uniform forms of the rows `r` reads objects through consume as partners, once |
| [`unsafe_targets`](#unsafe_targets) | the targets of each section of `o` a uniform form is not taken for into `l`, so a symbol's GOT loads in a section relax all or none, as its one GOT slot is kept or dropped for all of them: a record whose row states uniform forms where none may be taken, its partners missing or apart, its bytes another instruction or its place in a constant-time range, and a record of a kind a uniform form consumes as a partner that no record heading such a form consumes |
| [`may`](#may) | whether `f` may be taken for the relocation `at` by the facts known before layout, its range aside: its condition holds, a uniform form's target is not one the object's section holds unsafe for it, an object-wide form's object is not split, and it may apply where its bytes lie among the object's constant-time ranges |
| [`unmet`](#unmet) | the required form of the row of `at` its target, output and traits select where the records and bytes at its place meet no form of the row they select, which the relocation is refused for, none where they meet one or no required form is selected |
| [`barred`](#barred) | the form of the row of `at` that must apply whose records and bytes the place meets where its target, the output, the architecture or the traits do not select it, which the relocation is refused for, as the computation its instruction asks cannot be stated there, none where no such form is |
| [`within`](#within) | the offset in `bytes` of the `len` bytes `at` past the place `place`, none when they lie outside them |
| [`filled`](#filled) | `n` bytes of the filler of `p`, the widest that fits first |

---

## Types

### Facts

```mach
pub rec Facts {
    kind:   *Kind;
    traits: *Vector[Trait];
    arch:   *Arch;
    relocs: *mink.reloc.row.Lookup;
}
```

what every form of a link is weighed against

| Field | Type | |
| :--- | :--- | :--- |
| `kind` | `*Kind` | the output kind |
| `traits` | `*Vector[Trait]` | the link's merged traits |
| `arch` | `*Arch` | the architecture, whose capabilities a form may need and whose byte order its patterns are read in |
| `relocs` | `*mink.reloc.row.Lookup` | the relocation rows of the object weighed, which say where a record's addend lives |

### Constant

```mach
pub rec Constant {
    section: u32;
    start:   u64;
    end:     u64;
}
```

a constant-time range of a section of one object, the ranges of one
section joined where they meet

### At

```mach
pub rec At {
    o:      *Object;
    k:      usize;
    rel:    *Reloc;
    bytes:  Bytes;
    target: u64;
    row:    *Row;
}
```

a relocation whose forms are weighed

| Field | Type | |
| :--- | :--- | :--- |
| `o` | `*Object` | its object |
| `k` | `usize` | its index among the object's relocations |
| `rel` | `*Reloc` | the relocation |
| `bytes` | `Bytes` | the bytes of the section it patches |
| `target` | `u64` | the capabilities of its target's binding, none for a record that names no target |
| `row` | `*Row` | the row of its record |

### Local

```mach
pub rec Local {
    constants: Vector[Constant];
    unsafe:    Vector[u64];
    split:     bool;
}
```

what the forms of one object's relocations are weighed against besides
the link's facts

| Field | Type | |
| :--- | :--- | :--- |
| `constants` | `Vector[Constant]` | its constant-time ranges, ordered, those of one section that meet joined |
| `unsafe` | `Vector[u64]` | the targets of its sections a uniform form is not taken for, each the section's index above the symbol's, ordered |
| `split` | `bool` | whether some record of the object bars its object-wide forms |

## Functions

### constants

```mach
pub fun constants(o: *Object, out: *Vector[Constant]) err[Fail]
```

every constant-time range of `o` in `out`, ordered, those of one section
that meet joined

### local

```mach
pub fun local(a: *std.allocator.Allocator) Local
```

an empty local state whose vectors allocate in `a`

| Parameter | |
| :--- | :--- |
| `a` | the allocator both vectors take |
| **returns** | the empty state, which the caller releases with dnit |

### dnit

```mach
pub fun dnit(l: *Local) err[Fail]
```

release the vectors of a local state

| Parameter | |
| :--- | :--- |
| `l` | the state, made by local |
| **returns** | the first failure releasing either vector |

### uniform_partners

```mach
pub fun uniform_partners(r: *Rows, out: *Vector[*mink.model.reloc.Kind]) err[Fail]
```

the kinds the uniform forms of the rows `r` reads objects through consume
as partners, once

### unsafe_targets

```mach
pub fun unsafe_targets(x: *Facts, o: *Object, partners: *Vector[*mink.model.reloc.Kind], l: *Local) err[Fail]
```

the targets of each section of `o` a uniform form is not taken for into `l`,
so a symbol's GOT loads in a section relax all or none, as its one GOT slot
is kept or dropped for all of them: a record whose row states uniform forms
where none may be taken, its partners missing or apart, its bytes another
instruction or its place in a constant-time range, and a record of a kind a
uniform form consumes as a partner that no record heading such a form
consumes. the target's binding is the symbol's in every record, so it is not
weighed here. a record that may take none of its row's object-wide forms
bars the object's object-wide forms. `partners` are the kinds uniform forms
consume. the object's constant-time ranges are in `l` already

### may

```mach
pub fun may(x: *Facts, at: *At, local: *Local, f: *Rewrite) res[bool, Fail]
```

whether `f` may be taken for the relocation `at` by the facts known before
layout, its range aside: its condition holds, a uniform form's target is
not one the object's section holds unsafe for it, an object-wide form's
object is not split, and it may apply where its bytes lie among the
object's constant-time ranges. a form that must
apply and may not there is refused, and so is a uniform one that must
apply to a target its section holds unsafe, as the records it is coupled
with cannot all take their forms

### unmet

```mach
pub fun unmet(x: *Facts, at: *At) res[opt[*Rewrite], Fail]
```

the required form of the row of `at` its target, output and traits select
where the records and bytes at its place meet no form of the row they
select, which the relocation is refused for, none where they meet one or
no required form is selected

### barred

```mach
pub fun barred(x: *Facts, at: *At) res[opt[*Rewrite], Fail]
```

the form of the row of `at` that must apply whose records and bytes the
place meets where its target, the output, the architecture or the traits
do not select it, which the relocation is refused for, as the computation
its instruction asks cannot be stated there, none where no such form is

### within

```mach
pub fun within(bytes: Bytes, place: u64, at: i8, len: u64) res[opt[u64], Fail]
```

the offset in `bytes` of the `len` bytes `at` past the place `place`,
none when they lie outside them

### filled

```mach
pub fun filled(out: *Vector[u8], p: *Pad, n: u64) err[Fail]
```

`n` bytes of the filler of `p`, the widest that fits first

