[mink](../../../README.md) / [format](../../README.md) / [coff](../README.md) / [model](README.md) / **model**

# mink.format.coff.model.model

the PE/COFF model, every byte of a COFF object or a PE image

one model serves a regular COFF object, a bigobj and a PE32 or PE32+ image.
a Shape names the object layout, whose rows give the file header and the
symbol records, and for an image the optional header layout, whose rows give
the place of each field and the address width. every field is held as its raw
number, so a value in a reserved or unnamed range is kept as it was. what the
numbers mean is the tables', never the model's.

the file is an ordered list of extents tiling it from its first byte to its
last: the MS-DOS stub, the PE signature, the file header, the optional
header, the section header table, a section's bytes, a section's relocations
or line numbers, the symbol table, the string table, records outside every
section such as the certificate table, or raw bytes no record covers, such as
padding and gaps. a section's bytes are either raw or a tiling of typed
pieces, record after record, one piece for every structure a data directory
names and raw pieces between them. a writer gives back every input byte for
byte.

Source: [`src/format/coff/model/model.mach`](../../../../../src/format/coff/model/model.mach)

| Type | | |
| :--- | :--- | :--- |
| [`HeaderShape`](#headershape) | `rec` | the file header, regular or bigobj |
| [`SymbolShape`](#symbolshape) | `rec` | a symbol record, whose size is also the size of an auxiliary record |
| [`ObjectShape`](#objectshape) | `rec` | the layout of an object file: regular or bigobj |
| [`ImageShape`](#imageshape) | `rec` | the optional header of an image, up to and including NumberOfRvaAndSizes |
| [`Shape`](#shape) | `rec` | a file's layouts |
| [`Header`](#header) | `rec` | the file header |
| [`DataDirectory`](#datadirectory) | `rec` | one entry of the data directory array |
| [`Image`](#image) | `rec` | the optional header of an image |
| [`Checksum`](#checksum) | `tag` | the image checksum |
| [`Optional`](#optional) | `tag` | the optional header: absent, an image's, or bytes that are neither layout |
| [`Symbol`](#symbol) | `rec` | a symbol table entry |
| [`FunctionAux`](#functionaux) | `rec` | a function definition |
| [`BlockAux`](#blockaux) | `rec` | .bf and .ef |
| [`WeakAux`](#weakaux) | `rec` | a weak external |
| [`SectionAux`](#sectionaux) | `rec` | a section definition |
| [`ClrAux`](#clraux) | `rec` | a CLR token definition |
| [`Aux`](#aux) | `tag` | an auxiliary record |
| [`RawAux`](#rawaux) | `rec` | the bytes of an auxiliary record no other variant describes, and why |
| [`Entry`](#entry) | `tag` | a record of the symbol table, in file order, so an index into the table is an index into this one |
| [`Reloc`](#reloc) | `rec` | a relocation |
| [`Line`](#line) | `rec` | a line number |
| [`ExportDirectory`](#exportdirectory) | `rec` | the export directory table |
| [`ImportDescriptor`](#importdescriptor) | `rec` | an import descriptor |
| [`DelayImport`](#delayimport) | `rec` | a delay import descriptor |
| [`BoundImport`](#boundimport) | `rec` | a bound import descriptor or a bound forwarder reference, which share a layout |
| [`ResourceEntry`](#resourceentry) | `rec` | an entry of a resource directory: a name or an id, and the offset of a subdirectory or a data entry, each with its high bit as the specification sets |
| [`ResourceDirectory`](#resourcedirectory) | `rec` | a resource directory node |
| [`ResourceData`](#resourcedata) | `rec` | a resource data entry |
| [`RuntimeFunction`](#runtimefunction) | `rec` | a .pdata entry of x64 |
| [`RuntimeFunctionArm64`](#runtimefunctionarm64) | `rec` | a .pdata entry of ARM64 |
| [`Exceptions`](#exceptions) | `tag` | the exception table, whose entry layout the machine sets |
| [`FunctionTable`](#functiontable) | `rec` | the entry layout of a machine's function table |
| [`RelocBlock`](#relocblock) | `rec` | a block of base relocations |
| [`DebugEntry`](#debugentry) | `rec` | a debug directory entry |
| [`Rsds`](#rsds) | `rec` | a CodeView RSDS record |
| [`Tls`](#tls) | `rec` | the TLS directory |
| [`LoadConfig`](#loadconfig) | `rec` | the load configuration directory |
| [`Arm64ec`](#arm64ec) | `rec` | the ARM64EC metadata a load configuration points at |
| [`ChpeX86`](#chpex86) | `rec` | the CHPE metadata of an x86 image, with the same size rule |
| [`CodeRange`](#coderange) | `rec` | an entry of the code map: a start whose low bits are the range's kind |
| [`EntryRange`](#entryrange) | `rec` | an entry of the code ranges to entry points |
| [`Redirection`](#redirection) | `rec` | an entry of the ARM64EC redirection metadata |
| [`Certificate`](#certificate) | `rec` | a certificate |
| [`ClrHeader`](#clrheader) | `rec` | the CLR runtime header a managed image's COM descriptor directory names |
| [`Piece`](#piece) | `tag` | one structure of an image, as it lies in its bytes |
| [`Body`](#body) | `tag` | what a section's bytes hold |
| [`Section`](#section) | `rec` | a section header and what its bytes hold |
| [`Extent`](#extent) | `tag` | one extent of the file, in file order |
| [`Mapping`](#mapping) | `tag` | where an address lies |
| [`Placed`](#placed) | `rec` | an address in a section: the section, the offset from its start, and the file offset when the offset lies in the section's bytes and none when it lies in its zero fill |
| [`Coff`](#coff) | `rec` | a whole COFF object or PE image |
| [`Stamp`](#stamp) | `rec` | a run of the file's bytes the writer fills with a hash of the file written with the run zero, before the checksum, as a CodeView record's GUID (mink.bytes.stamp) |
| [`SectionRef`](#sectionref) | `tag` | what a section number names |
| [`RawView`](#rawview) | `rec` | raw bytes and why they are raw |
| [`SectionShape`](#sectionshape) | `rec` | where the fields of a section header, a relocation and a line number lie |
| [`RelocShape`](#relocshape) | `rec` | where the fields of a relocation lie |
| [`LineShape`](#lineshape) | `rec` | where the fields of a line number lie |

| Functions | |
| :--- | :--- |
| [`section_number`](#section_number) | the section number that the bits `v` of the field `s` of a symbol record hold: signed in the four bytes of a bigobj, and in two unsigned up to REGULAR_SECTION_MAX |
| [`put_section_number`](#put_section_number) | set the field `s` of a symbol record to the section number `n`, refusing one that section_number would not read back |
| [`checksum_value`](#checksum_value) | the value of `c` as the file holds it |
| [`image_checksum`](#image_checksum) | the checksum PE Format defines of the `len` bytes at `data`, whose checksum field is the four bytes at `at`: the sum of the file's little endian 16-bit words, the field left out and an odd last byte taken as a word, folded into 16 bits at each carry, plus the file's length |
| [`alignments_hold`](#alignments_hold) | whether the image's alignments hold as PE Format requires them: a section alignment no smaller than the file alignment |
| [`function_table`](#function_table) | the function table layout of `machine`, none for a machine with none |
| [`entry_size`](#entry_size) | the bytes one entry of `f` takes |
| [`stated`](#stated) | what a machine field, of a file header or an import header, states in the fields COFF codes an architecture by |
| [`init`](#init) | an empty model of `shape` whose tables and store allocate from `a` |
| [`image_init`](#image_init) | an image optional header with an empty directory array |
| [`section_init`](#section_init) | a section header with no bytes and no relocations or line numbers |
| [`dnit`](#dnit) | give everything the model owns back, reporting the first refusal |
| [`own`](#own) | a copy of the `n` bytes at `p` the model owns |
| [`bytes`](#bytes) | the bytes of `h` |
| [`section_at`](#section_at) | the section header `id` names |
| [`symbol_section`](#symbol_section) | the section symbol `s` is defined in |
| [`reloc_symbol`](#reloc_symbol) | the symbol relocation `r` applies to |
| [`line_symbol`](#line_symbol) | the symbol a line number record names, absent when the record holds an address |
| [`weak_fallback`](#weak_fallback) | the symbol a weak external falls back to |
| [`function_tag`](#function_tag) | the symbol a function definition names as its tag, absent when zero |
| [`function_next`](#function_next) | the next function symbol of a function definition, absent when zero |
| [`block_next`](#block_next) | the next function symbol of a .bf record, absent when zero |
| [`function_line`](#function_line) | the first line number of a function definition in the line numbers of `section`, the section the function symbol is defined in |
| [`aux_number`](#aux_number) | the section number a section definition states, whose high half a bigobj holds apart |
| [`associative_section`](#associative_section) | the section a section definition is associated with, absent unless its selection is associative |
| [`dynamic_reloc_section`](#dynamic_reloc_section) | the section the dynamic value relocation table is in, absent when zero |
| [`clr_symbol`](#clr_symbol) | the symbol a CLR token definition names |
| [`export_address`](#export_address) | the export address table entry the name ordinal `ordinal`, which is the `at`th of the ordinal table, names |
| [`piece_len`](#piece_len) | the bytes a piece takes in the file |
| [`blocks_len`](#blocks_len) | the bytes the base relocation blocks `t` take, each its header and its entries |
| [`extent_len`](#extent_len) | the bytes an extent takes in the file |
| [`piece_at`](#piece_at) | the piece that starts at file offset `offset`, absent when the offset lies in bytes no typed structure tiles |
| [`raw_at`](#raw_at) | the raw bytes from file offset `offset` to the end of the raw piece or raw extent holding it, with the reason they are raw, absent when no byte covers it or a typed piece holds it |
| [`map_rva`](#map_rva) | where the relative virtual address `rva` of an image lies, absent when it lies in no section nor the headers |
| [`holds_file_offset`](#holds_file_offset) | whether data directory `dir` holds a file offset where the others hold a relative virtual address |
| [`data_directory`](#data_directory) | data directory `dir` of the image, absent when the image holds fewer directories than its index or the entry is zero |
| [`tiles_of`](#tiles_of) | the pieces an extent is tiled by, nil when it is not tiled |
| [`pieces_dnit`](#pieces_dnit) | give back what the pieces `tiles` own, and the table |
| [`piece_dnit`](#piece_dnit) | give back the vectors piece `p` owns, reporting the first refusal |
| [`lc_set`](#lc_set) | set the field `i` of `lc`, counted in the order of the record |
| [`lc_get`](#lc_get) | the field `i` of `lc`, counted in the order of the record |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `REGULAR_SECTION_MAX` | `usize` | `0xfeff` | the largest section number the two byte field of a regular object's symbol holds, IMAGE_SYM_SECTION_MAX in winnt.h |
| `REGULAR` | `ObjectShape` | `ObjectShape{...}` |  |
| `BIGOBJ` | `ObjectShape` | `ObjectShape{...}` |  |
| `PE32` | `ImageShape` | `ImageShape{...}` |  |
| `PE32PLUS` | `ImageShape` | `ImageShape{...}` |  |
| `SECTION` | `SectionShape` | `SectionShape{...}` |  |
| `RELOC` | `RelocShape` | `RelocShape{...}` |  |
| `LINE` | `LineShape` | `LineShape{...}` |  |
| `OPTIONAL_MAGIC` | `Slot` | `Slot{...}` | the magic of an optional header, which both image layouts open with |
| `LC_COUNT` | `usize` | `52` | the widths of a load configuration field by the order of LoadConfig, where zero is as wide as an address |
| `LC_WIDTH` | `[LC_COUNT]u8` | `[LC_COUNT]u8{...}` |  |
| `LC_ORDER64` | `[LC_COUNT]u8` | `[LC_COUNT]u8{...}` |  |
| `LC_ORDER32` | `[LC_COUNT]u8` | `[LC_COUNT]u8{...}` |  |
| `ARM64EC_WORDS` | `usize` | `29` | the metadata structures of a load configuration, as many words as the layout names, ARM64EC's last nine being its helpers |
| `CHPE_X86_WORDS` | `usize` | `16` |  |
| `SECTION_SIZE` | `u64` | `40` | the record sizes of the structures the model and the reader walk, as PE Format gives them |
| `RELOC_SIZE` | `u64` | `10` |  |
| `LINE_SIZE` | `u64` | `6` |  |
| `DIRECTORY_SIZE` | `u64` | `8` |  |
| `EXPORT_SIZE` | `u64` | `40` |  |
| `IMPORT_SIZE` | `u64` | `20` |  |
| `DELAY_SIZE` | `u64` | `32` |  |
| `BOUND_SIZE` | `u64` | `8` |  |
| `RESOURCE_DIR_SIZE` | `u64` | `16` |  |
| `RESOURCE_ENTRY_SIZE` | `u64` | `8` |  |
| `RESOURCE_DATA_SIZE` | `u64` | `16` |  |
| `RUNTIME_SIZE` | `u64` | `12` |  |
| `RUNTIME_ARM64_SIZE` | `u64` | `8` |  |
| `RELOC_BLOCK_SIZE` | `u64` | `8` |  |
| `DEBUG_SIZE` | `u64` | `28` |  |
| `RSDS_SIZE` | `u64` | `24` |  |
| `CODE_RANGE_SIZE` | `u64` | `8` |  |
| `ENTRY_RANGE_SIZE` | `u64` | `12` |  |
| `REDIRECTION_SIZE` | `u64` | `8` |  |
| `CERTIFICATE_SIZE` | `u64` | `8` |  |
| `CLR_SIZE` | `u64` | `72` |  |

## Types

### HeaderShape

```mach
pub rec HeaderShape {
    size:            usize;
    sig1:            Slot;
    sig2:            Slot;
    version:         Slot;
    machine:         Slot;
    nsections:       Slot;
    timestamp:       Slot;
    symtab_ptr:      Slot;
    nsymbols:        Slot;
    opt_size:        Slot;
    characteristics: Slot;
    class_id:        Slot;
    size_of_data:    Slot;
    flags:           Slot;
    meta_size:       Slot;
    meta_offset:     Slot;
}
```

the file header, regular or bigobj. a bigobj opens with the two signature
words of an anonymous object and states the class id of the bigobj, which
a writer writes from the table row the reader checks

### SymbolShape

```mach
pub rec SymbolShape {
    size:    usize;
    name:    Slot;
    value:   Slot;
    section: Slot;
    type:    Slot;
    class:   Slot;
    naux:    Slot;
}
```

a symbol record, whose size is also the size of an auxiliary record

### ObjectShape

```mach
pub rec ObjectShape {
    header: HeaderShape;
    symbol: SymbolShape;
}
```

the layout of an object file: regular or bigobj

### ImageShape

```mach
pub rec ImageShape {
    size:              usize;
    magic:             *Constant;
    addr:              usize;
    linker_major:      Slot;
    linker_minor:      Slot;
    code_size:         Slot;
    init_data_size:    Slot;
    uninit_data_size:  Slot;
    entry:             Slot;
    code_base:         Slot;
    data_base:         Slot;
    image_base:        Slot;
    section_alignment: Slot;
    file_alignment:    Slot;
    os_major:          Slot;
    os_minor:          Slot;
    image_major:       Slot;
    image_minor:       Slot;
    subsystem_major:   Slot;
    subsystem_minor:   Slot;
    win32_version:     Slot;
    image_size:        Slot;
    headers_size:      Slot;
    checksum:          Slot;
    subsystem:         Slot;
    dll_flags:         Slot;
    stack_reserve:     Slot;
    stack_commit:      Slot;
    heap_reserve:      Slot;
    heap_commit:       Slot;
    loader_flags:      Slot;
    dir_count:         Slot;
}
```

the optional header of an image, up to and including NumberOfRvaAndSizes

| Field | Type | |
| :--- | :--- | :--- |
| `size` | `usize` | the bytes before the data directories |
| `magic` | `*Constant` | the value of the magic field that selects this layout |
| `addr` | `usize` | the width of an address, which is also the width of a thunk |

### Shape

```mach
pub rec Shape {
    object: *ObjectShape;
    image:  opt[*ImageShape];
}
```

a file's layouts. an object file has no image layout until its optional
header is read

### Header

```mach
pub rec Header {
    version:         u16;
    machine:         u16;
    nsections:       u32;
    timestamp:       u32;
    symtab_ptr:      u32;
    nsymbols:        u32;
    opt_size:        u16;
    characteristics: u16;
    size_of_data:    u32;
    flags:           u32;
    meta_size:       u32;
    meta_offset:     u32;
}
```

the file header. a regular object has no version, data size, flags or
metadata, and a bigobj has no optional header or characteristics. nsections,
nsymbols and opt_size are held as written, and the tables hold what they
count

### DataDirectory

```mach
pub rec DataDirectory {
    rva:  u32;
    size: u32;
}
```

one entry of the data directory array

### Image

```mach
pub rec Image {
    magic:             u16;
    linker_major:      u8;
    linker_minor:      u8;
    code_size:         u32;
    init_data_size:    u32;
    uninit_data_size:  u32;
    entry:             u32;
    code_base:         u32;
    data_base:         u32;
    image_base:        u64;
    section_alignment: u32;
    file_alignment:    u32;
    os_major:          u16;
    os_minor:          u16;
    image_major:       u16;
    image_minor:       u16;
    subsystem_major:   u16;
    subsystem_minor:   u16;
    win32_version:     u32;
    image_size:        u32;
    headers_size:      u32;
    checksum:          Checksum;
    subsystem:         u16;
    dll_flags:         u16;
    stack_reserve:     u64;
    stack_commit:      u64;
    heap_reserve:      u64;
    heap_commit:       u64;
    loader_flags:      u32;
    dirs:              Vector[DataDirectory];
    trailing:          Raw;
}
```

the optional header of an image. the count of directories is the table's
count, and `trailing` holds the bytes of the optional header after them. a
field the layout does not have, such as the base of data of PE32+, is zero

### Checksum

```mach
pub tag Checksum: u8 {
    spec:   u32;
    stated: u32;
}
```

the image checksum

| Case | Payload | |
| :--- | :--- | :--- |
| `spec` | `u32` | the checksum PE Format defines of the file as read, which a writer computes over the file it writes |
| `stated` | `u32` | a value held as written, zero for none or one that is not the file's checksum |

### Optional

```mach
pub tag Optional: u8 {
    absent;
    image: Image;
    raw:   Raw;
}
```

the optional header: absent, an image's, or bytes that are neither layout

### Symbol

```mach
pub rec Symbol {
    name:    [8]u8;
    value:   u32;
    section: i32;
    type:    u16;
    class:   u8;
    naux:    u8;
}
```

a symbol table entry. `name` is the short name or four zero bytes and a
string table offset. `section` is the section number as section_number reads
it. a symbol is followed by `naux` auxiliary records. `section` is held as
written for the writer, and a consumer resolves it only through
symbol_section

### FunctionAux

```mach
pub rec FunctionAux {
    tag_index:     u32;
    total_size:    u32;
    line_ptr:      u32;
    next_function: u32;
    unused:        [4]u8;
}
```

a function definition

### BlockAux

```mach
pub rec BlockAux {
    unused_head:   [4]u8;
    line:          u16;
    unused_mid:    [6]u8;
    next_function: u32;
    unused_tail:   [4]u8;
}
```

.bf and .ef

### WeakAux

```mach
pub rec WeakAux {
    tag_index:       u32;
    characteristics: u32;
    unused:          [12]u8;
}
```

a weak external

### SectionAux

```mach
pub rec SectionAux {
    length:      u32;
    nreloc:      u16;
    nlines:      u16;
    checksum:    u32;
    number:      u16;
    selection:   u8;
    unused:      u8;
    number_high: u16;
    unused_tail: [2]u8;
}
```

a section definition. `number_high` is the high half of the section number in
a bigobj and unused bytes in a regular object

### ClrAux

```mach
pub rec ClrAux {
    aux_type:     u8;
    reserved:     u8;
    symbol_index: u32;
    unused:       [14]u8;
}
```

a CLR token definition

### Aux

```mach
pub tag Aux: u8 {
    function: FunctionAux;
    block:    BlockAux;
    weak:     WeakAux;
    file:     [20]u8;
    section:  SectionAux;
    clr:      ClrAux;
    raw:      RawAux;
}
```

an auxiliary record

| Case | Payload | |
| :--- | :--- | :--- |
| `function` | `FunctionAux` | a function definition |
| `block` | `BlockAux` | .bf and .ef |
| `weak` | `WeakAux` | a weak external |
| `file` | `[20]u8` | a file name, held as its bytes |
| `section` | `SectionAux` | a section definition |
| `clr` | `ClrAux` | a CLR token definition |
| `raw` | `RawAux` | an auxiliary record no other variant describes, and why |

### RawAux

```mach
pub rec RawAux {
    bytes: [20]u8;
    why:   Why;
}
```

the bytes of an auxiliary record no other variant describes, and why

### Entry

```mach
pub tag Entry: u8 {
    symbol: Symbol;
    aux:    Aux;
}
```

a record of the symbol table, in file order, so an index into the table is an
index into this one

### Reloc

```mach
pub rec Reloc {
    vaddr:  u32;
    symbol: u32;
    type:   u16;
}
```

a relocation. `vaddr` is the count of relocations in the first of an extended
count. `symbol` is held as written for the writer, and a consumer resolves it
only through reloc_symbol

### Line

```mach
pub rec Line {
    key:  u32;
    line: u16;
}
```

a line number. `key` is a symbol index when `line` is zero and an address
otherwise. a consumer resolves a symbol index only through line_symbol

### ExportDirectory

```mach
pub rec ExportDirectory {
    characteristics: u32;
    timestamp:       u32;
    major:           u16;
    minor:           u16;
    name_rva:        u32;
    ordinal_base:    u32;
    address_count:   u32;
    name_count:      u32;
    address_rva:     u32;
    name_rva_table:  u32;
    ordinal_rva:     u32;
}
```

the export directory table

### ImportDescriptor

```mach
pub rec ImportDescriptor {
    lookup_rva:      u32;
    timestamp:       u32;
    forwarder_chain: u32;
    name_rva:        u32;
    thunk_rva:       u32;
}
```

an import descriptor. the last one of a table is all zero

### DelayImport

```mach
pub rec DelayImport {
    attributes: u32;
    name_rva:   u32;
    module_rva: u32;
    thunk_rva:  u32;
    lookup_rva: u32;
    bound_rva:  u32;
    unload_rva: u32;
    timestamp:  u32;
}
```

a delay import descriptor. the last one of a table is all zero

### BoundImport

```mach
pub rec BoundImport {
    timestamp: u32;
    name:      u16;
    count:     u16;
}
```

a bound import descriptor or a bound forwarder reference, which share a
layout. `count` is the number of forwarder references that follow a
descriptor and reserved in a reference. the last descriptor is all zero

### ResourceEntry

```mach
pub rec ResourceEntry {
    name:   u32;
    offset: u32;
}
```

an entry of a resource directory: a name or an id, and the offset of a
subdirectory or a data entry, each with its high bit as the specification sets

### ResourceDirectory

```mach
pub rec ResourceDirectory {
    characteristics: u32;
    timestamp:       u32;
    major:           u16;
    minor:           u16;
    named:           u16;
    entries:         Vector[ResourceEntry];
}
```

a resource directory node. `named` is the number of entries that carry a
name, which come first, and the rest carry an id

### ResourceData

```mach
pub rec ResourceData {
    rva:      u32;
    size:     u32;
    codepage: u32;
    reserved: u32;
}
```

a resource data entry

### RuntimeFunction

```mach
pub rec RuntimeFunction {
    begin:  u32;
    end:    u32;
    unwind: u32;
}
```

a .pdata entry of x64

### RuntimeFunctionArm64

```mach
pub rec RuntimeFunctionArm64 {
    begin:  u32;
    unwind: u32;
}
```

a .pdata entry of ARM64

### Exceptions

```mach
pub tag Exceptions: u8 {
    x64:   Vector[RuntimeFunction];
    arm64: Vector[RuntimeFunctionArm64];
}
```

the exception table, whose entry layout the machine sets

### FunctionTable

```mach
pub rec FunctionTable {
    machine: *Constant;
    ended:   bool;
    frame:   opt[FrameForm];
    anchor:  Anchor;
}
```

the entry layout of a machine's function table

| Field | Type | |
| :--- | :--- | :--- |
| `machine` | `*Constant` | the machine |
| `ended` | `bool` | an entry states where its function ends, as RuntimeFunction does, and otherwise holds one unwind word after its start, as RuntimeFunctionArm64 does, the unwind data's address or the packed unwind data its low two bits flag |
| `frame` | `opt[FrameForm]` | the form an object for the machine writes frame records in, none for a machine whose form is not built |
| `anchor` | `Anchor` | what an entry's addresses in a function's code are relocated from, the section symbol of the function's section plus the offset, or the function's own symbol plus the distance from it |

### RelocBlock

```mach
pub rec RelocBlock {
    page_rva: u32;
    entries:  Vector[u16];
}
```

a block of base relocations. the block size follows the entries. each entry
is a type in its high four bits and an offset in the page below

### DebugEntry

```mach
pub rec DebugEntry {
    characteristics: u32;
    timestamp:       u32;
    major:           u16;
    minor:           u16;
    type:            u32;
    size:            u32;
    rva:             u32;
    pointer:         u32;
}
```

a debug directory entry. `rva` is where its data is mapped and `pointer` the
file offset of the data

### Rsds

```mach
pub rec Rsds {
    signature: u32;
    guid:      [16]u8;
    age:       u32;
    path:      Held;
}
```

a CodeView RSDS record. `path` holds the bytes after the age, to the end of
the record

### Tls

```mach
pub rec Tls {
    raw_start:       u64;
    raw_end:         u64;
    index_address:   u64;
    callbacks:       u64;
    zero_fill:       u32;
    characteristics: u32;
}
```

the TLS directory. its four addresses are as wide as the image's address

### LoadConfig

```mach
pub rec LoadConfig {
    size:                     u32;
    timestamp:                u32;
    major:                    u16;
    minor:                    u16;
    global_flags_clear:       u32;
    global_flags_set:         u32;
    critical_section_timeout: u32;
    decommit_free_threshold:  u64;
    decommit_total_free:      u64;
    lock_prefix_table:        u64;
    max_allocation:           u64;
    virtual_memory_threshold: u64;
    affinity_mask:            u64;
    heap_flags:               u32;
    csd_version:              u16;
    dependent_load_flags:     u16;
    edit_list:                u64;
    security_cookie:          u64;
    seh_table:                u64;
    seh_count:                u64;
    guard_cf_check:           u64;
    guard_cf_dispatch:        u64;
    guard_cf_table:           u64;
    guard_cf_count:           u64;
    guard_flags:              u32;
    integrity_flags:          u16;
    integrity_catalog:        u16;
    integrity_catalog_offset: u32;
    integrity_reserved:       u32;
    guard_iat_table:          u64;
    guard_iat_count:          u64;
    guard_longjmp_table:      u64;
    guard_longjmp_count:      u64;
    dynamic_reloc_table:      u64;
    chpe_metadata:            u64;
    guard_rf_failure:         u64;
    guard_rf_failure_pointer: u64;
    dynamic_reloc_offset:     u32;
    dynamic_reloc_section:    u16;
    reserved2:                u16;
    guard_rf_verify_stack:    u64;
    hot_patch_offset:         u32;
    reserved3:                u32;
    enclave:                  u64;
    volatile_metadata:        u64;
    guard_eh_table:           u64;
    guard_eh_count:           u64;
    guard_xfg_check:          u64;
    guard_xfg_dispatch:       u64;
    guard_xfg_table_dispatch: u64;
    cast_guard_mode:          u64;
    guard_memcpy:             u64;
    extra:                    Raw;
}
```

the load configuration directory. `size` is the bytes the file holds, and a
field past it is zero and not in the file. the fields follow in this order,
packed, every pointer sized field as wide as the image's address and held as
a u64, and `extra` holds the bytes after the last field named here. the order
is that of IMAGE_LOAD_CONFIG_DIRECTORY64. the PE Format page lists the fields
to the long jump table and winnt.h lists the rest. for PE32 the page orders
ProcessAffinityMask before ProcessHeapFlags and winnt.h the reverse, which a
reader of that layout settles

### Arm64ec

```mach
pub rec Arm64ec {
    size:                        u32;
    version:                     u32;
    code_map:                    u32;
    code_map_count:              u32;
    code_ranges_to_entry_points: u32;
    redirection_metadata:        u32;
    dispatch_call_no_redirect:   u32;
    dispatch_ret:                u32;
    dispatch_call:               u32;
    dispatch_icall:              u32;
    dispatch_icall_cfg:          u32;
    alternate_entry_point:       u32;
    auxiliary_iat:               u32;
    entry_points_count:          u32;
    redirection_metadata_count:  u32;
    get_x64_information:         u32;
    set_x64_information:         u32;
    extra_rfe_table:             u32;
    extra_rfe_table_size:        u32;
    dispatch_fptr:               u32;
    auxiliary_iat_copy:          u32;
    helpers:                     [9]u32;
}
```

the ARM64EC metadata a load configuration points at. `size` is the bytes the
file holds, and a field past it is zero and not in the file. the structure
states no size of its own, so no bytes trail the named fields

### ChpeX86

```mach
pub rec ChpeX86 {
    size:                       u32;
    version:                    u32;
    code_range_offset:          u32;
    code_range_count:           u32;
    exception_handler:          u32;
    dispatch_call:              u32;
    dispatch_indirect_call:     u32;
    dispatch_indirect_call_cfg: u32;
    dispatch_ret:               u32;
    dispatch_ret_leaf:          u32;
    dispatch_jump:              u32;
    compiler_iat:               u32;
    rdtsc:                      u32;
    unknown:                    [4]u32;
}
```

the CHPE metadata of an x86 image, with the same size rule. `unknown` is the
four words the layout leaves unnamed

### CodeRange

```mach
pub rec CodeRange {
    start:  u32;
    length: u32;
}
```

an entry of the code map: a start whose low bits are the range's kind

### EntryRange

```mach
pub rec EntryRange {
    start: u32;
    end:   u32;
    entry: u32;
}
```

an entry of the code ranges to entry points

### Redirection

```mach
pub rec Redirection {
    source:      u32;
    destination: u32;
}
```

an entry of the ARM64EC redirection metadata

### Certificate

```mach
pub rec Certificate {
    revision: u16;
    type:     u16;
    data:     Held;
    pad:      [7]u8;
}
```

a certificate. its length follows the data, and `pad` holds the bytes that
round the record to eight

### ClrHeader

```mach
pub rec ClrHeader {
    size:           u32;
    major:          u16;
    minor:          u16;
    metadata:       DataDirectory;
    flags:          u32;
    entry:          u32;
    resources:      DataDirectory;
    strong_name:    DataDirectory;
    code_manager:   DataDirectory;
    vtable_fixups:  DataDirectory;
    export_jumps:   DataDirectory;
    managed_native: DataDirectory;
}
```

the CLR runtime header a managed image's COM descriptor directory names

### Piece

```mach
pub tag Piece: u8 {
    raw:           Raw;
    exports:       ExportDirectory;
    export_words:  Vector[u32];
    ordinals:      Vector[u16];
    imports:       Vector[ImportDescriptor];
    pointers:      Vector[u64];
    delay_imports: Vector[DelayImport];
    bound_imports: Vector[BoundImport];
    resource_dir:  ResourceDirectory;
    resource_data: ResourceData;
    exceptions:    Exceptions;
    relocations:   Vector[RelocBlock];
    debug:         Vector[DebugEntry];
    codeview:      Rsds;
    tls:           Tls;
    load_config:   LoadConfig;
    arm64ec:       Arm64ec;
    chpe_x86:      ChpeX86;
    code_ranges:   Vector[CodeRange];
    entry_ranges:  Vector[EntryRange];
    redirections:  Vector[Redirection];
    certificates:  Vector[Certificate];
    clr:           ClrHeader;
}
```

one structure of an image, as it lies in its bytes

| Case | Payload | |
| :--- | :--- | :--- |
| `raw` | `Raw` | bytes no typed structure covers, such as names and unwind data |
| `exports` | `ExportDirectory` | the export directory |
| `export_words` | `Vector[u32]` | the export address table or the export name pointer table |
| `ordinals` | `Vector[u16]` | the export ordinal table |
| `imports` | `Vector[ImportDescriptor]` | import descriptors |
| `pointers` | `Vector[u64]` | thunks, an import lookup table or address table, or TLS callbacks, each with its terminating zero |
| `delay_imports` | `Vector[DelayImport]` | delay import descriptors |
| `bound_imports` | `Vector[BoundImport]` | bound import descriptors and forwarder references |
| `resource_dir` | `ResourceDirectory` | a resource directory node with its entries |
| `resource_data` | `ResourceData` | a resource data entry |
| `exceptions` | `Exceptions` | the exception table |
| `relocations` | `Vector[RelocBlock]` | base relocation blocks |
| `debug` | `Vector[DebugEntry]` | debug directory entries |
| `codeview` | `Rsds` | a CodeView RSDS record |
| `tls` | `Tls` | the TLS directory |
| `load_config` | `LoadConfig` | the load configuration directory |
| `arm64ec` | `Arm64ec` | the ARM64EC metadata |
| `chpe_x86` | `ChpeX86` | the x86 CHPE metadata |
| `code_ranges` | `Vector[CodeRange]` | the code map |
| `entry_ranges` | `Vector[EntryRange]` | the code ranges to entry points |
| `redirections` | `Vector[Redirection]` | the redirection metadata |
| `certificates` | `Vector[Certificate]` | the certificate table |
| `clr` | `ClrHeader` | the CLR header |

### Body

```mach
pub tag Body: u8 {
    empty;
    overlaid;
    raw:   Raw;
    tiled: Table[Piece];
}
```

what a section's bytes hold

| Case | Payload | |
| :--- | :--- | :--- |
| `empty` |  | no bytes in the file, as for uninitialized data |
| `overlaid` |  | bytes other extents hold, for a section that overlaps another |
| `raw` | `Raw` | bytes no typed structure tiles |
| `tiled` | `Table[Piece]` | pieces tiling the bytes exactly |

### Section

```mach
pub rec Section {
    name:            [8]u8;
    virtual_size:    u32;
    virtual_address: u32;
    raw_size:        u32;
    raw_ptr:         u32;
    reloc_ptr:       u32;
    line_ptr:        u32;
    nreloc:          u16;
    nlines:          u16;
    flags:           u32;
    body:            Body;
    relocs:          Table[Reloc];
    lines:           Table[Line];
}
```

a section header and what its bytes hold. `name` is the eight bytes as
written, so a long name is `/` and a decimal string table offset, or `//` and
a base 64 one. nreloc and nlines are held as written, and the tables hold
what they count

### Extent

```mach
pub tag Extent: u8 {
    dos: Held;
    signature;
    header;
    optional;
    sections;
    section: Id[Section];
    lines:   Id[Section];
    relocs:  Id[Section];
    symbols;
    strings: Held;
    tiled:   Table[Piece];
    raw:     Raw;
}
```

one extent of the file, in file order

| Case | Payload | |
| :--- | :--- | :--- |
| `dos` | `Held` | the bytes before the PE signature |
| `signature` |  | the PE signature |
| `header` |  | the file header |
| `optional` |  | the optional header |
| `sections` |  | the section header table |
| `section` | `Id[Section]` | a section's bytes |
| `lines` | `Id[Section]` | a section's line numbers |
| `relocs` | `Id[Section]` | a section's relocations |
| `symbols` |  | the symbol table |
| `strings` | `Held` | the string table, holding the bytes after its size word |
| `tiled` | `Table[Piece]` | typed pieces outside every section |
| `raw` | `Raw` | bytes no record covers |

### Mapping

```mach
pub tag Mapping: u8 {
    headers: u64;
    section: Placed;
}
```

where an address lies

| Case | Payload | |
| :--- | :--- | :--- |
| `headers` | `u64` | in the headers, at this file offset |
| `section` | `Placed` | in a section |

### Placed

```mach
pub rec Placed {
    section: Id[Section];
    offset:  u64;
    file:    opt[u64];
}
```

an address in a section: the section, the offset from its start, and the file
offset when the offset lies in the section's bytes and none when it lies in
its zero fill

### Coff

```mach
pub rec Coff {
    a:         *std.allocator.Allocator;
    shape:     Shape;
    signature: opt[u32];
    header:    Header;
    optional:  Optional;
    sections:  Table[Section];
    symbols:   Table[Entry];
    extents:   Vector[Extent];
    store:     Store;
    stamp:     opt[Stamp];
}
```

a whole COFF object or PE image

| Field | Type | |
| :--- | :--- | :--- |
| `a` | `*std.allocator.Allocator` | the allocator every table lives in |
| `shape` | `Shape` | its layouts |
| `signature` | `opt[u32]` | the PE signature, present in an image |
| `header` | `Header` | the file header |
| `optional` | `Optional` | the optional header |
| `sections` | `Table[Section]` | the section headers, in table order |
| `symbols` | `Table[Entry]` | the symbol table |
| `extents` | `Vector[Extent]` | the file, in file order |
| `store` | `Store` | the bytes the model owns |

### Stamp

```mach
pub rec Stamp {
    offset: u64;
    size:   u64;
}
```

a run of the file's bytes the writer fills with a hash of the file written
with the run zero, before the checksum, as a CodeView record's GUID
(mink.bytes.stamp)

| Field | Type | |
| :--- | :--- | :--- |
| `offset` | `u64` | where the run starts in the file |
| `size` | `u64` | how many bytes it holds |

### SectionRef

```mach
pub tag SectionRef: u8 {
    undefined;
    absolute;
    debug;
    section: Id[Section];
}
```

what a section number names

| Case | Payload | |
| :--- | :--- | :--- |
| `undefined` |  | no section, as for an external symbol defined elsewhere |
| `absolute` |  | a value that is no address |
| `debug` |  | debugging information |
| `section` | `Id[Section]` | a section of the table |

### RawView

```mach
pub rec RawView {
    bytes: Bytes;
    why:   Why;
}
```

raw bytes and why they are raw

### SectionShape

```mach
pub rec SectionShape {
    name:      Slot;
    vsize:     Slot;
    va:        Slot;
    raw_size:  Slot;
    raw_ptr:   Slot;
    reloc_ptr: Slot;
    line_ptr:  Slot;
    nreloc:    Slot;
    nlines:    Slot;
    flags:     Slot;
}
```

where the fields of a section header, a relocation and a line number lie

### RelocShape

```mach
pub rec RelocShape {
    vaddr:  Slot;
    symbol: Slot;
    type:   Slot;
}
```

where the fields of a relocation lie

### LineShape

```mach
pub rec LineShape {
    key:  Slot;
    line: Slot;
}
```

where the fields of a line number lie

## Functions

### section_number

```mach
pub fun section_number(s: Slot, v: u64) i32
```

the section number that the bits `v` of the field `s` of a symbol record
hold: signed in the four bytes of a bigobj, and in two unsigned up to
REGULAR_SECTION_MAX

| Parameter | |
| :--- | :--- |
| `s` | the section number's field, of the width its record gives it |
| `v` | what the field holds |
| **returns** | the section number, negative for a value the format reserves |

### put_section_number

```mach
pub fun put_section_number(c: *Cell, s: Slot, n: i32)
```

set the field `s` of a symbol record to the section number `n`, refusing
one that section_number would not read back

| Parameter | |
| :--- | :--- |
| `c` | the record being written, which keeps the refusal |
| `s` | the section number's field |
| `n` | the section number |

### checksum_value

```mach
pub fun checksum_value(c: *Checksum) u32
```

the value of `c` as the file holds it

### image_checksum

```mach
pub fun image_checksum(data: *u8, len: usize, at: usize) u32
```

the checksum PE Format defines of the `len` bytes at `data`, whose checksum
field is the four bytes at `at`: the sum of the file's little endian 16-bit
words, the field left out and an odd last byte taken as a word, folded into
16 bits at each carry, plus the file's length

### alignments_hold

```mach
pub fun alignments_hold(img: *Image) bool
```

whether the image's alignments hold as PE Format requires them: a section
alignment no smaller than the file alignment

### function_table

```mach
pub fun function_table(machine: u64) opt[*FunctionTable]
```

the function table layout of `machine`, none for a machine with none

### entry_size

```mach
pub fun entry_size(f: *FunctionTable) u64
```

the bytes one entry of `f` takes

### stated

```mach
pub fun stated(machine: u16) Stated
```

what a machine field, of a file header or an import header, states in the
fields COFF codes an architecture by

### init

```mach
pub fun init(a: *std.allocator.Allocator, shape: Shape) Coff
```

an empty model of `shape` whose tables and store allocate from `a`

| Parameter | |
| :--- | :--- |
| `a` | the allocator every table of the model lives in |
| `shape` | the layouts of the file |
| **returns** | the model, owned by the caller and released by dnit |

### image_init

```mach
pub fun image_init(a: *std.allocator.Allocator) Image
```

an image optional header with an empty directory array

### section_init

```mach
pub fun section_init(a: *std.allocator.Allocator) Section
```

a section header with no bytes and no relocations or line numbers

### dnit

```mach
pub fun dnit(m: *Coff) err[Fail]
```

give everything the model owns back, reporting the first refusal

### own

```mach
pub fun own(m: *Coff, p: *u8, n: usize) res[Held, Fail]
```

a copy of the `n` bytes at `p` the model owns

### bytes

```mach
pub fun bytes(m: *Coff, h: *Held) Bytes
```

the bytes of `h`. owned bytes stay valid until the model next owns bytes

### section_at

```mach
pub fun section_at(m: *Coff, id: Id[Section]) *Section
```

the section header `id` names

### symbol_section

```mach
pub fun symbol_section(m: *Coff, at: Id[Entry], s: *Symbol) res[SectionRef, Fail]
```

the section symbol `s` is defined in

### reloc_symbol

```mach
pub fun reloc_symbol(m: *Coff, at: Id[Reloc], r: *Reloc) res[Id[Entry], Fail]
```

the symbol relocation `r` applies to

### line_symbol

```mach
pub fun line_symbol(m: *Coff, at: Id[Line], l: *Line) res[opt[Id[Entry]], Fail]
```

the symbol a line number record names, absent when the record holds an
address

### weak_fallback

```mach
pub fun weak_fallback(m: *Coff, at: Id[Entry], a: *WeakAux) res[Id[Entry], Fail]
```

the symbol a weak external falls back to

### function_tag

```mach
pub fun function_tag(m: *Coff, at: Id[Entry], a: *FunctionAux) res[opt[Id[Entry]], Fail]
```

the symbol a function definition names as its tag, absent when zero

### function_next

```mach
pub fun function_next(m: *Coff, at: Id[Entry], a: *FunctionAux) res[opt[Id[Entry]], Fail]
```

the next function symbol of a function definition, absent when zero

### block_next

```mach
pub fun block_next(m: *Coff, at: Id[Entry], a: *BlockAux) res[opt[Id[Entry]], Fail]
```

the next function symbol of a .bf record, absent when zero

### function_line

```mach
pub fun function_line(m: *Coff, at: Id[Entry], a: *FunctionAux, section: Id[Section]) res[opt[Id[Line]], Fail]
```

the first line number of a function definition in the line numbers of
`section`, the section the function symbol is defined in. absent when zero

### aux_number

```mach
pub fun aux_number(m: *Coff, a: *SectionAux) u32
```

the section number a section definition states, whose high half a bigobj
holds apart

### associative_section

```mach
pub fun associative_section(m: *Coff, at: Id[Entry], a: *SectionAux) res[opt[Id[Section]], Fail]
```

the section a section definition is associated with, absent unless its
selection is associative. the number is one based

### dynamic_reloc_section

```mach
pub fun dynamic_reloc_section(m: *Coff, lc: *LoadConfig) res[opt[Id[Section]], Fail]
```

the section the dynamic value relocation table is in, absent when zero. the
number is one based like every section number of the image, for which the PE
Format page and winnt.h state no other base. a number past the section table
is malformed

### clr_symbol

```mach
pub fun clr_symbol(m: *Coff, at: Id[Entry], a: *ClrAux) res[Id[Entry], Fail]
```

the symbol a CLR token definition names

### export_address

```mach
pub fun export_address(dir: *ExportDirectory, at: usize, ordinal: u16) res[usize, Fail]
```

the export address table entry the name ordinal `ordinal`, which is the
`at`th of the ordinal table, names

### piece_len

```mach
pub fun piece_len(m: *Coff, p: *Piece) res[u64, Fail]
```

the bytes a piece takes in the file

### blocks_len

```mach
pub fun blocks_len(t: *Vector[RelocBlock]) u64
```

the bytes the base relocation blocks `t` take, each its header and its
entries

### extent_len

```mach
pub fun extent_len(m: *Coff, e: *Extent) res[u64, Fail]
```

the bytes an extent takes in the file

### piece_at

```mach
pub fun piece_at(m: *Coff, offset: u64) res[opt[*Piece], Fail]
```

the piece that starts at file offset `offset`, absent when the offset lies in
bytes no typed structure tiles

### raw_at

```mach
pub fun raw_at(m: *Coff, offset: u64) res[opt[RawView], Fail]
```

the raw bytes from file offset `offset` to the end of the raw piece or raw
extent holding it, with the reason they are raw, absent when no byte covers
it or a typed piece holds it

### map_rva

```mach
pub fun map_rva(m: *Coff, rva: u64) res[opt[Mapping], Fail]
```

where the relative virtual address `rva` of an image lies, absent when it
lies in no section nor the headers. a section extends to its virtual size, or
to its size in the file when the virtual size is zero

### holds_file_offset

```mach
pub fun holds_file_offset(dir: *Constant) bool
```

whether data directory `dir` holds a file offset where the others hold a
relative virtual address

### data_directory

```mach
pub fun data_directory(m: *Coff, dir: *Constant) res[opt[DataDirectory], Fail]
```

data directory `dir` of the image, absent when the image holds fewer
directories than its index or the entry is zero

### tiles_of

```mach
pub fun tiles_of(m: *Coff, e: *Extent) *Table[Piece]
```

the pieces an extent is tiled by, nil when it is not tiled

### pieces_dnit

```mach
pub fun pieces_dnit(tiles: *Table[Piece]) err[Fail]
```

give back what the pieces `tiles` own, and the table

### piece_dnit

```mach
pub fun piece_dnit(p: *Piece) err[Fail]
```

give back the vectors piece `p` owns, reporting the first refusal

### lc_set

```mach
pub fun lc_set(lc: *LoadConfig, i: usize, v: u64)
```

set the field `i` of `lc`, counted in the order of the record

### lc_get

```mach
pub fun lc_get(lc: *LoadConfig, i: usize) u64
```

the field `i` of `lc`, counted in the order of the record

