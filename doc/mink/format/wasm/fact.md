[mink](../../README.md) / [format](../README.md) / [wasm](README.md) / **fact**

# mink.format.wasm.fact

the facts only wasm states, keyed by wasm's own keys, and how a producer
states them

a wasm object's index spaces are entries of the neutral object, and what an
entry is, a function type, a table type, memory limits, a global type or a
tag type, is a fact about it holding that type in the encoding of the
WebAssembly core specification (5.3, Types). a producer of a neutral object
states each through the functions here and never encodes one itself, so the
wasm model stays mink's own: a function's type entry by `signature`, and a
table, memory, global or tag entry, imported or defined, by `table_type`,
`memory_type`, `global_type` and `tag_type`. a module's own facts are
stated the same way: a data segment's head by `segment_head`, where a
segment that states none takes the convention's, an active segment at
offset zero of the first memory, an element segment by `element`, the
exports by `exports`, the start function by `start`, the data count by
`data_count` and the producers by `producers`. each but the data count and
the producers has a reader that gives it back as typed values, so a
consumer never decodes one either. a fact
names an entry where the encoding writes an index, and `indexed` builds the
one map between them, which a producer or a reader of those facts takes. what
only a link or the conversion states, FUNCTION_TABLE, TLS_BASE,
CALL_CTORS, MEMORY and FIELD_SYMBOL, has neither.

Source: [`src/format/wasm/fact.mach`](../../../../src/format/wasm/fact.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Heap`](#heap) | `tag` | what a reference type refers to |
| [`Reference`](#reference) | `rec` | a reference type: whether it holds null, and what it refers to |
| [`Value`](#value) | `tag` | a value type |
| [`Limits`](#limits) | `rec` | the limits of a table or a memory |
| [`Index`](#index) | `rec` | where every entry falls in the index space a module writes it in, and the fact about each entry, built once by `index` over an object whose entries are all added |
| [`Signature`](#signature) | `rec` | a function type, its parameters and its results |
| [`TableType`](#tabletype) | `rec` | a table type: the references it holds, its limits, and the constant expression a table the object defines starts its slots as, none for an imported one or one whose slots start null |
| [`GlobalType`](#globaltype) | `rec` | a global type: its value, whether it is mutable, and the constant expression a global the object defines starts as, none for an imported one |
| [`InMemory`](#inmemory) | `rec` | where an active segment's bytes go |
| [`SegmentHead`](#segmenthead) | `tag` | a data segment's head |
| [`InTable`](#intable) | `rec` | where an active element segment's references go |
| [`ElementMode`](#elementmode) | `tag` | an element segment's mode |
| [`Items`](#items) | `tag` | an element segment's items |
| [`Element`](#element) | `rec` | an element segment: its mode, the type of its references, and its items |
| [`Export`](#export) | `rec` | an export: its name and the entry it exports, whose space is its kind |
| [`Produced`](#produced) | `rec` | one value of a field of the producers section: the field's name, and the value's name and version |

| Functions | |
| :--- | :--- |
| [`signature`](#signature-1) | state that the type entry `e` of `o` is a function type taking `params` and returning `results` |
| [`table_type`](#table_type) | state that the table entry `e` of `o` holds references of `elem`, sized by `limits` |
| [`memory_type`](#memory_type) | state that the memory entry `e` of `o` is sized by `limits`, in pages |
| [`global_type`](#global_type) | state that the global entry `e` of `o` holds a `value`, mutable when `mutable` |
| [`tag_type`](#tag_type) | state that the tag entry `e` of `o` is an exception tag of the function type of the type entry `type` |
| [`kind_of_space`](#kind_of_space) | the import kind of the index space `sp`, none for a space no import kind names |
| [`space_of_kind`](#space_of_kind) | the index space of the import kind `kind`, none for a kind the specification does not define |
| [`indexed`](#indexed) | the index of the entries of `o`, which must all be added |
| [`index_dnit`](#index_dnit) | release what `ix` holds |
| [`signature_of`](#signature_of) | the function type the type entry `e` states |
| [`signature_dnit`](#signature_dnit) | release what `s` holds |
| [`table_type_of`](#table_type_of) | the table type the table entry `e` states, with the initializer of a table the object defines that has one |
| [`memory_type_of`](#memory_type_of) | the limits the memory entry `e` states, in pages |
| [`global_type_of`](#global_type_of) | the global type the global entry `e` states, with the initializer of a global the object defines |
| [`tag_type_of`](#tag_type_of) | the type entry of the exception tag the tag entry `e` states |
| [`segment_head`](#segment_head) | state the head of the data segment entry `e` of `o` |
| [`segment_head_of`](#segment_head_of) | the head the data segment entry `e` states, none for a segment that states none and takes the convention's |
| [`element`](#element-1) | state the element segment `el` of `o`, the segment `position` of the element section, which lists the segments in the order they are stated |
| [`element_of`](#element_of) | the element segment the fact `f` of `o` states, which must be of ELEMENT |
| [`element_dnit`](#element_dnit) | release the items `el` holds |
| [`exports`](#exports) | state the `count` exports at `at` of `o`, in the order the export section lists them |
| [`exports_of`](#exports_of) | the exports `o` states, in the order the export section lists them, their names in the fact's bytes, none for an object that states no export section |
| [`start`](#start) | state that the function entry `function` of `o` is its start function |
| [`start_of`](#start_of) | the start function `o` states, none for an object that states none |
| [`data_count`](#data_count) | state that `o` writes a data count section, of `count` data segments |
| [`producers`](#producers) | state the producers section of `o`: the `count` values at `at`, each field's values consecutive |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `TYPE` | `u32` | `1` |  |
| `ENTRY_TYPE` | `u32` | `2` |  |
| `SEGMENT` | `u32` | `3` |  |
| `ELEMENT` | `u32` | `4` |  |
| `DATACOUNT` | `u32` | `5` |  |
| `START` | `u32` | `6` |  |
| `PRODUCERS` | `u32` | `7` |  |
| `FUNCTION_TABLE` | `u32` | `9` |  |
| `TLS_BASE` | `u32` | `10` |  |
| `CALL_CTORS` | `u32` | `11` |  |
| `MEMORY` | `u32` | `12` |  |
| `EXPORTS` | `u32` | `13` |  |
| `FIELD_SYMBOL` | `u32` | `14` |  |

## Types

### Heap

```mach
pub tag Heap: u8 {
    abstract: u8;
    entry:    Id[Entry];
}
```

what a reference type refers to

| Case | Payload | |
| :--- | :--- | :--- |
| `abstract` | `u8` | an abstract heap type, as func or extern, by its byte (tables.WASM_TYPE_FUNCREF, ...) |
| `entry` | `Id[Entry]` | the type of a type entry of the object |

### Reference

```mach
pub rec Reference {
    nullable: bool;
    heap:     Heap;
}
```

a reference type: whether it holds null, and what it refers to

### Value

```mach
pub tag Value: u8 {
    number:    u8;
    reference: Reference;
}
```

a value type

| Case | Payload | |
| :--- | :--- | :--- |
| `number` | `u8` | a number or vector type by its byte (tables.WASM_TYPE_I32, ...) |
| `reference` | `Reference` | a reference type |

### Limits

```mach
pub rec Limits {
    min:    u64;
    max:    opt[u64];
    shared: bool;
    wide:   bool;
}
```

the limits of a table or a memory

| Field | Type | |
| :--- | :--- | :--- |
| `min` | `u64` | the initial size |
| `max` | `opt[u64]` | the largest size, none for a table or memory that may grow without one |
| `shared` | `bool` | a memory shared between threads |
| `wide` | `bool` | a memory or table of 64-bit indices |

### Index

```mach
pub rec Index {
    count:     usize;
    within:    Table[u64];
    about:     Table[u32];
    types:     Table[Id[Entry]];
    functions: Table[Id[Entry]];
    tables:    Table[Id[Entry]];
    memories:  Table[Id[Entry]];
    globals:   Table[Id[Entry]];
    tags:      Table[Id[Entry]];
}
```

where every entry falls in the index space a module writes it in, and the
fact about each entry, built once by `index` over an object whose entries
are all added. a producer or a reader that names an entry by its index
takes it, and refuses one built before the object's entries changed

| Field | Type | |
| :--- | :--- | :--- |
| `count` | `usize` | how many entries the object held when it was built |
| `within` | `Table[u64]` | each entry's index in its space, by the entry's index |
| `about` | `Table[u32]` | each entry's fact of TYPE, ENTRY_TYPE or SEGMENT, one past the fact's index, 0 for none |
| `types` | `Table[Id[Entry]]` | the entries of each index space, in index order |

### Signature

```mach
pub rec Signature {
    params:  Table[Value];
    results: Table[Value];
}
```

a function type, its parameters and its results

### TableType

```mach
pub rec TableType {
    elem:   Reference;
    limits: Limits;
    init:   opt[View];
}
```

a table type: the references it holds, its limits, and the constant
expression a table the object defines starts its slots as, none for an
imported one or one whose slots start null

### GlobalType

```mach
pub rec GlobalType {
    value:   Value;
    mutable: bool;
    init:    opt[View];
}
```

a global type: its value, whether it is mutable, and the constant
expression a global the object defines starts as, none for an imported one

### InMemory

```mach
pub rec InMemory {
    memory: opt[Id[Entry]];
    offset: View;
}
```

where an active segment's bytes go

| Field | Type | |
| :--- | :--- | :--- |
| `memory` | `opt[Id[Entry]]` | the memory entry, none for the first memory where the head leaves its index unwritten |
| `offset` | `View` | the constant expression of the offset, its end opcode included |

### SegmentHead

```mach
pub tag SegmentHead: u8 {
    passive;
    active: InMemory;
}
```

a data segment's head

| Case | Payload | |
| :--- | :--- | :--- |
| `passive` |  | the segment is copied only by memory.init |
| `active` | `InMemory` | the segment is copied into a memory when the module starts |

### InTable

```mach
pub rec InTable {
    table:  opt[Id[Entry]];
    offset: View;
}
```

where an active element segment's references go

| Field | Type | |
| :--- | :--- | :--- |
| `table` | `opt[Id[Entry]]` | the table entry, none for the first table where the segment leaves its index unwritten |
| `offset` | `View` | the constant expression of the offset, its end opcode included |

### ElementMode

```mach
pub tag ElementMode: u8 {
    passive;
    active: InTable;
    declarative;
}
```

an element segment's mode

| Case | Payload | |
| :--- | :--- | :--- |
| `passive` |  | copied only by table.init |
| `active` | `InTable` | copied into a table when the module starts |
| `declarative` |  | declares its functions referenced and is never copied |

### Items

```mach
pub tag Items: u8 {
    functions:   Table[Id[Entry]];
    expressions: Table[View];
}
```

an element segment's items

| Case | Payload | |
| :--- | :--- | :--- |
| `functions` | `Table[Id[Entry]]` | references to function entries |
| `expressions` | `Table[View]` | constant expressions, each with its end opcode |

### Element

```mach
pub rec Element {
    mode:  ElementMode;
    type:  Reference;
    items: Items;
}
```

an element segment: its mode, the type of its references, and its items.
a segment of functions holds funcref, as does one of expressions that
leaves the first table's index unwritten

### Export

```mach
pub rec Export {
    name:  View;
    entry: Id[Entry];
}
```

an export: its name and the entry it exports, whose space is its kind

### Produced

```mach
pub rec Produced {
    field:   View;
    name:    View;
    version: View;
}
```

one value of a field of the producers section: the field's name, and the
value's name and version. a field's values are consecutive

## Functions

### signature

```mach
pub fun signature(o: *Object, e: Id[Entry], params: *Value, param_count: usize, results: *Value, result_count: usize) err[Fail]
```

state that the type entry `e` of `o` is a function type taking `params` and
returning `results`

### table_type

```mach
pub fun table_type(o: *Object, e: Id[Entry], elem: Reference, limits: Limits, init: opt[View]) err[Fail]
```

state that the table entry `e` of `o` holds references of `elem`, sized by
`limits`. a table the object defines may start its slots as its constant
expression `init`, the instructions' bytes and the closing end opcode, and
an imported one states none

### memory_type

```mach
pub fun memory_type(o: *Object, e: Id[Entry], limits: Limits) err[Fail]
```

state that the memory entry `e` of `o` is sized by `limits`, in pages

### global_type

```mach
pub fun global_type(o: *Object, e: Id[Entry], value: Value, mutable: bool, init: opt[View]) err[Fail]
```

state that the global entry `e` of `o` holds a `value`, mutable when
`mutable`. a global the object defines starts as its constant expression
`init`, the instructions' bytes and the closing end opcode, and an imported
one states none

### tag_type

```mach
pub fun tag_type(o: *Object, e: Id[Entry], type: Id[Entry]) err[Fail]
```

state that the tag entry `e` of `o` is an exception tag of the function type
of the type entry `type`

### kind_of_space

```mach
pub fun kind_of_space(sp: *Space) opt[u8]
```

the import kind of the index space `sp`, none for a space no import kind
names

### space_of_kind

```mach
pub fun space_of_kind(kind: u8) opt[*Space]
```

the index space of the import kind `kind`, none for a kind the
specification does not define

### indexed

```mach
pub fun indexed(o: *Object) res[Index, Fail]
```

the index of the entries of `o`, which must all be added

### index_dnit

```mach
pub fun index_dnit(ix: *Index) err[Fail]
```

release what `ix` holds

### signature_of

```mach
pub fun signature_of(o: *Object, ix: *Index, e: Id[Entry]) res[Signature, Fail]
```

the function type the type entry `e` states. a type in a recursion group,
one that declares supertypes and a struct or array type have no typed form

### signature_dnit

```mach
pub fun signature_dnit(s: *Signature) err[Fail]
```

release what `s` holds

### table_type_of

```mach
pub fun table_type_of(o: *Object, ix: *Index, e: Id[Entry]) res[TableType, Fail]
```

the table type the table entry `e` states, with the initializer of a table
the object defines that has one

### memory_type_of

```mach
pub fun memory_type_of(o: *Object, ix: *Index, e: Id[Entry]) res[Limits, Fail]
```

the limits the memory entry `e` states, in pages

### global_type_of

```mach
pub fun global_type_of(o: *Object, ix: *Index, e: Id[Entry]) res[GlobalType, Fail]
```

the global type the global entry `e` states, with the initializer of a
global the object defines

### tag_type_of

```mach
pub fun tag_type_of(o: *Object, ix: *Index, e: Id[Entry]) res[Id[Entry], Fail]
```

the type entry of the exception tag the tag entry `e` states

### segment_head

```mach
pub fun segment_head(o: *Object, ix: *Index, e: Id[Entry], head: SegmentHead) err[Fail]
```

state the head of the data segment entry `e` of `o`. the head of an active
segment whose memory is none leaves the first memory's index unwritten

### segment_head_of

```mach
pub fun segment_head_of(o: *Object, ix: *Index, e: Id[Entry]) res[opt[SegmentHead], Fail]
```

the head the data segment entry `e` states, none for a segment that states
none and takes the convention's

### element

```mach
pub fun element(o: *Object, ix: *Index, position: u64, el: *Element) err[Fail]
```

state the element segment `el` of `o`, the segment `position` of the
element section, which lists the segments in the order they are stated

### element_of

```mach
pub fun element_of(o: *Object, ix: *Index, f: *Fact) res[Element, Fail]
```

the element segment the fact `f` of `o` states, which must be of ELEMENT.
its items live in tables of their own, which `element_dnit` releases

### element_dnit

```mach
pub fun element_dnit(el: *Element) err[Fail]
```

release the items `el` holds

### exports

```mach
pub fun exports(o: *Object, ix: *Index, at: *Export, count: usize) err[Fail]
```

state the `count` exports at `at` of `o`, in the order the export section
lists them

### exports_of

```mach
pub fun exports_of(o: *Object, ix: *Index) res[opt[Table[Export]], Fail]
```

the exports `o` states, in the order the export section lists them, their
names in the fact's bytes, none for an object that states no export
section

### start

```mach
pub fun start(o: *Object, ix: *Index, function: Id[Entry]) err[Fail]
```

state that the function entry `function` of `o` is its start function

### start_of

```mach
pub fun start_of(o: *Object, ix: *Index) res[opt[Id[Entry]], Fail]
```

the start function `o` states, none for an object that states none

### data_count

```mach
pub fun data_count(o: *Object, count: u64) err[Fail]
```

state that `o` writes a data count section, of `count` data segments

### producers

```mach
pub fun producers(o: *Object, at: *Produced, count: usize) err[Fail]
```

state the producers section of `o`: the `count` values at `at`, each
field's values consecutive

