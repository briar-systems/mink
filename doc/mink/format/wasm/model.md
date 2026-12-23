[mink](../../README.md) / [format](../README.md) / [wasm](README.md) / **model**

# mink.format.wasm.model

the wasm model, every byte of a WebAssembly module

a module is a magic, a version and a run of sections, each an id byte, a
LEB128 size and a payload. every LEB128 number the model decodes keeps the
width it was written in, as producers pad the sizes and immediates a linker
patches to five bytes, so a writer gives back every input byte for byte. a
vector's items lie in one flat table of the module, named by a run: where
the first lies, how many, and the width of the count as written.

the core sections decode into typed records. the custom sections the tool
conventions define, linking, reloc.*, name, producers, target_features and
dylink.0, decode too. a function body, a constant expression and a data
segment's bytes are instruction streams, held as the bytes they are. a
section or a subsection whose contents do not parse is held raw, and a
custom section no convention names is held raw as opaque.

the index spaces follow the specification: the imports of a kind come
first, then the module's own definitions of that kind.

the model is mink's own. a producer hands mink a neutral object, stating
what it holds of a wasm module through mink.format.wasm.fact, and the
registry reads, writes and dumps a file through the model.

Source: [`src/format/wasm/model.mach`](../../../../src/format/wasm/model.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Leb`](#leb) | `rec` | an unsigned LEB128 number as written: its value and the bytes it took |
| [`Sleb`](#sleb) | `rec` | a signed LEB128 number as written |
| [`Run`](#run) | `rec` | a vector's items: where the first lies in its flat table, how many there are and the width of the count as written |
| [`Name`](#name) | `rec` | a name: its bytes and the width of its length as written |
| [`Expr`](#expr) | `rec` | a constant expression as written, its end opcode included |
| [`Heap`](#heap) | `tag` | a heap type, what a reference type refers to |
| [`RefType`](#reftype) | `rec` | a reference type: whether it holds null and the heap type it refers to |
| [`ValType`](#valtype) | `tag` | a value type: a number or vector type by its byte of the NUMBER table, or a reference type |
| [`FuncType`](#functype) | `rec` | a function type: its form byte, its parameters and its results, value types of the module's valtypes table |
| [`Storage`](#storage) | `tag` | how a field of a struct or an array stores its value |
| [`Field`](#field) | `rec` | a field of a struct or an array, and its mutability byte |
| [`Composite`](#composite) | `tag` | what a type of the type section describes |
| [`SubType`](#subtype) | `rec` | a type of the type section |
| [`RecType`](#rectype) | `rec` | one item of the type section: a type, or a recursion group of the types of `members`, which each take an index of the type space |
| [`Limits`](#limits) | `rec` | the limits of a table or a memory |
| [`TableType`](#tabletype) | `rec` | a table's type: the reference type of its elements and its limits |
| [`TableDef`](#tabledef) | `rec` | a table the module defines: its type, and the expression every element starts as when it is written with one |
| [`GlobalType`](#globaltype) | `rec` | a global's type: its value type and its mutability byte, 0 or 1 |
| [`TagType`](#tagtype) | `rec` | a tag's type: its attribute byte and its function type index |
| [`Desc`](#desc) | `tag` | what an import brings in, by its kind |
| [`Import`](#import) | `rec` | an import: the module and field names it comes from, its kind byte and what it brings in |
| [`Global`](#global) | `rec` | a global the module defines: its type and its initializer expression |
| [`Export`](#export) | `rec` | an export: its name, the kind byte of what it exports and that entry's index in the index space of its kind |
| [`Items`](#items) | `tag` | the items of an element segment: function indices of the indices table, or expressions of the exprs table |
| [`Element`](#element) | `rec` | an element segment |
| [`Function`](#function) | `rec` | a function body as written, locals and code, and the width of its size |
| [`Segment`](#segment) | `rec` | a data segment |
| [`Tag`](#tag) | `rec` | a tag the module defines: its attribute byte and its function type index |
| [`SegmentInfo`](#segmentinfo) | `rec` | linking section, WASM_SEGMENT_INFO |
| [`InitFunc`](#initfunc) | `rec` | linking section, WASM_INIT_FUNCS |
| [`ComdatItem`](#comdatitem) | `rec` | linking section, one member of a COMDAT: its kind byte and its index |
| [`Comdat`](#comdat) | `rec` | linking section, WASM_COMDAT_INFO |
| [`Symbol`](#symbol) | `rec` | linking section, WASM_SYMBOL_TABLE |
| [`Subbody`](#subbody) | `tag` | what a linking subsection holds |
| [`Subsection`](#subsection) | `rec` | a linking subsection: its id and the width of its size |
| [`Linking`](#linking) | `rec` | the linking section: its version and its subsections, which lie in the subsections table |
| [`Reloc`](#reloc) | `rec` | a relocation record |
| [`Relocs`](#relocs) | `rec` | a reloc.* section: the section it patches and its records |
| [`NameEntry`](#nameentry) | `rec` | name section, one entry of a name map |
| [`IndirectEntry`](#indirectentry) | `rec` | name section, one entry of an indirect name map, whose names lie in the name_entries table |
| [`NameBody`](#namebody) | `tag` | what a name subsection holds: the module name, a name map or an indirect name map |
| [`NameSub`](#namesub) | `rec` | a name subsection: its id, the width of its size and what it holds |
| [`Producer`](#producer) | `rec` | producers section, one field and its values of the versioned table |
| [`Versioned`](#versioned) | `rec` | producers section, one value of a field: a name and its version string |
| [`Feature`](#feature) | `rec` | target_features section, one feature |
| [`MemInfo`](#meminfo) | `rec` | dylink.0 section, WASM_DYLINK_MEM_INFO |
| [`ExportInfo`](#exportinfo) | `rec` | dylink.0 section, WASM_DYLINK_EXPORT_INFO: an export's name and its flags |
| [`ImportInfo`](#importinfo) | `rec` | dylink.0 section, WASM_DYLINK_IMPORT_INFO: an import's module and field names and its flags |
| [`DylinkBody`](#dylinkbody) | `tag` | what a dylink.0 subsection holds |
| [`DylinkSub`](#dylinksub) | `rec` | a dylink.0 subsection: its id, the width of its size and what it holds |
| [`Body`](#body) | `tag` | what a section's payload holds, after a custom section's name |
| [`Section`](#section) | `rec` | one section |
| [`Module`](#module) | `rec` | a whole module |
| [`Mark`](#mark) | `rec` | how much each table of a module and its store held, so a decode that fails leaves no trace |

| Functions | |
| :--- | :--- |
| [`names_type`](#names_type) | whether a reference type names a type of the type section by its index |
| [`value_names_type`](#value_names_type) | whether a value type names a type of the type section by its index |
| [`init`](#init) | an empty module whose tables and store live in `a` |
| [`dnit`](#dnit) | give everything the module owns back, reporting the first refusal |
| [`bytes`](#bytes) | the bytes `h` holds |
| [`name_bytes`](#name_bytes) | the bytes of a name |
| [`section_at`](#section_at) | the section `id` names |
| [`is_custom`](#is_custom) | whether a section is a custom section, so its payload starts with a name |
| [`rank`](#rank) | the rank of a section id in the order the specification fixes, which the custom section stands outside of, none for an id the specification has not assigned |
| [`index_imports`](#index_imports) | index the imports by kind, so each kind's imports answer by position |
| [`width_of`](#width_of) | the bytes a LEB128 number `v` takes written at `width`, its shortest form for SHORTEST |
| [`body_starts`](#body_starts) | where each function body of the code section run `r` starts in the section's payload, past the function count and the body's own size, pushed to `out` in order: the one statement of where a body lies in the code section, which the writer lays out the same way |
| [`note_section`](#note_section) | note what the section `id` is to the module: the linking section with its symbol table and segment info, or the dylink.0 section |
| [`imported`](#imported) | how many imports of `kind` the module has, zero for a kind it does not define |
| [`import_of`](#import_of) | the `index`th import of `kind`, none past the imports of that kind |
| [`name_is`](#name_is) | whether the name `n` is `want` |
| [`name_starts_with`](#name_starts_with) | whether the name `n` starts with `want` |
| [`defined`](#defined) | how many entries of `kind` the module defines itself |
| [`wide`](#wide) | whether the module addresses a 64-bit memory: any memory, imported or defined, whose limits carry the 64-bit flag |
| [`stated`](#stated) | what the module states in the field wasm codes an architecture by, the width of the addresses of its memories |
| [`kind_of`](#kind_of) | the kind of file the module is: an object when it carries a linking section, a shared module when it carries a dylink.0 section, a module otherwise |
| [`locate`](#locate) | the record that holds byte `offset` of the module, a nil record when none does |
| [`symbol_named`](#symbol_named) | whether a symbol of `kind` and `flags` carries a name: a data symbol always, a section symbol never, the rest when defined or named explicitly |
| [`symbol_placed`](#symbol_placed) | whether a symbol of `kind` and `flags` carries a segment, an offset and a size: a defined data symbol |
| [`symbol_indexed`](#symbol_indexed) | whether a symbol of `kind` carries an element or section index: every kind but data |
| [`import_kind`](#import_kind) | the kind of import a symbol of `kind` refers to, none for a data or section symbol |
| [`symbol_name`](#symbol_name) | the name of a symbol: the one it carries, the import field of an undefined function, global, tag or table that carries none, or the name of the section a section symbol names, which is empty for a section without one |
| [`mark`](#mark-1) | how much each table of `m` and its store hold now, for truncate to give back what a decode adds after it |
| [`truncate`](#truncate) | give back everything a decode added since `mark` read `k`, so the module holds what it held then |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `MAGIC_LEN` | `usize` | `4` |  |
| `HEADER_LEN` | `usize` | `8` |  |
| `MAGIC` | `[4]u8` | `[4]u8{...}` |  |
| `KIND_COUNT` | `usize` | `5` | the kinds of import, which number the index spaces |
| `ELEM_DESC_MASK` | `u64` | `tables.WASM_ELEM_SEGMENT_IS_PASSIVE.value \| tables.WASM_ELEM_SEGMENT_HAS_TABLE_NUMBER.value` | the element segment flags that say a kind byte, an element kind or a reference type, follows |
| `SHORTEST` | `u8` | `0xff` | the width a producer gives a number, a count or a size it has no written form of, which the writer writes in its shortest form |
| `LOCAL_LIMIT` | `u64` | `50000` | the most locals a function may hold, its parameters among them, an implementation limit |

## Types

### Leb

```mach
pub rec Leb {
    value: u64;
    width: u8;
}
```

an unsigned LEB128 number as written: its value and the bytes it took

### Sleb

```mach
pub rec Sleb {
    value: i64;
    width: u8;
}
```

a signed LEB128 number as written

### Run

```mach
pub rec Run {
    first: usize;
    count: usize;
    width: u8;
}
```

a vector's items: where the first lies in its flat table, how many there
are and the width of the count as written

### Name

```mach
pub rec Name {
    bytes: Held;
    width: u8;
}
```

a name: its bytes and the width of its length as written

### Expr

```mach
pub rec Expr {
    bytes: Held;
}
```

a constant expression as written, its end opcode included

### Heap

```mach
pub tag Heap: u8 {
    abstract: u8;
    index:    Sleb;
}
```

a heap type, what a reference type refers to

| Case | Payload | |
| :--- | :--- | :--- |
| `abstract` | `u8` | an abstract heap type, as func, extern, any or none, by its byte of the HEAP table |
| `index` | `Sleb` | a type of the type section by its index, written as a signed LEB128 of 33 bits that is not negative |

### RefType

```mach
pub rec RefType {
    nullable: bool;
    short:    bool;
    heap:     Heap;
}
```

a reference type: whether it holds null and the heap type it refers to.
`short` when it is written as the one byte of an abstract heap type, which
names the nullable reference to it, and the prefix of its nullability then
its heap type otherwise

### ValType

```mach
pub tag ValType: u8 {
    number:    u8;
    reference: RefType;
}
```

a value type: a number or vector type by its byte of the NUMBER table, or
a reference type

### FuncType

```mach
pub rec FuncType {
    form:    u8;
    params:  Run;
    results: Run;
}
```

a function type: its form byte, its parameters and its results, value
types of the module's valtypes table

### Storage

```mach
pub tag Storage: u8 {
    value:  ValType;
    packed: u8;
}
```

how a field of a struct or an array stores its value

| Case | Payload | |
| :--- | :--- | :--- |
| `value` | `ValType` | a value type |
| `packed` | `u8` | the byte of a packed storage type |

### Field

```mach
pub rec Field {
    storage: Storage;
    mutable: u8;
}
```

a field of a struct or an array, and its mutability byte

### Composite

```mach
pub tag Composite: u8 {
    function:  FuncType;
    structure: Run;
    array:     Field;
}
```

what a type of the type section describes

| Case | Payload | |
| :--- | :--- | :--- |
| `function` | `FuncType` | a function |
| `structure` | `Run` | a struct, its fields those of the module's fields table |
| `array` | `Field` | an array of the field |

### SubType

```mach
pub rec SubType {
    prefix:    u8;
    supers:    Run;
    composite: Composite;
}
```

a type of the type section. `prefix` is the byte that opens a declared
subtype, its supertypes then entries of the indices table, and zero for a
type written as its bare composite type

### RecType

```mach
pub rec RecType {
    grouped: bool;
    members: Run;
}
```

one item of the type section: a type, or a recursion group of the types of
`members`, which each take an index of the type space. a group is opened by
its prefix, a single type by none

### Limits

```mach
pub rec Limits {
    flags: u8;
    min:   Leb;
    max:   Leb;
    page:  Leb;
}
```

the limits of a table or a memory. `max` is written when the flags say so,
and `page` when they say the page size is

### TableType

```mach
pub rec TableType {
    elem:   RefType;
    limits: Limits;
}
```

a table's type: the reference type of its elements and its limits

### TableDef

```mach
pub rec TableDef {
    type: TableType;
    init: opt[Expr];
}
```

a table the module defines: its type, and the expression every element
starts as when it is written with one

### GlobalType

```mach
pub rec GlobalType {
    valtype: ValType;
    mutable: u8;
}
```

a global's type: its value type and its mutability byte, 0 or 1

### TagType

```mach
pub rec TagType {
    attribute: u8;
    type:      Leb;
}
```

a tag's type: its attribute byte and its function type index

### Desc

```mach
pub tag Desc: u8 {
    function: Leb;
    table:    TableType;
    memory:   Limits;
    global:   GlobalType;
    tag_type: TagType;
}
```

what an import brings in, by its kind

### Import

```mach
pub rec Import {
    module: Name;
    field:  Name;
    kind:   u8;
    desc:   Desc;
}
```

an import: the module and field names it comes from, its kind byte and
what it brings in

### Global

```mach
pub rec Global {
    type: GlobalType;
    init: Expr;
}
```

a global the module defines: its type and its initializer expression

### Export

```mach
pub rec Export {
    name:  Name;
    kind:  u8;
    index: Leb;
}
```

an export: its name, the kind byte of what it exports and that entry's
index in the index space of its kind

### Items

```mach
pub tag Items: u8 {
    indices: Run;
    exprs:   Run;
}
```

the items of an element segment: function indices of the indices table, or
expressions of the exprs table

### Element

```mach
pub rec Element {
    flags:  Leb;
    table:  Leb;
    offset: Expr;
    kind:   u8;
    type:   RefType;
    items:  Items;
}
```

an element segment. the table index is written when the flags name one,
the offset when the segment is active, and when the flags carry the
passive or the table number bit the element kind byte of a segment of
indices or the reference type of a segment of expressions

### Function

```mach
pub rec Function {
    width: u8;
    body:  Held;
}
```

a function body as written, locals and code, and the width of its size

### Segment

```mach
pub rec Segment {
    flags:  Leb;
    memory: Leb;
    offset: Expr;
    width:  u8;
    data:   Held;
}
```

a data segment. the memory index is written when the flags name one, the
offset when the segment is active. `width` is the width of the data length

### Tag

```mach
pub rec Tag {
    attribute: u8;
    type:      Leb;
}
```

a tag the module defines: its attribute byte and its function type index

### SegmentInfo

```mach
pub rec SegmentInfo {
    name:  Name;
    align: Leb;
    flags: Leb;
}
```

linking section, WASM_SEGMENT_INFO

### InitFunc

```mach
pub rec InitFunc {
    priority: Leb;
    symbol:   Leb;
}
```

linking section, WASM_INIT_FUNCS

### ComdatItem

```mach
pub rec ComdatItem {
    kind:  u8;
    index: Leb;
}
```

linking section, one member of a COMDAT: its kind byte and its index

### Comdat

```mach
pub rec Comdat {
    name:  Name;
    flags: Leb;
    items: Run;
}
```

linking section, WASM_COMDAT_INFO. the items lie in the comdat_items table

### Symbol

```mach
pub rec Symbol {
    kind:    u8;
    flags:   Leb;
    index:   Leb;
    named:   bool;
    name:    Name;
    segment: Leb;
    offset:  Leb;
    size:    Leb;
}
```

linking section, WASM_SYMBOL_TABLE. `index` is the element index of a
function, global, tag or table symbol and the section index of a section
symbol. a name is written for a data symbol, and for a function, global,
tag or table symbol that is defined or has an explicit name. the segment,
offset and size are written for a defined data symbol

### Subbody

```mach
pub tag Subbody: u8 {
    raw:      Raw;
    segments: Run;
    inits:    Run;
    comdats:  Run;
    symbols:  Run;
}
```

what a linking subsection holds

### Subsection

```mach
pub rec Subsection {
    id:    u8;
    width: u8;
    body:  Subbody;
}
```

a linking subsection: its id and the width of its size

### Linking

```mach
pub rec Linking {
    version:     Leb;
    subsections: Run;
}
```

the linking section: its version and its subsections, which lie in the
subsections table

### Reloc

```mach
pub rec Reloc {
    type:   u8;
    offset: Leb;
    index:  Leb;
    addend: Sleb;
}
```

a relocation record. the addend is written when the type's row says so

### Relocs

```mach
pub rec Relocs {
    section: Leb;
    entries: Run;
}
```

a reloc.* section: the section it patches and its records

### NameEntry

```mach
pub rec NameEntry {
    index: Leb;
    name:  Name;
}
```

name section, one entry of a name map

### IndirectEntry

```mach
pub rec IndirectEntry {
    index: Leb;
    names: Run;
}
```

name section, one entry of an indirect name map, whose names lie in the
name_entries table

### NameBody

```mach
pub tag NameBody: u8 {
    raw:      Raw;
    module:   Name;
    map:      Run;
    indirect: Run;
}
```

what a name subsection holds: the module name, a name map or an indirect
name map

### NameSub

```mach
pub rec NameSub {
    id:    u8;
    width: u8;
    body:  NameBody;
}
```

a name subsection: its id, the width of its size and what it holds

### Producer

```mach
pub rec Producer {
    name:   Name;
    values: Run;
}
```

producers section, one field and its values of the versioned table

### Versioned

```mach
pub rec Versioned {
    name:    Name;
    version: Name;
}
```

producers section, one value of a field: a name and its version string

### Feature

```mach
pub rec Feature {
    prefix: u8;
    name:   Name;
}
```

target_features section, one feature

### MemInfo

```mach
pub rec MemInfo {
    memory_size:  Leb;
    memory_align: Leb;
    table_size:   Leb;
    table_align:  Leb;
}
```

dylink.0 section, WASM_DYLINK_MEM_INFO

### ExportInfo

```mach
pub rec ExportInfo {
    name:  Name;
    flags: Leb;
}
```

dylink.0 section, WASM_DYLINK_EXPORT_INFO: an export's name and its flags

### ImportInfo

```mach
pub rec ImportInfo {
    module: Name;
    field:  Name;
    flags:  Leb;
}
```

dylink.0 section, WASM_DYLINK_IMPORT_INFO: an import's module and field
names and its flags

### DylinkBody

```mach
pub tag DylinkBody: u8 {
    raw:     Raw;
    mem:     MemInfo;
    needed:  Run;
    exports: Run;
    imports: Run;
    paths:   Run;
}
```

what a dylink.0 subsection holds. needed and paths are names of the names
table

### DylinkSub

```mach
pub rec DylinkSub {
    id:    u8;
    width: u8;
    body:  DylinkBody;
}
```

a dylink.0 subsection: its id, the width of its size and what it holds

### Body

```mach
pub tag Body: u8 {
    raw:       Raw;
    types:     Run;
    imports:   Run;
    functions: Run;
    tables:    Run;
    memories:  Run;
    globals:   Run;
    exports:   Run;
    start:     Leb;
    elements:  Run;
    code:      Run;
    data:      Run;
    datacount: Leb;
    tags:      Run;
    linking:   Linking;
    relocs:    Relocs;
    names:     Run;
    producers: Run;
    features:  Run;
    dylink:    Run;
}
```

what a section's payload holds, after a custom section's name

| Case | Payload | |
| :--- | :--- | :--- |
| `raw` | `Raw` | bytes no codec decodes, and why |
| `types` | `Run` | the items of the type section |
| `imports` | `Run` | imports |
| `functions` | `Run` | the type index of each defined function |
| `tables` | `Run` | the tables the module defines |
| `memories` | `Run` | memory limits |
| `globals` | `Run` | globals |
| `exports` | `Run` | exports |
| `start` | `Leb` | the start function index |
| `elements` | `Run` | element segments |
| `code` | `Run` | function bodies |
| `data` | `Run` | data segments |
| `datacount` | `Leb` | the declared data segment count |
| `tags` | `Run` | tags |
| `linking` | `Linking` | the linking section |
| `relocs` | `Relocs` | a reloc.* section |
| `names` | `Run` | the name section's subsections |
| `producers` | `Run` | the producers section's fields |
| `features` | `Run` | the target_features section's features |
| `dylink` | `Run` | the dylink.0 section's subsections |

### Section

```mach
pub rec Section {
    id:      u8;
    at:      u64;
    payload: u64;
    size:    Leb;
    name:    Name;
    body:    Body;
}
```

one section

| Field | Type | |
| :--- | :--- | :--- |
| `id` | `u8` | the section id |
| `at` | `u64` | the file offset of the id byte |
| `payload` | `u64` | the file offset of the payload |
| `size` | `Leb` | the payload size as written, which the writer recomputes at the same width |
| `name` | `Name` | the name, of a custom section |
| `body` | `Body` | what the payload holds |

### Module

```mach
pub rec Module {
    a:             *std.allocator.Allocator;
    version:       u32;
    sections:      Table[Section];
    store:         Store;
    valtypes:      Vector[ValType];
    types:         Vector[SubType];
    recs:          Vector[RecType];
    fields:        Vector[Field];
    imports:       Table[Import];
    functions:     Vector[Leb];
    tables:        Vector[TableDef];
    memories:      Vector[Limits];
    globals:       Vector[Global];
    exports:       Vector[Export];
    elements:      Vector[Element];
    indices:       Vector[Leb];
    exprs:         Vector[Expr];
    code:          Vector[Function];
    data:          Vector[Segment];
    tags:          Vector[Tag];
    subsections:   Vector[Subsection];
    segment_infos: Vector[SegmentInfo];
    inits:         Vector[InitFunc];
    comdats:       Vector[Comdat];
    comdat_items:  Vector[ComdatItem];
    symbols:       Table[Symbol];
    relocs:        Vector[Reloc];
    name_subs:     Vector[NameSub];
    name_entries:  Vector[NameEntry];
    indirects:     Vector[IndirectEntry];
    producers:     Vector[Producer];
    versioned:     Vector[Versioned];
    features:      Vector[Feature];
    dylink_subs:   Vector[DylinkSub];
    names:         Vector[Name];
    export_infos:  Vector[ExportInfo];
    import_infos:  Vector[ImportInfo];
    by_kind:       Vector[Id[Import]];
    kinds:         [KIND_COUNT]Run;
    linking:       opt[Id[Section]];
    dylink:        opt[Id[Section]];
    symtab:        opt[Run];
    seginfo:       opt[Run];
}
```

a whole module

| Field | Type | |
| :--- | :--- | :--- |
| `a` | `*std.allocator.Allocator` | the allocator every table lives in |
| `version` | `u32` | the version field |
| `sections` | `Table[Section]` | the sections in file order |
| `store` | `Store` | the bytes the model owns |
| `by_kind` | `Vector[Id[Import]]` | the imports grouped by kind, each group a run of ids |
| `kinds` | `[KIND_COUNT]Run` | the group of each kind |
| `linking` | `opt[Id[Section]]` | the linking section, when there is one |
| `dylink` | `opt[Id[Section]]` | the dylink.0 section, when there is one |
| `symtab` | `opt[Run]` | the symbol table of the linking section, when there is one |
| `seginfo` | `opt[Run]` | the segment info of the linking section, when there is one the rest are the flat tables the runs name |

### Mark

```mach
pub rec Mark {
    sections:      usize;
    store:         usize;
    valtypes:      usize;
    types:         usize;
    recs:          usize;
    fields:        usize;
    imports:       usize;
    functions:     usize;
    tables:        usize;
    memories:      usize;
    globals:       usize;
    exports:       usize;
    elements:      usize;
    indices:       usize;
    exprs:         usize;
    code:          usize;
    data:          usize;
    tags:          usize;
    subsections:   usize;
    segment_infos: usize;
    inits:         usize;
    comdats:       usize;
    comdat_items:  usize;
    symbols:       usize;
    relocs:        usize;
    name_subs:     usize;
    name_entries:  usize;
    indirects:     usize;
    producers:     usize;
    versioned:     usize;
    features:      usize;
    dylink_subs:   usize;
    names:         usize;
    export_infos:  usize;
    import_infos:  usize;
    by_kind:       usize;
}
```

how much each table of a module and its store held, so a decode that fails
leaves no trace

## Functions

### names_type

```mach
pub fun names_type(r: *RefType) bool
```

whether a reference type names a type of the type section by its index

### value_names_type

```mach
pub fun value_names_type(v: *ValType) bool
```

whether a value type names a type of the type section by its index

### init

```mach
pub fun init(a: *std.allocator.Allocator) Module
```

an empty module whose tables and store live in `a`

| Parameter | |
| :--- | :--- |
| `a` | the allocator every table of the module uses |
| **returns** | the module, with no sections and version zero, which the caller gives back with dnit |

### dnit

```mach
pub fun dnit(m: *Module) err[Fail]
```

give everything the module owns back, reporting the first refusal

### bytes

```mach
pub fun bytes(m: *Module, h: *Held) Bytes
```

the bytes `h` holds

### name_bytes

```mach
pub fun name_bytes(m: *Module, n: *Name) Bytes
```

the bytes of a name

### section_at

```mach
pub fun section_at(m: *Module, id: Id[Section]) *Section
```

the section `id` names

### is_custom

```mach
pub fun is_custom(s: *Section) bool
```

whether a section is a custom section, so its payload starts with a name

### rank

```mach
pub fun rank(id: u8) opt[u8]
```

the rank of a section id in the order the specification fixes, which the
custom section stands outside of, none for an id the specification has not
assigned

### index_imports

```mach
pub fun index_imports(m: *Module) err[Fail]
```

index the imports by kind, so each kind's imports answer by position. a
module whose imports changed calls this again. an import of a kind the
specification does not define is refused

### width_of

```mach
pub fun width_of(width: u8, v: u64) u64
```

the bytes a LEB128 number `v` takes written at `width`, its shortest form
for SHORTEST

### body_starts

```mach
pub fun body_starts(m: *Module, r: *Run, out: *Vector[u64]) err[Fail]
```

where each function body of the code section run `r` starts in the
section's payload, past the function count and the body's own size, pushed
to `out` in order: the one statement of where a body lies in the code
section, which the writer lays out the same way

### note_section

```mach
pub fun note_section(m: *Module, id: Id[Section])
```

note what the section `id` is to the module: the linking section with its
symbol table and segment info, or the dylink.0 section. whoever adds such
a section calls this, so the module answers its kind and its tables

### imported

```mach
pub fun imported(m: *Module, kind: u8) usize
```

how many imports of `kind` the module has, zero for a kind it does not define

### import_of

```mach
pub fun import_of(m: *Module, kind: u8, index: u64) opt[*Import]
```

the `index`th import of `kind`, none past the imports of that kind

### name_is

```mach
pub fun name_is(n: Bytes, want: str) bool
```

whether the name `n` is `want`

### name_starts_with

```mach
pub fun name_starts_with(n: Bytes, want: str) bool
```

whether the name `n` starts with `want`

### defined

```mach
pub fun defined(m: *Module, kind: u8) usize
```

how many entries of `kind` the module defines itself

### wide

```mach
pub fun wide(m: *Module) bool
```

whether the module addresses a 64-bit memory: any memory, imported or
defined, whose limits carry the 64-bit flag

### stated

```mach
pub fun stated(m: *Module) Stated
```

what the module states in the field wasm codes an architecture by, the
width of the addresses of its memories

### kind_of

```mach
pub fun kind_of(m: *Module) res[*Kind, Fail]
```

the kind of file the module is: an object when it carries a linking
section, a shared module when it carries a dylink.0 section, a module
otherwise

### locate

```mach
pub fun locate(m: *Module, offset: u64) Location
```

the record that holds byte `offset` of the module, a nil record when none
does. the sections are in file order, so the one at or before the offset
holds it when its payload reaches it

### symbol_named

```mach
pub fun symbol_named(kind: u8, flags: u64) bool
```

whether a symbol of `kind` and `flags` carries a name: a data symbol
always, a section symbol never, the rest when defined or named explicitly

### symbol_placed

```mach
pub fun symbol_placed(kind: u8, flags: u64) bool
```

whether a symbol of `kind` and `flags` carries a segment, an offset and a
size: a defined data symbol

### symbol_indexed

```mach
pub fun symbol_indexed(kind: u8) bool
```

whether a symbol of `kind` carries an element or section index: every kind
but data

### import_kind

```mach
pub fun import_kind(kind: u8) opt[u8]
```

the kind of import a symbol of `kind` refers to, none for a data or section
symbol

### symbol_name

```mach
pub fun symbol_name(m: *Module, s: *Symbol) opt[Bytes]
```

the name of a symbol: the one it carries, the import field of an undefined
function, global, tag or table that carries none, or the name of the
section a section symbol names, which is empty for a section without one.
none when the index the symbol holds lies outside its space

### mark

```mach
pub fun mark(m: *Module) Mark
```

how much each table of `m` and its store hold now, for truncate to give
back what a decode adds after it

### truncate

```mach
pub fun truncate(m: *Module, k: Mark)
```

give back everything a decode added since `mark` read `k`, so the module
holds what it held then

