[mink](../README.md) / [link](README.md) / **assign**

# mink.link.assign

the assign phase: every entry the output keeps given its index in its space

an output laid out by index rather than by address, as a wasm module's
function, table, memory, global, tag and type spaces or a SPIR-V module's
ids are, gives each entry it keeps an index in its space, from the space's
first index in input order, the entries it keeps as imports first where the
space's row says so. an import whose symbol a definition binds to takes no
index of its own and reaches the definition's, the imports a link keeps of
one name take one index, the first's, an import of a weak reference nothing
defines takes an index among the definitions where the format defines a
stub for it, an entry whose definition
lies in a folded atom reaches the entry at the same place of the atom kept
for it, and an entry whose definition collection dropped takes none, nor
does an import of a symbol no live relocation names (`collect.imported`). an
import that states no symbol, as a wasm memory, is named by no relocation and
stays.
a space the format shares takes one index per class of its entries
(`share`), the first entry of each class numbered and the rest reaching it.
what a named symbol reaches is its name's winning definition, wherever the
symbol is defined. where an image holds one definition of each name, a
definition all of whose names lost takes no index and reaches the
definition that beat it, so its body is left out, in any input order. a
definition a local symbol names stands, and so does any definition of an
image that holds every definition, whose sections carry it.
every entry and symbol of every input is given the index it reaches, so a
relocation reads its target's index whether it names a symbol or an entry.
a link with no addresses runs no relocate phase, so this phase applies its
index relocations, to a copy of each section the output keeps, which the
image writer reads.

Source: [`src/link/assign.mach`](../../../src/link/assign.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Index`](#index) | `rec` | the index an entry takes |
| [`Patched`](#patched) | `rec` | the bytes of a section the output keeps, its index relocations applied |
| [`Assigned`](#assigned) | `rec` | indexes: every index assigned, each space's ascending firsts:  the index in entries of each input's first entry entries: the index each entry of each input reaches, its place in indexes          plus one, zero for an entry that reaches none starts:  the index in symbols of each input's first symbol symbols: the index each symbol of each input reaches, as entries holds it named:   per link name, the index of the import the output keeps for it,          its place in indexes plus one, zero for a name it keeps none for patched: the sections of a link with no addresses, by input then section bytes:   their bytes |
| [`In`](#in) | `rec` | inputs:         the input set resolved:       where every name is defined, which satisfies an import live:           the sections that survived, whose entries alone take an                 index folded:         the sections folded, whose entries reach those of the kept                 ones rows:           the rows each object's relocations are read through arch:           the architecture, which says whether the link has                 addresses and the byte order of the fields stubs:          the format defines a stub for an import of a weak                 reference nothing defines, so it is numbered with the                 definitions one_definition: the image holds one definition of each name, so a                 definition that lost every name it has takes no index sharing:        how the format shares a space's entries, none where it                 shares no space's, each class of them taking one index |

| Functions | |
| :--- | :--- |
| [`init`](#init) | an empty assigned record whose storage is drawn from `a` |
| [`run`](#run) | give every entry the output keeps its index and every entry and symbol the index it reaches |
| [`dnit`](#dnit) | give back the storage of `s` |
| [`keeps`](#keeps) | whether the output keeps the entry `e` of the input `in` itself, rather than reaching another entry through it or leaving it out |
| [`index_of`](#index_of) | the index the entry `e` of the input `in` reaches, none when it reaches none |
| [`symbol_index`](#symbol_index) | the index the symbol `y` of the input `in` reaches, none when it reaches none |
| [`import_named`](#import_named) | the index of the import the output keeps for the link name `name`, none when it keeps none |
| [`target_index`](#target_index) | the index the target `t` of a relocation of the input `in` reaches, refused for a target that reaches none |
| [`bytes_of`](#bytes_of) | the bytes of the section `r` with its index relocations applied, none for a section the output does not keep or a link with addresses |

---

## Types

### Index

```mach
pub rec Index {
    input: Id[Input];
    entry: Id[Entry];
    space: *Space;
    index: u64;
    stub:  bool;
}
```

the index an entry takes

| Field | Type | |
| :--- | :--- | :--- |
| `input` | `Id[Input]` | the input defining or importing it |
| `entry` | `Id[Entry]` | the entry it is, in that input |
| `space` | `*Space` | the space it takes an index in |
| `index` | `u64` | its index there |
| `stub` | `bool` | it is an import of a weak reference nothing defines, which the output defines itself as a stub rather than importing |

### Patched

```mach
pub rec Patched {
    at:    Ref;
    start: usize;
    len:   usize;
}
```

the bytes of a section the output keeps, its index relocations applied

| Field | Type | |
| :--- | :--- | :--- |
| `at` | `Ref` | the section |
| `start` | `usize` | where its bytes begin in the phase's bytes |
| `len` | `usize` | how many |

### Assigned

```mach
pub rec Assigned {
    indexes: Table[Index];
    firsts:  Vector[u32];
    entries: Vector[u32];
    starts:  Vector[u32];
    symbols: Vector[u32];
    named:   Vector[u32];
    patched: Vector[Patched];
    bytes:   Vector[u8];
}
```

indexes: every index assigned, each space's ascending
firsts:  the index in entries of each input's first entry
entries: the index each entry of each input reaches, its place in indexes
         plus one, zero for an entry that reaches none
starts:  the index in symbols of each input's first symbol
symbols: the index each symbol of each input reaches, as entries holds it
named:   per link name, the index of the import the output keeps for it,
         its place in indexes plus one, zero for a name it keeps none for
patched: the sections of a link with no addresses, by input then section
bytes:   their bytes

### In

```mach
pub rec In {
    inputs:         *Inputs;
    resolved:       *Resolved;
    live:           *Live;
    folded:         *Folded;
    rows:           *Rows;
    arch:           *Arch;
    stubs:          bool;
    one_definition: bool;
    sharing:        opt[*Sharing];
}
```

inputs:         the input set
resolved:       where every name is defined, which satisfies an import
live:           the sections that survived, whose entries alone take an
                index
folded:         the sections folded, whose entries reach those of the kept
                ones
rows:           the rows each object's relocations are read through
arch:           the architecture, which says whether the link has
                addresses and the byte order of the fields
stubs:          the format defines a stub for an import of a weak
                reference nothing defines, so it is numbered with the
                definitions
one_definition: the image holds one definition of each name, so a
                definition that lost every name it has takes no index
sharing:        how the format shares a space's entries, none where it
                shares no space's, each class of them taking one index

## Functions

### init

```mach
pub fun init(a: *std.allocator.Allocator) Assigned
```

an empty assigned record whose storage is drawn from `a`

### run

```mach
pub fun run(in: *In, out: *Assigned) err[Fail]
```

give every entry the output keeps its index and every entry and symbol the
index it reaches. running again starts afresh, and a refusal leaves nothing

### dnit

```mach
pub fun dnit(s: *Assigned) err[Fail]
```

give back the storage of `s`

| Parameter | |
| :--- | :--- |
| `s` | the record to release |
| **returns** | the first failure releasing any of its tables |

### keeps

```mach
pub fun keeps(s: *Assigned, in: Id[Input], e: Id[Entry]) bool
```

whether the output keeps the entry `e` of the input `in` itself, rather than
reaching another entry through it or leaving it out

### index_of

```mach
pub fun index_of(s: *Assigned, in: Id[Input], e: Id[Entry]) opt[*Index]
```

the index the entry `e` of the input `in` reaches, none when it reaches none

### symbol_index

```mach
pub fun symbol_index(s: *Assigned, in: Id[Input], y: Id[Symbol]) opt[*Index]
```

the index the symbol `y` of the input `in` reaches, none when it reaches none

### import_named

```mach
pub fun import_named(s: *Assigned, name: Id[Name]) opt[*Index]
```

the index of the import the output keeps for the link name `name`, none
when it keeps none

### target_index

```mach
pub fun target_index(s: *Assigned, in: Id[Input], t: Target) res[u64, Fail]
```

the index the target `t` of a relocation of the input `in` reaches, refused
for a target that reaches none

### bytes_of

```mach
pub fun bytes_of(s: *Assigned, r: Ref) opt[Bytes]
```

the bytes of the section `r` with its index relocations applied, none for a
section the output does not keep or a link with addresses

