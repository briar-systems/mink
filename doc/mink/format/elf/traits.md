[mink](../../README.md) / [format](../README.md) / [elf](README.md) / **traits**

# mink.format.elf.traits

the ELF encoding of trait axes

one row per encoding ELF has of a trait axis, keyed by the axis row of the
trait catalog and the kind of its field, giving where its value lives and
the constant that encodes each value. a value lives in bits of e_flags, in
bits of a GNU property whose data is one word, as the and and or feature
properties are, or in an attribute of a subsection of the build attributes
section. an axis may have several encodings, as AArch64 states branch
protection both in a GNU property and in a build attribute. the writer
encodes an object's traits through every row of each axis, and the reader
decodes each row, refusing a file whose encodings of one axis state
different values, so a bit or attribute a row maps is the row's alone and
is never also kept raw.

Source: [`src/format/elf/traits.mach`](../../../../src/format/elf/traits.mach)

Uses types from [`mink.format.elf.attributes`](attributes.md).

| Type | | |
| :--- | :--- | :--- |
| [`Bits`](#bits) | `rec` | bits of the one-word data of the GNU property of type `type` |
| [`Tagged`](#tagged) | `rec` | the attribute of tag `tag` in the subsection `vendor` of the build attributes section |
| [`Field`](#field) | `tag` | where an axis's value lives in the file |
| [`Code`](#code) | `rec` | a value of an axis and the constant whose bits, or number, encode it |
| [`Row`](#row) | `rec` | one encoding ELF has of a trait axis |
| [`Word`](#word) | `rec` | a GNU property whose data is one word |
| [`Words`](#words) | `rec` | the parts of a file the rows encode into |
| [`Rows`](#rows) | `rec` | the rows of an axis, one for each encoding ELF has of it |
| [`Machine`](#machine) | `rec` | the ELF machine code of an architecture, the class and byte order its files take, and the e_flags bits its code fixes |
| [`Unread`](#unread) | `rec` | an attribute of the build attributes no row of an architecture reads, which only the section's sole subsection holds, as a fact |

| Functions | |
| :--- | :--- |
| [`holds_traits`](#holds_traits) | whether the section named `name` holds the traits of an object for `a`: the GNU property note when a row of its axes is a property, and the build attributes section a row of its axes is an attribute of |
| [`attribute_axis`](#attribute_axis) | the axis of `a` whose encoding is the attribute `t` names, none when no row of its axes is that attribute, or a number names attributes of several subsections, which an assembler's subsection tells apart |
| [`setting`](#setting) | what the value `v` written for the attribute that encodes `x` states on it, through the axis's attribute row, refused naming the axis, and a number, when no row maps it |
| [`encodings_of`](#encodings_of) | the rows of `x`, none where ELF has no encoding for it |
| [`place`](#place) | the name of what holds the row's value in the file: an attribute's tag, a flag's bit, or the GNU property or e_flags that holds the bits |
| [`mask`](#mask) | the bits of its field the row owns, none for an attribute |
| [`machine_of`](#machine_of) | the machine of `a`, refused for an architecture ELF has no code for |
| [`fixed_flags`](#fixed_flags) | the e_flags of a file of `m` whose traits and facts give `flags`, with the bits the architecture's code fixes, which are the row's and never a fact's or a trait's, so one stating any of them is refused |
| [`unfixed`](#unfixed) | clear from `w` the e_flags bits the code of `a` fixes, which a file states for its row and an object never states |
| [`stated`](#stated) | what the header of `m` states in the fields ELF codes an architecture by |
| [`arch_of`](#arch_of) | the architecture of `m`, by its machine, class, byte order and the e_flags bits an architecture's code fixes |
| [`merge_word`](#merge_word) | the word of the GNU property `type` of a file for `a` whose notes state `held` and `next` |
| [`stray`](#stray) | the refusal of the bits `left` of the GNU property `type`, which no row maps, naming the type and the lowest of them |
| [`maps_property`](#maps_property) | whether a row of the axes of `a` lives in the GNU property `type` |
| [`words_init`](#words_init) | the parts of a file whose e_flags are `flags` and which holds no GNU property yet, its properties living in `a` |
| [`words_dnit`](#words_dnit) | give back the properties `w` owns |
| [`word`](#word-1) | the property of `type` in `w`, none when the file has none |
| [`add_word`](#add_word) | add the property `p` the file holds, refusing a type it holds twice |
| [`bits_in`](#bits_in) | the bits of `w` in the row's field, none for an attribute |
| [`held`](#held) | the code whose bits are `bits`, none when no code of the row has them |
| [`decoded`](#decoded) | what the field bits `bits` state on the row's axis, none when they hold no value the row maps |
| [`encode`](#encode) | encode the traits `ts` of an object for `a` into `w`, which holds the raw bits no row maps, through every row of each axis in e_flags or a GNU property |
| [`reading`](#reading) | what the row `e` states as `s`, named by the place that holds it |
| [`decode`](#decode) | add to `out` what each row in e_flags or a GNU property states for an object for `a` through `w`, and clear their bits from `w`, which keeps the bits no row maps |
| [`decode_properties`](#decode_properties) | decode `w` as `decode` does through the rows in GNU properties alone, for the notes that hold them apart from e_flags |
| [`section_of`](#section_of) | the build attributes section that holds traits of `a`, none when no row of its axes is an attribute |
| [`sole_vendor`](#sole_vendor) | the one subsection row of section `s`, which holds the attributes no row maps, none when it has more than one |
| [`attribute_row`](#attribute_row) | the row of the attribute `tag` of `v` among the axes of `a`, none when no row maps it |
| [`attribute_setting`](#attribute_setting) | what the attribute value `v` states on the axis of the attribute row `e`, none when it is not a value the row reads |
| [`attribute_value`](#attribute_value) | the value the attribute row `e` writes for `s`, whose bytes are `text` for a text, none where the row has no value for it |
| [`read_attributes`](#read_attributes) | what the build attributes `parts` and `list` of section `s` state of the traits of an object for `a`: a reading on `out` of each attribute a row reads, its text borrowed from where it lies, and on `left` each attribute no row reads, which only the section's sole subsection holds, when it has a rule for unknown tags |
| [`unmapped`](#unmapped) | the refusal of the attribute `tag` of the subsection `v`, which no row maps, naming both |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `PROPERTY_SECTION` | `str` | `".note.gnu.property"` | the name of the section GNU properties are written in |
| `RISCV_ATTRIBUTES` | `mink.format.elf.attributes.Section` | `attributes.Section{...}` | the RISC-V build attributes section, whose one subsection is the riscv vendor's: the file's attributes are in Tag_File, every tag's value is a string when odd and a number when even, a tool must not ignore an unknown tag below 64 modulo 128, and an assembler names a tag with or without its Tag_RISCV_ prefix |
| `RISCV_VENDOR` | `Vendor` | `Vendor{...}` | the riscv vendor's subsection of the RISC-V build attributes |
| `AARCH64_ATTRIBUTES` | `mink.format.elf.attributes.Section` | `attributes.Section{...}` | the AArch64 build attributes section, laid out as buildattr64 gives, which no program header locates |
| `AARCH64_FEATURE_AND_BITS` | `Vendor` | `Vendor{...}` | the aeabi_feature_and_bits subsection |
| `AARCH64_PAUTHABI` | `Vendor` | `Vendor{...}` | the aeabi_pauthabi subsection |
| `VENDOR_COUNT` | `usize` | `3` | every subsection row |
| `VENDORS` | `[VENDOR_COUNT]*Vendor` | `[VENDOR_COUNT]*Vendor{...}` | every subsection row, VENDOR_COUNT of them |
| `ROW_COUNT` | `usize` | `58` | how many trait rows there are |
| `ENCODINGS` | `[ROW_COUNT]*Encoding` | `[ROW_COUNT]*Encoding{...}` | the generic part of each row, in the order of AXES, which the format's trait codec lists |

## Types

### Bits

```mach
pub rec Bits {
    type: *Constant;
    mask: u64;
}
```

bits of the one-word data of the GNU property of type `type`

### Tagged

```mach
pub rec Tagged {
    vendor: *Vendor;
    tag:    *Constant;
}
```

the attribute of tag `tag` in the subsection `vendor` of the build
attributes section

### Field

```mach
pub tag Field: u8 {
    flags:     u64;
    property:  Bits;
    attribute: Tagged;
}
```

where an axis's value lives in the file

| Case | Payload | |
| :--- | :--- | :--- |
| `flags` | `u64` | the bits of e_flags under this mask |
| `property` | `Bits` | bits of a GNU property. a file without the property holds none of them |
| `attribute` | `Tagged` | an attribute. a flag is the number 1 when set and 0 when clear, a number or a text is the attribute's value, and a choice is the number of its code |

### Code

```mach
pub rec Code {
    setting: Setting;
    value:   *Constant;
}
```

a value of an axis and the constant whose bits, or number, encode it

### Row

```mach
pub rec Row {
    encoding: Encoding;
    field:    Field;
    codes:    *Code;
    count:    usize;
}
```

one encoding ELF has of a trait axis

| Field | Type | |
| :--- | :--- | :--- |
| `encoding` | `Encoding` | the trait axis and whether a file must state it |
| `field` | `Field` | where its value lives |
| `codes` | `*Code` | the encoding of each value. a flag in bits lists only its set value, and is clear when none of its bits are set. an attribute lists codes only for an axis of one of N |
| `count` | `usize` | how many |

### Word

```mach
pub rec Word {
    type:  u32;
    value: u32;
}
```

a GNU property whose data is one word

### Words

```mach
pub rec Words {
    flags:      u32;
    properties: Vector[Word];
}
```

the parts of a file the rows encode into

| Field | Type | |
| :--- | :--- | :--- |
| `flags` | `u32` | e_flags |
| `properties` | `Vector[Word]` | the GNU properties of one word, in the order of their types |

### Rows

```mach
pub rec Rows {
    at:    **Row;
    count: usize;
}
```

the rows of an axis, one for each encoding ELF has of it

| Field | Type | |
| :--- | :--- | :--- |
| `at` | `**Row` | the first, nil for none |
| `count` | `usize` | how many |

### Machine

```mach
pub rec Machine {
    machine: u16;
    shape:   Shape;
    flags:   u32;
    fixed:   u32;
}
```

the ELF machine code of an architecture, the class and byte order its files
take, and the e_flags bits its code fixes

| Field | Type | |
| :--- | :--- | :--- |
| `machine` | `u16` | e_machine |
| `shape` | `Shape` | the class and byte order |
| `flags` | `u32` | the value e_flags holds under `fixed` |
| `fixed` | `u32` | the bits of e_flags the row's code fixes, zero for none |

### Unread

```mach
pub rec Unread {
    vendor:    *Vendor;
    attribute: Attribute;
}
```

an attribute of the build attributes no row of an architecture reads,
which only the section's sole subsection holds, as a fact

| Field | Type | |
| :--- | :--- | :--- |
| `vendor` | `*Vendor` | its subsection's row |
| `attribute` | `Attribute` | the attribute |

## Functions

### holds_traits

```mach
pub fun holds_traits(a: *Arch, name: Bytes) bool
```

whether the section named `name` holds the traits of an object for `a`: the
GNU property note when a row of its axes is a property, and the build
attributes section a row of its axes is an attribute of. the name is
compared first, as nearly every section holds none

### attribute_axis

```mach
pub fun attribute_axis(a: *Arch, t: Tag) opt[*Axis]
```

the axis of `a` whose encoding is the attribute `t` names, none when no
row of its axes is that attribute, or a number names attributes of
several subsections, which an assembler's subsection tells apart

### setting

```mach
pub fun setting(x: *Axis, v: Written) res[Setting, Fail]
```

what the value `v` written for the attribute that encodes `x` states on it,
through the axis's attribute row, refused naming the axis, and a number,
when no row maps it

### encodings_of

```mach
pub fun encodings_of(x: *Axis) Rows
```

the rows of `x`, none where ELF has no encoding for it

### place

```mach
pub fun place(e: *Row) str
```

the name of what holds the row's value in the file: an attribute's tag, a
flag's bit, or the GNU property or e_flags that holds the bits

### mask

```mach
pub fun mask(e: *Row) u64
```

the bits of its field the row owns, none for an attribute

### machine_of

```mach
pub fun machine_of(a: *Arch) res[Machine, Fail]
```

the machine of `a`, refused for an architecture ELF has no code for

### fixed_flags

```mach
pub fun fixed_flags(m: *Machine, flags: u32) res[u32, Fail]
```

the e_flags of a file of `m` whose traits and facts give `flags`, with the
bits the architecture's code fixes, which are the row's and never a fact's
or a trait's, so one stating any of them is refused. a file written for a
row reads back as that row

### unfixed

```mach
pub fun unfixed(a: *Arch, w: *Words) err[Fail]
```

clear from `w` the e_flags bits the code of `a` fixes, which a file states
for its row and an object never states

### stated

```mach
pub fun stated(m: *Elf) Stated
```

what the header of `m` states in the fields ELF codes an architecture by

### arch_of

```mach
pub fun arch_of(m: *Elf) res[*Arch, Fail]
```

the architecture of `m`, by its machine, class, byte order and the e_flags
bits an architecture's code fixes

### merge_word

```mach
pub fun merge_word(a: *Arch, type: u32, held: u32, next: u32) res[u32, Fail]
```

the word of the GNU property `type` of a file for `a` whose notes state
`held` and `next`. each bit a row maps merges by its axis's rule, and a bit
no row maps carries nothing, so one set in either is refused naming the
type and the bit

### stray

```mach
pub fun stray(type: u32, left: u64) Fail
```

the refusal of the bits `left` of the GNU property `type`, which no row
maps, naming the type and the lowest of them

### maps_property

```mach
pub fun maps_property(a: *Arch, type: u32) bool
```

whether a row of the axes of `a` lives in the GNU property `type`

### words_init

```mach
pub fun words_init(a: *std.allocator.Allocator, flags: u32) Words
```

the parts of a file whose e_flags are `flags` and which holds no GNU
property yet, its properties living in `a`

| Parameter | |
| :--- | :--- |
| `a` | the allocator of the properties |
| `flags` | the file's e_flags |
| **returns** | the words, given back with words_dnit |

### words_dnit

```mach
pub fun words_dnit(w: *Words) err[Fail]
```

give back the properties `w` owns

| Parameter | |
| :--- | :--- |
| `w` | the words to release |
| **returns** | the failure of the release, if any |

### word

```mach
pub fun word(w: *Words, type: u32) opt[*Word]
```

the property of `type` in `w`, none when the file has none

### add_word

```mach
pub fun add_word(w: *Words, p: Word) err[Fail]
```

add the property `p` the file holds, refusing a type it holds twice

### bits_in

```mach
pub fun bits_in(e: *Row, w: *Words) u64
```

the bits of `w` in the row's field, none for an attribute

### held

```mach
pub fun held(e: *Row, bits: u64) opt[*Code]
```

the code whose bits are `bits`, none when no code of the row has them

### decoded

```mach
pub fun decoded(e: *Row, bits: u64) opt[Setting]
```

what the field bits `bits` state on the row's axis, none when they hold no
value the row maps

### encode

```mach
pub fun encode(a: *Arch, ts: *Vector[Trait], w: *Words) err[Fail]
```

encode the traits `ts` of an object for `a` into `w`, which holds the raw
bits no row maps, through every row of each axis in e_flags or a GNU
property. raw bits a row maps are refused, as are a trait the file cannot
encode and an unstated axis the file cannot leave unstated. a property is
added only when it has bits to hold. a refusal leaves `w` as it was

### reading

```mach
pub fun reading(e: *Row, s: Setting) Reading
```

what the row `e` states as `s`, named by the place that holds it

### decode

```mach
pub fun decode(a: *Arch, w: *Words, out: *Vector[Reading]) err[Fail]
```

add to `out` what each row in e_flags or a GNU property states for an
object for `a` through `w`, and clear their bits from `w`, which keeps the
bits no row maps. a field whose bits hold no value its row lists states
nothing and stays raw, and a missing property states its flags clear. a
refusal changes neither `out` nor `w`

### decode_properties

```mach
pub fun decode_properties(a: *Arch, w: *Words, out: *Vector[Reading]) err[Fail]
```

decode `w` as `decode` does through the rows in GNU properties alone, for
the notes that hold them apart from e_flags

### section_of

```mach
pub fun section_of(a: *Arch) opt[*mink.format.elf.attributes.Section]
```

the build attributes section that holds traits of `a`, none when no row of
its axes is an attribute. the attribute rows of one architecture's axes
name subsections of one section

### sole_vendor

```mach
pub fun sole_vendor(s: *mink.format.elf.attributes.Section) opt[*Vendor]
```

the one subsection row of section `s`, which holds the attributes no row
maps, none when it has more than one

### attribute_row

```mach
pub fun attribute_row(a: *Arch, v: *Vendor, tag: u64) opt[*Row]
```

the row of the attribute `tag` of `v` among the axes of `a`, none when no
row maps it

### attribute_setting

```mach
pub fun attribute_setting(e: *Row, v: mink.format.elf.attributes.Value) opt[Setting]
```

what the attribute value `v` states on the axis of the attribute row `e`,
none when it is not a value the row reads. a text is borrowed from where
the value lies

### attribute_value

```mach
pub fun attribute_value(e: *Row, s: Setting, text: Bytes) opt[mink.format.elf.attributes.Value]
```

the value the attribute row `e` writes for `s`, whose bytes are `text` for a
text, none where the row has no value for it

### read_attributes

```mach
pub fun read_attributes(a: *Arch, s: *mink.format.elf.attributes.Section, parts: *Vector[Part], list: *Vector[Attribute], out: *Vector[Reading], left: *Vector[Unread]) res[opt[Fail], Fail]
```

what the build attributes `parts` and `list` of section `s` state of the
traits of an object for `a`: a reading on `out` of each attribute a row
reads, its text borrowed from where it lies, and on `left` each attribute
no row reads, which only the section's sole subsection holds, when it has
a rule for unknown tags. none when the rows read the section so, or why
not, as the file then holds it as its bytes, leaving `out` and `left` as
they were. a required subsection no row names is refused, as a consumer
must know it

### unmapped

```mach
pub fun unmapped(v: *Vendor, tag: u64) Fail
```

the refusal of the attribute `tag` of the subsection `v`, which no row
maps, naming both

