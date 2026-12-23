[mink](../../../README.md) / [format](../../README.md) / [elf](../README.md) / [neutral](README.md) / **neutral**

# mink.format.elf.neutral.neutral

the ELF model to and from the neutral object

to_neutral reads a relocatable ELF model into a neutral object through the
tables below and the relocation set of the file's architecture. what the
neutral model has no field for travels in the object's facts, keyed by ELF,
so nothing a file states is dropped and the conversion back gives the same
file contents. from_neutral builds the ELF model of a neutral object, string
tables included, for the writer to lay out.

the neutral symbols are the symbol table's entries past the null symbol, in
order. the null symbol is the lowering's own entry: to_neutral requires it and
states nothing for it, from_neutral always writes it, and a relocation that
names it names no target. sections that only structure the file, the string
tables, the symbol table, the relocation sections and the groups, have no
neutral section: the relocations and groups they hold are the object's own.
the null section header is the lowering's own too, and a header of its type
past it, which nothing writes back, is refused.
a section of GNU property notes is a neutral section with no bytes of its
own, so a symbol defined in it has its place, and the properties of every
note, merged, are the object's traits and facts, which from_neutral writes
as one note into the first of them. the architecture's build attributes
section is the same, when it has the one shape mink reads and the rows name
its subsections, and is otherwise held as its bytes. a lone section of one
property note is no neutral section at all when it is exactly the one
from_neutral writes from the traits alone and nothing in the file refers
to it, as the traits then hold all it holds. the build attributes section
is none when every attribute it holds is one a row maps and nothing in the
file refers to it, for the same reason, though what from_neutral writes
may hold more, the subsections of axes another encoding also states. the
mink note section is no neutral section either: it holds the object's
constant-time ranges, which from_neutral lowers into it, with its
relocation section, when the object has any, and to_neutral decodes from
it and its relocations.

.eh_frame and .debug_line are the object's frames and line sequences when
they are stated whole, and then no neutral section, their relocations read
with them and a relocation of another section naming the start of the line
table the line table the lowering makes. what the records have no form for
leaves the whole section as its bytes, as does a symbol defined in it, a
relocation into it at any other place, or its being a group's member. a
line program that does not decode is refused naming its offset.

Source: [`src/format/elf/neutral/neutral.mach`](../../../../../src/format/elf/neutral/neutral.mach)

Uses types from [`mink.format.elf.attributes`](../attributes.md), [`mink.model.section`](../../../model/section.md), [`mink.model.symbol`](../../../model/symbol.md).

| Type | | |
| :--- | :--- | :--- |
| [`Coded`](#coded) | `rec` | st_info, and the visibility bits of st_other |
| [`Rows`](#rows) | `rec` | the neutral rows an ELF symbol's codes name |

| Functions | |
| :--- | :--- |
| [`neutral_flags`](#neutral_flags) | the neutral flags the sh_flags bits `f` hold, dropping every bit no neutral flag holds |
| [`elf_flags`](#elf_flags) | the sh_flags bits the neutral flags `f` are written as |
| [`disposition_of`](#disposition_of) | how garbage collection treats a section named `name`: unwind records live with the code they describe, a link-order section with the section it orders, debug information as its name says (`dwarf.disposition_of`), and the rest, bytes nothing loads among them, is kept or dropped as one |
| [`to_neutral`](#to_neutral) | add what the model holds to `o`, which holds nothing yet, its relocations read through the rows of `reg` |
| [`attributes_of`](#attributes_of) | add to `parts` and `out` the subsections of the build attributes section `s` and their attributes that the traits `ts` of an object for `a` and the ELF facts `facts` state, the bytes they own beginning at `base`, in the order they are written |
| [`symbol_rows`](#symbol_rows) | the rows a symbol written with st_info `info` and st_other `other` names, refused for a binding or type with no neutral form |
| [`symbol_codes`](#symbol_codes) | what a symbol of binding `b`, kind `k` and visibility `v` is written with |
| [`from_neutral`](#from_neutral) | the model of `o` for the target `t`, laid out by the writer, the records `o` states lowered into it in the encodings `lowering` names and its relocations written through the rows of `reg` |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `WRITTEN_VISIBILITY` | `mink.model.symbol.Visibilities` | `symbol.Visibilities{...}` | what ELF makes of a symbol's visibility, which its registration names: a symbol's st_other states every visibility, and nothing apart from it withholds export or preemption (System V gABI, Symbol Table, Symbol Visibility) |
| `INFO_NAMES` | `InfoNames` | `InfoNames{...}` | the sections ELF holds DWARF debugging information in |
| `LOWERING` | `Lowering` | `Lowering{...}` | the encodings ELF writes a neutral object's records in, which its registration names |

## Types

### Coded

```mach
pub rec Coded {
    info:  u8;
    other: u8;
}
```

st_info, and the visibility bits of st_other

### Rows

```mach
pub rec Rows {
    binding:    *mink.model.symbol.Binding;
    visibility: *mink.model.symbol.Visibility;
    kind:       *mink.model.symbol.Kind;
}
```

the neutral rows an ELF symbol's codes name

## Functions

### neutral_flags

```mach
pub fun neutral_flags(f: u64) mink.model.section.Flags
```

the neutral flags the sh_flags bits `f` hold, dropping every bit no neutral
flag holds

### elf_flags

```mach
pub fun elf_flags(f: mink.model.section.Flags) u64
```

the sh_flags bits the neutral flags `f` are written as

### disposition_of

```mach
pub fun disposition_of(k: *mink.model.section.Kind, owned: bool, name: View) *mink.model.section.Disposition
```

how garbage collection treats a section named `name`: unwind records live
with the code they describe, a link-order section with the section it
orders, debug information as its name says (`dwarf.disposition_of`), and
the rest, bytes nothing loads among them, is kept or dropped as one

### to_neutral

```mach
pub fun to_neutral(m: *Elf, reg: *Registry, o: *Object) err[Fail]
```

add what the model holds to `o`, which holds nothing yet, its relocations
read through the rows of `reg`. the conversion builds a blank object and
commits it to `o` once it succeeds, so a refusal leaves `o` as it was

### attributes_of

```mach
pub fun attributes_of(a: *Arch, s: *mink.format.elf.attributes.Section, ts: *Vector[Trait], facts: *Table[Fact], base: *u8, parts: *Vector[Part], out: *Vector[Attribute]) err[Fail]
```

add to `parts` and `out` the subsections of the build attributes section
`s` and their attributes that the traits `ts` of an object for `a` and the
ELF facts `facts` state, the bytes they own beginning at `base`, in the
order they are written. a value a row cannot write, an attribute stated
twice and a fact of a section with more than one subsection are refused. a
text is borrowed from where its owner keeps it. a refusal leaves `parts`
and `out` as they were

### symbol_rows

```mach
pub fun symbol_rows(info: u8, other: u8) res[Rows, Fail]
```

the rows a symbol written with st_info `info` and st_other `other` names,
refused for a binding or type with no neutral form

### symbol_codes

```mach
pub fun symbol_codes(b: *mink.model.symbol.Binding, k: *mink.model.symbol.Kind, v: *mink.model.symbol.Visibility) res[Coded, Fail]
```

what a symbol of binding `b`, kind `k` and visibility `v` is written with

### from_neutral

```mach
pub fun from_neutral(a: *std.allocator.Allocator, reg: *Registry, o: *Object, t: *Target, lowering: opt[*Lowering]) res[Elf, Fail]
```

the model of `o` for the target `t`, laid out by the writer, the records
`o` states lowered into it in the encodings `lowering` names and its
relocations written through the rows of `reg`. `o` stays as it was

