[mink](../../README.md) / [format](../README.md) / [spirv](README.md) / **neutral**

# mink.format.spirv.neutral

the SPIR-V module as a neutral object and back

a module's ids are the entries of the id space, in ascending id order, each
placed at the instruction that defines it. its instructions become
sections: each module-scope instruction one section, with the line
instructions before it, and each function one section from OpFunction to
OpFunctionEnd, of the kind and disposition the module's logical layout
gives its opcode. every operand word holding an id is an id relocation to
its entry, and the word itself holds zero. a LinkageAttributes decoration
stays a section of its own and names its id by a symbol too: an export
defined at its id's entry, a link-once one weakly, and an import an
undefined symbol every use of its id refers to instead, its id's entry an
import the symbol resolves. an import's declaration is a root, so a link
reads its type whether or not anything uses it, and so is a BuiltIn
decoration of an id that is no variable, as WorkgroupSize decorates a
constant the environment reads through the decoration alone, which keeps
that id alive where every other decoration lives with its id. the header's
version, the byte order its magic number states and the memory model instruction's
addressing and memory models are the object's traits, each capability and
extension a fact, and the header's generator a fact, none of those
instructions becoming a section. an exclusion decoration becomes no
section either: the section defining the id it names is excluded, and so
is each section living through an excluded one, and the extension a module
below the decoration's version declares for it is no fact, as
mink.format.spirv.exclude states.

a module is built back from the sections in the order of the layout's
blocks, each section's own order kept, whatever sections the object holds:
one section holding a whole instruction stream is a module as it stands.
each entry of the id space is the id one past the entries before it, the
undefined symbol an import entry names taking its entry's, an undefined
symbol a relocation names and no entry does takes the next, and the bound
is one past the last. an id word no relocation patches keeps the id it
holds, and every id of the module built must lie below the bound. the
capabilities, extensions and memory model instruction are written from the
object's facts and traits where the logical layout puts them, and a
section holding one of its own is refused. each excluded section is named
by an exclusion decoration of the id it defines, as
mink.format.spirv.exclude states. the module is written in the byte order
the traits state.

a module a producer holds whole in one section takes its read form by
being built as above and cut again, so a link reads its roots and its
pieces as it reads those of a module read from a file.

Source: [`src/format/spirv/neutral.mach`](../../../../src/format/spirv/neutral.mach)

Uses types from [`mink.model.object`](../../model/object.md), [`mink.model.symbol`](../../model/symbol.md), [`mink.model.target`](../../model/target.md), [`mink.reloc.row`](../../reloc/row.md).

| Type | | |
| :--- | :--- | :--- |
| [`Piece`](#piece) | `rec` | a run of instructions that becomes one section |
| [`Linkage`](#linkage) | `rec` | what a LinkageAttributes decoration states of its id |
| [`Defined`](#defined) | `rec` | where an id is defined |
| [`Work`](#work) | `rec` | what converting one module to a neutral object builds besides the object |
| [`Build`](#build) | `rec` | what building a module from a neutral object builds besides the module |

| Functions | |
| :--- | :--- |
| [`to`](#to) | add what the module `m` holds to the empty object `o`, which a refusal leaves empty |
| [`normalize`](#normalize) | the read form of `given`, a module a producer built in memory, into the empty object `out`: a module held whole in one section, as an assembler builds it, is built as `from` builds one and cut by `to` as a module read from a file is, and an object of any other number of sections is cut already, which answers false |
| [`from`](#from) | the module the neutral object `o` holds, for the target `t`, its version, addressing model, memory model and byte order those its traits state |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `WRITTEN_VISIBILITY` | `mink.model.symbol.Visibilities` | `symbol.Visibilities{...}` | what SPIR-V makes of a symbol's visibility, which its registration names: a module writes no symbol table, a symbol naming an id, and exports only an id a LinkageAttributes decoration of the producer's exports, which nothing preempts, so every visibility holds (SPIR-V specification, Linkage) |
| `CARRIES` | `mink.model.object.Parts` | `object.FACTS \| object.ENTRIES \| object.TRAITS` | what a module carries of a neutral object, relocatable or not |

## Types

### Piece

```mach
pub rec Piece {
    first:  usize;
    last:   usize;
    placed: *Placed;
}
```

a run of instructions that becomes one section

| Field | Type | |
| :--- | :--- | :--- |
| `first` | `usize` | its first instruction |
| `last` | `usize` | its last instruction |
| `placed` | `*Placed` | where it goes, as its defining instruction's opcode names |

### Linkage

```mach
pub rec Linkage {
    id:   u32;
    name: Id[Name];
    type: u32;
}
```

what a LinkageAttributes decoration states of its id

### Defined

```mach
pub rec Defined {
    entry:   opt[Id[Entry]];
    section: opt[Id[Section]];
}
```

where an id is defined

| Field | Type | |
| :--- | :--- | :--- |
| `entry` | `opt[Id[Entry]]` | its entry, none until the ids are numbered |
| `section` | `opt[Id[Section]]` | the section defining it, none until its definition is met |

### Work

```mach
pub rec Work {
    found:    Vector[Found];
    starts:   Vector[usize];
    pieces:   Vector[Piece];
    linkages: Vector[Linkage];
    results:  Vector[u32];
    ids:      Map[u32, Defined];
    imports:  Map[u32, Id[Symbol]];
    text:     Vector[u8];
    id:       *Row;
    excluded: Vector[u32];
    strip:    bool;
}
```

what converting one module to a neutral object builds besides the object

| Field | Type | |
| :--- | :--- | :--- |
| `found` | `Vector[Found]` | the ids of every instruction, in instruction order |
| `starts` | `Vector[usize]` | where each instruction's ids start among them, and their end |
| `pieces` | `Vector[Piece]` | the sections to make |
| `linkages` | `Vector[Linkage]` | the LinkageAttributes decorations |
| `results` | `Vector[u32]` | every id an instruction defines |
| `ids` | `Map[u32, Defined]` | where each id is defined |
| `imports` | `Map[u32, Id[Symbol]]` | the undefined symbol each imported id is named by |
| `text` | `Vector[u8]` | scratch for a string an instruction holds |
| `id` | `*Row` | the id row, from the registry's index, whose kind every id relocation takes |
| `excluded` | `Vector[u32]` | the ids the exclusion decorations name |
| `strip` | `bool` | whether the module declares the extension for its exclusion decorations, which becomes no fact |

### Build

```mach
pub rec Build {
    ids:      Vector[u32];
    symbols:  Vector[u32];
    starts:   Vector[usize];
    relocs:   Vector[usize];
    order:    Vector[usize];
    words:    Vector[u32];
    carriers: Vector[u32];
    version:  u32;
    id:       *Row;
    as:       Assembler;
}
```

what building a module from a neutral object builds besides the module

| Field | Type | |
| :--- | :--- | :--- |
| `ids` | `Vector[u32]` | the id each entry of the id space takes, zero for none yet |
| `symbols` | `Vector[u32]` | the id each undefined symbol a relocation names takes, zero for none |
| `starts` | `Vector[usize]` | where each section's relocations start in `relocs`, and their end |
| `relocs` | `Vector[usize]` | the relocations, grouped by section in object order |
| `order` | `Vector[usize]` | the sections, in the order of the blocks they open |
| `words` | `Vector[u32]` | scratch for one section's words |
| `carriers` | `Vector[u32]` | the ids whose decorations carry the excluded sections |
| `version` | `u32` | the module's version word |
| `id` | `*Row` | the id row, from the registry's index, the only row a relocation of a module may take |
| `as` | `Assembler` | the module's assembler |

## Functions

### to

```mach
pub fun to(m: ptr, rows: *mink.reloc.row.Registry, o: *Object) err[Fail]
```

add what the module `m` holds to the empty object `o`, which a refusal
leaves empty

### normalize

```mach
pub fun normalize(rows: *mink.reloc.row.Registry, given: *Object, out: *Object) res[bool, Fail]
```

the read form of `given`, a module a producer built in memory, into the
empty object `out`: a module held whole in one section, as an assembler
builds it, is built as `from` builds one and cut by `to` as a module read
from a file is, and an object of any other number of sections is cut
already, which answers false. a part a module has no place for is refused,
as is a module whose capabilities
make it another kind than `given` states. `given` stays as it was, and a
refusal leaves `out` empty

### from

```mach
pub fun from(a: *std.allocator.Allocator, rows: *mink.reloc.row.Registry, o: *Object, t: *mink.model.target.Target, l: opt[*Lowering]) res[ptr, Fail]
```

the module the neutral object `o` holds, for the target `t`, its version,
addressing model, memory model and byte order those its traits state

