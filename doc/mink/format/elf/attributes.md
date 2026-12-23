[mink](../../README.md) / [format](../README.md) / [elf](README.md) / **attributes**

# mink.format.elf.attributes

the build attributes section of an ELF object

a build attributes section begins with the format version `A`, then holds
subsections, each its length and its name. the section's layout gives what
a subsection holds after its name. in the scoped layout, as the RISC-V
psABI lays out `.riscv.attributes` and the Arm ABI addenda the aeabi
subsection of `.ARM.attributes`, a subsection is a vendor's and holds
sub-subsections of a scope tag and their size, the file's attributes in the
one of the vendor's file scope. in the flagged layout, as the Arm AArch64
build attributes (buildattr64) lay out `.ARM.attributes`, a subsection
states whether a consumer that does not know it may ignore it and the kind
of every value it holds, then holds the attributes. an attribute is a
ULEB128 tag and its value. mink reads the one shape it writes back to the
same bytes: each subsection's tags ascending, each once, and in the scoped
layout one file sub-subsection of a vendor whose row it has. a section of
any other shape is held as it is.

Source: [`src/format/elf/attributes.mach`](../../../../src/format/elf/attributes.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Kind`](#kind) | `tag` | how a tag's value is encoded |
| [`Layout`](#layout) | `tag` | how a section lays out what a subsection holds after its name |
| [`Section`](#section) | `rec` | the build attributes section of an architecture |
| [`Rule`](#rule) | `tag` | how a subsection gives each tag's value its kind |
| [`Typed`](#typed) | `rec` | a tag whose value is not of the kind the subsection's rule gives it |
| [`Vendor`](#vendor) | `rec` | a subsection of a build attributes section, a vendor's in the scoped layout |
| [`Unknown`](#unknown) | `rec` | how a vendor tells its unknown tags apart by number: one whose remainder by `period` is below `essential` is one a tool must not ignore, and any other one it may |
| [`Pair`](#pair) | `rec` | a number and a string, its bytes without the NUL |
| [`Value`](#value) | `tag` | the value of an attribute |
| [`Attribute`](#attribute) | `rec` | one attribute of a subsection |
| [`Part`](#part) | `rec` | a subsection as a file holds it |

| Functions | |
| :--- | :--- |
| [`essential`](#essential) | whether a tool must not ignore the tag `tag` the rule `u` tells apart |
| [`kind_of`](#kind_of) | the kind of the value of `tag` in the attributes of `v` |
| [`fits`](#fits) | whether `value` is of the kind `k` |
| [`parameter_of`](#parameter_of) | the parameter type that states `k`, none for a kind no parameter type states |
| [`consistent`](#consistent) | whether a vendor row is consistent: a scoped vendor gives kinds by parity, its typed tags ascending, each once and of another kind than parity gives it, and a flagged one gives every value one kind a parameter type states and lists no typed tag |
| [`part_of`](#part_of) | the subsection the row `v` states, holding no attributes yet |
| [`matches`](#matches) | whether the subsection `p` of section `s` a file holds is as its row states it: in the flagged layout, of the row's optional flag and kind |
| [`encode`](#encode) | write the encoding of `value` to `out` |
| [`decode`](#decode) | the value of the attribute `tag` of `v` whose whole encoding is `data`, a string borrowed from `data` |
| [`vendor_named`](#vendor_named) | the row among the `n` vendors at `vendors` of section `s` named `name`, nil for none |
| [`parse`](#parse) | the subsections of the section `s` in its bytes `data`, added to `parts` in the order the file holds them, and their attributes in tag order added to `out`, a subsection's row found among the `nv` vendors at `vendors` |
| [`write`](#write) | write the section `s` holding the `np` subsections at `parts` and the `n` attributes at `at`, each subsection's ascending by tag, to `out` |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `REQUIRED` | `Constant` | `Constant{...}` | the optional flag of a subsection of the flagged layout |
| `OPTIONAL` | `Constant` | `Constant{...}` |  |
| `ULEB128` | `Constant` | `Constant{...}` | the parameter type of a subsection of the flagged layout, the kind of every value it holds |
| `NTBS` | `Constant` | `Constant{...}` |  |

## Types

### Kind

```mach
pub tag Kind: u8 {
    number;
    text;
    pair;
}
```

how a tag's value is encoded

| Case | Payload | |
| :--- | :--- | :--- |
| `number` |  | a ULEB128 number |
| `text` |  | a NUL-terminated string |
| `pair` |  | a ULEB128 number then a NUL-terminated string |

### Layout

```mach
pub tag Layout: u8 {
    scoped;
    flagged;
}
```

how a section lays out what a subsection holds after its name

| Case | Payload | |
| :--- | :--- | :--- |
| `scoped` |  | sub-subsections of a scope tag and their size |
| `flagged` |  | the subsection's optional flag and parameter type, then the attributes |

### Section

```mach
pub rec Section {
    layout:  Layout;
    type:    *Constant;
    name:    str;
    segment: *Constant;
}
```

the build attributes section of an architecture

| Field | Type | |
| :--- | :--- | :--- |
| `layout` | `Layout` | how its subsections are laid out |
| `type` | `*Constant` | its sh_type |
| `name` | `str` | its name |
| `segment` | `*Constant` | the p_type of the program header that locates it in an executable, nil for none |

### Rule

```mach
pub tag Rule: u8 {
    parity: u64;
    every:  Kind;
}
```

how a subsection gives each tag's value its kind

| Case | Payload | |
| :--- | :--- | :--- |
| `parity` | `u64` | a tag at or above this is a string when odd and a number when even, and a tag below it is a number |
| `every` | `Kind` | every value is of this kind |

### Typed

```mach
pub rec Typed {
    tag:  u64;
    kind: Kind;
}
```

a tag whose value is not of the kind the subsection's rule gives it

### Vendor

```mach
pub rec Vendor {
    section:     *Section;
    name:        str;
    scope:       u64;
    optional:    bool;
    rule:        Rule;
    typed:       *Typed;
    typed_count: usize;
    unknown:     opt[Unknown];
    prefix:      str;
}
```

a subsection of a build attributes section, a vendor's in the scoped layout

| Field | Type | |
| :--- | :--- | :--- |
| `section` | `*Section` | the section that holds it |
| `name` | `str` | its name |
| `scope` | `u64` | scoped: the tag of the sub-subsection that holds the file's attributes |
| `optional` | `bool` | flagged: whether a consumer that does not know it may ignore it |
| `rule` | `Rule` | how a tag's value is given its kind |
| `typed` | `*Typed` | the tags whose values are of another kind, ascending by tag |
| `typed_count` | `usize` | how many |
| `unknown` | `opt[Unknown]` | how a tag no row knows is told one a tool must not ignore from one it may, none for a subsection whose unknown tags keep the section from decoding |
| `prefix` | `str` | what an assembler may leave off the front of a tag's name, nil for nothing |

### Unknown

```mach
pub rec Unknown {
    period:    u64;
    essential: u64;
}
```

how a vendor tells its unknown tags apart by number: one whose remainder by
`period` is below `essential` is one a tool must not ignore, and any other
one it may

### Pair

```mach
pub rec Pair {
    number: u64;
    text:   Bytes;
}
```

a number and a string, its bytes without the NUL

### Value

```mach
pub tag Value: u8 {
    number: u64;
    text:   Bytes;
    pair:   Pair;
}
```

the value of an attribute

| Case | Payload | |
| :--- | :--- | :--- |
| `number` | `u64` | a number's |
| `text` | `Bytes` | a string's, its bytes without the NUL |
| `pair` | `Pair` | a pair's |

### Attribute

```mach
pub rec Attribute {
    tag:   u64;
    value: Value;
}
```

one attribute of a subsection

| Field | Type | |
| :--- | :--- | :--- |
| `tag` | `u64` | its ULEB128 tag |
| `value` | `Value` | its value, of the kind its subsection gives the tag |

### Part

```mach
pub rec Part {
    vendor:   *Vendor;
    name:     Bytes;
    optional: bool;
    kind:     Kind;
    count:    usize;
}
```

a subsection as a file holds it

| Field | Type | |
| :--- | :--- | :--- |
| `vendor` | `*Vendor` | its row, nil when the rows given name none of its name in its section |
| `name` | `Bytes` | its name, its bytes without the NUL |
| `optional` | `bool` | flagged: whether a consumer that does not know it may ignore it |
| `kind` | `Kind` | flagged: the kind of every value it holds |
| `count` | `usize` | how many attributes it holds, which follow those of the subsections before it |

## Functions

### essential

```mach
pub fun essential(u: Unknown, tag: u64) bool
```

whether a tool must not ignore the tag `tag` the rule `u` tells apart

### kind_of

```mach
pub fun kind_of(v: *Vendor, tag: u64) Kind
```

the kind of the value of `tag` in the attributes of `v`

### fits

```mach
pub fun fits(k: Kind, value: Value) bool
```

whether `value` is of the kind `k`

### parameter_of

```mach
pub fun parameter_of(k: Kind) opt[*Constant]
```

the parameter type that states `k`, none for a kind no parameter type states

### consistent

```mach
pub fun consistent(v: *Vendor) bool
```

whether a vendor row is consistent: a scoped vendor gives kinds by parity,
its typed tags ascending, each once and of another kind than parity gives
it, and a flagged one gives every value one kind a parameter type states
and lists no typed tag

### part_of

```mach
pub fun part_of(v: *Vendor) Part
```

the subsection the row `v` states, holding no attributes yet

### matches

```mach
pub fun matches(s: *Section, p: *Part) bool
```

whether the subsection `p` of section `s` a file holds is as its row
states it: in the flagged layout, of the row's optional flag and kind

### encode

```mach
pub fun encode(out: *Sink, value: Value) err[Fail]
```

write the encoding of `value` to `out`

### decode

```mach
pub fun decode(v: *Vendor, tag: u64, data: Bytes) res[Value, Fail]
```

the value of the attribute `tag` of `v` whose whole encoding is `data`, a
string borrowed from `data`

### vendor_named

```mach
pub fun vendor_named(s: *Section, vendors: **Vendor, n: usize, name: Bytes) *Vendor
```

the row among the `n` vendors at `vendors` of section `s` named `name`, nil
for none

### parse

```mach
pub fun parse(a: *std.allocator.Allocator, s: *Section, vendors: **Vendor, nv: usize, data: Bytes, order: Order, parts: *Vector[Part], out: *Vector[Attribute]) res[bool, Fail]
```

the subsections of the section `s` in its bytes `data`, added to `parts`
in the order the file holds them, and their attributes in tag order added
to `out`, a subsection's row found among the `nv` vendors at `vendors`.
false, with nothing added, when the section is not of the one shape mink
reads or does not write back to the same bytes

### write

```mach
pub fun write(s: *Section, parts: *Part, np: usize, at: *Attribute, n: usize, out: *Sink) err[Fail]
```

write the section `s` holding the `np` subsections at `parts` and the `n`
attributes at `at`, each subsection's ascending by tag, to `out`. a scoped
subsection with no vendor row, a flagged one whose kind no parameter type
states, a value not of its tag's kind and counts that do not add up are
refused

