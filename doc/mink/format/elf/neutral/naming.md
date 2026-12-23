[mink](../../../README.md) / [format](../../README.md) / [elf](../README.md) / [neutral](README.md) / **naming**

# mink.format.elf.neutral.naming

the ELF section each neutral section kind is written as

one row per kind, and per element size of a kind keyed by one, looked up by
the kind's name and that size. a row states the section type and the name a
section that states only its key takes. merged strings and constants are
named from their element size as GCC and clang write them,
.rodata.str\<w>.\<w> and .rodata.cst\<n>, and carry SHF_MERGE, SHF_STRINGS for
strings, and their size as sh_entsize from the section's own flags and
entsize. a note, a debugging table or metadata says by its own name what it
holds, so those kinds have no name of their own and a nameless section of
one is refused. ELF merges no section by its relocations, so merged pointers
have no row. a kind an architecture's psABI types in a relocatable object,
as the x86-64 psABI types .eh_frame, states the type per architecture for
objects, and an image keeps the row's. the flags come from the section,
which starts with its kind's.

Source: [`src/format/elf/neutral/naming.mach`](../../../../../src/format/elf/neutral/naming.mach)

Uses types from [`mink.model.section`](../../../model/section.md).

| Type | | |
| :--- | :--- | :--- |
| [`ObjectType`](#objecttype) | `rec` | a section type an architecture's psABI gives a kind in a relocatable object |
| [`ObjectTypes`](#objecttypes) | `rec` | a kind's section types in relocatable objects, one row per architecture ELF names |
| [`Row`](#row) | `rec` | kind:    the neutral kind entsize: the element size of a keyed kind's row, zero for another kind type:    the section type it is written as when no fact states another, in          an image, and in an object where `objects` states none objects: the section type it is written as in a relocatable object when no          fact states another, per architecture, none where `type` holds name:    the name a section of the kind that states none takes, none when          the kind has no name of its own family:  for a kind with no name of its own, the start of the names the          assembler convention gives it, none for none |
| [`Reads`](#reads) | `tag` | what a section type is to a neutral object |
| [`Type`](#type) | `rec` | a section type an object may hold and what it is to a neutral object |

| Functions | |
| :--- | :--- |
| [`row_of`](#row_of) | the row of key `k` |
| [`object_type`](#object_type) | the section type a relocatable object for `a` writes a section of row `r` with when no fact states another, refused for an architecture a row that states its objects' types per architecture has no row for |
| [`name_of`](#name_of) | the name a section of key `k` that states none is written with |
| [`kind_of`](#kind_of) | the key a section named `name` takes by the assembler convention |
| [`type_of`](#type_of) | the row of the section type `type`, none for a type no row names, whose section's name and flags set its kind |
| [`kind_for`](#kind_for) | the key of a section named `name` of the type an assembler spells `type`, the neutral flags `flags` and the element size `entsize`, as the reader gives a section of that header |
| [`classify`](#classify) | the kind the reader gives a section named `name` of the type row `t`, none for a type no row names, the neutral flags `flags` and the element size `entsize`: by its type, then by its name, then by its flags |
| [`written`](#written) | the key a section of key `k` that states no name reads back as: its own, as each key has a row of its own |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `TEMPORARY` | `str` | `".L"` | the start of the names ELF assemblers give the local labels they make for their own use |
| `NAMING` | `Naming` | `Naming{...}` | how ELF names sections, for the registration |

## Types

### ObjectType

```mach
pub rec ObjectType {
    arch:   *Arch;
    type:   *Constant;
    source: str;
}
```

a section type an architecture's psABI gives a kind in a relocatable
object

| Field | Type | |
| :--- | :--- | :--- |
| `arch` | `*Arch` | the architecture |
| `type` | `*Constant` | the section type |
| `source` | `str` | where it is stated |

### ObjectTypes

```mach
pub rec ObjectTypes {
    rows:  *ObjectType;
    count: usize;
}
```

a kind's section types in relocatable objects, one row per architecture
ELF names

| Field | Type | |
| :--- | :--- | :--- |
| `rows` | `*ObjectType` | the rows, static |
| `count` | `usize` | how many |

### Row

```mach
pub rec Row {
    kind:    *mink.model.section.Kind;
    entsize: u64;
    type:    *Constant;
    objects: opt[*ObjectTypes];
    name:    opt[str];
    family:  opt[str];
}
```

kind:    the neutral kind
entsize: the element size of a keyed kind's row, zero for another kind
type:    the section type it is written as when no fact states another, in
         an image, and in an object where `objects` states none
objects: the section type it is written as in a relocatable object when no
         fact states another, per architecture, none where `type` holds
name:    the name a section of the kind that states none takes, none when
         the kind has no name of its own
family:  for a kind with no name of its own, the start of the names the
         assembler convention gives it, none for none

### Reads

```mach
pub tag Reads: u8 {
    named;
    kind: *mink.model.section.Kind;
    frame;
    directive;
    significance;
    refused: str;
}
```

what a section type is to a neutral object

| Case | Payload | |
| :--- | :--- | :--- |
| `named` |  | a neutral section whose name and flags set its kind |
| `kind` | `*mink.model.section.Kind` | a neutral section of this kind, or of thread-local zero fill for zero fill with the TLS flag |
| `frame` |  | no neutral section, as it only structures the file |
| `directive` |  | no neutral section, as what it holds are the object's directives |
| `significance` |  | no neutral section, as it holds which of the object's symbols' addresses are significant (mink.format.significance) |
| `refused` | `str` | no place in an object, as the text states |

### Type

```mach
pub rec Type {
    word:  str;
    type:  *Constant;
    reads: Reads;
}
```

a section type an object may hold and what it is to a neutral object

| Field | Type | |
| :--- | :--- | :--- |
| `word` | `str` | its name as an assembler spells it, without the type prefix, or for a type assemblers have no name for its number ("Using as", .section) |
| `type` | `*Constant` | its sh_type |
| `reads` | `Reads` | what it is |

## Functions

### row_of

```mach
pub fun row_of(k: mink.model.section.Key) res[*Row, Fail]
```

the row of key `k`

### object_type

```mach
pub fun object_type(r: *Row, a: *Arch) res[*Constant, Fail]
```

the section type a relocatable object for `a` writes a section of row `r`
with when no fact states another, refused for an architecture a row that
states its objects' types per architecture has no row for

### name_of

```mach
pub fun name_of(k: mink.model.section.Key) res[str, Fail]
```

the name a section of key `k` that states none is written with

### kind_of

```mach
pub fun kind_of(name: Bytes) opt[mink.model.section.Key]
```

the key a section named `name` takes by the assembler convention

### type_of

```mach
pub fun type_of(type: u32) opt[*Type]
```

the row of the section type `type`, none for a type no row names, whose
section's name and flags set its kind

### kind_for

```mach
pub fun kind_for(name: Bytes, type: str, flags: mink.model.section.Flags, entsize: u64) res[mink.model.section.Key, Fail]
```

the key of a section named `name` of the type an assembler spells `type`,
the neutral flags `flags` and the element size `entsize`, as the reader
gives a section of that header. a word no type row spells is refused naming
it, valid while `type` lives, and a type that is no neutral section is
refused naming its word

### classify

```mach
pub fun classify(name: Bytes, t: opt[*Type], flags: mink.model.section.Flags, entsize: u64) res[*mink.model.section.Kind, Fail]
```

the kind the reader gives a section named `name` of the type row `t`, none
for a type no row names, the neutral flags `flags` and the element size
`entsize`: by its type, then by its name, then by its flags. loaded
read-only entries to merge of a size a merged kind takes are that kind, and
any other loaded read-only section is read-only data, as a zero sh_entsize
states no entry size to merge by. a type that is no neutral section is
refused naming its word

### written

```mach
pub fun written(k: mink.model.section.Key) res[mink.model.section.Key, Fail]
```

the key a section of key `k` that states no name reads back as: its own, as
each key has a row of its own

