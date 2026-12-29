[mink](../../../README.md) / [format](../../README.md) / [macho](../README.md) / [neutral](README.md) / **naming**

# mink.format.macho.neutral.naming

the Mach-O section each neutral section kind is written as, and the kind a
Mach-O section header takes

one row per kind Mach-O can name, stating the section name a section of the
kind that states none takes, with its type and attributes. a row never
states the segment: the segment a section loads in is the layout's, the
class its flags and roles place it in, so `__mod_init_func` and `__const` of
read-only data come out under `__DATA_CONST`. a neutral name spells a Mach-O
section `segment,section`, or only its section where the producer leaves the
segment to the layout, and a name is classified by its section part, the
segment telling two kinds of one section name apart, as `__TEXT,__const` and
`__DATA,__const` are. the reader classifies a header by its type word first,
then by its name and then by its flags, so a type that names its kind, as
zero fill and the literal types do, needs no name row. a row is looked up by
its key, the kind and, for a kind keyed by its element size, that size:
merged strings of 1 byte take __cstring and the literal types for constants
of 4, 8 and 16 bytes, and strings of 2 bytes take __ustring, which is merged
by its name. merged pointers take the literal pointers type in the address
width the file states, and only under the name their producer gives them, as
the Objective-C selector references are. Mach-O has no merging form for
4-byte strings or 32-byte constants, so those keys borrow plain read-only
data. Mach-O has no table of functions run before every initializer, no
notes, and no debugging section that states its kind by anything but its own
name, so those kinds have no nameless form and a nameless section of one is
refused. a thin object holds one section of a name, so two nameless sections
that take one name are refused too.

Mach-O has no section type that nothing loads, so metadata is a regular
section marked S_ATTR_DEBUG in a segment of its own that maps no access, as
__DWARF holds debugging sections. its name is its producer's whatever it
spells: METADATA_SEGMENT, which only this kind's row takes, gives a name with
no segment back as it was, so the segment tells this kind apart from
debugging information on the way back.

Source: [`src/format/macho/neutral/naming.mach`](../../../../../src/format/macho/neutral/naming.mach)

Uses types from [`mink.model.section`](../../../model/section.md).

| Type | | |
| :--- | :--- | :--- |
| [`Row`](#row) | `rec` | kind:       the neutral kind entsize:    the element size of a keyed kind's row, zero for another kind name:       the section name a section of the kind takes, nil for a kind             named only by its producer type:       its section type attributes: its section attributes image:      its section type in an image where that differs from an             object's, nil where it does not objects:    the attributes of `attributes` only a relocatable object states,             which tell a later link what to do with the section and mean             nothing in an image nameless:   whether a section of the kind that states no name is written             with this name, which only a kind the layout places in a             segment is alias:      a second name a section of the kind takes, which no nameless             section is written as bare:       a section of the kind reads back under its section name alone,             as the segment only told its kind |
| [`Reads`](#reads) | `tag` | what a section type is to a neutral object |
| [`Type`](#type) | `rec` | a section type and what it is to a neutral object |
| [`Split`](#split) | `rec` | the segment and section parts of a name, `comma` stating whether it spells a segment: a name that spells none is its section part whole, the segment part empty |

| Functions | |
| :--- | :--- |
| [`significance`](#significance) | whether a section header's sixteen byte segment and section names are the address significance table's |
| [`type_by_word`](#type_by_word) | the type row of the word `word`, none when no type is spelled so |
| [`type_of`](#type_of) | the type row of the section type `type`, none for a type no row names |
| [`row_of`](#row_of) | the row a section of key `k` is written by: its own, or for a key Mach-O does not merge, the row it borrows |
| [`name_of`](#name_of) | the section name a section of key `k` that states none is written with |
| [`segment_of`](#segment_of) | the segment a section whose name spells none is written in: the one the layout class its flags and its kind's roles place it in loads in |
| [`split`](#split-1) | split a name at its first SEGMENT_JOIN into its segment and section parts |
| [`segment_flags`](#segment_flags) | the flags the segment named `segment` maps with: its row's, or readable and writable for one an object names of its own, as ld64 maps it |
| [`kind_of`](#kind_of) | the key a section named `name` takes by the convention: the row of its section name, two rows of one name told apart by the segment's flags |
| [`kind_for`](#kind_for) | the key of a section named `name` whose type word is `type` and whose neutral flags are `flags`, as the reader classifies a header: a section no image loads, which Mach-O marks debugging, is unloaded whatever its name or type, then the type's own kind when it names one, zero fill thread-local under the TLS flag, then the name's row, then the flags |
| [`classify`](#classify) | `kind_for` over the type row the reader found: a literal type gives its merged kind and the element size it states, the literal pointers type `pointer`, the file's address width |
| [`written`](#written) | the key a section of key `k` that states no name reads back as: the key of the row it is written by, or of the row it borrows, as a key Mach-O merges in no section is written as plain read-only data |
| [`nameless`](#nameless) | refuse an object whose nameless sections Mach-O cannot write: one of a key with no nameless name, or two whose keys take one row, which would take one name |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `METADATA_SEGMENT` | `str` | `"__METADATA"` | the no-access segment metadata lies in |
| `SEGMENT_JOIN` | `u8` | `','` | the byte between the segment and the section of a name that spells both |
| `SECTION_START` | `str` | `"section$start$"` | the prefix of the name of the start of an output section, followed by the section's segment and section names joined by START_JOIN where the section's own name joins them by SEGMENT_JOIN, as a section offset in an object subtracts the start of the section that holds its target |
| `START_JOIN` | `u8` | `'$'` | what joins the segment and section names after SECTION_START |
| `THREAD_VARS` | `str` | `"__DATA,__thread_vars"` | the section thread-local variable descriptors lie in |
| `LAYOUT` | `Rules` | `Rules{...}` | how a Mach-O image lays its sections in segments |
| `CODE` | `u64` | `tables.S_ATTR_PURE_INSTRUCTIONS.value \| tables.S_ATTR_SOME_INSTRUCTIONS.value` | the section attributes of code, of call frame records and of debugging data |
| `SIGNIFICANCE_SEGMENT` | `str` | `"__DATA"` | the segment and section an object's address significance table lies in, and the name a section is written under to lie there |
| `SIGNIFICANCE_SECTION` | `str` | `"__llvm_addrsig"` | the section of the address significance table |
| `SIGNIFICANCE_NAME` | `str` | `"__DATA,__llvm_addrsig"` | the two names as one section is named |
| `NAMING` | `Naming` | `Naming{...}` | how Mach-O names sections, for the registration |

## Types

### Row

```mach
pub rec Row {
    kind:       *mink.model.section.Kind;
    entsize:    u64;
    name:       str;
    type:       *Constant;
    attributes: u64;
    image:      *Constant;
    objects:    u64;
    nameless:   bool;
    alias:      bool;
    bare:       bool;
}
```

kind:       the neutral kind
entsize:    the element size of a keyed kind's row, zero for another kind
name:       the section name a section of the kind takes, nil for a kind
            named only by its producer
type:       its section type
attributes: its section attributes
image:      its section type in an image where that differs from an
            object's, nil where it does not
objects:    the attributes of `attributes` only a relocatable object states,
            which tell a later link what to do with the section and mean
            nothing in an image
nameless:   whether a section of the kind that states no name is written
            with this name, which only a kind the layout places in a
            segment is
alias:      a second name a section of the kind takes, which no nameless
            section is written as
bare:       a section of the kind reads back under its section name alone,
            as the segment only told its kind

### Reads

```mach
pub tag Reads: u8 {
    named;
    kind: *mink.model.section.Kind;
}
```

what a section type is to a neutral object

| Case | Payload | |
| :--- | :--- | :--- |
| `named` |  | a neutral section whose name and flags set its kind |
| `kind` | `*mink.model.section.Kind` | a neutral section of this kind, zero fill taking the thread-local kind under the TLS flag |

### Type

```mach
pub rec Type {
    word:  str;
    type:  *Constant;
    reads: Reads;
}
```

a section type and what it is to a neutral object

| Field | Type | |
| :--- | :--- | :--- |
| `word` | `str` | its name as an assembler spells it after the segment and section |
| `type` | `*Constant` | its section type |
| `reads` | `Reads` | what it is |

### Split

```mach
pub rec Split {
    segment: Bytes;
    section: Bytes;
    comma:   bool;
}
```

the segment and section parts of a name, `comma` stating whether it spells a
segment: a name that spells none is its section part whole, the segment part
empty

## Functions

### significance

```mach
pub fun significance(segname: *u8, sectname: *u8) bool
```

whether a section header's sixteen byte segment and section names are the
address significance table's

### type_by_word

```mach
pub fun type_by_word(word: str) opt[*Type]
```

the type row of the word `word`, none when no type is spelled so

### type_of

```mach
pub fun type_of(type: u32) opt[*Type]
```

the type row of the section type `type`, none for a type no row names

### row_of

```mach
pub fun row_of(k: mink.model.section.Key) res[*Row, Fail]
```

the row a section of key `k` is written by: its own, or for a key Mach-O
does not merge, the row it borrows. refused for a key Mach-O has no row for

### name_of

```mach
pub fun name_of(k: mink.model.section.Key) res[str, Fail]
```

the section name a section of key `k` that states none is written with.
its segment is the layout's

### segment_of

```mach
pub fun segment_of(k: *mink.model.section.Kind, f: mink.model.section.Flags) res[str, Fail]
```

the segment a section whose name spells none is written in: the one the
layout class its flags and its kind's roles place it in loads in

| Parameter | |
| :--- | :--- |
| `k` | the section's kind |
| `f` | its flags |
| **returns** | the segment's name, refused for a section no class of the layout takes or whose class loads in no segment |

### split

```mach
pub fun split(name: Bytes) Split
```

split a name at its first SEGMENT_JOIN into its segment and section parts

| Parameter | |
| :--- | :--- |
| `name` | the name, whose bytes the parts point into |
| **returns** | the parts, the segment empty and `comma` false for a name with no join |

### segment_flags

```mach
pub fun segment_flags(segment: Bytes) opt[mink.model.section.Flags]
```

the flags the segment named `segment` maps with: its row's, or readable and
writable for one an object names of its own, as ld64 maps it. none for no name

### kind_of

```mach
pub fun kind_of(name: Bytes) opt[mink.model.section.Key]
```

the key a section named `name` takes by the convention: the row of its
section name, two rows of one name told apart by the segment's flags. none
for a section name no row spells, or for two rows and a name with no segment

### kind_for

```mach
pub fun kind_for(name: Bytes, type: str, flags: mink.model.section.Flags, entsize: u64) res[mink.model.section.Key, Fail]
```

the key of a section named `name` whose type word is `type` and whose
neutral flags are `flags`, as the reader classifies a header: a section no
image loads, which Mach-O marks debugging, is unloaded whatever its name or
type, then the type's own kind when it names one, zero fill thread-local
under the TLS flag, then the name's row, then the flags. Mach-O states an element size by the type or the
name alone, the literal pointers type stating the address width, which
`entsize` gives. a word no type is spelled by is refused naming it

### classify

```mach
pub fun classify(name: Bytes, t: *Type, flags: mink.model.section.Flags, pointer: u64) res[mink.model.section.Key, Fail]
```

`kind_for` over the type row the reader found: a literal type gives its
merged kind and the element size it states, the literal pointers type
`pointer`, the file's address width

### written

```mach
pub fun written(k: mink.model.section.Key) res[mink.model.section.Key, Fail]
```

the key a section of key `k` that states no name reads back as: the key of
the row it is written by, or of the row it borrows, as a key Mach-O merges
in no section is written as plain read-only data

### nameless

```mach
pub fun nameless(o: *Object) err[Fail]
```

refuse an object whose nameless sections Mach-O cannot write: one of a key
with no nameless name, or two whose keys take one row, which would take one
name. every nameless section kept has a distinct row, so at most a row's
worth are compared

