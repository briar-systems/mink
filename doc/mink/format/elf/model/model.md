[mink](../../../README.md) / [format](../../README.md) / [elf](../README.md) / [model](README.md) / **model**

# mink.format.elf.model.model

the ELF model, every byte of an ELF file

one model serves both classes and both byte orders. a Shape names the class,
whose rows give every record's size and the place of each field, and the
byte order. every field is held as its raw number, so a value in a reserved,
processor specific or system specific range is kept as it was. what the
numbers mean is the tables', never the model's.

the file is an ordered list of extents tiling it from its first byte to its
last: the file header, the program header table, the section header table,
a section's bytes, or raw bytes no record covers, such as padding and gaps.
a typed section body tiles its section exactly, record after record with
the padding its specification fixes. a section no typed body tiles is held
as raw bytes, so a writer gives back every input byte for byte.

Source: [`src/format/elf/model/model.mach`](../../../../../src/format/elf/model/model.mach)

| Type | | |
| :--- | :--- | :--- |
| [`IdentShape`](#identshape) | `rec` | the e_ident bytes after the magic, at the same place in both classes |
| [`HeaderShape`](#headershape) | `rec` | the place of each file header field in one class, e_ident included in size size is the record's size in bytes and each slot the place of its field |
| [`SegmentShape`](#segmentshape) | `rec` | the place of each program header field in one class size is the record's size in bytes and each slot the place of its field |
| [`SectionShape`](#sectionshape) | `rec` | the place of each section header field in one class, `length` being sh_size size is the record's size in bytes and each slot the place of its field |
| [`SymbolShape`](#symbolshape) | `rec` | the place of each symbol table entry field in one class, `bytes` being st_size size is the record's size in bytes and each slot the place of its field |
| [`RelocShape`](#relocshape) | `rec` | a REL record leaves the addend slot empty |
| [`DynShape`](#dynshape) | `rec` | the place of d_tag and d_un of a dynamic entry in one class size is the record's size in bytes and each slot the place of its field |
| [`ChdrShape`](#chdrshape) | `rec` | the place of each compression header field in one class the 32 bit class has no ch_reserved, so its reserved slot is empty |
| [`Class`](#class) | `rec` | one file class: the width of an address and the shape of every record whose shape follows the class |
| [`Shape`](#shape) | `rec` | a file's class and byte order |
| [`NoteShape`](#noteshape) | `rec` | the records whose shape is the same in both classes |
| [`PropertyShape`](#propertyshape) | `rec` | the place of the type and data size of a GNU property |
| [`VerdefShape`](#verdefshape) | `rec` | the place of each field of an Elf_Verdef record |
| [`VerdauxShape`](#verdauxshape) | `rec` | the place of each field of an Elf_Verdaux record |
| [`VerneedShape`](#verneedshape) | `rec` | the place of each field of an Elf_Verneed record |
| [`VernauxShape`](#vernauxshape) | `rec` | the place of each field of an Elf_Vernaux record |
| [`Ident`](#ident) | `rec` | the e_ident bytes the class and data encoding do not already state |
| [`Header`](#header) | `rec` | the file header |
| [`Segment`](#segment) | `rec` | a program header |
| [`Symbol`](#symbol) | `rec` | a symbol table entry |
| [`Rel`](#rel) | `rec` | a REL relocation |
| [`Rela`](#rela) | `rec` | a RELA relocation |
| [`Dyn`](#dyn) | `rec` | a dynamic entry: d_tag and d_val or d_ptr |
| [`Property`](#property) | `rec` | one property of a GNU property note, followed by the padding its class sets |
| [`Desc`](#desc) | `tag` | a note descriptor, raw with its reason, or parsed into properties when it is a GNU property note |
| [`Note`](#note) | `rec` | a note entry |
| [`Verdef`](#verdef) | `rec` | a version definition, its fields as Elf_Verdef holds them |
| [`Verdaux`](#verdaux) | `rec` | a version definition's name |
| [`Definition`](#definition) | `tag` | a record of .gnu.version_d, each definition followed by its names in the order the records chain them, wherever each lies in the section |
| [`Verneed`](#verneed) | `rec` | a version requirement |
| [`Vernaux`](#vernaux) | `rec` | a needed version |
| [`Need`](#need) | `tag` | a record of .gnu.version_r, each requirement followed by the versions it needs in the order the records chain them, wherever each lies in the section |
| [`Group`](#group) | `rec` | an SHT_GROUP section: its flag word and the indexes of its members |
| [`Hash`](#hash) | `rec` | a SysV hash table |
| [`GnuHash`](#gnuhash) | `rec` | a GNU hash table |
| [`Compressed`](#compressed) | `rec` | a compression header and the compressed bytes after it, held compressed |
| [`Body`](#body) | `tag` | what a section's bytes hold |
| [`Section`](#section) | `rec` | a section header and what its bytes hold |
| [`Extent`](#extent) | `tag` | one extent of the file, in file order |
| [`Index`](#index) | `tag` | a section index as a builder writes it for a symbol: a section's number, or a reserved value such as an absolute or common marker |
| [`SectionRef`](#sectionref) | `tag` | what a section index names |
| [`Symbols`](#symbols) | `rec` | a symbol table and what its symbols resolve through: the string table of their names and its SHT_SYMTAB_SHNDX words, when it has them |
| [`Elf`](#elf) | `rec` | a whole ELF file |
| [`Stamp`](#stamp) | `rec` | a run of bytes of a section |
| [`LinkedTable`](#linkedtable) | `rec` | a symbol table section and the symbols it holds |

| Functions | |
| :--- | :--- |
| [`reloc_type`](#reloc_type) | the relocation type a relocation's info names |
| [`reloc_info`](#reloc_info) | a relocation's info word for class `c`, the symbol index above the type |
| [`init`](#init) | an empty model of a file of `shape`, its header all zero |
| [`dnit`](#dnit) | give everything the model owns back, reporting the first refusal |
| [`own`](#own) | a copy of the `n` bytes at `p` the model owns |
| [`bytes`](#bytes) | the bytes of `h` |
| [`segment_at`](#segment_at) | the program header `id` of `m`, valid until the segment table next grows |
| [`section_at`](#section_at) | the section header `id` of `m`, valid until the section table next grows |
| [`section_count`](#section_count) | the number of section headers, read through section header 0 when e_shnum overflows |
| [`segment_count`](#segment_count) | the number of program headers, read through section header 0 when e_phnum overflows |
| [`renumber`](#renumber) | write the counts of the header tables and the section name table `strings` into the header, overflowing into section header 0 as the gABI sets |
| [`section_names`](#section_names) | the section name string table, absent when the file has none, read through section header 0 when e_shstrndx overflows |
| [`section_name`](#section_name) | the name of section `at`, in the section name string table |
| [`linked_section`](#linked_section) | the section sh_link of section `at` names, absent when zero, for a section whose type or flags make sh_link a section index |
| [`info_section`](#info_section) | the section sh_info of section `at` names, absent when zero, for a section whose type or flags make sh_info a section index |
| [`symbols`](#symbols-1) | the symbol table `syms` of section `symtab`, with the string table it links and the SHT_SYMTAB_SHNDX section that links it, when one does |
| [`extended_tables`](#extended_tables) | per section of `m`, one past the index of the first SHT_SYMTAB_SHNDX section that links it, zero where none does |
| [`symbols_with`](#symbols_with) | `symbols` with its extended index section already found, `extended` being the entry `extended_tables` holds for `symtab` |
| [`linked_table`](#linked_table) | the symbol table section `at` links, as a relocation, group, hash, version or extended index section links its symbols |
| [`linked_symbols`](#linked_symbols) | the symbols of the table section `at` links |
| [`symbol_name`](#symbol_name) | the name of symbol `at` of `t` |
| [`symbol_label`](#symbol_label) | the name symbol `at` of `t` is known by: its own, or for a section symbol that has none, the name of its section |
| [`symbol_section`](#symbol_section) | the section symbol `at` of `t` is defined in, read through the table's extended section indexes when st_shndx is SHN_XINDEX |
| [`info_symbol`](#info_symbol) | the symbol sh_info of section `at` names in `t`, the symbol table `at` links, as a group names its signature |
| [`rel_symbol`](#rel_symbol) | the symbol REL relocation `r`, the `at`th of section `rels`, names in the symbol table that section links, absent for symbol zero |
| [`rela_symbol`](#rela_symbol) | the symbol RELA relocation `r`, the `at`th of section `rels`, names in the symbol table that section links, absent for symbol zero |
| [`dynamic_string`](#dynamic_string) | the string dynamic entry `e`, the `at`th of section `dynamic`, names in the string table that section links, absent when its tag names no string |
| [`group_member`](#group_member) | the section group member `member`, the `at`th of its group, names |
| [`definition_name`](#definition_name) | the name of version definition name `a`, the `at`th record of section `verdef`, in the string table that section links |
| [`requirement_file`](#requirement_file) | the file name of version requirement `v`, the `at`th record of section `verneed`, in the string table that section links |
| [`requirement_name`](#requirement_name) | the name of needed version `a`, the `at`th record of section `verneed`, in the string table that section links |
| [`locate`](#locate) | where in `m` byte `offset` of the file falls, nothing for a byte no extent holds and for a model that holds no extents |
| [`body_dnit`](#body_dnit) | give back what a section body owns |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `IDENT` | `IdentShape` | `IdentShape{...}` | where e_ident holds each of its fields |
| `CLASS32` | `Class` | `Class{...}` | the record shapes of a 32-bit file |
| `CLASS64` | `Class` | `Class{...}` | the record shapes of a 64-bit file |
| `NOTE` | `NoteShape` | `NoteShape{...}` | the header of a note, alike in both classes |
| `PROPERTY` | `PropertyShape` | `PropertyShape{...}` | the header of a GNU property, alike in both classes |
| `VERDEF` | `VerdefShape` | `VerdefShape{...}` | the shape of a version definition, alike in both classes |
| `VERDAUX` | `VerdauxShape` | `VerdauxShape{...}` | the shape of a version definition's name |
| `VERNEED` | `VerneedShape` | `VerneedShape{...}` | the shape of what an image needs of one library, alike in both classes |
| `VERNAUX` | `VernauxShape` | `VernauxShape{...}` | the shape of one version an image needs |
| `HALF` | `usize` | `2` | the width of a .gnu.version entry, a group word, a hash word and an extended section index |
| `WORD` | `usize` | `4` | the size of an Elf32_Word and an Elf64_Word |

## Types

### IdentShape

```mach
pub rec IdentShape {
    size:       usize;
    class:      Slot;
    data:       Slot;
    version:    Slot;
    osabi:      Slot;
    abiversion: Slot;
    pad:        Slot;
}
```

the e_ident bytes after the magic, at the same place in both classes

### HeaderShape

```mach
pub rec HeaderShape {
    size:      usize;
    type:      Slot;
    machine:   Slot;
    version:   Slot;
    entry:     Slot;
    phoff:     Slot;
    shoff:     Slot;
    flags:     Slot;
    ehsize:    Slot;
    phentsize: Slot;
    phnum:     Slot;
    shentsize: Slot;
    shnum:     Slot;
    shstrndx:  Slot;
}
```

the place of each file header field in one class, e_ident included in size
size is the record's size in bytes and each slot the place of its field

### SegmentShape

```mach
pub rec SegmentShape {
    size:   usize;
    type:   Slot;
    flags:  Slot;
    offset: Slot;
    vaddr:  Slot;
    paddr:  Slot;
    filesz: Slot;
    memsz:  Slot;
    align:  Slot;
}
```

the place of each program header field in one class
size is the record's size in bytes and each slot the place of its field

### SectionShape

```mach
pub rec SectionShape {
    size:      usize;
    name:      Slot;
    type:      Slot;
    flags:     Slot;
    addr:      Slot;
    offset:    Slot;
    length:    Slot;
    link:      Slot;
    info:      Slot;
    addralign: Slot;
    entsize:   Slot;
}
```

the place of each section header field in one class, `length` being sh_size
size is the record's size in bytes and each slot the place of its field

### SymbolShape

```mach
pub rec SymbolShape {
    size:  usize;
    name:  Slot;
    info:  Slot;
    other: Slot;
    shndx: Slot;
    value: Slot;
    bytes: Slot;
}
```

the place of each symbol table entry field in one class, `bytes` being
st_size
size is the record's size in bytes and each slot the place of its field

### RelocShape

```mach
pub rec RelocShape {
    size:   usize;
    offset: Slot;
    info:   Slot;
    addend: Slot;
}
```

a REL record leaves the addend slot empty

### DynShape

```mach
pub rec DynShape {
    size:  usize;
    kind:  Slot;
    value: Slot;
}
```

the place of d_tag and d_un of a dynamic entry in one class
size is the record's size in bytes and each slot the place of its field

### ChdrShape

```mach
pub rec ChdrShape {
    size:      usize;
    type:      Slot;
    reserved:  Slot;
    length:    Slot;
    addralign: Slot;
}
```

the place of each compression header field in one class
the 32 bit class has no ch_reserved, so its reserved slot is empty

### Class

```mach
pub rec Class {
    addr:       usize;
    info_shift: u8;
    header:     HeaderShape;
    segment:    SegmentShape;
    section:    SectionShape;
    symbol:     SymbolShape;
    rel:        RelocShape;
    rela:       RelocShape;
    dyn:        DynShape;
    chdr:       ChdrShape;
}
```

one file class: the width of an address and the shape of every record whose
shape follows the class

| Field | Type | |
| :--- | :--- | :--- |
| `addr` | `usize` | the width of an address, an offset and a RELR or bloom word |
| `info_shift` | `u8` | where a relocation's info splits into symbol above and type below |

### Shape

```mach
pub rec Shape {
    class: *Class;
    order: Order;
}
```

a file's class and byte order

### NoteShape

```mach
pub rec NoteShape {
    size:   usize;
    namesz: Slot;
    descsz: Slot;
    type:   Slot;
}
```

the records whose shape is the same in both classes

### PropertyShape

```mach
pub rec PropertyShape {
    size:   usize;
    type:   Slot;
    datasz: Slot;
}
```

the place of the type and data size of a GNU property

### VerdefShape

```mach
pub rec VerdefShape {
    size:    usize;
    version: Slot;
    flags:   Slot;
    ndx:     Slot;
    cnt:     Slot;
    hash:    Slot;
    aux:     Slot;
    next:    Slot;
}
```

the place of each field of an Elf_Verdef record

### VerdauxShape

```mach
pub rec VerdauxShape {
    size: usize;
    name: Slot;
    next: Slot;
}
```

the place of each field of an Elf_Verdaux record

### VerneedShape

```mach
pub rec VerneedShape {
    size:    usize;
    version: Slot;
    cnt:     Slot;
    file:    Slot;
    aux:     Slot;
    next:    Slot;
}
```

the place of each field of an Elf_Verneed record

### VernauxShape

```mach
pub rec VernauxShape {
    size:  usize;
    hash:  Slot;
    flags: Slot;
    other: Slot;
    name:  Slot;
    next:  Slot;
}
```

the place of each field of an Elf_Vernaux record

### Ident

```mach
pub rec Ident {
    version:    u8;
    osabi:      u8;
    abiversion: u8;
    pad:        [7]u8;
}
```

the e_ident bytes the class and data encoding do not already state

### Header

```mach
pub rec Header {
    ident:     Ident;
    type:      u16;
    machine:   u16;
    version:   u32;
    entry:     u64;
    phoff:     u64;
    shoff:     u64;
    flags:     u32;
    ehsize:    u16;
    phentsize: u16;
    phnum:     u16;
    shentsize: u16;
    shnum:     u16;
    shstrndx:  u16;
}
```

the file header. e_phnum, e_shnum and e_shstrndx are held as written, and
read through the accessors that resolve extended numbering

### Segment

```mach
pub rec Segment {
    type:   u32;
    flags:  u32;
    offset: u64;
    vaddr:  u64;
    paddr:  u64;
    filesz: u64;
    memsz:  u64;
    align:  u64;
}
```

a program header

### Symbol

```mach
pub rec Symbol {
    name:  u32;
    info:  u8;
    other: u8;
    shndx: u16;
    value: u64;
    bytes: u64;
}
```

a symbol table entry. `bytes` is st_size. `name` and `shndx` are held as
written for the writer, and a consumer resolves them only through symbol_name
and symbol_section

### Rel

```mach
pub rec Rel {
    offset: u64;
    info:   u64;
}
```

a REL relocation. the symbol index in `info` is held as written for the
writer, and a consumer resolves it only through rel_symbol

### Rela

```mach
pub rec Rela {
    offset: u64;
    info:   u64;
    addend: i64;
}
```

a RELA relocation. the symbol index in `info` is held as written for the
writer, and a consumer resolves it only through rela_symbol

### Dyn

```mach
pub rec Dyn {
    kind:  i64;
    value: u64;
}
```

a dynamic entry: d_tag and d_val or d_ptr. a string offset in `value` is held
as written for the writer, and a consumer resolves it only through
dynamic_string

### Property

```mach
pub rec Property {
    type:   u32;
    datasz: u32;
    data:   Held;
}
```

one property of a GNU property note, followed by the padding its class sets

### Desc

```mach
pub tag Desc: u8 {
    raw:        Raw;
    properties: Vector[Property];
}
```

a note descriptor, raw with its reason, or parsed into properties when it is
a GNU property note. a build id descriptor is its raw bytes

### Note

```mach
pub rec Note {
    namesz: u32;
    descsz: u32;
    type:   u32;
    name:   Held;
    desc:   Desc;
}
```

a note entry. its name is padded to four bytes and its descriptor to the
section's alignment

### Verdef

```mach
pub rec Verdef {
    version: u16;
    flags:   u16;
    ndx:     u16;
    cnt:     u16;
    hash:    u32;
    aux:     u32;
    next:    u32;
}
```

a version definition, its fields as Elf_Verdef holds them

### Verdaux

```mach
pub rec Verdaux {
    name: u32;
    next: u32;
}
```

a version definition's name. `name` is held as written for the writer, and a
consumer resolves it only through definition_name

### Definition

```mach
pub tag Definition: u8 {
    verdef:  Verdef;
    verdaux: Verdaux;
}
```

a record of .gnu.version_d, each definition followed by its names in the
order the records chain them, wherever each lies in the section. a name two
definitions share follows each

### Verneed

```mach
pub rec Verneed {
    version: u16;
    cnt:     u16;
    file:    u32;
    aux:     u32;
    next:    u32;
}
```

a version requirement. `file` is held as written for the writer, and a
consumer resolves it only through requirement_file

### Vernaux

```mach
pub rec Vernaux {
    hash:  u32;
    flags: u16;
    other: u16;
    name:  u32;
    next:  u32;
}
```

a needed version. `name` is held as written for the writer, and a consumer
resolves it only through requirement_name

### Need

```mach
pub tag Need: u8 {
    verneed: Verneed;
    vernaux: Vernaux;
}
```

a record of .gnu.version_r, each requirement followed by the versions it
needs in the order the records chain them, wherever each lies in the section

### Group

```mach
pub rec Group {
    flags:   u32;
    members: Vector[u32];
}
```

an SHT_GROUP section: its flag word and the indexes of its members. the
indexes are held as written for the writer, and a consumer resolves them only
through group_member

### Hash

```mach
pub rec Hash {
    buckets: Vector[u32];
    chains:  Vector[u32];
}
```

a SysV hash table. nbucket and nchain are the counts of the two tables

### GnuHash

```mach
pub rec GnuHash {
    symoffset: u32;
    shift:     u32;
    bloom:     Vector[u64];
    buckets:   Vector[u32];
    chain:     Vector[u32];
}
```

a GNU hash table. nbuckets and bloom_size are the counts of their tables,
and the chain runs to the end of the section

### Compressed

```mach
pub rec Compressed {
    type:      u32;
    reserved:  u32;
    length:    u64;
    addralign: u64;
    data:      Held;
}
```

a compression header and the compressed bytes after it, held compressed

### Body

```mach
pub tag Body: u8 {
    empty;
    overlaid;
    raw:        Raw;
    symbols:    Table[Symbol];
    shndx:      Vector[u32];
    rel:        Table[Rel];
    rela:       Table[Rela];
    relr:       Vector[u64];
    dynamic:    Table[Dyn];
    notes:      Vector[Note];
    versym:     Vector[u16];
    verdef:     Table[Definition];
    verneed:    Table[Need];
    group:      Group;
    hash:       Hash;
    gnu_hash:   GnuHash;
    compressed: Compressed;
}
```

what a section's bytes hold

| Case | Payload | |
| :--- | :--- | :--- |
| `empty` |  | no bytes in the file, as for SHT_NULL and SHT_NOBITS |
| `overlaid` |  | bytes other extents hold, for a section that overlaps another |
| `raw` | `Raw` | bytes no typed body tiles, and why |
| `symbols` | `Table[Symbol]` | .symtab or .dynsym |
| `shndx` | `Vector[u32]` | .symtab_shndx, the extended section index of each symbol |
| `rel` | `Table[Rel]` | REL relocations |
| `rela` | `Table[Rela]` | RELA relocations |
| `relr` | `Vector[u64]` | RELR words, each the class's address width |
| `dynamic` | `Table[Dyn]` | dynamic entries |
| `notes` | `Vector[Note]` | note entries |
| `versym` | `Vector[u16]` | .gnu.version |
| `verdef` | `Table[Definition]` | .gnu.version_d |
| `verneed` | `Table[Need]` | .gnu.version_r |
| `group` | `Group` | an SHT_GROUP section |
| `hash` | `Hash` | a SysV hash table |
| `gnu_hash` | `GnuHash` | a GNU hash table |
| `compressed` | `Compressed` | an SHF_COMPRESSED section |

### Section

```mach
pub rec Section {
    name:      u32;
    type:      u32;
    flags:     u64;
    addr:      u64;
    offset:    u64;
    length:    u64;
    link:      u32;
    info:      u32;
    addralign: u64;
    entsize:   u64;
    body:      Body;
}
```

a section header and what its bytes hold. `length` is sh_size. `name`, and
`link` and `info` where they name a section or a symbol, are held as written
for the writer, and a consumer resolves them only through section_name,
linked_section, info_section, linked_symbols and info_symbol

### Extent

```mach
pub tag Extent: u8 {
    header;
    segments;
    sections;
    section: Id[Section];
    raw:     Raw;
    zeros:   u64;
}
```

one extent of the file, in file order

| Case | Payload | |
| :--- | :--- | :--- |
| `header` |  | the file header |
| `segments` |  | the program header table |
| `sections` |  | the section header table |
| `section` | `Id[Section]` | a section's bytes |
| `raw` | `Raw` | bytes no record covers, and why |
| `zeros` | `u64` | zero bytes no record covers, as many as it states, which an image pads its sections with |

### Index

```mach
pub tag Index: u8 {
    section:  u32;
    reserved: u16;
}
```

a section index as a builder writes it for a symbol: a section's number, or
a reserved value such as an absolute or common marker

### SectionRef

```mach
pub tag SectionRef: u8 {
    undefined;
    absolute;
    common;
    section:  Id[Section];
    reserved: u16;
}
```

what a section index names

| Case | Payload | |
| :--- | :--- | :--- |
| `undefined` |  | no section, as for a symbol defined elsewhere |
| `absolute` |  | a value that is no address |
| `common` |  | a common block the link allocates |
| `section` | `Id[Section]` | a section of the table |
| `reserved` | `u16` | another value of the range the tables' SHN_LORESERVE row starts |

### Symbols

```mach
pub rec Symbols {
    section:  Id[Section];
    symbols:  *Table[Symbol];
    strings:  Id[Section];
    extended: opt[*Vector[u32]];
}
```

a symbol table and what its symbols resolve through: the string table of
their names and its SHT_SYMTAB_SHNDX words, when it has them. the table
pointers stay valid until the section table next grows

### Elf

```mach
pub rec Elf {
    a:        *std.allocator.Allocator;
    shape:    Shape;
    header:   Header;
    segments: Table[Segment];
    sections: Table[Section];
    extents:  Vector[Extent];
    store:    Store;
    unlisted: bool;
    stamp:    opt[Stamp];
}
```

a whole ELF file

| Field | Type | |
| :--- | :--- | :--- |
| `a` | `*std.allocator.Allocator` | the allocator every table lives in |
| `shape` | `Shape` | its class and byte order |
| `header` | `Header` | the file header |
| `segments` | `Table[Segment]` | the program headers, in table order |
| `sections` | `Table[Section]` | the section headers, in table order |
| `extents` | `Vector[Extent]` | the file, in file order |
| `store` | `Store` | the bytes the model owns |
| `unlisted` | `bool` | the file holds no section header table: the header counts no section, and only the sections its extents place are written, as an executable that leaves the table out holds only what its program headers locate |
| `stamp` | `opt[Stamp]` | a run of a section's bytes the writer fills with a hash of the file written with the run zero, as a build id note's descriptor (mink.bytes.stamp), none for none |

### Stamp

```mach
pub rec Stamp {
    section: Id[Section];
    offset:  u64;
    size:    u64;
}
```

a run of bytes of a section

| Field | Type | |
| :--- | :--- | :--- |
| `section` | `Id[Section]` | the section |
| `offset` | `u64` | where the run starts in its bytes |
| `size` | `u64` | how many bytes it holds |

### LinkedTable

```mach
pub rec LinkedTable {
    section: Id[Section];
    symbols: *Table[Symbol];
}
```

a symbol table section and the symbols it holds

| Field | Type | |
| :--- | :--- | :--- |
| `section` | `Id[Section]` | the section |
| `symbols` | `*Table[Symbol]` | its symbol table |

## Functions

### reloc_type

```mach
pub fun reloc_type(c: *Class, info: u64) u64
```

the relocation type a relocation's info names

### reloc_info

```mach
pub fun reloc_info(c: *Class, symbol: u64, type: u64) u64
```

a relocation's info word for class `c`, the symbol index above the type

| Parameter | |
| :--- | :--- |
| `c` | the class, whose info_shift splits the word |
| `symbol` | the symbol index |
| `type` | the relocation type, which must fit below info_shift |
| **returns** | the info word |

### init

```mach
pub fun init(a: *std.allocator.Allocator, shape: Shape) Elf
```

an empty model of a file of `shape`, its header all zero

| Parameter | |
| :--- | :--- |
| `a` | the allocator every table of the model lives in |
| `shape` | the class and byte order |
| **returns** | the model, which the caller releases with dnit |

### dnit

```mach
pub fun dnit(m: *Elf) err[Fail]
```

give everything the model owns back, reporting the first refusal

### own

```mach
pub fun own(m: *Elf, p: *u8, n: usize) res[Held, Fail]
```

a copy of the `n` bytes at `p` the model owns

### bytes

```mach
pub fun bytes(m: *Elf, h: *Held) Bytes
```

the bytes of `h`. owned bytes stay valid until the model next owns bytes

### segment_at

```mach
pub fun segment_at(m: *Elf, id: Id[Segment]) *Segment
```

the program header `id` of `m`, valid until the segment table next grows

### section_at

```mach
pub fun section_at(m: *Elf, id: Id[Section]) *Section
```

the section header `id` of `m`, valid until the section table next grows

### section_count

```mach
pub fun section_count(m: *Elf) res[u64, Fail]
```

the number of section headers, read through section header 0 when e_shnum
overflows

### segment_count

```mach
pub fun segment_count(m: *Elf) res[u64, Fail]
```

the number of program headers, read through section header 0 when e_phnum
overflows

### renumber

```mach
pub fun renumber(m: *Elf, strings: opt[Id[Section]]) err[Fail]
```

write the counts of the header tables and the section name table `strings`
into the header, overflowing into section header 0 as the gABI sets. an
unlisted model counts no section

### section_names

```mach
pub fun section_names(m: *Elf) res[opt[Id[Section]], Fail]
```

the section name string table, absent when the file has none, read through
section header 0 when e_shstrndx overflows

### section_name

```mach
pub fun section_name(m: *Elf, at: Id[Section]) res[Bytes, Fail]
```

the name of section `at`, in the section name string table

### linked_section

```mach
pub fun linked_section(m: *Elf, at: Id[Section]) res[opt[Id[Section]], Fail]
```

the section sh_link of section `at` names, absent when zero, for a section
whose type or flags make sh_link a section index

### info_section

```mach
pub fun info_section(m: *Elf, at: Id[Section]) res[opt[Id[Section]], Fail]
```

the section sh_info of section `at` names, absent when zero, for a section
whose type or flags make sh_info a section index

### symbols

```mach
pub fun symbols(m: *Elf, symtab: Id[Section], syms: *Table[Symbol]) res[Symbols, Fail]
```

the symbol table `syms` of section `symtab`, with the string table it links
and the SHT_SYMTAB_SHNDX section that links it, when one does. it scans the
section table, so a consumer that asks once per section takes
`extended_tables` once and calls `symbols_with`

### extended_tables

```mach
pub fun extended_tables(m: *Elf, out: *Vector[u32]) err[Fail]
```

per section of `m`, one past the index of the first SHT_SYMTAB_SHNDX section
that links it, zero where none does

| Parameter | |
| :--- | :--- |
| `m` | the model |
| `out` | an empty vector, which takes one entry per section |
| **returns** | nothing, or the failure of a refused allocation |

### symbols_with

```mach
pub fun symbols_with(m: *Elf, symtab: Id[Section], syms: *Table[Symbol], extended: u32) res[Symbols, Fail]
```

`symbols` with its extended index section already found, `extended` being
the entry `extended_tables` holds for `symtab`

### linked_table

```mach
pub fun linked_table(m: *Elf, at: Id[Section]) res[LinkedTable, Fail]
```

the symbol table section `at` links, as a relocation, group, hash, version or
extended index section links its symbols

| Parameter | |
| :--- | :--- |
| `m` | the model |
| `at` | the linking section |
| **returns** | the table linked, or why the link names none |

### linked_symbols

```mach
pub fun linked_symbols(m: *Elf, at: Id[Section]) res[Symbols, Fail]
```

the symbols of the table section `at` links

### symbol_name

```mach
pub fun symbol_name(m: *Elf, t: *Symbols, at: Id[Symbol]) res[Bytes, Fail]
```

the name of symbol `at` of `t`

### symbol_label

```mach
pub fun symbol_label(m: *Elf, t: *Symbols, at: Id[Symbol]) res[Bytes, Fail]
```

the name symbol `at` of `t` is known by: its own, or for a section symbol
that has none, the name of its section

| Parameter | |
| :--- | :--- |
| `m` | the model |
| `t` | the symbol table |
| `at` | the symbol |
| **returns** | the name, or why the string table or section index does not give one |

### symbol_section

```mach
pub fun symbol_section(m: *Elf, t: *Symbols, at: Id[Symbol]) res[SectionRef, Fail]
```

the section symbol `at` of `t` is defined in, read through the table's
extended section indexes when st_shndx is SHN_XINDEX

### info_symbol

```mach
pub fun info_symbol(m: *Elf, t: *Symbols, at: Id[Section]) res[Id[Symbol], Fail]
```

the symbol sh_info of section `at` names in `t`, the symbol table `at` links,
as a group names its signature

### rel_symbol

```mach
pub fun rel_symbol(m: *Elf, rels: Id[Section], at: Id[Rel], r: *Rel) res[opt[Id[Symbol]], Fail]
```

the symbol REL relocation `r`, the `at`th of section `rels`, names in the
symbol table that section links, absent for symbol zero

### rela_symbol

```mach
pub fun rela_symbol(m: *Elf, rels: Id[Section], at: Id[Rela], r: *Rela) res[opt[Id[Symbol]], Fail]
```

the symbol RELA relocation `r`, the `at`th of section `rels`, names in the
symbol table that section links, absent for symbol zero

### dynamic_string

```mach
pub fun dynamic_string(m: *Elf, dynamic: Id[Section], at: Id[Dyn], e: *Dyn) res[opt[Bytes], Fail]
```

the string dynamic entry `e`, the `at`th of section `dynamic`, names in the
string table that section links, absent when its tag names no string

### group_member

```mach
pub fun group_member(m: *Elf, at: usize, member: u32) res[Id[Section], Fail]
```

the section group member `member`, the `at`th of its group, names

### definition_name

```mach
pub fun definition_name(m: *Elf, verdef: Id[Section], at: Id[Definition], a: *Verdaux) res[Bytes, Fail]
```

the name of version definition name `a`, the `at`th record of section
`verdef`, in the string table that section links

### requirement_file

```mach
pub fun requirement_file(m: *Elf, verneed: Id[Section], at: Id[Need], v: *Verneed) res[Bytes, Fail]
```

the file name of version requirement `v`, the `at`th record of section
`verneed`, in the string table that section links

### requirement_name

```mach
pub fun requirement_name(m: *Elf, verneed: Id[Section], at: Id[Need], a: *Vernaux) res[Bytes, Fail]
```

the name of needed version `a`, the `at`th record of section `verneed`, in
the string table that section links

### locate

```mach
pub fun locate(m: *Elf, offset: u64) Location
```

where in `m` byte `offset` of the file falls, nothing for a byte no extent
holds and for a model that holds no extents

### body_dnit

```mach
pub fun body_dnit(b: *Body) err[Fail]
```

give back what a section body owns

