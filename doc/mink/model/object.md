[mink](../README.md) / [model](README.md) / **object**

# mink.model.object

the neutral object, the form the linker works in

every format converts its own model to and from this one, and every
producer hands mink an object in this form. it is shaped against the union
of the formats: no field is named after one, and a fact only one format has
is a format fact keyed by that format. an ABI fact of the architecture is a
trait, stated as a row of the trait catalog, never as a format's bits. a fact
an input does not state is absent, never a default.

Source: [`src/model/object.mach`](../../../src/model/object.mach)

Uses types from [`mink.model.bridge`](bridge.md), [`mink.model.debug`](debug.md), [`mink.model.directive`](directive.md), [`mink.model.frame`](frame.md), [`mink.model.reloc`](reloc.md), [`mink.model.section`](section.md), [`mink.model.symbol`](symbol.md), [`mink.model.target`](target.md).

| Type | | |
| :--- | :--- | :--- |
| [`Contents`](#contents) | `tag` | what a section or record holds |
| [`Section`](#section) | `rec` | name:        the section's name, none for a section that states only its              kind, which a format names from its kind when it lowers it kind:        the role it plays flags:       the flags it carries align:       its alignment, a power of two entsize:     the size of one entry of a merge section or of an unwind              index of fixed entries, zero otherwise |
| [`Place`](#place) | `rec` | a place in a section |
| [`Sequence`](#sequence) | `rec` | a stretch of code in one section and the source lines it comes from |
| [`Common`](#common) | `rec` | a common block the linker allocates |
| [`Named`](#named) | `rec` | a symbol a loader finds by name |
| [`Export`](#export) | `tag` | how a loader finds a symbol a shared library defines |
| [`Definition`](#definition) | `tag` | where a symbol's value comes from |
| [`Version`](#version) | `rec` | a symbol version, as ELF verdef and verneed name one |
| [`Fallback`](#fallback) | `rec` | the symbol that defines a weak external when nothing else does, as a COFF weak external names one |
| [`Symbol`](#symbol) | `rec` | size:        the size the input states, a known nonzero size or absent |
| [`Target`](#target) | `tag` | what a relocation refers to |
| [`Reloc`](#reloc) | `rec` | section: the section the relocation patches offset:  the place within it kind:    what it computes target:  what it refers to addend:  the addend, read from the record or from the field minus:   the symbol subtracted, for a difference kind |
| [`Group`](#group) | `rec` | signature: the name copies of the group are matched by rule:      how a copy is chosen leader:    for an associative group, the section it is kept with |
| [`Note`](#note) | `rec` | a system note: an owner's name, its type and its descriptor |
| [`Fact`](#fact) | `rec` | a fact only one format carries, keyed by that format, as a Mach-O build version or the ELF e_flags bits no trait row maps are |
| [`Import`](#import) | `rec` | an imported entry or symbol: the module and the field it comes from |
| [`Entry`](#entry) | `rec` | an entry of an index space |
| [`Versions`](#versions) | `rec` | the versions of a shared library, as a Mach-O dylib states them |
| [`Library`](#library) | `rec` | a shared library, as what an image importing from it needs: an object describing one is an input that defines symbols for the loader to bind and contributes no sections, each symbol it defines stating how the loader finds it |
| [`Dependency`](#dependency) | `rec` | a shared library an object links against |
| [`Directive`](#directive) | `rec` | an instruction the object carries for whoever links it |
| [`CtRange`](#ctrange) | `rec` | the part of a section, from `start` up to, and not including, `end`, whose code a producer built to run in constant time |
| [`ResourceKey`](#resourcekey) | `tag` | what names a resource's type or name: a number, or a string of UTF-16 code units, little endian and with no terminator, as a PE resource directory entry names one by an integer ID or by a directory string (PE Format, The .rsrc Section) |
| [`Resource`](#resource) | `rec` | a unit of resource data an object carries for the resource tree of the image it is linked into |
| [`Cie`](#cie) | `rec` | the facts a frame's rules begin from, as a DWARF CIE states them |
| [`Pointer`](#pointer) | `rec` | how a frame names its personality routine or language specific data: the symbol plus an addend, as a relocation names a place, and whether that is the routine or table or a slot the object holds that holds its address, as GCC's DW.ref symbols hold a personality's |
| [`Frame`](#frame) | `rec` | how to unwind one function |
| [`Storage`](#storage) | `tag` | where a global a debugger reads is |
| [`Global`](#global) | `rec` | a global variable a debugger reads, at the unit's scope |
| [`Range`](#range) | `rec` | where a variable is from the mark `start` up to the mark `end` |
| [`Scoped`](#scoped) | `rec` | a run of code of the innermost scope `scope`, from the mark `start` up to the mark `end`, which every scope around that one holds too |
| [`Subprogram`](#subprogram) | `rec` | one function's code a debugger reads |
| [`Debug`](#debug) | `rec` | the debug records an object states, which a format lowers to its debugging information |
| [`Bridge`](#bridge) | `rec` | the thunk that bridges a symbol between the two conventions of an image |
| [`Parts`](#parts) | `def` | a set of the parts an object may state besides its sections, symbols and relocations, each a thing a file of a format either carries or cannot |
| [`Object`](#object) | `rec` | a:            the allocator every table and store of the object lives in target:       what the object is for kind:         the kind of file it is, a row of the kind catalog, which says               what a link may do with it |
| [`Exports`](#exports) | `tag` | what a format states of the exports of an object |

| Functions | |
| :--- | :--- |
| [`holds`](#holds) | whether the object itself holds the definition `d` |
| [`init`](#init) | an empty object of the kind `kind` for the architecture `arch`, stating nothing else of its target |
| [`clear`](#clear) | give back everything the object owns but its names, reporting the first refusal |
| [`dnit`](#dnit) | give everything the object owns back, reporting the first refusal |
| [`held_bytes`](#held_bytes) | about the bytes `o` holds: each of its stores and tables at its length, with the rows and rules its line sequences and frames own and the buffers it adopted, which a caller bounding the memory of objects it keeps reads |
| [`adopt`](#adopt) | take ownership of the input buffer `bytes`, so every byte the object borrows from it stays valid until the object is cleared or released, which frees it with the allocator the vector carries |
| [`copy`](#copy) | a copy of `o` that owns what `o` owns, so changing it, as lowering its records does, leaves `o` as it was, and the two are released in either order |
| [`parts`](#parts-1) | the parts `o` states |
| [`has_records`](#has_records) | whether `o` states records a format lowers into sections when it writes the object, its line sequences, its frames and its debug records, or a relocation names the line table its lowering makes |
| [`aims_lines`](#aims_lines) | whether a relocation of `o` names the line table its lowering makes |
| [`first_versioned`](#first_versioned) | the index of the first symbol of `o` that states a version, for a format that has none to write |
| [`lines_dnit`](#lines_dnit) | give the line records back, as a format does once it has lowered them into sections and relocations |
| [`debug_dnit`](#debug_dnit) | give the debug records back, as a format does once it has lowered them |
| [`frames_dnit`](#frames_dnit) | give the frame records back, as a format does once it has lowered them |
| [`is_empty`](#is_empty) | whether `o` holds no name, entry, trait or resource, no record, states no frame destinations and describes no library |
| [`blank_init`](#blank_init) | an empty object for the architecture and of the kind of `o`, in the allocator `o` lives in, for a conversion to build and commit to `o` only once it succeeds |
| [`commit`](#commit) | replace the empty object `o` by `built`, which `o` owns from then on, the buffers `o` adopted carried to it |
| [`take_names`](#take_names) | make `names` the object's names, so each handle the layer above interned in it names the same bytes in the object, and a symbol, section or directive takes it as it stands, with no second interning |
| [`name`](#name) | intern the `n` bytes at `p` as a name of `o` |
| [`name_str`](#name_str) | intern the NUL-terminated string `s` as a name of `o`, as `name` does |
| [`name_of`](#name_of) | the bytes of a name, valid until the next name is interned |
| [`section_name`](#section_name) | the name section `s` is written with: its own, or the one `naming` gives its key when it states none |
| [`own`](#own) | a copy of the `n` bytes at `p` the object owns |
| [`contents_of`](#contents_of) | the contents of a section of `kind` holding the `n` bytes at `p`: a copy the object owns, or the zero fill where the kind holds no bits, which refuses bytes that are not zero |
| [`bytes`](#bytes) | the bytes of `c`, nil for a zero fill |
| [`add_section`](#add_section) | a section of a kind that holds no bits is a zero fill, and one given bytes is refused, since the link lays such a section out with no room in the file |
| [`add_resource`](#add_resource) | a resource whose type or name is a string of an odd number of bytes, which holds no whole UTF-16 code unit, is refused |
| [`add_bridge`](#add_bridge) | a bridge naming a symbol the object does not hold is refused |
| [`sized`](#sized) | the symbol size a stated byte count is: none for zero |
| [`add_symbol`](#add_symbol) | add the symbol `s`, refusing one that states a size of zero, which `sized` gives as none, and a definition other than undefined that is a library's where the object describes no library, or is not where it describes one |
| [`add_reloc`](#add_reloc) | a relocation whose kind and target disagree on whether it refers to anything is refused here, before any write or link, and names its place |
| [`add_file`](#add_file) | add the source file `f`, refusing a file the table already holds under the same directory and name |
| [`file_named`](#file_named) | the file of `directory` and `name`, none when the table holds none |
| [`add_sequence`](#add_sequence) | begin a line sequence over the code from `start` up to `end` in one section |
| [`add_row`](#add_row) | add the row `r` to the sequence `seq`, after the rows it holds |
| [`add_group`](#add_group) | add the group `g`, unchecked |
| [`add_note`](#add_note) | add the note `n`, unchecked |
| [`add_fact`](#add_fact) | add the fact `f`, unchecked |
| [`add_entry`](#add_entry) | add the entry `e` of an index space, unchecked |
| [`add_library`](#add_library) | add `l` to the shared libraries the object links against, unchecked |
| [`add_directive`](#add_directive) | add the directive `d`, refusing one whose text or symbol is not a name of the object |
| [`mark_ct`](#mark_ct) | mark the range `r` as code built to run in constant time, refusing a range `ct_fits` refuses |
| [`ct_fits`](#ct_fits) | whether the range `r` lies in a section of `o`, refusing one naming a section `o` does not hold, one outside its section and one that ends before it starts |
| [`add_frame`](#add_frame) | begin the frame of the function `function`, from `start` up to `end` of its section, whose rules begin from a CIE of the alignment factors `code_align` and `data_align` |
| [`add_initial`](#add_initial) | add `r` to the rules frame `f` begins from |
| [`add_step`](#add_step) | add the step `s` to frame `f`, after its steps |
| [`state`](#state) | state `s` on the trait axis `x`, refused for an axis the object's architecture does not have, a value the axis does not have, an axis already stated, an ISA string for another row, and a value of an axis the row fixes other than the one it fixes |
| [`stated`](#stated) | what the object states on `x`, none when it states nothing |
| [`effective`](#effective) | what the object holds on `x`: what it states, what its architecture fixes, or what leaving the axis unstated means, none when that places no constraint |
| [`exported`](#exported) | mark each symbol an export directive names, refusing a directive the format has no form for |
| [`offers`](#offers) | whether a shared library offers `s` to other images: it is external, the library defines it and it is of a visibility the image exports |
| [`demands`](#demands) | whether `s` refers to a definition another object makes, external and undefined |
| [`section_at`](#section_at) | the section `id` names, which must be one `o` holds |
| [`symbol_at`](#symbol_at) | the symbol `id` names, which must be one `o` holds |
| [`file_at`](#file_at) | the source file `id` names, which must be one `o` holds |
| [`sequence_at`](#sequence_at) | the line sequence `id` names, which must be one `o` holds |
| [`group_at`](#group_at) | the group `id` names, which must be one `o` holds |
| [`fact`](#fact-1) | the fact `f` states under `key`, none when it states none |
| [`leader_of`](#leader_of) | the section whose fate `s` shares: `s` itself, or for a member of an associative group, the section that group is kept with, followed to the end |
| [`size_of`](#size_of) | the size of the contents of `s`, zero while it states none |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `UNLOWERED_LINES` | `str` | `"a relocation names the line table the lowering did not point at its section"` | the refusal of a relocation naming the line table where only a lowered object reaches, as every lowering points it at its section |
| `GROUPS` | `Parts` | `0x1` | section groups |
| `NOTES` | `Parts` | `0x2` | notes |
| `FACTS` | `Parts` | `0x4` | format facts |
| `ENTRIES` | `Parts` | `0x8` | entries of index spaces |
| `LINES` | `Parts` | `0x10` | line sequences, or a relocation that names the line table made of them |
| `FRAMES` | `Parts` | `0x20` | unwind frames |
| `DEBUG` | `Parts` | `0x40` | debug records |
| `TRAITS` | `Parts` | `0x80` | trait axes |
| `LIBRARY` | `Parts` | `0x100` | the description of the library the object is |
| `LIBRARIES` | `Parts` | `0x200` | libraries it links against |
| `DIRECTIVES` | `Parts` | `0x400` | directives to whoever links it |
| `CT` | `Parts` | `0x800` | ranges of code built to run in constant time, which cross files only as the mink note mink.lower.mark encodes, so a file with no place for the note cannot carry them |
| `RESOURCES` | `Parts` | `0x1000` | resources for an image's resource tree |
| `BRIDGES` | `Parts` | `0x2000` | thunks bridging the conventions of an image |

## Types

### Contents

```mach
pub tag Contents: u8 {
    zero: u64;
    held: Held;
}
```

what a section or record holds

| Case | Payload | |
| :--- | :--- | :--- |
| `zero` | `u64` | a zero fill of this many bytes, with nothing in the file |
| `held` | `Held` | bytes of an input or of the object's store |

### Section

```mach
pub rec Section {
    name:        opt[Id[Name]];
    kind:        *mink.model.section.Kind;
    flags:       mink.model.section.Flags;
    align:       u64;
    entsize:     u64;
    contents:    Contents;
    owner:       opt[Id[Section]];
    group:       opt[Id[Group]];
    disposition: *mink.model.section.Disposition;
    priority:    opt[u32];
    unstated:    bool;
}
```

name:        the section's name, none for a section that states only its
             kind, which a format names from its kind when it lowers it
kind:        the role it plays
flags:       the flags it carries
align:       its alignment, a power of two
entsize:     the size of one entry of a merge section or of an unwind
             index of fixed entries, zero otherwise. a section of a kind
             keyed by its element size states one the kind takes, which
             divides its size
contents:    its bytes or zero fill
owner:       the section it depends on, as a COFF associative member or an
             ELF link-order section does
group:       the group it is a member of
disposition: how garbage collection treats it
priority:    where a table of functions the loader runs orders among the
             tables of its kind, a lower priority first, none for a table
             that states none
unstated:    it holds offsets into its object's sections that no relocation
             states, as debugging information a reader could not walk
             whole, which read true only while what they name stays where
             the object put it

### Place

```mach
pub rec Place {
    section: Id[Section];
    offset:  u64;
}
```

a place in a section

### Sequence

```mach
pub rec Sequence {
    start: Place;
    end:   u64;
    rows:  Vector[Row];
}
```

a stretch of code in one section and the source lines it comes from

the sequence covers the offsets from `start` up to, and not including, `end`.
it has no end marker row: the end it states is the whole of it, and a format
whose encoding closes a sequence with one writes it. a row may still lie at
`end`, stating a location after the sequence's last instruction

| Field | Type | |
| :--- | :--- | :--- |
| `start` | `Place` | where the code begins, the place of the function it is for |
| `end` | `u64` | the offset within the section where the code ends |
| `rows` | `Vector[Row]` | the rows, in ascending offset order, each in [start, end] |

### Common

```mach
pub rec Common {
    size:  u64;
    align: u64;
}
```

a common block the linker allocates

### Named

```mach
pub rec Named {
    name:  Id[Name];
    hint:  opt[u16];
    align: opt[u64];
    at:    opt[u64];
    home:  opt[Library];
}
```

a symbol a loader finds by name

| Field | Type | |
| :--- | :--- | :--- |
| `name` | `Id[Name]` | the name the library exports it by, which the format may derive from the symbol's own name, as a PE import name type does |
| `hint` | `opt[u16]` | where the library's table of names likely holds it, absent where the format has none or the input states none |
| `align` | `opt[u64]` | the alignment the library's placement of it shows, which a copy of it keeps, absent where the format or the input states none |
| `at` | `opt[u64]` | where the library places it, so two names of one place name one storage, absent where the format or the input states none |
| `home` | `opt[Library]` | the library a loader finds it in where that is not the one describing it, as a `$ld$previous$` directive of a Mach-O library states |

### Export

```mach
pub tag Export: u8 {
    named:   Named;
    ordinal: u16;
}
```

how a loader finds a symbol a shared library defines

| Case | Payload | |
| :--- | :--- | :--- |
| `named` | `Named` | by a name |
| `ordinal` | `u16` | by the number the library exports it by, with no name |

### Definition

```mach
pub tag Definition: u8 {
    undefined;
    placed:   Place;
    absolute: u64;
    common:   Common;
    entry:    Id[Entry];
    library:  Export;
}
```

where a symbol's value comes from

| Case | Payload | |
| :--- | :--- | :--- |
| `undefined` |  | another object defines it |
| `placed` | `Place` | a place in a section |
| `absolute` | `u64` | a fixed value |
| `common` | `Common` | a common block |
| `entry` | `Id[Entry]` | an entry of an index space |
| `library` | `Export` | the shared library the object describes defines it, at an address only its loader knows, and the loader finds it as stated |

### Version

```mach
pub rec Version {
    name:    Id[Name];
    default: bool;
}
```

a symbol version, as ELF verdef and verneed name one

| Field | Type | |
| :--- | :--- | :--- |
| `name` | `Id[Name]` | the version's name |
| `default` | `bool` | the version an unversioned reference binds, as `name@@VER` defines it. a reference names a version and leaves this false |

### Fallback

```mach
pub rec Fallback {
    symbol: Id[Symbol];
    search: *mink.model.symbol.Search;
}
```

the symbol that defines a weak external when nothing else does, as a COFF
weak external names one

| Field | Type | |
| :--- | :--- | :--- |
| `symbol` | `Id[Symbol]` | the symbol that stands in, of the same object, which may be static |
| `search` | `*mink.model.symbol.Search` | how the link looks for a definition before it stands in |

### Symbol

```mach
pub rec Symbol {
    name:        Id[Name];
    binding:     *mink.model.symbol.Binding;
    visibility:  *mink.model.symbol.Visibility;
    kind:        *mink.model.symbol.Kind;
    def:         Definition;
    size:        opt[u64];
    version:     opt[Version];
    retain:      bool;
    alt_entry:   bool;
    fallback:    opt[Fallback];
    group:       opt[Id[Group]];
    significant: bool;
}
```

size:        the size the input states, a known nonzero size or absent. no format
             tells a zero size from none, so add_symbol refuses some(0) and
             `sized` gives the one form a zero takes
version:     the version it defines or refers to, absent where the format
             has none or the input states none
retain:      garbage collection keeps the atom it defines whether referenced
             or not
alt_entry:   it names a further entry into the atom of the symbol before it,
             rather than starting an atom of its own
fallback:    the symbol that defines it when nothing else does, absent where
             the format has none or the input states none
group:       the group the atom it starts is a copy of, in a section cut
             into one atom per symbol, as a format with no section groups
             states a copy by its symbol. absent where its section's group,
             if any, holds the copy
significant: its address is significant: the object takes it as a value,
             not only as the destination of a call or branch, so code folding
             that keeps addresses apart never folds its definition. read only
             where the object states significance

### Target

```mach
pub tag Target: u8 {
    symbol: Id[Symbol];
    entry:  Id[Entry];
    none;
    absolute;
    lines;
}
```

what a relocation refers to

| Case | Payload | |
| :--- | :--- | :--- |
| `symbol` | `Id[Symbol]` | a symbol of the object |
| `entry` | `Id[Entry]` | an entry of an index space |
| `none` |  | nothing, as a marker computes no value and so has nothing to refer to |
| `absolute` |  | the absolute address zero, so the value is computed with a target value of zero |
| `lines` |  | the start of the line table a format lowers the object's line sequences into, as a DWARF unit's DW_AT_stmt_list names it. the lowering points it at that table's section, so no relocation names it once the records are lowered. an object with no line sequences, or whose lines lower to a form with no line table, as CodeView's subsections are, is refused |

### Reloc

```mach
pub rec Reloc {
    section: Id[Section];
    offset:  u64;
    kind:    *mink.model.reloc.Kind;
    target:  Target;
    addend:  i64;
    minus:   opt[Id[Symbol]];
}
```

section: the section the relocation patches
offset:  the place within it
kind:    what it computes
target:  what it refers to
addend:  the addend, read from the record or from the field
minus:   the symbol subtracted, for a difference kind

### Group

```mach
pub rec Group {
    signature: Id[Name];
    rule:      *Rule;
    leader:    opt[Id[Section]];
}
```

signature: the name copies of the group are matched by
rule:      how a copy is chosen
leader:    for an associative group, the section it is kept with

### Note

```mach
pub rec Note {
    owner: Id[Name];
    kind:  u32;
    desc:  Contents;
}
```

a system note: an owner's name, its type and its descriptor

### Fact

```mach
pub rec Fact {
    format: *Format;
    key:    u32;
    value:  u64;
    data:   Contents;
}
```

a fact only one format carries, keyed by that format, as a Mach-O build
version or the ELF e_flags bits no trait row maps are. `key` is the
format's own

### Import

```mach
pub rec Import {
    module:  Id[Name];
    field:   Id[Name];
    library: opt[Id[Dependency]];
    ordinal: opt[u16];
    symbol:  opt[Id[Symbol]];
    stays:   bool;
}
```

an imported entry or symbol: the module and the field it comes from

| Field | Type | |
| :--- | :--- | :--- |
| `library` | `opt[Id[Dependency]]` | the library of the object's linked libraries it comes from, none where the input names none |
| `ordinal` | `opt[u16]` | the number it is imported by instead of its name, none for an import by name |
| `symbol` | `opt[Id[Symbol]]` | the undefined symbol of the object the link resolves the import by, so a definition of its name satisfies it. none for an import the link keeps as written |
| `stays` | `bool` | the import stands when nothing defines its symbol, so the link keeps it rather than refusing the reference as undefined, as an import its producer named explicitly does |

### Entry

```mach
pub rec Entry {
    space:     *Space;
    name:      opt[Id[Name]];
    import:    opt[Import];
    body:      opt[Place];
    signature: opt[Id[Entry]];
    stated:    opt[Id[Fact]];
}
```

an entry of an index space

| Field | Type | |
| :--- | :--- | :--- |
| `space` | `*Space` | the space it is in |
| `name` | `opt[Id[Name]]` | its name, absent when it has none |
| `import` | `opt[Import]` | where it comes from, absent when the object defines it |
| `body` | `opt[Place]` | where its definition sits, absent for an import |
| `signature` | `opt[Id[Entry]]` | its entry in the type space, absent where the space has no types |
| `stated` | `opt[Id[Fact]]` | the fact stating what it is, absent where its format states it no other way |

### Versions

```mach
pub rec Versions {
    current: u32;
    compat:  u32;
}
```

the versions of a shared library, as a Mach-O dylib states them

| Field | Type | |
| :--- | :--- | :--- |
| `current` | `u32` | the version the library is |
| `compat` | `u32` | the oldest version an image built against it may load instead |

### Library

```mach
pub rec Library {
    loader:   opt[Id[Name]];
    versions: opt[Versions];
}
```

a shared library, as what an image importing from it needs: an object
describing one is an input that defines symbols for the loader to bind and
contributes no sections, each symbol it defines stating how the loader finds
it. an undefined symbol of it is a name the library refers to, which the
image it is loaded with may define and which a link never requires. the
libraries it re-exports are its linked libraries that re-export

| Field | Type | |
| :--- | :--- | :--- |
| `loader` | `opt[Id[Name]]` | the name the loader knows it by, as an ELF DT_SONAME, a Mach-O install name or a DLL name, absent when it states none |
| `versions` | `opt[Versions]` | its versions, absent where the format has none or the input states none |

### Dependency

```mach
pub rec Dependency {
    library:   Library;
    reexports: bool;
    weak:      bool;
    upward:    bool;
    delayed:   bool;
}
```

a shared library an object links against

| Field | Type | |
| :--- | :--- | :--- |
| `library` | `Library` | the library |
| `reexports` | `bool` | an image linked against the object also sees the library's definitions as its own |
| `weak` | `bool` | the loader runs the image when the library is missing |
| `upward` | `bool` | the library depends on the object in turn, so the loader takes the object's initializers first |
| `delayed` | `bool` | the loader runs the library's initializers when the image first calls into it |

### Directive

```mach
pub rec Directive {
    kind:   *mink.model.directive.Kind;
    text:   Id[Name];
    symbol: opt[Id[Name]];
    export: mink.model.directive.Export;
}
```

an instruction the object carries for whoever links it

| Field | Type | |
| :--- | :--- | :--- |
| `kind` | `*mink.model.directive.Kind` | what it asks |
| `text` | `Id[Name]` | its text: a library or framework name, an option, a warning, the name an alternate stands in for, or the name an image exports a symbol by |
| `symbol` | `opt[Id[Name]]` | the name of the symbol it is about, none for a directive about no symbol. a directive names a symbol the link resolves, which need not be one the object holds, as an export or a warning may not be. an export is about a symbol unless it forwards |
| `export` | `mink.model.directive.Export` | what an export directive states past its symbol and name, nothing for any other kind |

### CtRange

```mach
pub rec CtRange {
    section: Id[Section];
    start:   u64;
    end:     u64;
}
```

the part of a section, from `start` up to, and not including, `end`, whose
code a producer built to run in constant time. a format carries it across
files only as the mink note lower.mark encodes, so an object read from a
file without one holds none

### ResourceKey

```mach
pub tag ResourceKey: u8 {
    number: u32;
    text:   Held;
}
```

what names a resource's type or name: a number, or a string of UTF-16 code
units, little endian and with no terminator, as a PE resource directory
entry names one by an integer ID or by a directory string (PE Format, The
.rsrc Section)

### Resource

```mach
pub rec Resource {
    type:      ResourceKey;
    name:      ResourceKey;
    language:  u16;
    data:      Held;
    code_page: opt[u32];
}
```

a unit of resource data an object carries for the resource tree of the
image it is linked into

| Field | Type | |
| :--- | :--- | :--- |
| `type` | `ResourceKey` | its type |
| `name` | `ResourceKey` | its name |
| `language` | `u16` | its language |
| `data` | `Held` | its bytes |
| `code_page` | `opt[u32]` | the code page its code points are decoded by, none where the input states none |

### Cie

```mach
pub rec Cie {
    code_align: u64;
    data_align: i64;
    initial:    Vector[mink.model.frame.Rule];
}
```

the facts a frame's rules begin from, as a DWARF CIE states them

| Field | Type | |
| :--- | :--- | :--- |
| `code_align` | `u64` | the factor code offsets are stated in |
| `data_align` | `i64` | the factor data offsets are stated in |
| `initial` | `Vector[mink.model.frame.Rule]` | the rules in effect at the function's start |

### Pointer

```mach
pub rec Pointer {
    symbol:   Id[Symbol];
    addend:   i64;
    indirect: bool;
}
```

how a frame names its personality routine or language specific data: the
symbol plus an addend, as a relocation names a place, and whether that is
the routine or table or a slot the object holds that holds its address, as
GCC's DW.ref symbols hold a personality's. a place no symbol names, as a
local label of GCC's language data, is its section's symbol plus the
place's offset. a slot an encoding reaches a direct pointer through, as
Mach-O compact unwind and __eh_frame reach a personality through a GOT
slot, is the link's to make and is never stated here, so its pointer is
direct, and a slot the link makes for a symbol takes no addend. DWARF call
frame information states an indirect pointer with DW_EH_PE_indirect. Win64
and ARM64 unwind data name a handler and its data by address and state
only a direct pointer, and compact unwind states only a direct one. every
lowering writes the addend through its relocation. a lowering refuses a
form its encoding does not state, naming the procedure

| Field | Type | |
| :--- | :--- | :--- |
| `symbol` | `Id[Symbol]` | the routine or table, or the slot holding its address |
| `addend` | `i64` | the bytes past the symbol's address the place lies at |
| `indirect` | `bool` | the symbol plus the addend is the slot |

### Frame

```mach
pub rec Frame {
    function:    Id[Symbol];
    start:       u64;
    end:         u64;
    cie:         Cie;
    steps:       Vector[mink.model.frame.Step];
    personality: opt[Pointer];
    lsda:        opt[Pointer];
    signal:      bool;
}
```

how to unwind one function

| Field | Type | |
| :--- | :--- | :--- |
| `function` | `Id[Symbol]` | the symbol of the function |
| `start` | `u64` | the offset in its section where the function starts |
| `end` | `u64` | the offset where it ends |
| `cie` | `Cie` | the facts its rules begin from |
| `steps` | `Vector[mink.model.frame.Step]` | the rules, each at its offset, in ascending offset order |
| `personality` | `opt[Pointer]` | the personality routine, none for a function with none |
| `lsda` | `opt[Pointer]` | the language specific data, none for a function with none |
| `signal` | `bool` | the frame is a signal handler's |

### Storage

```mach
pub tag Storage: u8 {
    declaration;
    unknown;
    address: Id[Symbol];
    thread:  Id[Symbol];
}
```

where a global a debugger reads is

| Case | Payload | |
| :--- | :--- | :--- |
| `declaration` |  | another unit defines it, and the record declares it |
| `unknown` |  | the unit defines it at no place the records can state |
| `address` | `Id[Symbol]` | at the address of this symbol |
| `thread` | `Id[Symbol]` | in each thread's block, at the offset of this symbol in it |

### Global

```mach
pub rec Global {
    name:     Id[Name];
    type:     Id[mink.model.debug.Type];
    external: bool;
    declared: mink.model.debug.Position;
    storage:  Storage;
}
```

a global variable a debugger reads, at the unit's scope

| Field | Type | |
| :--- | :--- | :--- |
| `name` | `Id[Name]` | its source name |
| `type` | `Id[mink.model.debug.Type]` | its type |
| `external` | `bool` | other units see it |
| `declared` | `mink.model.debug.Position` | where its declaration is |
| `storage` | `Storage` | where it is |

### Range

```mach
pub rec Range {
    start:    Id[Place];
    end:      Id[Place];
    location: mink.model.debug.Location;
}
```

where a variable is from the mark `start` up to the mark `end`

### Scoped

```mach
pub rec Scoped {
    scope: Id[mink.model.debug.Scope];
    start: Id[Place];
    end:   Id[Place];
}
```

a run of code of the innermost scope `scope`, from the mark `start` up to the
mark `end`, which every scope around that one holds too

### Subprogram

```mach
pub rec Subprogram {
    name:      Id[Name];
    source:    opt[mink.model.debug.Function];
    start:     Id[Place];
    end:       Id[Place];
    variables: mink.model.debug.Run;
    scoped:    mink.model.debug.Run;
}
```

one function's code a debugger reads

| Field | Type | |
| :--- | :--- | :--- |
| `name` | `Id[Name]` | its symbol name |
| `source` | `opt[mink.model.debug.Function]` | how the source declares it, none for one the source declares nowhere. its parameters are those of its variables that say so |
| `start` | `Id[Place]` | the mark at its first instruction |
| `end` | `Id[Place]` | the mark past its last |
| `variables` | `mink.model.debug.Run` | its variables, a run of the debug variables |
| `scoped` | `mink.model.debug.Run` | its code within a scope other than its own body, a run of the debug scoped runs |

### Debug

```mach
pub rec Debug {
    unit:        opt[mink.model.debug.Unit];
    types:       Table[mink.model.debug.Type];
    members:     Table[mink.model.debug.Member];
    cases:       Table[mink.model.debug.Case];
    enumerators: Table[mink.model.debug.Enumerator];
    params:      Table[Id[mink.model.debug.Type]];
    steps:       Table[mink.model.debug.Step];
    pieces:      Table[mink.model.debug.Piece];
    variables:   Table[mink.model.debug.Variable];
    ranges:      Table[Range];
    scopes:      Table[mink.model.debug.Scope];
    marks:       Table[Place];
    globals:     Table[Global];
    functions:   Table[Subprogram];
    scoped:      Table[Scoped];
}
```

the debug records an object states, which a format lowers to its
debugging information. a mark is a place in the code a record names, its
identity its id, so two marks of one place are two marks

| Field | Type | |
| :--- | :--- | :--- |
| `unit` | `opt[mink.model.debug.Unit]` | the unit, none for an object that states no debug records |
| `types` | `Table[mink.model.debug.Type]` | the source types |
| `members` | `Table[mink.model.debug.Member]` | the members of aggregates and the payloads of cases |
| `cases` | `Table[mink.model.debug.Case]` | the cases of tagged unions |
| `enumerators` | `Table[mink.model.debug.Enumerator]` | the values of enumerations |
| `params` | `Table[Id[mink.model.debug.Type]]` | the parameters of function types |
| `steps` | `Table[mink.model.debug.Step]` | the steps over locations |
| `pieces` | `Table[mink.model.debug.Piece]` | the pieces of locations |
| `variables` | `Table[mink.model.debug.Variable]` | the variables of functions |
| `ranges` | `Table[Range]` | where variables are |
| `scopes` | `Table[mink.model.debug.Scope]` | the scopes within functions |
| `marks` | `Table[Place]` | the places in the code the records name |
| `globals` | `Table[Global]` | the global variables, in the order they are written |
| `functions` | `Table[Subprogram]` | the functions, in code order |
| `scoped` | `Table[Scoped]` | the runs of code within scopes |

### Bridge

```mach
pub rec Bridge {
    symbol: Id[Symbol];
    thunk:  Id[Symbol];
    role:   *mink.model.bridge.Role;
}
```

the thunk that bridges a symbol between the two conventions of an image

| Field | Type | |
| :--- | :--- | :--- |
| `symbol` | `Id[Symbol]` | the symbol it serves: the function an entry thunk enters, or the callee an exit thunk leaves for |
| `thunk` | `Id[Symbol]` | the thunk's symbol |
| `role` | `*mink.model.bridge.Role` | what the thunk is to the symbol |

### Parts

```mach
pub def Parts: u32
```

a set of the parts an object may state besides its sections, symbols and
relocations, each a thing a file of a format either carries or cannot. a
field of Object that states something a file could lose takes a bit here and
a test in `parts`, so a conversion that does not declare it refuses it

### Object

```mach
pub rec Object {
    a:            *std.allocator.Allocator;
    target:       mink.model.target.Target;
    kind:         *Kind;
    names:        Interner;
    store:        Store;
    sections:     Table[Section];
    symbols:      Table[Symbol];
    relocs:       Table[Reloc];
    groups:       Table[Group];
    notes:        Vector[Note];
    facts:        Table[Fact];
    entries:      Table[Entry];
    files:        Table[File];
    file_index:   Vector[FileKey];
    sequences:    Table[Sequence];
    traits:       Vector[Trait];
    library:      opt[Library];
    libraries:    Table[Dependency];
    directives:   Table[Directive];
    frames:       Table[Frame];
    frame_to:     opt[mink.model.frame.Destinations];
    ct:           Vector[CtRange];
    significance: bool;
    resources:    Vector[Resource];
    debug:        Debug;
    bridges:      Vector[Bridge];
    adopted:      Vector[Vector[u8]];
}
```

a:            the allocator every table and store of the object lives in
target:       what the object is for
kind:         the kind of file it is, a row of the kind catalog, which says
              what a link may do with it. nil until stated, as for an object
              a conversion has yet to fill
entries:      the entries of the index spaces. a space's entries take its
              indices in entry order, and where a format orders its imports
              across the spaces, as a wasm import section does, the entry
              order states that order too
files:        the source files line rows name
file_index:   the files in the order of `line.order_files`, by which a file is
              found. add_file keeps it, nothing else writes it
sequences:    the line sequences, which a format lowers to its line table
traits:       the trait axes the object states, one value each
library:      what the object describes when it is a shared library, absent
              for an object to link. a conversion states it before the
              symbols the library defines
libraries:    the shared libraries it links against
directives:   what it asks of whoever links it
frames:       how to unwind each of its functions
frame_to:     the destinations its frames lower to, none for an object that
              states none, whose frames lower to its format's default
ct:           the ranges of code built to run in constant time
significance: the object states which of its symbols' addresses are
              significant, each symbol's `significant`, as an address
              significance table does, so a link reads that rather than
              deciding from the relocations. a symbol of an object that
              states none is read from them
resources:    the resources it carries for the image's resource tree
debug:        the source types and variables a debugger reads
bridges:      the thunks that bridge its symbols between the conventions of
              an image holding code of two
adopted:      the input buffers the object owns, which its borrowed bytes
              may point into, freed when it is cleared or released. see
              adopt

### Exports

```mach
pub tag Exports: u8 {
    directed;
    renamed;
    named;
}
```

what a format states of the exports of an object

| Case | Payload | |
| :--- | :--- | :--- |
| `directed` |  | whatever a directive does, its attributes, a name of its own and a symbol the object does not hold |
| `renamed` |  | a symbol of the object under any name, and no attribute |
| `named` |  | a symbol of the object under its own name, and no attribute |

## Functions

### holds

```mach
pub fun holds(d: *Definition) bool
```

whether the object itself holds the definition `d`. a wasm import is
undefined, so an entry is always one the object defines

### init

```mach
pub fun init(a: *std.allocator.Allocator, arch: *Arch, kind: *Kind) Object
```

an empty object of the kind `kind` for the architecture `arch`, stating
nothing else of its target. a conversion fills an object of a nil
architecture and kind, and states both

### clear

```mach
pub fun clear(o: *Object) err[Fail]
```

give back everything the object owns but its names, reporting the first
refusal. the object is then an empty object of the same target and kind
whose names stand as they were, which can be filled again. no name points
into an adopted buffer, since the names hold copies, so the buffers go too

### dnit

```mach
pub fun dnit(o: *Object) err[Fail]
```

give everything the object owns back, reporting the first refusal

### held_bytes

```mach
pub fun held_bytes(o: *Object) usize
```

about the bytes `o` holds: each of its stores and tables at its length, with the rows and rules
its line sequences and frames own and the buffers it adopted, which a caller bounding the memory
of objects it keeps reads. borrowed bytes outside an adopted buffer are not counted

| Parameter | |
| :--- | :--- |
| `o` | the object |
| **returns** | the bytes, counting elements and not the unused capacity |

### adopt

```mach
pub fun adopt(o: *Object, bytes: Vector[u8]) err[Fail]
```

take ownership of the input buffer `bytes`, so every byte the object
borrows from it stays valid until the object is cleared or released, which
frees it with the allocator the vector carries. a caller that converts a
model read from a buffer it then adopts ends the obligation to keep that
input alive for as long as the object lives: a caller that does not adopt
keeps it.

### copy

```mach
pub fun copy(a: *std.allocator.Allocator, o: *Object) res[Object, Fail]
```

a copy of `o` that owns what `o` owns, so changing it, as lowering its
records does, leaves `o` as it was, and the two are released in either
order. the copy adopts a copy of each buffer `o` adopted, and every byte
`o` borrows from one of them the copy borrows from that buffer's copy, at
the same offset. bytes `o` borrows from a buffer it did not adopt the copy
borrows too, from the input that outlives them both. a refusal leaves
nothing behind

### parts

```mach
pub fun parts(o: *Object) Parts
```

the parts `o` states. address significance is none of them: it says how to
read the relocations, and a file that states none is read from them

### has_records

```mach
pub fun has_records(o: *Object) bool
```

whether `o` states records a format lowers into sections when it writes
the object, its line sequences, its frames and its debug records, or a
relocation names the line table its lowering makes

### aims_lines

```mach
pub fun aims_lines(o: *Object) bool
```

whether a relocation of `o` names the line table its lowering makes

### first_versioned

```mach
pub fun first_versioned(o: *Object) opt[usize]
```

the index of the first symbol of `o` that states a version, for a format
that has none to write

### lines_dnit

```mach
pub fun lines_dnit(o: *Object) err[Fail]
```

give the line records back, as a format does once it has lowered them into
sections and relocations

### debug_dnit

```mach
pub fun debug_dnit(o: *Object) err[Fail]
```

give the debug records back, as a format does once it has lowered them

### frames_dnit

```mach
pub fun frames_dnit(o: *Object) err[Fail]
```

give the frame records back, as a format does once it has lowered them

### is_empty

```mach
pub fun is_empty(o: *Object) bool
```

whether `o` holds no name, entry, trait or resource, no record, states no
frame destinations and describes no library

### blank_init

```mach
pub fun blank_init(o: *Object) Object
```

an empty object for the architecture and of the kind of `o`, in the
allocator `o` lives in, for a conversion to build and commit to `o` only
once it succeeds

### commit

```mach
pub fun commit(o: *Object, built: *Object) err[Fail]
```

replace the empty object `o` by `built`, which `o` owns from then on, the
buffers `o` adopted carried to it. a refused release of `o`, or a `built`
that adopted a buffer of its own, gives `built` back too

### take_names

```mach
pub fun take_names(o: *Object, names: Interner) err[Fail]
```

make `names` the object's names, so each handle the layer above interned in
it names the same bytes in the object, and a symbol, section or directive
takes it as it stands, with no second interning. the object owns `names`
from then on and releases it with itself. `names` lives in the object's
allocator, and an object that holds a name already refuses, leaving both as
they were

### name

```mach
pub fun name(o: *Object, p: *u8, n: usize) res[Id[Name], Fail]
```

intern the `n` bytes at `p` as a name of `o`

| Parameter | |
| :--- | :--- |
| `o` | the object |
| `p` | the bytes, which the names copy |
| `n` | how many |
| **returns** | the name's id, the existing one when `o` holds the bytes already, refused when the names cannot grow to hold new bytes |

### name_str

```mach
pub fun name_str(o: *Object, s: str) res[Id[Name], Fail]
```

intern the NUL-terminated string `s` as a name of `o`, as `name` does

### name_of

```mach
pub fun name_of(o: *Object, id: Id[Name]) View
```

the bytes of a name, valid until the next name is interned

### section_name

```mach
pub fun section_name(o: *Object, s: *Section, naming: fun(mink.model.section.Key) res[str, Fail]) res[View, Fail]
```

the name section `s` is written with: its own, or the one `naming` gives its
key when it states none

### own

```mach
pub fun own(o: *Object, p: *u8, n: usize) res[Contents, Fail]
```

a copy of the `n` bytes at `p` the object owns

### contents_of

```mach
pub fun contents_of(o: *Object, kind: *mink.model.section.Kind, p: *u8, n: usize) res[Contents, Fail]
```

the contents of a section of `kind` holding the `n` bytes at `p`: a copy the
object owns, or the zero fill where the kind holds no bits, which refuses
bytes that are not zero

### bytes

```mach
pub fun bytes(o: *Object, c: *Contents) Bytes
```

the bytes of `c`, nil for a zero fill. owned bytes stay valid until the
object next owns bytes

### add_section

```mach
pub fun add_section(o: *Object, s: Section) res[Id[Section], Fail]
```

a section of a kind that holds no bits is a zero fill, and one given bytes is
refused, since the link lays such a section out with no room in the file. a
section of a kind keyed by its element size whose entsize the kind does
not take, or does not divide its size, is refused

### add_resource

```mach
pub fun add_resource(o: *Object, r: Resource) err[Fail]
```

a resource whose type or name is a string of an odd number of bytes, which
holds no whole UTF-16 code unit, is refused

### add_bridge

```mach
pub fun add_bridge(o: *Object, b: Bridge) err[Fail]
```

a bridge naming a symbol the object does not hold is refused

### sized

```mach
pub fun sized(n: u64) opt[u64]
```

the symbol size a stated byte count is: none for zero

### add_symbol

```mach
pub fun add_symbol(o: *Object, s: Symbol) res[Id[Symbol], Fail]
```

add the symbol `s`, refusing one that states a size of zero, which `sized`
gives as none, and a definition other than undefined that is a library's
where the object describes no library, or is not where it describes one

### add_reloc

```mach
pub fun add_reloc(o: *Object, r: Reloc) res[Id[Reloc], Fail]
```

a relocation whose kind and target disagree on whether it refers to anything
is refused here, before any write or link, and names its place

### add_file

```mach
pub fun add_file(o: *Object, f: File) res[Id[File], Fail]
```

add the source file `f`, refusing a file the table already holds under the
same directory and name. the id names it in rows, and is the existing file's
when `file_named` finds it

### file_named

```mach
pub fun file_named(o: *Object, directory: opt[Id[Name]], name: Id[Name]) opt[Id[File]]
```

the file of `directory` and `name`, none when the table holds none

### add_sequence

```mach
pub fun add_sequence(o: *Object, start: Place, end: u64) res[Id[Sequence], Fail]
```

begin a line sequence over the code from `start` up to `end` in one section.
a sequence over a section that is not code, one that ends before it starts
and one that ends past the section's size are refused as malformed. a
section whose contents are not stated yet has no size to check against

### add_row

```mach
pub fun add_row(o: *Object, seq: Id[Sequence], r: Row) err[Fail]
```

add the row `r` to the sequence `seq`, after the rows it holds. the id is the
row's index within the sequence. a row is refused as malformed, naming the
row and the sequence, when
- it names a file the table does not hold
- its offset is past the section's size, where the section states one
- its offset is outside the sequence, before its start or past its end
- its offset is below the previous row's
- its end column is before its column

### add_group

```mach
pub fun add_group(o: *Object, g: Group) res[Id[Group], Fail]
```

add the group `g`, unchecked

### add_note

```mach
pub fun add_note(o: *Object, n: Note) err[Fail]
```

add the note `n`, unchecked

### add_fact

```mach
pub fun add_fact(o: *Object, f: Fact) res[Id[Fact], Fail]
```

add the fact `f`, unchecked

### add_entry

```mach
pub fun add_entry(o: *Object, e: Entry) res[Id[Entry], Fail]
```

add the entry `e` of an index space, unchecked

### add_library

```mach
pub fun add_library(o: *Object, l: Dependency) res[Id[Dependency], Fail]
```

add `l` to the shared libraries the object links against, unchecked

### add_directive

```mach
pub fun add_directive(o: *Object, d: Directive) res[Id[Directive], Fail]
```

add the directive `d`, refusing one whose text or symbol is not a name of
the object

### mark_ct

```mach
pub fun mark_ct(o: *Object, r: CtRange) err[Fail]
```

mark the range `r` as code built to run in constant time, refusing a range
`ct_fits` refuses

### ct_fits

```mach
pub fun ct_fits(o: *Object, r: CtRange) err[Fail]
```

whether the range `r` lies in a section of `o`, refusing one naming a
section `o` does not hold, one outside its section and one that ends before
it starts

### add_frame

```mach
pub fun add_frame(o: *Object, function: Id[Symbol], start: u64, end: u64, code_align: u64, data_align: i64) res[Id[Frame], Fail]
```

begin the frame of the function `function`, from `start` up to `end` of its
section, whose rules begin from a CIE of the alignment factors `code_align`
and `data_align`. a frame of a symbol the object does not hold, or that ends
before it starts, is refused

### add_initial

```mach
pub fun add_initial(o: *Object, f: Id[Frame], r: mink.model.frame.Rule) err[Fail]
```

add `r` to the rules frame `f` begins from. a scaled rule that scales by
zero is refused

### add_step

```mach
pub fun add_step(o: *Object, f: Id[Frame], s: mink.model.frame.Step) err[Fail]
```

add the step `s` to frame `f`, after its steps. a step outside the frame,
below the previous step, or whose scaled rule scales by zero is refused

### state

```mach
pub fun state(o: *Object, x: *Axis, s: Setting) err[Fail]
```

state `s` on the trait axis `x`, refused for an axis the object's
architecture does not have, a value the axis does not have, an axis already
stated, an ISA string for another row, and a value of an axis the row fixes
other than the one it fixes. a value that means what leaving the axis
unstated means, and the value the row fixes, are held as nothing, so one
meaning has one form

### stated

```mach
pub fun stated(o: *Object, x: *Axis) opt[Setting]
```

what the object states on `x`, none when it states nothing

### effective

```mach
pub fun effective(o: *Object, x: *Axis) opt[Setting]
```

what the object holds on `x`: what it states, what its architecture fixes,
or what leaving the axis unstated means, none when that places no
constraint

### exported

```mach
pub fun exported(o: *Object, takes: Exports, out: *Vector[bool]) err[Fail]
```

mark each symbol an export directive names, refusing a directive the format
has no form for

| Parameter | |
| :--- | :--- |
| `o` | the object |
| `takes` | what its format states of an export |
| `out` | whether each symbol's name is one a directive is about, holding nothing before |
| **returns** | the refusal of the first directive the format cannot state |

### offers

```mach
pub fun offers(s: *Symbol) bool
```

whether a shared library offers `s` to other images: it is external, the
library defines it and it is of a visibility the image exports

### demands

```mach
pub fun demands(s: *Symbol) bool
```

whether `s` refers to a definition another object makes, external and
undefined

### section_at

```mach
pub fun section_at(o: *Object, id: Id[Section]) *Section
```

the section `id` names, which must be one `o` holds

### symbol_at

```mach
pub fun symbol_at(o: *Object, id: Id[Symbol]) *Symbol
```

the symbol `id` names, which must be one `o` holds

### file_at

```mach
pub fun file_at(o: *Object, id: Id[File]) *File
```

the source file `id` names, which must be one `o` holds

### sequence_at

```mach
pub fun sequence_at(o: *Object, id: Id[Sequence]) *Sequence
```

the line sequence `id` names, which must be one `o` holds

### group_at

```mach
pub fun group_at(o: *Object, id: Id[Group]) *Group
```

the group `id` names, which must be one `o` holds

### fact

```mach
pub fun fact(o: *Object, f: *Format, key: u32) opt[*Fact]
```

the fact `f` states under `key`, none when it states none

### leader_of

```mach
pub fun leader_of(o: *Object, s: Id[Section]) res[Id[Section], Fail]
```

the section whose fate `s` shares: `s` itself, or for a member of an
associative group, the section that group is kept with, followed to the end.
a chain that comes back on itself is malformed

### size_of

```mach
pub fun size_of(o: *Object, s: *Section) u64
```

the size of the contents of `s`, zero while it states none

