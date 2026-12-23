[mink](../../../README.md) / [format](../../README.md) / [coff](../README.md) / [neutral](README.md) / **naming**

# mink.format.coff.neutral.naming

the COFF section each neutral section kind is written as, and the kind the
reader gives each section it reads

one row per kind COFF can name, looked up by the kind's name, stating the
name a section that states only its kind takes and its characteristics.
relro data has no section of its own and is read-only data, as the loader
applies relocations before it protects the section. thread-local data, with
or without bytes, is the .tls$ template. the function table is .pdata, the
unwind data it points at .xdata, the address significance table
.llvm_addrsig, and a resource directory tree and the data its leaves name
.rsrc, as .rsrc$01 and .rsrc$02 hold them. COFF has no table of functions
the loader runs at exit or before every initializer: the C runtime runs its
own C initializers, pre-terminators, terminators and thread-local
initializers from the .CRT$XI, .CRT$XP, .CRT$XT and .CRT$XD tables, which a
name reads as runtime functions and no one name writes. its debugging
sections say by name which they are, CodeView's .debug$ and DWARF's .debug_,
and it has no notes, metadata, comment strings or stack and warning
sections, so those kinds have no row and a nameless section of one is
refused. COFF has no merge section: MSVC merges a string or constant by
giving each its own select-any COMDAT .rdata section named for its contents,
a section and a symbol per entry that no name of one section states, and
the writer cuts merged strings and constants so (`literal`). the borrowed
rows give each of those sections, and a section of merged strings or
constants the writer leaves whole, as read-only data. no section is merged
by its relocations, so merged pointers have no row.

the reader classifies a section by its content characteristic, then by its
name, then by its other characteristics as neutral flags. uninitialized data
is zero fill. a name row gives the kinds COFF tells by name, the resource
sections and every table of the CRT's .CRT section among them, the directive
section, the mink note section, and the tables of symbol indices the neutral
object cannot carry. any other section is text when executable, data when
writable, read-only data when the image keeps it, and metadata when the link
removes or discards it.

Source: [`src/format/coff/neutral/naming.mach`](../../../../../src/format/coff/neutral/naming.mach)

Uses types from [`mink.model.section`](../../../model/section.md).

| Type | | |
| :--- | :--- | :--- |
| [`Row`](#row) | `rec` | kind:            the neutral kind name:            the name a section of the kind that states none takes characteristics: the section characteristics it is written with, its                  alignment aside |
| [`Reads`](#reads) | `tag` | what a section is to a neutral object, by its content characteristic or its name |
| [`Type`](#type) | `rec` | a content characteristic a section header may state and what it is |

| Functions | |
| :--- | :--- |
| [`row_of`](#row_of) | the row a section of key `k` is written by: its kind's, or for a key COFF does not merge, the row its borrowed row names |
| [`name_of`](#name_of) | the name a section of key `k` that states none is written with |
| [`kind_of`](#kind_of) | the key a section named `name` takes by the convention |
| [`type_of`](#type_of) | the type row of a header of the characteristics `ch` |
| [`flags_of`](#flags_of) | the neutral flags of a header of the characteristics `ch`: allocated unless the link drops it, excluded when the link removes it, writable and executable as its memory characteristics say |
| [`kind_for`](#kind_for) | the key of a section named `name` of the content characteristic a producer spells `type`, the neutral flags `flags` and the element size `entsize`, as the reader gives a section of that header |
| [`classify`](#classify) | the kind the reader gives a section named `name` of the type row `t` and the neutral flags `flags`: zero fill by its type, then by its name, then by its flags |
| [`directive`](#directive) | whether the section named `name` holds the object's directives |
| [`bridges`](#bridges) | whether the section named `name` holds the ARM64EC thunk map |
| [`significant`](#significant) | whether the section named `name` holds the address significance table |
| [`mark`](#mark) | whether the section named `name` holds the mink note |
| [`written`](#written) | the key a section of key `k` that states no name reads back as: merged strings or constants as they are, which the writer cuts into select-any sections (`literal`) and so must reach it merged, else the kind of the row it is written by, or of the row it borrows, as that row reads back, with no element size, which a COFF header states none of |
| [`read_back`](#read_back) | the kind a row is read back as: relro data is written as read-only data and zero-filled thread-local data as its template |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `BRIDGES` | `str` | `".hybmp$x"` | the section an ARM64EC object maps its functions to their entry thunks and its callees to their exit thunks in, which Microsoft does not document: its name and entries are those llvm's AArch64AsmPrinter writes and lld's COFF/Chunks.h ECMapEntry reads |
| `CODEVIEW` | `str` | `".debug$"` | what the name of a CodeView debugging section starts with, as against DWARF's .debug_ |
| `NAMING` | `Naming` | `Naming{...}` | how COFF names sections, for the registration |

## Types

### Row

```mach
pub rec Row {
    kind:            *mink.model.section.Kind;
    name:            str;
    characteristics: u64;
}
```

kind:            the neutral kind
name:            the name a section of the kind that states none takes
characteristics: the section characteristics it is written with, its
                 alignment aside

### Reads

```mach
pub tag Reads: u8 {
    named;
    kind: *mink.model.section.Kind;
    directive;
    mark;
    bridges;
    significance;
    refused: str;
}
```

what a section is to a neutral object, by its content characteristic or
its name

| Case | Payload | |
| :--- | :--- | :--- |
| `named` |  | a neutral section whose name and flags set its kind |
| `kind` | `*mink.model.section.Kind` | a neutral section of this kind, or of thread-local zero fill for zero fill a thread-local name row marks |
| `directive` |  | no neutral section, as what it holds are the object's directives |
| `mark` |  | no neutral section, as it holds the mink note, whose ranges are the object's |
| `bridges` |  | no neutral section, as it holds the ARM64EC thunk map, whose entries are the object's bridges |
| `significance` |  | no neutral section, as it holds which of the object's symbols' addresses are significant (mink.format.significance) |
| `refused` | `str` | no place in a neutral object, as the text states |

### Type

```mach
pub rec Type {
    word:  str;
    bit:   u64;
    reads: Reads;
}
```

a content characteristic a section header may state and what it is

| Field | Type | |
| :--- | :--- | :--- |
| `word` | `str` | its name as a producer spells it, the characteristic's without the IMAGE_SCN_ prefix |
| `bit` | `u64` | the characteristic, zero for the row of a header that states none |
| `reads` | `Reads` | what a section of it is |

## Functions

### row_of

```mach
pub fun row_of(k: mink.model.section.Key) res[*Row, Fail]
```

the row a section of key `k` is written by: its kind's, or for a key COFF
does not merge, the row its borrowed row names

### name_of

```mach
pub fun name_of(k: mink.model.section.Key) res[str, Fail]
```

the name a section of key `k` that states none is written with

### kind_of

```mach
pub fun kind_of(name: Bytes) opt[mink.model.section.Key]
```

the key a section named `name` takes by the convention

### type_of

```mach
pub fun type_of(ch: u64) *Type
```

the type row of a header of the characteristics `ch`

### flags_of

```mach
pub fun flags_of(ch: u64) mink.model.section.Flags
```

the neutral flags of a header of the characteristics `ch`: allocated unless
the link drops it, excluded when the link removes it, writable and
executable as its memory characteristics say. COFF states thread-local data
by name, not by a flag

### kind_for

```mach
pub fun kind_for(name: Bytes, type: str, flags: mink.model.section.Flags, entsize: u64) res[mink.model.section.Key, Fail]
```

the key of a section named `name` of the content characteristic a producer
spells `type`, the neutral flags `flags` and the element size `entsize`, as
the reader gives a section of that header. a word no type row spells is
refused naming it, valid while `type` lives, and so are a thread-local flag,
which COFF states by name alone, and an element size, which a COFF header
never states

### classify

```mach
pub fun classify(name: Bytes, t: *Type, flags: mink.model.section.Flags) res[*mink.model.section.Kind, Fail]
```

the kind the reader gives a section named `name` of the type row `t` and
the neutral flags `flags`: zero fill by its type, then by its name, then by
its flags. a section that is no neutral section is refused

### directive

```mach
pub fun directive(name: Bytes) bool
```

whether the section named `name` holds the object's directives

### bridges

```mach
pub fun bridges(name: Bytes) bool
```

whether the section named `name` holds the ARM64EC thunk map

### significant

```mach
pub fun significant(name: Bytes) bool
```

whether the section named `name` holds the address significance table

### mark

```mach
pub fun mark(name: Bytes) bool
```

whether the section named `name` holds the mink note

### written

```mach
pub fun written(k: mink.model.section.Key) res[mink.model.section.Key, Fail]
```

the key a section of key `k` that states no name reads back as: merged
strings or constants as they are, which the writer cuts into select-any
sections (`literal`) and so must reach it merged, else the kind of the row
it is written by, or of the row it borrows, as that row reads back, with no
element size, which a COFF header states none of

### read_back

```mach
pub fun read_back(k: *mink.model.section.Kind) *mink.model.section.Kind
```

the kind a row is read back as: relro data is written as read-only data and
zero-filled thread-local data as its template

