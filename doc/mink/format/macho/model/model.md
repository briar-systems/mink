[mink](../../../README.md) / [format](../../README.md) / [macho](../README.md) / [model](README.md) / **model**

# mink.format.macho.model.model

the Mach-O model, every byte of a thin Mach-O file

one model serves both widths and both byte orders. a Shape names the class,
whose rows give the size of every record whose shape follows the width and
the place of each field, and the byte order. every field is held as its raw
number, so a value the tables do not name is kept as it was. what the
numbers mean is the tables', never the model's.

the file is a header, its load commands and an ordered list of extents
tiling the rest: a section's bytes, a section's relocations, a link-edit
blob or raw bytes no record covers, such as the padding after the load
commands and the gaps in __LINKEDIT. a load command is a typed record over
its fixed fields, and the bytes after them up to cmdsize, its strings,
trailing data and padding, are held as they were. a segment owns its
sections. a link-edit blob is the data one field pair of a load command
names, decoded into typed records, with the bytes inside it no record
covers held as gaps, so a writer gives back every input byte for byte.

fixups are held as their bytes in the segment they patch. the chained
pointer formats and the chained import formats are data, a row per format,
and every chained pointer decodes through its format's row.

Source: [`src/format/macho/model/model.mach`](../../../../../src/format/macho/model/model.mach)

| Type | | |
| :--- | :--- | :--- |
| [`HeaderShape`](#headershape) | `rec` | mach_header and mach_header_64 |
| [`SegmentShape`](#segmentshape) | `rec` | segment_command and segment_command_64 |
| [`SectionShape`](#sectionshape) | `rec` | section and section_64 |
| [`SymbolShape`](#symbolshape) | `rec` | nlist and nlist_64 |
| [`RoutinesShape`](#routinesshape) | `rec` | routines_command and routines_command_64, the first reserved field and the stride to the next |
| [`ModuleShape`](#moduleshape) | `rec` | dylib_module and dylib_module_64, whose Objective-C fields trade places |
| [`UnwindShape`](#unwindshape) | `rec` | an entry of __LD,__compact_unwind |
| [`TlvShape`](#tlvshape) | `rec` | a thread local variable descriptor of an S_THREAD_LOCAL_VARIABLES section |
| [`Class`](#class) | `rec` | one file width: the width of an address and the shape of every record whose shape follows the width |
| [`Shape`](#shape) | `rec` | a file's width and byte order |
| [`Bits`](#bits) | `rec` | a bitfield of a packed word, counted from its least significant bit |
| [`Layout`](#layout) | `rec` | the bitfields of one form of a chained pointer |
| [`Target`](#target) | `tag` | what a chained rebase target counts from |
| [`PointerFormat`](#pointerformat) | `rec` | a chained pointer format: the width of its pointers, the stride its next field counts in, the bits that select its form and the layout of each form |
| [`Form`](#form) | `tag` | which form a chained pointer takes, by its format's bind and auth bits |
| [`Pointer`](#pointer) | `rec` | a chained pointer decoded through its format |
| [`ImportFormat`](#importformat) | `rec` | a chained import format: the width of a record, the bitfields of its first word and where its addend lies |
| [`Packed`](#packed) | `rec` | the bitfields of a relocation_info word after r_address, which a producer lays out from the other end of the word when the file is big-endian |
| [`Header`](#header) | `rec` | the file header |
| [`Plain`](#plain) | `rec` | a relocation_info entry |
| [`Scattered`](#scattered) | `rec` | a scattered_relocation_info entry |
| [`Reloc`](#reloc) | `tag` | a relocation entry, in table order |
| [`Tlv`](#tlv) | `rec` | a thread local variable descriptor |
| [`Unwind`](#unwind) | `rec` | an entry of __LD,__compact_unwind |
| [`Body`](#body) | `tag` | what a section's bytes hold |
| [`UnwindIndex`](#unwindindex) | `rec` | an entry of the first-level index: the first function a page covers, where the page lies, and where its language specific data entries start |
| [`UnwindLsda`](#unwindlsda) | `rec` | a function and the language specific data area its unwinding uses |
| [`UnwindEntry`](#unwindentry) | `rec` | a function and its encoding |
| [`UnwindRegular`](#unwindregular) | `rec` | a regular second-level page |
| [`UnwindCompressed`](#unwindcompressed) | `rec` | a compressed second-level page |
| [`UnwindPage`](#unwindpage) | `tag` | a second-level page of the unwind info, by its kind |
| [`UnwindInfo`](#unwindinfo) | `rec` | the __unwind_info section |
| [`Section`](#section) | `rec` | a section and section_64 record, its relocations and what its bytes hold |
| [`Segment`](#segment) | `rec` | LC_SEGMENT and LC_SEGMENT_64, which own their sections |
| [`Symtab`](#symtab) | `rec` | LC_SYMTAB: where the symbol table and the string table lie and their sizes |
| [`Dysymtab`](#dysymtab) | `rec` | LC_DYSYMTAB |
| [`Symseg`](#symseg) | `rec` | LC_SYMSEG: where the symbol segment lies and its size |
| [`ThreadState`](#threadstate) | `rec` | one flavor of a thread command, its count words of state |
| [`Thread`](#thread) | `rec` | LC_THREAD and LC_UNIXTHREAD |
| [`Name`](#name) | `rec` | an lc_str: the offset of a string from the start of its command |
| [`Fvmlib`](#fvmlib) | `rec` | LC_LOADFVMLIB and LC_IDFVMLIB |
| [`Fvmfile`](#fvmfile) | `rec` | LC_FVMFILE |
| [`Dylib`](#dylib) | `rec` | LC_ID_DYLIB, LC_LOAD_DYLIB and its weak, reexport, upward and lazy forms |
| [`DylibUse`](#dylibuse) | `rec` | the dylib_use_command form of a dylib load, told by its marker |
| [`Prebound`](#prebound) | `rec` | LC_PREBOUND_DYLIB |
| [`Routines`](#routines) | `rec` | LC_ROUTINES and LC_ROUTINES_64 |
| [`Hints`](#hints) | `rec` | LC_TWOLEVEL_HINTS: where the hints table lies and how many hints it holds |
| [`Linkedit`](#linkedit) | `rec` | a linkedit_data_command: LC_CODE_SIGNATURE, LC_SEGMENT_SPLIT_INFO, LC_FUNCTION_STARTS, LC_DATA_IN_CODE, LC_DYLIB_CODE_SIGN_DRS, LC_LINKER_OPTIMIZATION_HINT, LC_DYLD_EXPORTS_TRIE, LC_DYLD_CHAINED_FIXUPS, LC_ATOM_INFO, LC_FUNCTION_VARIANTS, LC_FUNCTION_VARIANT_FIXUPS and LC_LAZY_LOAD_DYLIB_INFO |
| [`Encryption`](#encryption) | `rec` | LC_ENCRYPTION_INFO and LC_ENCRYPTION_INFO_64, which alone has pad |
| [`DyldInfo`](#dyldinfo) | `rec` | LC_DYLD_INFO and LC_DYLD_INFO_ONLY |
| [`VersionMin`](#versionmin) | `rec` | LC_VERSION_MIN_MACOSX, IPHONEOS, TVOS and WATCHOS |
| [`Tool`](#tool) | `rec` | a build_tool_version of LC_BUILD_VERSION: a tool and its packed version |
| [`BuildVersion`](#buildversion) | `rec` | LC_BUILD_VERSION |
| [`Entry`](#entry) | `rec` | LC_MAIN |
| [`Note`](#note) | `rec` | LC_NOTE: the owner's name and where its data lies in the file |
| [`FilesetEntry`](#filesetentry) | `rec` | LC_FILESET_ENTRY: where an entry of a fileset lies and its name |
| [`Load`](#load) | `tag` | the typed fixed fields of a load command, by the record loader.h gives its cmd |
| [`Command`](#command) | `rec` | a load command |
| [`SectionRef`](#sectionref) | `rec` | a section by its segment command and its place in that segment |
| [`Nlist`](#nlist) | `rec` | an nlist and nlist_64 entry |
| [`Toc`](#toc) | `rec` | a dylib_table_of_contents entry: a defined external symbol and its module |
| [`Module`](#module) | `rec` | a dylib_module or dylib_module_64 entry of the module table |
| [`Rebase`](#rebase) | `rec` | a location a rebase opcode stream rebases |
| [`Bind`](#bind) | `rec` | a location a bind opcode stream binds |
| [`Binds`](#binds) | `rec` | a bind, weak bind or lazy bind opcode stream as the locations it binds |
| [`Style`](#style) | `tag` | which linker's trie lays a set of exports out |
| [`Export`](#export) | `rec` | a terminal of the export trie |
| [`Trie`](#trie) | `rec` | an export trie as its exports and the layout that gives its bytes back |
| [`DataInCode`](#dataincode) | `rec` | a data_in_code_entry: an offset from the mach header, a length in bytes and the kind of data |
| [`SegmentStarts`](#segmentstarts) | `rec` | a dyld_chained_starts_in_segment |
| [`SegmentInfo`](#segmentinfo) | `rec` | a segment's entry of the starts in image: its seg_info_offset and the starts it names, absent when the offset is zero |
| [`Import`](#import) | `rec` | an import in any chained import format, each field raw |
| [`Chained`](#chained) | `rec` | the payload of LC_DYLD_CHAINED_FIXUPS: the header, the starts in image, the imports and the symbol pool, compressed when symbols_format says so |
| [`BlobIndex`](#blobindex) | `rec` | a CS_BlobIndex entry: the type or slot of a blob and its offset from the start of the superblob or requirements blob that holds it |
| [`Scatter`](#scatter) | `rec` | an entry of a code directory's scatter vector, as SC_Scatter lays it out |
| [`Directory`](#directory) | `rec` | a code directory |
| [`Requirements`](#requirements) | `rec` | a requirements blob: its index and each requirement it holds, whole |
| [`CsBody`](#csbody) | `tag` | what a blob of the code signature holds after its magic and length |
| [`CsBlob`](#csblob) | `rec` | a blob of the code signature: its magic, its length with the header and what it holds |
| [`Signature`](#signature) | `rec` | the embedded signature superblob |
| [`Part`](#part) | `tag` | which field pair of its load command a blob is the data of |
| [`Data`](#data) | `tag` | what a blob holds |
| [`Gap`](#gap) | `rec` | bytes inside a blob no record covers, at `at` bytes into the blob |
| [`Blob`](#blob) | `rec` | the data one field pair of a load command names |
| [`Extent`](#extent) | `tag` | one extent of the file after its load commands, in file order |
| [`MachO`](#macho) | `rec` | a whole thin Mach-O file |
| [`Uuid`](#uuid) | `tag` | how the writer fills LC_UUID |
| [`Span`](#span) | `rec` | a span of the file: where it starts and how many bytes it holds |
| [`Ordinals`](#ordinals) | `rec` | every section of the file by its ordinal, counting from one over every segment in command order: the index a symbol's n_sect and a relocation's section ordinal resolve through, built once |
| [`Symbols`](#symbols) | `rec` | a symbol table and the string table of its names, absent when its command names none |
| [`RelocTarget`](#reloctarget) | `tag` | what a plain relocation's r_symbolnum names |

| Functions | |
| :--- | :--- |
| [`pointer_format`](#pointer_format) | the row of chained pointer format `code` |
| [`import_format`](#import_format) | the row of chained import format `code` |
| [`bits`](#bits-1) | the bitfield `b` of `word` |
| [`fits`](#fits) | whether `v` fits the bitfield `b` |
| [`deposit`](#deposit) | `word` with the bitfield `b` set to `v`, which must fit |
| [`packed`](#packed-1) | the bitfields of a relocation_info word in `order` |
| [`signed`](#signed) | `v`, `width` bits wide, sign extended |
| [`counted`](#counted) | the bytes of `count` records of `size` bytes, from `offset`, refused when the product overflows, at `at` |
| [`part_span`](#part_span) | the span of the table link-edit part `p` of load command `c` names, the one owner of how a part's span is computed from its command |
| [`stated`](#stated) | what a cputype and cpusubtype, of a mach header or a fat_arch entry, state in the fields Mach-O codes an architecture by |
| [`init`](#init) | an empty model of `shape` |
| [`dnit`](#dnit) | give everything the model owns back, reporting the first refusal |
| [`own`](#own) | a copy of the `n` bytes at `p` the model owns |
| [`bytes`](#bytes) | the bytes of `h` |
| [`command_at`](#command_at) | the load command `id` names, which must lie in the table |
| [`blob_at`](#blob_at) | the link-edit blob `id` names, which must lie in the table |
| [`segment_of`](#segment_of) | the segment that owns the section `ref` names |
| [`section`](#section-1) | the section `ref` names, through the segment that owns it |
| [`ordinals`](#ordinals-1) | the sections of `m` by ordinal |
| [`ordinals_dnit`](#ordinals_dnit) | give back the index ordinals built |
| [`string`](#string) | the bytes of the lc_str at `name` in command `id`, up to its terminator |
| [`section_type`](#section_type) | the section type, the SECTION_TYPE bits of a section's flags |
| [`section_attributes`](#section_attributes) | the section attributes, the SECTION_ATTRIBUTES bits of a section's flags |
| [`cpu_subtype`](#cpu_subtype) | the cpu subtype without its capability bits |
| [`cpu_capabilities`](#cpu_capabilities) | the capability bits of a cpu subtype |
| [`stab`](#stab) | the stab bits of a symbol's type, nonzero for a debugging entry |
| [`private_external`](#private_external) | whether a symbol's type has the private external bit, N_PEXT |
| [`symbol_type`](#symbol_type) | the type bits of a symbol's type, such as undefined or in a section |
| [`external`](#external) | whether a symbol's type has the external bit, N_EXT |
| [`no_dead_strip`](#no_dead_strip) | whether a symbol's desc has N_NO_DEAD_STRIP |
| [`alt_entry`](#alt_entry) | whether a symbol is an alternate entry of its section: N_ALT_ENTRY, which only a defined symbol states, a common holding its alignment in those bits |
| [`symbols`](#symbols-1) | the symbol table `syms` of blob `at`, with the string table of the command that names it |
| [`symbol_table`](#symbol_table) | the symbol table of the file, the typed symbols of its LC_SYMTAB command, absent when it has none |
| [`symbol_name`](#symbol_name) | the name of symbol `at` of `t`, up to its terminator |
| [`symbol_section`](#symbol_section) | the section symbol `at` of `t` names by its n_sect in `o`, absent for NO_SECT |
| [`reloc_target`](#reloc_target) | what plain relocation `p`, the `at`th of its table, names: a symbol of `t` when it is external, else a section by its ordinal in `o` |
| [`segment`](#segment-1) | the LC_SEGMENT or LC_SEGMENT_64 record of load command `id` |
| [`thread`](#thread-1) | the thread or unixthread record of load command `id` |
| [`dysymtab`](#dysymtab-1) | the dysymtab record of load command `id` |
| [`dylib`](#dylib-1) | the dylib load or id record of load command `id` |
| [`dylib_use`](#dylib_use) | the dylib_use_command record of load command `id` |
| [`sub`](#sub) | the name record of a sub framework, sub umbrella, sub client or sub library of load command `id` |
| [`linkedit`](#linkedit-1) | the link-edit data record of load command `id` |
| [`entry`](#entry-1) | the main entry point record of load command `id` |
| [`note`](#note-1) | the note record of load command `id` |
| [`load_dnit`](#load_dnit) | give back what the typed fields of a load command own |
| [`unwind_info_dnit`](#unwind_info_dnit) | give back every table an unwind info owns, its pages' entries included |
| [`chained_dnit`](#chained_dnit) | give back the tables chained fixups own, every segment's page starts included |
| [`signature_dnit`](#signature_dnit) | give back the tables a signature owns, those of its directories and requirements included |
| [`data_dnit`](#data_dnit) | give back what the data of a blob owns |
| [`name_is`](#name_is) | whether the sixteen byte segment or section name field `field` spells `want`, padded with NULs |
| [`section_named`](#section_named) | whether the section is named `want` and lies in the segment `seg` |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `CLASS32` | `Class` | `Class{...}` |  |
| `CLASS64` | `Class` | `Class{...}` |  |
| `POINTER_FORMAT_COUNT` | `usize` | `14` |  |
| `POINTER_FORMATS` | `[POINTER_FORMAT_COUNT]PointerFormat` | `[POINTER_FORMAT_COUNT]PointerFormat{...}` | every chained pointer format fixup-chains.h defines |
| `IMPORT_FORMAT_COUNT` | `usize` | `3` |  |
| `IMPORT_FORMATS` | `[IMPORT_FORMAT_COUNT]ImportFormat` | `[IMPORT_FORMAT_COUNT]ImportFormat{...}` |  |
| `SCATTER_ADDRESS` | `Bits` | `Bits{...}` | the bitfields of the first word of a scattered_relocation_info |
| `SCATTER_TYPE` | `Bits` | `Bits{...}` |  |
| `SCATTER_LENGTH` | `Bits` | `Bits{...}` |  |
| `SCATTER_PCREL` | `Bits` | `Bits{...}` |  |
| `WORD_SIZE` | `u64` | `4` | the record sizes of the tables a link-edit part names |
| `TOC_SIZE` | `u64` | `8` |  |
| `RELOC_SIZE` | `u64` | `8` |  |

## Types

### HeaderShape

```mach
pub rec HeaderShape {
    size:       usize;
    magic:      Slot;
    cputype:    Slot;
    cpusubtype: Slot;
    filetype:   Slot;
    ncmds:      Slot;
    sizeofcmds: Slot;
    flags:      Slot;
    reserved:   Slot;
}
```

mach_header and mach_header_64. a 32-bit header has no reserved field

### SegmentShape

```mach
pub rec SegmentShape {
    size:     usize;
    cmd:      Slot;
    cmdsize:  Slot;
    segname:  Slot;
    vmaddr:   Slot;
    vmsize:   Slot;
    fileoff:  Slot;
    filesize: Slot;
    maxprot:  Slot;
    initprot: Slot;
    nsects:   Slot;
    flags:    Slot;
}
```

segment_command and segment_command_64

### SectionShape

```mach
pub rec SectionShape {
    size:      usize;
    sectname:  Slot;
    segname:   Slot;
    addr:      Slot;
    length:    Slot;
    offset:    Slot;
    align:     Slot;
    reloff:    Slot;
    nreloc:    Slot;
    flags:     Slot;
    reserved1: Slot;
    reserved2: Slot;
    reserved3: Slot;
}
```

section and section_64. a 32-bit section has no reserved3 field

### SymbolShape

```mach
pub rec SymbolShape {
    size:  usize;
    strx:  Slot;
    type:  Slot;
    sect:  Slot;
    desc:  Slot;
    value: Slot;
}
```

nlist and nlist_64

### RoutinesShape

```mach
pub rec RoutinesShape {
    size:         usize;
    init_address: Slot;
    init_module:  Slot;
    reserved:     Slot;
}
```

routines_command and routines_command_64, the first reserved field and the
stride to the next

### ModuleShape

```mach
pub rec ModuleShape {
    size:        usize;
    module_name: Slot;
    iextdefsym:  Slot;
    nextdefsym:  Slot;
    irefsym:     Slot;
    nrefsym:     Slot;
    ilocalsym:   Slot;
    nlocalsym:   Slot;
    iextrel:     Slot;
    nextrel:     Slot;
    iinit_iterm: Slot;
    ninit_nterm: Slot;
    objc_addr:   Slot;
    objc_size:   Slot;
}
```

dylib_module and dylib_module_64, whose Objective-C fields trade places

### UnwindShape

```mach
pub rec UnwindShape {
    size:        usize;
    start:       Slot;
    length:      Slot;
    encoding:    Slot;
    personality: Slot;
    lsda:        Slot;
}
```

an entry of __LD,__compact_unwind

### TlvShape

```mach
pub rec TlvShape {
    size:   usize;
    thunk:  Slot;
    key:    Slot;
    offset: Slot;
}
```

a thread local variable descriptor of an S_THREAD_LOCAL_VARIABLES section

### Class

```mach
pub rec Class {
    addr:     usize;
    header:   HeaderShape;
    segment:  SegmentShape;
    section:  SectionShape;
    symbol:   SymbolShape;
    routines: RoutinesShape;
    module:   ModuleShape;
    unwind:   UnwindShape;
    tlv:      TlvShape;
}
```

one file width: the width of an address and the shape of every record
whose shape follows the width

### Shape

```mach
pub rec Shape {
    class: *Class;
    order: Order;
}
```

a file's width and byte order

### Bits

```mach
pub rec Bits {
    shift: u8;
    width: u8;
}
```

a bitfield of a packed word, counted from its least significant bit. a
width of zero is a field the word does not have

### Layout

```mach
pub rec Layout {
    target:      Bits;
    high8:       Bits;
    ordinal:     Bits;
    addend:      Bits;
    diversity:   Bits;
    addr_div:    Bits;
    key:         Bits;
    cache_level: Bits;
    seg_index:   Bits;
    next:        Bits;
}
```

the bitfields of one form of a chained pointer

### Target

```mach
pub tag Target: u8 {
    vmaddr;
    offset;
    segmented;
}
```

what a chained rebase target counts from

| Case | Payload | |
| :--- | :--- | :--- |
| `vmaddr` |  | an address |
| `offset` |  | an offset from the image's base |
| `segmented` |  | an offset into the segment seg_index names |

### PointerFormat

```mach
pub rec PointerFormat {
    code:          *Constant;
    size:          u8;
    stride:        u8;
    target:        Target;
    signed_addend: bool;
    bind:          Bits;
    auth:          Bits;
    rebase:        Layout;
    bound:         Layout;
    auth_rebase:   Layout;
    auth_bound:    Layout;
}
```

a chained pointer format: the width of its pointers, the stride its next
field counts in, the bits that select its form and the layout of each form.
a format with no bind bit binds nothing, and one with no auth bit
authenticates nothing

| Field | Type | |
| :--- | :--- | :--- |
| `code` | `*Constant` | the row of the format's DYLD_CHAINED_PTR_* value |
| `size` | `u8` | the width of a pointer in bytes |
| `stride` | `u8` | the bytes one step of next covers |
| `target` | `Target` | what an unauthenticated rebase target counts from |
| `signed_addend` | `bool` | whether a bind's addend is signed |

### Form

```mach
pub tag Form: u8 {
    rebase;
    bind;
    auth_rebase;
    auth_bind;
}
```

which form a chained pointer takes, by its format's bind and auth bits

| Case | Payload | |
| :--- | :--- | :--- |
| `rebase` |  | a plain rebase |
| `bind` |  | a bind to an import |
| `auth_rebase` |  | an authenticated rebase |
| `auth_bind` |  | an authenticated bind to an import |

### Pointer

```mach
pub rec Pointer {
    form:        Form;
    target:      u64;
    high8:       u64;
    ordinal:     u64;
    addend:      i64;
    diversity:   u64;
    addr_div:    u64;
    key:         u64;
    cache_level: u64;
    seg_index:   u64;
    next:        u64;
}
```

a chained pointer decoded through its format. a field its form does not
have is zero

### ImportFormat

```mach
pub rec ImportFormat {
    code:          *Constant;
    size:          u8;
    word:          u8;
    ordinal:       Bits;
    max_ordinal:   u32;
    weak:          Bits;
    name:          Bits;
    addend:        Slot;
    signed_addend: bool;
}
```

a chained import format: the width of a record, the bitfields of its first
word and where its addend lies

| Field | Type | |
| :--- | :--- | :--- |
| `code` | `*Constant` | the row of the format's DYLD_CHAINED_IMPORT* value |
| `size` | `u8` | the width of a record in bytes |
| `word` | `u8` | the width of the packed word the bitfields lie in |
| `max_ordinal` | `u32` | the largest plain library ordinal the field carries, above which dyld reads a special ordinal |
| `signed_addend` | `bool` | whether the addend is signed |

### Packed

```mach
pub rec Packed {
    symbolnum: Bits;
    pcrel:     Bits;
    length:    Bits;
    external:  Bits;
    type:      Bits;
}
```

the bitfields of a relocation_info word after r_address, which a producer
lays out from the other end of the word when the file is big-endian

### Header

```mach
pub rec Header {
    magic:      u32;
    cputype:    u32;
    cpusubtype: u32;
    filetype:   u32;
    ncmds:      u32;
    sizeofcmds: u32;
    flags:      u32;
    reserved:   u32;
}
```

the file header. a 32-bit header holds no reserved field

### Plain

```mach
pub rec Plain {
    address:   u32;
    symbolnum: u32;
    pcrel:     u8;
    length:    u8;
    external:  u8;
    type:      u8;
}
```

a relocation_info entry. `address` is r_address, an offset into the
section or, in a link-edit relocation, from the first segment. `symbolnum` is
held as written for the writer, and a consumer resolves it only through
reloc_target

### Scattered

```mach
pub rec Scattered {
    address: u32;
    type:    u8;
    length:  u8;
    pcrel:   u8;
    value:   u32;
}
```

a scattered_relocation_info entry

### Reloc

```mach
pub tag Reloc: u8 {
    plain:     Plain;
    scattered: Scattered;
}
```

a relocation entry, in table order. a pair, such as SUBTRACTOR followed by
UNSIGNED or an ADDEND preceding the entry it modifies, is two entries in
order, and the relocation tables say which types pair

### Tlv

```mach
pub rec Tlv {
    thunk:  u64;
    key:    u64;
    offset: u64;
}
```

a thread local variable descriptor

### Unwind

```mach
pub rec Unwind {
    start:       u64;
    length:      u32;
    encoding:    u32;
    personality: u64;
    lsda:        u64;
}
```

an entry of __LD,__compact_unwind

### Body

```mach
pub tag Body: u8 {
    empty;
    raw:    Raw;
    tlv:    Vector[Tlv];
    unwind: Vector[Unwind];
    info:   UnwindInfo;
}
```

what a section's bytes hold

| Case | Payload | |
| :--- | :--- | :--- |
| `empty` |  | no bytes in the file, as for a zerofill section |
| `raw` | `Raw` | bytes no typed body decodes, and why |
| `tlv` | `Vector[Tlv]` | thread local variable descriptors |
| `unwind` | `Vector[Unwind]` | compact unwind entries |
| `info` | `UnwindInfo` | the unwind info table |

### UnwindIndex

```mach
pub rec UnwindIndex {
    function: u32;
    page:     u32;
    lsda:     u32;
}
```

an entry of the first-level index: the first function a page covers, where
the page lies, and where its language specific data entries start

### UnwindLsda

```mach
pub rec UnwindLsda {
    function: u32;
    lsda:     u32;
}
```

a function and the language specific data area its unwinding uses

### UnwindEntry

```mach
pub rec UnwindEntry {
    function: u32;
    encoding: u32;
}
```

a function and its encoding

### UnwindRegular

```mach
pub rec UnwindRegular {
    entry_offset: u16;
    entries:      Vector[UnwindEntry];
}
```

a regular second-level page

| Field | Type | |
| :--- | :--- | :--- |
| `entry_offset` | `u16` | where the entries lie in the page |
| `entries` | `Vector[UnwindEntry]` | a function and its encoding each |

### UnwindCompressed

```mach
pub rec UnwindCompressed {
    entry_offset:     u16;
    encodings_offset: u16;
    entries:          Vector[u32];
    encodings:        Vector[u32];
}
```

a compressed second-level page. an entry holds the function's offset from
the first function of the page, and the index of its encoding, which counts
the common encodings first and the page's own after them

| Field | Type | |
| :--- | :--- | :--- |
| `entry_offset` | `u16` | where the entries lie in the page |
| `encodings_offset` | `u16` | where the page's own encodings lie in the page |
| `entries` | `Vector[u32]` | the packed entries |
| `encodings` | `Vector[u32]` | the page's own encodings |

### UnwindPage

```mach
pub tag UnwindPage: u8 {
    regular:    UnwindRegular;
    compressed: UnwindCompressed;
}
```

a second-level page of the unwind info, by its kind

| Case | Payload | |
| :--- | :--- | :--- |
| `regular` | `UnwindRegular` | a page of function and encoding pairs |
| `compressed` | `UnwindCompressed` | a page of packed entries |

### UnwindInfo

```mach
pub rec UnwindInfo {
    version:            u32;
    common_offset:      u32;
    personality_offset: u32;
    index_offset:       u32;
    size:               u32;
    common:             Vector[u32];
    personalities:      Vector[u32];
    index:              Vector[UnwindIndex];
    lsdas:              Vector[UnwindLsda];
    pages:              Vector[UnwindPage];
}
```

the __unwind_info section

| Field | Type | |
| :--- | :--- | :--- |
| `version` | `u32` | the table's version |
| `common_offset` | `u32` | where the common encodings lie |
| `personality_offset` | `u32` | where the personalities lie |
| `index_offset` | `u32` | where the first-level index lies |
| `size` | `u32` | the section's size, the last page's padding included |
| `common` | `Vector[u32]` | the encodings most functions share |
| `personalities` | `Vector[u32]` | the personality routines, as offsets of their pointers |
| `index` | `Vector[UnwindIndex]` | the first-level index, ended by an entry for the end of the code |
| `lsdas` | `Vector[UnwindLsda]` | the language specific data entries |
| `pages` | `Vector[UnwindPage]` | the second-level pages, one for each index entry that names one |

### Section

```mach
pub rec Section {
    sectname:  [16]u8;
    segname:   [16]u8;
    addr:      u64;
    length:    u64;
    offset:    u32;
    align:     u32;
    reloff:    u32;
    nreloc:    u32;
    flags:     u32;
    reserved1: u32;
    reserved2: u32;
    reserved3: u32;
    relocs:    Table[Reloc];
    body:      Body;
}
```

a section and section_64 record, its relocations and what its bytes hold.
`length` is size, and flags hold the section type below and its
attributes above

### Segment

```mach
pub rec Segment {
    segname:  [16]u8;
    vmaddr:   u64;
    vmsize:   u64;
    fileoff:  u64;
    filesize: u64;
    maxprot:  u32;
    initprot: u32;
    nsects:   u32;
    flags:    u32;
    sections: Vector[Section];
}
```

LC_SEGMENT and LC_SEGMENT_64, which own their sections

### Symtab

```mach
pub rec Symtab {
    symoff:  u32;
    nsyms:   u32;
    stroff:  u32;
    strsize: u32;
}
```

LC_SYMTAB: where the symbol table and the string table lie and their sizes

### Dysymtab

```mach
pub rec Dysymtab {
    ilocalsym:      u32;
    nlocalsym:      u32;
    iextdefsym:     u32;
    nextdefsym:     u32;
    iundefsym:      u32;
    nundefsym:      u32;
    tocoff:         u32;
    ntoc:           u32;
    modtaboff:      u32;
    nmodtab:        u32;
    extrefsymoff:   u32;
    nextrefsyms:    u32;
    indirectsymoff: u32;
    nindirectsyms:  u32;
    extreloff:      u32;
    nextrel:        u32;
    locreloff:      u32;
    nlocrel:        u32;
}
```

LC_DYSYMTAB. the symbol ranges are held as written for the writer, and a
consumer resolves them only through local_symbols, defined_symbols and
undefined_symbols

### Symseg

```mach
pub rec Symseg {
    offset: u32;
    size:   u32;
}
```

LC_SYMSEG: where the symbol segment lies and its size

### ThreadState

```mach
pub rec ThreadState {
    flavor: u32;
    count:  u32;
    state:  Held;
}
```

one flavor of a thread command, its count words of state

### Thread

```mach
pub rec Thread {
    states: Vector[ThreadState];
}
```

LC_THREAD and LC_UNIXTHREAD

### Name

```mach
pub rec Name {
    offset: u32;
}
```

an lc_str: the offset of a string from the start of its command

### Fvmlib

```mach
pub rec Fvmlib {
    name:          Name;
    minor_version: u32;
    header_addr:   u32;
}
```

LC_LOADFVMLIB and LC_IDFVMLIB

### Fvmfile

```mach
pub rec Fvmfile {
    name:        Name;
    header_addr: u32;
}
```

LC_FVMFILE

### Dylib

```mach
pub rec Dylib {
    name:                  Name;
    timestamp:             u32;
    current_version:       u32;
    compatibility_version: u32;
}
```

LC_ID_DYLIB, LC_LOAD_DYLIB and its weak, reexport, upward and lazy forms

### DylibUse

```mach
pub rec DylibUse {
    name:            Name;
    marker:          u32;
    current_version: u32;
    compat_version:  u32;
    flags:           u32;
}
```

the dylib_use_command form of a dylib load, told by its marker

### Prebound

```mach
pub rec Prebound {
    name:           Name;
    nmodules:       u32;
    linked_modules: Name;
}
```

LC_PREBOUND_DYLIB. `linked_modules` names the bit vector of linked modules

### Routines

```mach
pub rec Routines {
    init_address: u64;
    init_module:  u64;
    reserved:     [6]u64;
}
```

LC_ROUTINES and LC_ROUTINES_64

### Hints

```mach
pub rec Hints {
    offset: u32;
    nhints: u32;
}
```

LC_TWOLEVEL_HINTS: where the hints table lies and how many hints it holds

### Linkedit

```mach
pub rec Linkedit {
    dataoff:  u32;
    datasize: u32;
}
```

a linkedit_data_command: LC_CODE_SIGNATURE, LC_SEGMENT_SPLIT_INFO,
LC_FUNCTION_STARTS, LC_DATA_IN_CODE, LC_DYLIB_CODE_SIGN_DRS,
LC_LINKER_OPTIMIZATION_HINT, LC_DYLD_EXPORTS_TRIE, LC_DYLD_CHAINED_FIXUPS,
LC_ATOM_INFO, LC_FUNCTION_VARIANTS, LC_FUNCTION_VARIANT_FIXUPS and
LC_LAZY_LOAD_DYLIB_INFO

### Encryption

```mach
pub rec Encryption {
    cryptoff:  u32;
    cryptsize: u32;
    cryptid:   u32;
    pad:       u32;
}
```

LC_ENCRYPTION_INFO and LC_ENCRYPTION_INFO_64, which alone has pad

### DyldInfo

```mach
pub rec DyldInfo {
    rebase_off:     u32;
    rebase_size:    u32;
    bind_off:       u32;
    bind_size:      u32;
    weak_bind_off:  u32;
    weak_bind_size: u32;
    lazy_bind_off:  u32;
    lazy_bind_size: u32;
    export_off:     u32;
    export_size:    u32;
}
```

LC_DYLD_INFO and LC_DYLD_INFO_ONLY

### VersionMin

```mach
pub rec VersionMin {
    version: u32;
    sdk:     u32;
}
```

LC_VERSION_MIN_MACOSX, IPHONEOS, TVOS and WATCHOS

### Tool

```mach
pub rec Tool {
    tool:    u32;
    version: u32;
}
```

a build_tool_version of LC_BUILD_VERSION: a tool and its packed version

### BuildVersion

```mach
pub rec BuildVersion {
    platform: u32;
    minos:    u32;
    sdk:      u32;
    ntools:   u32;
    tools:    Vector[Tool];
}
```

LC_BUILD_VERSION. `ntools` is held as written and `tools` holds the tool
entries that follow the command's fixed fields

### Entry

```mach
pub rec Entry {
    entryoff:  u64;
    stacksize: u64;
}
```

LC_MAIN

### Note

```mach
pub rec Note {
    owner:  [16]u8;
    offset: u64;
    size:   u64;
}
```

LC_NOTE: the owner's name and where its data lies in the file

### FilesetEntry

```mach
pub rec FilesetEntry {
    vmaddr:   u64;
    fileoff:  u64;
    entry_id: Name;
    reserved: u32;
}
```

LC_FILESET_ENTRY: where an entry of a fileset lies and its name

### Load

```mach
pub tag Load: u8 {
    raw;
    segment: Segment;
    symtab:  Symtab;
    symseg:  Symseg;
    thread:  Thread;
    fvmlib:  Fvmlib;
    ident;
    fvmfile:        Fvmfile;
    dysymtab:       Dysymtab;
    dylib:          Dylib;
    dylib_use:      DylibUse;
    dylinker:       Name;
    prebound:       Prebound;
    routines:       Routines;
    sub:            Name;
    hints:          Hints;
    cksum:          u32;
    uuid:           [16]u8;
    rpath:          Name;
    linkedit:       Linkedit;
    encryption:     Encryption;
    dyld_info:      DyldInfo;
    version_min:    VersionMin;
    entry:          Entry;
    source_version: u64;
    linker_option:  u32;
    note:           Note;
    build_version:  BuildVersion;
    fileset_entry:  FilesetEntry;
    target_triple:  Name;
}
```

the typed fixed fields of a load command, by the record loader.h gives its
cmd. a command the model has no record for holds all its bytes after cmd
and cmdsize as rest

| Case | Payload | |
| :--- | :--- | :--- |
| `raw` |  | an unknown command, or LC_PREPAGE, which has no record |
| `ident` |  | LC_IDENT, whose strings follow it |
| `dylinker` | `Name` | LC_LOAD_DYLINKER, LC_ID_DYLINKER and LC_DYLD_ENVIRONMENT |
| `sub` | `Name` | LC_SUB_FRAMEWORK, UMBRELLA, CLIENT and LIBRARY |
| `cksum` | `u32` | LC_PREBIND_CKSUM |
| `source_version` | `u64` | LC_SOURCE_VERSION, the packed version |
| `linker_option` | `u32` | LC_LINKER_OPTION, the count of strings following it |

### Command

```mach
pub rec Command {
    cmd:     u32;
    cmdsize: u32;
    body:    Load;
    rest:    Held;
}
```

a load command. `rest` is its bytes after the typed fields up to cmdsize:
its strings, trailing data and padding

### SectionRef

```mach
pub rec SectionRef {
    command: Id[Command];
    index:   u32;
}
```

a section by its segment command and its place in that segment

### Nlist

```mach
pub rec Nlist {
    strx:  u32;
    type:  u8;
    sect:  u8;
    desc:  u16;
    value: u64;
}
```

an nlist and nlist_64 entry. type packs the stab, private external, type
and external bits, and desc the reference type, the flags and, for an
undefined symbol in a two-level namespace image, its library ordinal. `strx`
and `sect` are held as written for the writer, and a consumer resolves them
only through symbol_name and symbol_section

### Toc

```mach
pub rec Toc {
    symbol_index: u32;
    module_index: u32;
}
```

a dylib_table_of_contents entry: a defined external symbol and its module

### Module

```mach
pub rec Module {
    module_name: u32;
    iextdefsym:  u32;
    nextdefsym:  u32;
    irefsym:     u32;
    nrefsym:     u32;
    ilocalsym:   u32;
    nlocalsym:   u32;
    iextrel:     u32;
    nextrel:     u32;
    iinit_iterm: u32;
    ninit_nterm: u32;
    objc_addr:   u64;
    objc_size:   u32;
}
```

a dylib_module or dylib_module_64 entry of the module table

### Rebase

```mach
pub rec Rebase {
    segment: u32;
    offset:  u64;
    type:    u8;
}
```

a location a rebase opcode stream rebases

### Bind

```mach
pub rec Bind {
    segment: u32;
    offset:  u64;
    type:    u8;
    ordinal: i64;
    flags:   u8;
    addend:  i64;
    name:    u32;
    unbound: bool;
}
```

a location a bind opcode stream binds. `name` is the offset of the
symbol name in the stream, and `ordinal` is signed, with the special
ordinals below zero. an unbound entry names a symbol the stream declares
without binding any location, as a weak bind stream does for the symbols
with a non weak definition, and holds no segment or offset

### Binds

```mach
pub rec Binds {
    entries: Vector[Bind];
    names:   Held;
}
```

a bind, weak bind or lazy bind opcode stream as the locations it binds.
`names` holds the NUL-terminated symbol names the entries' name offsets index

### Style

```mach
pub tag Style: u8 {
    ld64;
    sorted;
}
```

which linker's trie lays a set of exports out

| Case | Payload | |
| :--- | :--- | :--- |
| `ld64` |  | children in the order the exports first reach them, nodes laid out in the order the exports first pass through them |
| `sorted` |  | children by label, a terminal on the node it ends, the root first with room for five bytes per offset and the rest children before parents |

### Export

```mach
pub rec Export {
    name:    Held;
    node:    u32;
    flags:   u64;
    address: u64;
    other:   u64;
    import:  Held;
}
```

a terminal of the export trie. `name` is built from the edges leading to
it. a reexport holds the library ordinal in `other` and the name it
imports, empty when unrenamed, in `import`. a stub and resolver holds the
stub in `address` and the resolver in `other`

### Trie

```mach
pub rec Trie {
    style:   Style;
    exports: Vector[Export];
}
```

an export trie as its exports and the layout that gives its bytes back

### DataInCode

```mach
pub rec DataInCode {
    offset: u32;
    length: u16;
    kind:   u16;
}
```

a data_in_code_entry: an offset from the mach header, a length in bytes and
the kind of data

### SegmentStarts

```mach
pub rec SegmentStarts {
    size:              u32;
    page_size:         u16;
    pointer_format:    u16;
    segment_offset:    u64;
    max_valid_pointer: u32;
    page_count:        u16;
    page_starts:       Vector[u16];
}
```

a dyld_chained_starts_in_segment. page_starts holds every u16 its size
covers, the page starts and, past page_count, the overflow starts of pages
with more than one chain

### SegmentInfo

```mach
pub rec SegmentInfo {
    offset: u32;
    starts: opt[SegmentStarts];
}
```

a segment's entry of the starts in image: its seg_info_offset and the
starts it names, absent when the offset is zero

### Import

```mach
pub rec Import {
    ordinal: u32;
    weak:    u8;
    name:    u32;
    addend:  u64;
}
```

an import in any chained import format, each field raw. the format's row
says how wide the ordinal is and whether the addend is signed

### Chained

```mach
pub rec Chained {
    fixups_version: u32;
    starts_offset:  u32;
    imports_offset: u32;
    symbols_offset: u32;
    imports_count:  u32;
    imports_format: u32;
    symbols_format: u32;
    seg_count:      u32;
    segments:       Vector[SegmentInfo];
    imports:        Vector[Import];
    symbols:        Held;
}
```

the payload of LC_DYLD_CHAINED_FIXUPS: the header, the starts in image,
the imports and the symbol pool, compressed when symbols_format says so

### BlobIndex

```mach
pub rec BlobIndex {
    type:   u32;
    offset: u32;
}
```

a CS_BlobIndex entry: the type or slot of a blob and its offset from the
start of the superblob or requirements blob that holds it

### Scatter

```mach
pub rec Scatter {
    count:         u32;
    base:          u32;
    target_offset: u64;
    spare:         u64;
}
```

an entry of a code directory's scatter vector, as SC_Scatter lays it out

### Directory

```mach
pub rec Directory {
    version:                     u32;
    flags:                       u32;
    hash_offset:                 u32;
    ident_offset:                u32;
    n_special_slots:             u32;
    n_code_slots:                u32;
    code_limit:                  u32;
    hash_size:                   u8;
    hash_type:                   u8;
    platform:                    u8;
    page_size:                   u8;
    spare2:                      u32;
    scatter_offset:              u32;
    team_offset:                 u32;
    spare3:                      u32;
    code_limit64:                u64;
    exec_seg_base:               u64;
    exec_seg_limit:              u64;
    exec_seg_flags:              u64;
    runtime:                     u32;
    pre_encrypt_offset:          u32;
    linkage_hash_type:           u8;
    linkage_application_type:    u8;
    linkage_application_subtype: u16;
    linkage_offset:              u32;
    linkage_size:                u32;
    ident:                       Held;
    team:                        Held;
    hashes:                      Held;
    scatter:                     Vector[Scatter];
    pre_encrypt:                 Held;
    linkage:                     Held;
}
```

a code directory. the fields past those its version supports are zero.
`hashes` runs from the first special slot to the last code slot, so the
slot at index zero lies n_special_slots hashes in

### Requirements

```mach
pub rec Requirements {
    count: u32;
    index: Vector[BlobIndex];
    items: Vector[Held];
}
```

a requirements blob: its index and each requirement it holds, whole

### CsBody

```mach
pub tag CsBody: u8 {
    raw:              Raw;
    directory:        Directory;
    requirements:     Requirements;
    entitlements:     Held;
    der_entitlements: Held;
    wrapper:          Held;
    constraint:       Held;
}
```

what a blob of the code signature holds after its magic and length

| Case | Payload | |
| :--- | :--- | :--- |
| `raw` | `Raw` | a blob of a magic the model has no record for, or one that did not decode, and why |
| `directory` | `Directory` | a code directory |
| `requirements` | `Requirements` | the internal requirements |
| `entitlements` | `Held` | the entitlements plist |
| `der_entitlements` | `Held` | the DER encoded entitlements |
| `wrapper` | `Held` | a CMS signature |
| `constraint` | `Held` | a launch constraint |

### CsBlob

```mach
pub rec CsBlob {
    magic:  u32;
    length: u32;
    body:   CsBody;
}
```

a blob of the code signature: its magic, its length with the header and
what it holds

### Signature

```mach
pub rec Signature {
    magic:  u32;
    length: u32;
    count:  u32;
    index:  Vector[BlobIndex];
    blobs:  Vector[CsBlob];
    gaps:   Vector[Gap];
}
```

the embedded signature superblob. blobs lie in index order, and the bytes
between them that no blob covers are held as gaps, at their offsets in the
superblob

### Part

```mach
pub tag Part: u8 {
    symbols;
    strings;
    toc;
    modules;
    refs;
    indirect;
    extrel;
    locrel;
    hints;
    rebase;
    bind;
    weak_bind;
    lazy_bind;
    exports;
    data;
    note;
    symseg;
}
```

which field pair of its load command a blob is the data of

| Case | Payload | |
| :--- | :--- | :--- |
| `symbols` |  | LC_SYMTAB symoff and nsyms |
| `strings` |  | LC_SYMTAB stroff and strsize |
| `toc` |  | LC_DYSYMTAB tocoff and ntoc |
| `modules` |  | LC_DYSYMTAB modtaboff and nmodtab |
| `refs` |  | LC_DYSYMTAB extrefsymoff and nextrefsyms |
| `indirect` |  | LC_DYSYMTAB indirectsymoff and nindirectsyms |
| `extrel` |  | LC_DYSYMTAB extreloff and nextrel |
| `locrel` |  | LC_DYSYMTAB locreloff and nlocrel |
| `hints` |  | LC_TWOLEVEL_HINTS offset and nhints |
| `rebase` |  | LC_DYLD_INFO rebase_off and rebase_size |
| `bind` |  | LC_DYLD_INFO bind_off and bind_size |
| `weak_bind` |  | LC_DYLD_INFO weak_bind_off and weak_bind_size |
| `lazy_bind` |  | LC_DYLD_INFO lazy_bind_off and lazy_bind_size |
| `exports` |  | LC_DYLD_INFO export_off and export_size |
| `data` |  | a linkedit_data_command's dataoff and datasize |
| `note` |  | LC_NOTE offset and size |
| `symseg` |  | LC_SYMSEG offset and size |

### Data

```mach
pub tag Data: u8 {
    raw:          Raw;
    symbols:      Table[Nlist];
    strings:      Held;
    toc:          Vector[Toc];
    modules:      Vector[Module];
    refs:         Vector[u32];
    indirect:     Vector[u32];
    relocs:       Table[Reloc];
    hints:        Vector[u32];
    rebases:      Vector[Rebase];
    binds:        Binds;
    exports:      Trie;
    fixups:       Chained;
    starts:       Vector[u64];
    data_in_code: Vector[DataInCode];
    signature:    Signature;
}
```

what a blob holds

| Case | Payload | |
| :--- | :--- | :--- |
| `raw` | `Raw` | bytes no typed body decodes, such as split info, and why |
| `strings` | `Held` | the string table |
| `refs` | `Vector[u32]` | dylib_reference words, the symbol index below and flags above |
| `indirect` | `Vector[u32]` | symbol indexes, or the LOCAL and ABS markers, held as written for the writer and resolved only through indirect_symbol |
| `relocs` | `Table[Reloc]` | external or local relocations |
| `hints` | `Vector[u32]` | twolevel_hint words, the subimage below and the toc index above |
| `rebases` | `Vector[Rebase]` | the locations a rebase opcode stream rebases |
| `binds` | `Binds` | the locations a bind, weak bind or lazy bind opcode stream binds |
| `exports` | `Trie` | the export trie |
| `fixups` | `Chained` | chained fixups |
| `starts` | `Vector[u64]` | the function starts, as offsets from the start of __TEXT |
| `data_in_code` | `Vector[DataInCode]` | data in code entries |
| `signature` | `Signature` | the code signature |

### Gap

```mach
pub rec Gap {
    at:    u64;
    bytes: Held;
}
```

bytes inside a blob no record covers, at `at` bytes into the blob

### Blob

```mach
pub rec Blob {
    command: Id[Command];
    part:    Part;
    data:    Data;
    gaps:    Vector[Gap];
}
```

the data one field pair of a load command names

### Extent

```mach
pub tag Extent: u8 {
    section: SectionRef;
    relocs:  SectionRef;
    blob:    Id[Blob];
    raw:     Held;
}
```

one extent of the file after its load commands, in file order

| Case | Payload | |
| :--- | :--- | :--- |
| `section` | `SectionRef` | a section's bytes |
| `relocs` | `SectionRef` | a section's relocations |
| `blob` | `Id[Blob]` | a link-edit blob |
| `raw` | `Held` | bytes no record covers |

### MachO

```mach
pub rec MachO {
    a:        *std.allocator.Allocator;
    shape:    Shape;
    header:   Header;
    commands: Table[Command];
    blobs:    Table[Blob];
    extents:  Vector[Extent];
    store:    Store;
    uuid:     Uuid;
}
```

a whole thin Mach-O file

| Field | Type | |
| :--- | :--- | :--- |
| `a` | `*std.allocator.Allocator` | the allocator every table lives in |
| `shape` | `Shape` | its width and byte order |
| `header` | `Header` | the file header |
| `commands` | `Table[Command]` | the load commands, in command order |
| `blobs` | `Table[Blob]` | the link-edit blobs |
| `extents` | `Vector[Extent]` | the file after its load commands, in file order |
| `store` | `Store` | the bytes the model owns |
| `uuid` | `Uuid` | how the writer fills LC_UUID |

### Uuid

```mach
pub tag Uuid: u8 {
    held;
    hashed;
}
```

how the writer fills LC_UUID

| Case | Payload | |
| :--- | :--- | :--- |
| `held` |  | with the bytes the command holds |
| `hashed` |  | with a hash of the file written with the field zero, as a version 8 UUID of RFC 9562, before the code signature hashes the file |

### Span

```mach
pub rec Span {
    offset: u64;
    size:   u64;
}
```

a span of the file: where it starts and how many bytes it holds

### Ordinals

```mach
pub rec Ordinals {
    refs: Vector[SectionRef];
    cut:  bool;
}
```

every section of the file by its ordinal, counting from one over every
segment in command order: the index a symbol's n_sect and a relocation's
section ordinal resolve through, built once

| Field | Type | |
| :--- | :--- | :--- |
| `refs` | `Vector[SectionRef]` | the sections by ordinal |
| `cut` | `bool` | a segment command is held raw, so the ordinals past the sections before it do not resolve |

### Symbols

```mach
pub rec Symbols {
    blob:    Id[Blob];
    symbols: *Table[Nlist];
    strings: opt[Held];
}
```

a symbol table and the string table of its names, absent when its command
names none. the table pointer stays valid until the blob table next grows

### RelocTarget

```mach
pub tag RelocTarget: u8 {
    absolute;
    symbol:  Id[Nlist];
    section: SectionRef;
}
```

what a plain relocation's r_symbolnum names

| Case | Payload | |
| :--- | :--- | :--- |
| `absolute` |  | no section, as R_ABS states |
| `symbol` | `Id[Nlist]` | a symbol of the symbol table, for an external relocation |
| `section` | `SectionRef` | a section, by its ordinal |

## Functions

### pointer_format

```mach
pub fun pointer_format(code: u16) res[*PointerFormat, Fail]
```

the row of chained pointer format `code`

### import_format

```mach
pub fun import_format(code: u32) res[*ImportFormat, Fail]
```

the row of chained import format `code`

### bits

```mach
pub fun bits(word: u64, b: Bits) u64
```

the bitfield `b` of `word`

### fits

```mach
pub fun fits(v: u64, b: Bits) bool
```

whether `v` fits the bitfield `b`

### deposit

```mach
pub fun deposit(word: u64, b: Bits, v: u64) u64
```

`word` with the bitfield `b` set to `v`, which must fit

### packed

```mach
pub fun packed(order: Order) *Packed
```

the bitfields of a relocation_info word in `order`

### signed

```mach
pub fun signed(v: u64, width: u8) i64
```

`v`, `width` bits wide, sign extended

### counted

```mach
pub fun counted(at: Location, offset: u64, count: u64, size: u64) res[Span, Fail]
```

the bytes of `count` records of `size` bytes, from `offset`, refused when the
product overflows, at `at`

### part_span

```mach
pub fun part_span(cls: *Class, c: *Command, p: Part, at: Location) res[Span, Fail]
```

the span of the table link-edit part `p` of load command `c` names, the one
owner of how a part's span is computed from its command

### stated

```mach
pub fun stated(cputype: u32, cpusubtype: u32) Stated
```

what a cputype and cpusubtype, of a mach header or a fat_arch entry, state in
the fields Mach-O codes an architecture by

### init

```mach
pub fun init(a: *std.allocator.Allocator, shape: Shape) MachO
```

an empty model of `shape`

| Parameter | |
| :--- | :--- |
| `a` | the allocator every table of the model lives in |
| `shape` | the file's width and byte order |
| **returns** | a model with no commands, blobs or extents and a zero header, which the caller gives back with dnit |

### dnit

```mach
pub fun dnit(m: *MachO) err[Fail]
```

give everything the model owns back, reporting the first refusal

### own

```mach
pub fun own(m: *MachO, p: *u8, n: usize) res[Held, Fail]
```

a copy of the `n` bytes at `p` the model owns

### bytes

```mach
pub fun bytes(m: *MachO, h: *Held) Bytes
```

the bytes of `h`. owned bytes stay valid until the model next owns bytes

### command_at

```mach
pub fun command_at(m: *MachO, id: Id[Command]) *Command
```

the load command `id` names, which must lie in the table

| Parameter | |
| :--- | :--- |
| `m` | the model |
| `id` | the load command |
| **returns** | a pointer into the command table, valid until the table next grows |

### blob_at

```mach
pub fun blob_at(m: *MachO, id: Id[Blob]) *Blob
```

the link-edit blob `id` names, which must lie in the table

| Parameter | |
| :--- | :--- |
| `m` | the model |
| `id` | the blob |
| **returns** | a pointer into the blob table, valid until the table next grows |

### segment_of

```mach
pub fun segment_of(m: *MachO, ref: SectionRef) res[*Segment, Fail]
```

the segment that owns the section `ref` names

### section

```mach
pub fun section(m: *MachO, ref: SectionRef) res[*Section, Fail]
```

the section `ref` names, through the segment that owns it

### ordinals

```mach
pub fun ordinals(m: *MachO) res[Ordinals, Fail]
```

the sections of `m` by ordinal. give the index back with ordinals_dnit

### ordinals_dnit

```mach
pub fun ordinals_dnit(o: *Ordinals) err[Fail]
```

give back the index ordinals built

| Parameter | |
| :--- | :--- |
| `o` | the index |
| **returns** | ok, or the failure of releasing it |

### string

```mach
pub fun string(m: *MachO, id: Id[Command], name: Name) res[Bytes, Fail]
```

the bytes of the lc_str at `name` in command `id`, up to its terminator.
the string lies in the command's rest

### section_type

```mach
pub fun section_type(s: *Section) u32
```

the section type, the SECTION_TYPE bits of a section's flags

### section_attributes

```mach
pub fun section_attributes(s: *Section) u32
```

the section attributes, the SECTION_ATTRIBUTES bits of a section's flags

### cpu_subtype

```mach
pub fun cpu_subtype(cpusubtype: u32) u32
```

the cpu subtype without its capability bits

### cpu_capabilities

```mach
pub fun cpu_capabilities(cpusubtype: u32) u32
```

the capability bits of a cpu subtype

### stab

```mach
pub fun stab(n: *Nlist) u8
```

the stab bits of a symbol's type, nonzero for a debugging entry

### private_external

```mach
pub fun private_external(n: *Nlist) bool
```

whether a symbol's type has the private external bit, N_PEXT

### symbol_type

```mach
pub fun symbol_type(n: *Nlist) u8
```

the type bits of a symbol's type, such as undefined or in a section

### external

```mach
pub fun external(n: *Nlist) bool
```

whether a symbol's type has the external bit, N_EXT

### no_dead_strip

```mach
pub fun no_dead_strip(n: *Nlist) bool
```

whether a symbol's desc has N_NO_DEAD_STRIP

### alt_entry

```mach
pub fun alt_entry(n: *Nlist) bool
```

whether a symbol is an alternate entry of its section: N_ALT_ENTRY, which
only a defined symbol states, a common holding its alignment in those bits

### symbols

```mach
pub fun symbols(m: *MachO, at: Id[Blob], syms: *Table[Nlist]) Symbols
```

the symbol table `syms` of blob `at`, with the string table of the command
that names it

### symbol_table

```mach
pub fun symbol_table(m: *MachO) opt[Symbols]
```

the symbol table of the file, the typed symbols of its LC_SYMTAB command,
absent when it has none

### symbol_name

```mach
pub fun symbol_name(m: *MachO, t: *Symbols, at: Id[Nlist]) res[Bytes, Fail]
```

the name of symbol `at` of `t`, up to its terminator. index zero is the
empty name, as nlist.h defines it

### symbol_section

```mach
pub fun symbol_section(o: *Ordinals, t: *Symbols, at: Id[Nlist]) res[opt[SectionRef], Fail]
```

the section symbol `at` of `t` names by its n_sect in `o`, absent for NO_SECT

### reloc_target

```mach
pub fun reloc_target(o: *Ordinals, t: *opt[Symbols], at: Id[Reloc], p: *Plain) res[RelocTarget, Fail]
```

what plain relocation `p`, the `at`th of its table, names: a symbol of `t`
when it is external, else a section by its ordinal in `o`

### segment

```mach
pub fun segment(m: *MachO, id: Id[Command]) res[*Segment, Fail]
```

the LC_SEGMENT or LC_SEGMENT_64 record of load command `id`

| Parameter | |
| :--- | :--- |
| `m` | the model |
| `id` | the load command |
| **returns** | a pointer into the command, or an internal failure when the command holds no such record |

### thread

```mach
pub fun thread(m: *MachO, id: Id[Command]) res[*Thread, Fail]
```

the thread or unixthread record of load command `id`

| Parameter | |
| :--- | :--- |
| `m` | the model |
| `id` | the load command |
| **returns** | a pointer into the command, or an internal failure when the command holds no such record |

### dysymtab

```mach
pub fun dysymtab(m: *MachO, id: Id[Command]) res[*Dysymtab, Fail]
```

the dysymtab record of load command `id`

| Parameter | |
| :--- | :--- |
| `m` | the model |
| `id` | the load command |
| **returns** | a pointer into the command, or an internal failure when the command holds no such record |

### dylib

```mach
pub fun dylib(m: *MachO, id: Id[Command]) res[*Dylib, Fail]
```

the dylib load or id record of load command `id`

| Parameter | |
| :--- | :--- |
| `m` | the model |
| `id` | the load command |
| **returns** | a pointer into the command, or an internal failure when the command holds no such record |

### dylib_use

```mach
pub fun dylib_use(m: *MachO, id: Id[Command]) res[*DylibUse, Fail]
```

the dylib_use_command record of load command `id`

| Parameter | |
| :--- | :--- |
| `m` | the model |
| `id` | the load command |
| **returns** | a pointer into the command, or an internal failure when the command holds no such record |

### sub

```mach
pub fun sub(m: *MachO, id: Id[Command]) res[*Name, Fail]
```

the name record of a sub framework, sub umbrella, sub client or sub library of load command `id`

| Parameter | |
| :--- | :--- |
| `m` | the model |
| `id` | the load command |
| **returns** | a pointer into the command, or an internal failure when the command holds no such record |

### linkedit

```mach
pub fun linkedit(m: *MachO, id: Id[Command]) res[*Linkedit, Fail]
```

the link-edit data record of load command `id`

| Parameter | |
| :--- | :--- |
| `m` | the model |
| `id` | the load command |
| **returns** | a pointer into the command, or an internal failure when the command holds no such record |

### entry

```mach
pub fun entry(m: *MachO, id: Id[Command]) res[*Entry, Fail]
```

the main entry point record of load command `id`

| Parameter | |
| :--- | :--- |
| `m` | the model |
| `id` | the load command |
| **returns** | a pointer into the command, or an internal failure when the command holds no such record |

### note

```mach
pub fun note(m: *MachO, id: Id[Command]) res[*Note, Fail]
```

the note record of load command `id`

| Parameter | |
| :--- | :--- |
| `m` | the model |
| `id` | the load command |
| **returns** | a pointer into the command, or an internal failure when the command holds no such record |

### load_dnit

```mach
pub fun load_dnit(l: *Load) err[Fail]
```

give back what the typed fields of a load command own

### unwind_info_dnit

```mach
pub fun unwind_info_dnit(info: *UnwindInfo) err[Fail]
```

give back every table an unwind info owns, its pages' entries included

| Parameter | |
| :--- | :--- |
| `info` | the unwind info |
| **returns** | ok, or the first failure of releasing one of its tables |

### chained_dnit

```mach
pub fun chained_dnit(c: *Chained) err[Fail]
```

give back the tables chained fixups own, every segment's page starts included

| Parameter | |
| :--- | :--- |
| `c` | the chained fixups |
| **returns** | ok, or the first failure of releasing a table |

### signature_dnit

```mach
pub fun signature_dnit(s: *Signature) err[Fail]
```

give back the tables a signature owns, those of its directories and
requirements included. the byte strings it holds are not its own

| Parameter | |
| :--- | :--- |
| `s` | the signature |
| **returns** | ok, or the first failure of releasing a table |

### data_dnit

```mach
pub fun data_dnit(d: *Data) err[Fail]
```

give back what the data of a blob owns

### name_is

```mach
pub fun name_is(field: *u8, want: str) bool
```

whether the sixteen byte segment or section name field `field` spells
`want`, padded with NULs. no field spells a name over sixteen bytes

### section_named

```mach
pub fun section_named(s: *Section, seg: *u8, want: *u8) bool
```

whether the section is named `want` and lies in the segment `seg`

