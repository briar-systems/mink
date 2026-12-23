[mink](../../README.md) / [format](../README.md) / [wasm](README.md) / **neutral**

# mink.format.wasm.neutral

the wasm object as a neutral object and back

a wasm object's index spaces become entries: its types first, then its
imports in the order the import section lists them, each in its kind's
space, then the definitions of each space, functions, tables, memories,
globals and tags, then its data segments. the entry order states the import
order across the spaces, and the module built back lists its imports in
entry order. a function's entry names its type entry as its signature, an
import's entry its module and field, and a defined function's or segment's
entry its section. every defined function is one text section of its body,
every data segment one section named, aligned and flagged as its segment
info states and of the kind its name spells, a zero-fill kind's bytes zero
fill, and every custom section the conventions do not consume one debug or
metadata section. the symbol table's entries are the object's symbols in
order, a function, global, table or tag symbol defined at its entry, a data
symbol placed in its segment's section, and a section symbol at its section.
the relocation records of each reloc section are relocations of the
function, segment or custom section they fall in, each of the kind its type
maps to. COMDATs are groups, init functions give their function sections a
priority, and an exported symbol an export directive of the name the export
section gives its entry, or of its own where that gives none. what the
neutral model has no record for travels in facts keyed by the format: each
type, each table, memory, global and tag type, each segment's head, each
element segment, the data count, the start function, the exports and the
producers, so the module built back holds what the file held. the target
features are the object's wasm-features trait, which a link merges, and
every import names the undefined symbol the link resolves it by, one the
symbol table names none for a symbol of its field. a core section, a custom
section a convention consumes or a linking subsection the reader held raw is
refused, naming it, as the facts it holds would be lost.

a module without a linking section converts as a module: it states no
symbol, and its data segments, which no segment info names, are unnamed
data sections of no alignment. its name section is a metadata section of
its payload, as for an object. a module of a kind a link takes as an object
is built with its linking and reloc sections, and any other with neither,
refusing an object that holds what only they carry.

an object's records are lowered into a copy of it, its line records as a
DWARF line table in the .debug_line custom section. a label the lowering
places in a function body has no wasm symbol, as a function symbol names
its function whole, and a relocation from one is written as the function
offset of its width from a local function symbol of the body, its addend
the label's offset in the body, as the tool conventions' DWARF document
gives code addresses as offsets in the code section.

the module built from an object lays the sections out in the order the
specification fixes, then the custom sections in object order, then the
linking section, the reloc sections and the producers and target features.
in an object a section size and a linking subsection size are padded to five
bytes, and in a module a section size takes its shortest form, as every
other number does.

Source: [`src/format/wasm/neutral.mach`](../../../../src/format/wasm/neutral.mach)

Uses types from [`mink.model.section`](../../model/section.md), [`mink.model.symbol`](../../model/symbol.md), [`mink.reloc.row`](../../reloc/row.md).

| Functions | |
| :--- | :--- |
| [`segment_kind`](#segment_kind) | the kind a data segment named `name` takes: the row's where one spells it, and data otherwise, as every data segment is writable linear memory and the names only refine where the convention lays it out |
| [`segment_name`](#segment_name) | the name a data segment of key `k` that states none takes: its kind's row, or for a keyed kind the row its borrowed row names |
| [`to`](#to) | add what the object `m` holds to the empty object `o`, its relocations read through the rows of `rows`, which a refusal leaves empty |
| [`address_const`](#address_const) | the opcode of the constant an address of `a` is written with, i64.const for an eight byte address and i32.const for a four byte one |
| [`address_value`](#address_value) | the value of the constant the memory address `v` of `a` is written with, its bits as the memory's address type, refused past what a 32-bit memory addresses |
| [`address_type`](#address_type) | the value type of a memory address of `a`, i32 or i64 as its memory addresses |
| [`features_of`](#features_of) | the features of the set `text`, written as the target features trait writes one, added to the module `m` |
| [`from`](#from) | the module the neutral object `o` holds, for the target `t`, which must be a wasm architecture, its relocations written through the rows of `rows` and the records it states lowered in the encodings `l` names |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `WRITTEN_VISIBILITY` | `mink.model.symbol.Visibilities` | `symbol.Visibilities{...}` | what wasm makes of a symbol's visibility, which its registration names: a hidden symbol is not exported from a shared module, a default one is and may be preempted there, and the convention states no other |
| `LOWERING` | `Lowering` | `Lowering{...}` | the encodings wasm writes a neutral object's records in, which its registration names: line records as a DWARF 5 line table in a custom section, as the tool conventions' DWARF document places each DWARF section, its addresses offsets in the code section |

## Functions

### segment_kind

```mach
pub fun segment_kind(name: Bytes) *mink.model.section.Kind
```

the kind a data segment named `name` takes: the row's where one spells it,
and data otherwise, as every data segment is writable linear memory and
the names only refine where the convention lays it out

### segment_name

```mach
pub fun segment_name(k: mink.model.section.Key) res[str, Fail]
```

the name a data segment of key `k` that states none takes: its kind's row,
or for a keyed kind the row its borrowed row names

### to

```mach
pub fun to(m: ptr, rows: *mink.reloc.row.Registry, o: *Object) err[Fail]
```

add what the object `m` holds to the empty object `o`, its relocations
read through the rows of `rows`, which a refusal leaves empty

### address_const

```mach
pub fun address_const(a: *Arch) res[u8, Fail]
```

the opcode of the constant an address of `a` is written with, i64.const
for an eight byte address and i32.const for a four byte one

### address_value

```mach
pub fun address_value(a: *Arch, v: u64) res[i64, Fail]
```

the value of the constant the memory address `v` of `a` is written with,
its bits as the memory's address type, refused past what a 32-bit memory
addresses

### address_type

```mach
pub fun address_type(a: *Arch) res[u8, Fail]
```

the value type of a memory address of `a`, i32 or i64 as its memory
addresses

### features_of

```mach
pub fun features_of(m: *Module, text: Bytes) res[Run, Fail]
```

the features of the set `text`, written as the target features trait
writes one, added to the module `m`

### from

```mach
pub fun from(a: *std.allocator.Allocator, rows: *mink.reloc.row.Registry, o: *Object, t: *Target, l: opt[*Lowering]) res[ptr, Fail]
```

the module the neutral object `o` holds, for the target `t`, which must be
a wasm architecture, its relocations written through the rows of `rows`
and the records it states lowered in the encodings `l` names. `o` stays as
it was

