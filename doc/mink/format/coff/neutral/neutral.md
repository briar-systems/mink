[mink](../../../README.md) / [format](../../README.md) / [coff](../README.md) / [neutral](README.md) / **neutral**

# mink.format.coff.neutral.neutral

the COFF object model to and from the neutral object

to_neutral reads a COFF object, regular or bigobj, into a neutral object
through the naming rows, the relocation set of its machine and the facts
below. what the neutral model has no field for travels in the object's
facts, keyed by COFF, so nothing a file states is dropped and the
conversion back gives a file that converts to the same neutral object. a
header the conversion cannot carry, as COFF line numbers, an auxiliary
record of a function definition, a block or a CLR token, a virtual size
or address in an object, a bigobj header field other than the one every
bigobj is written with, or a symbol or type in the record that counts a
section's relocations, is refused rather than dropped.

every section but .drectve, the ARM64EC thunk map .hybmp$x and the mink
note section is a neutral section of
its name, its kind as the classifier reads its characteristics and name, its
flags the memory characteristics state, and its alignment the ALIGN field's,
sixteen when it states none as the PE Format default has it. a section of
uninitialized data is zero fill. the characteristics the conversion back
does not derive from the kind, flags and alignment are a fact. the .drectve
options are the object's directives, each .hybmp$x entry is a bridge of the
symbols its two symbol table indices name and the role its type word maps
to, and the constant-time ranges are
decoded from the mink note section and its relocations, as coff/neutral/mark
places them. a section of IMAGE_SCN_LNK_COMDAT is a group of its own: its
section definition's selection names the rule, the first symbol defined in
it after the definition names the signature and takes the section's size as
its own, and an associative section's group follows the section its
definition names, which it depends on. a COMDAT function table or unwind
section with no symbol to name it, as mingw and zig write .pdata$ and
.xdata$, is in no group and keeps its selection in a fact: its definition
and symbols name no copy, and the $suffix of a section name only orders
sections in an image, so it ties the section to nothing. one such section
may hold the records of several functions, as clang gives every COMDAT
function whose own section has no $suffix a record in one .pdata$. a
NODUPLICATES section is no group: its selection names no copy, only that a
link keeps it when something reaches it, and a second definition of a
symbol in it clashes as any does.
garbage collection keeps a COMDAT section when referenced, an associative
one with its leader, and every other section as a root, except unwind
sections outside a group, whose liveness follows from what their
relocations name: a function table is cut into entries of its machine's
entry size, its element size, each living exactly while the function its
first relocation names does, and unwind data is kept only when something
reaches it, as a live entry does.

the neutral symbols are the symbol records, auxiliary records aside, in
order. an external symbol is global, defined, common when it is undefined
with a value, which is the common block's size and its own, aligned by
`common_align`, and undefined otherwise. an undefined symbol of another
storage class is global and undefined too. a static symbol is local, and one
with a section definition names its section. a weak external is weak and
undefined, its fallback the symbol its record names, searched for as its
characteristic's row states. a file symbol names the source file its records
spell. a function is a symbol of the function type, a symbol in a
thread-local section names thread-local data, and any other symbol states no
kind. a local symbol of another storage class and a symbol of another type
keep it in a fact. a relocation's addend is read from the bytes it patches,
as its row says, and a record whose symbol field holds a number, as the
AMD64 PAIR does, refers to nothing and holds the number as its addend.

from_neutral builds the object of a neutral object for its machine, every
record in the order the neutral object holds it, a section definition
written for each symbol that names its section and for a COMDAT section that
has none, unless the SELECTION fact states it has none, and the signature
symbol of a COMDAT section written right after
its definition. the line and frame records are lowered first, lines to
DWARF and frames to the destinations the object states, and the
constant-time ranges to the mink note section, which is written after every
other neutral section. the directives are written to a .drectve section
after every other section, with no symbol, as the conversion in drops the
section definition other producers write for it, and the bridges to a
.hybmp$x section after that, with no symbol either. a section in no group
that a link keeps only when something reaches it, where the conversion in
would read it as a root, is a NODUPLICATES COMDAT named by the first symbol
placed in it. one holding no symbol has nothing to name a COMDAT by and is a
plain section, which the link keeps, unless the SELECTION fact states a
selection its section symbol alone leads. a section definition states the
number of the section an associative section follows, and its own section's
number otherwise unless the NUMBER fact names another. a section whose name
the neutral object leaves empty takes its row's name, a long name goes to
the string table as /decimal or, past what seven digits hold, //base64, and
a section of 0xffff relocations or more counts them in its first record as
IMAGE_SCN_LNK_NRELOC_OVFL states.

Source: [`src/format/coff/neutral/neutral.mach`](../../../../../src/format/coff/neutral/neutral.mach)

Uses types from [`mink.bytes.strtab`](../../../bytes/strtab.md), [`mink.format.coff.model.model`](../model/model.md), [`mink.model.group`](../../../model/group.md), [`mink.model.section`](../../../model/section.md), [`mink.model.symbol`](../../../model/symbol.md).

| Functions | |
| :--- | :--- |
| [`rule_of`](#rule_of) | the group rule a COMDAT selection asks for |
| [`selection_of`](#selection_of) | the COMDAT selection that asks for a group rule |
| [`contents_of`](#contents_of) | the characteristics a section of key `k` and flags `f` states apart from its alignment: its key's row, or a row of its content for a key with none, its memory bits as its flags say, and a section the image drops removed when it is excluded and otherwise discardable unless its row drops it already |
| [`align_field`](#align_field) | the ALIGN field of characteristics that state the alignment `align` |
| [`arch_of`](#arch_of) | the architecture a COFF machine code names |
| [`to_neutral`](#to_neutral) | add what the object model holds to `o`, which holds nothing yet, its relocations read through the rows of `reg` |
| [`disposition_named`](#disposition_named) | how garbage collection treats a section outside a group, as the conversion in reads it, which a producer of COFF objects states on its own sections |
| [`disposition_led`](#disposition_led) | how garbage collection treats a section only its own section symbol leads under a COMDAT selection, as the conversion in reads it and a producer of COFF objects states on its own, beside the selection's fact |
| [`stands_alone`](#stands_alone) | whether a section in no group of kind `k`, flags `f` and disposition `d` is written as a NODUPLICATES COMDAT where a symbol names it: one a link keeps only when something reaches it, which the conversion in would read as a root of no COMDAT |
| [`holds_nul`](#holds_nul) | whether `v` holds a NUL byte |
| [`long_name`](#long_name) | the header name of section `h` whose name lies in the string table at `at`, counted from the table's size word: `/` and decimal digits, or past what seven digits hold `//` and base 64 ones |
| [`from_neutral`](#from_neutral) | the object model of `o` for the target `t`, laid out for the writer, the records `o` states lowered into it in the encodings `lowering` names and its relocations written through the rows of `reg` |
| [`normalize`](#normalize) | the read form of `given`, an object a producer built in memory, into the empty object `out`: each section that states a priority and no name named for it, as the writer names it, so a link orders the C++ initializers by their names as it orders those it reads |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `WRITTEN_VISIBILITY` | `mink.model.symbol.Visibilities` | `symbol.Visibilities{...}` | what COFF makes of a symbol's visibility, which its registration names: a symbol carries none, an image exports only what an export directive names, and a definition is never preempted, so every visibility holds and only an export directive about a symbol whose visibility withholds export contradicts it (PE Format, The .edata Section) |
| `LOWERING` | `Lowering` | `Lowering{...}` | the encodings COFF writes a neutral object's records in, which its registration names: line records as a DWARF 5 line table, and frames to the function table and unwind data unless the object states otherwise |
| `STRINGS` | `mink.bytes.strtab.Convention` | `strtab.Convention{...}` | how the string table holds a name: from its first byte, each ended by a NUL |

## Functions

### rule_of

```mach
pub fun rule_of(selection: u8) opt[*mink.model.group.Rule]
```

the group rule a COMDAT selection asks for

| Parameter | |
| :--- | :--- |
| `selection` | the selection's code, as a section definition states it |
| **returns** | the rule, none for a code no rule is |

### selection_of

```mach
pub fun selection_of(r: *mink.model.group.Rule) opt[u8]
```

the COMDAT selection that asks for a group rule

| Parameter | |
| :--- | :--- |
| `r` | the rule |
| **returns** | the selection's code, none for a rule COFF has no selection for |

### contents_of

```mach
pub fun contents_of(k: mink.model.section.Key, f: mink.model.section.Flags) u64
```

the characteristics a section of key `k` and flags `f` states apart from
its alignment: its key's row, or a row of its content for a key with none,
its memory bits as its flags say, and a section the image drops removed
when it is excluded and otherwise discardable unless its row drops it
already

### align_field

```mach
pub fun align_field(align: u64) res[u64, Fail]
```

the ALIGN field of characteristics that state the alignment `align`

### arch_of

```mach
pub fun arch_of(machine: u16) res[*Arch, Fail]
```

the architecture a COFF machine code names

### to_neutral

```mach
pub fun to_neutral(m: *Coff, reg: *Registry, o: *Object) err[Fail]
```

add what the object model holds to `o`, which holds nothing yet, its
relocations read through the rows of `reg`. the conversion builds a blank
object and commits it to `o` once it succeeds, so a refusal leaves `o` as
it was

### disposition_named

```mach
pub fun disposition_named(k: *mink.model.section.Kind, name: View) *mink.model.section.Disposition
```

how garbage collection treats a section outside a group, as the conversion
in reads it, which a producer of COFF objects states on its own sections

| Parameter | |
| :--- | :--- |
| `k` | the section's kind |
| `name` | its whole name, which says how debug information is treated |
| **returns** | the disposition |

### disposition_led

```mach
pub fun disposition_led(k: *mink.model.section.Kind, r: *mink.model.group.Rule) opt[*mink.model.section.Disposition]
```

how garbage collection treats a section only its own section symbol leads
under a COMDAT selection, as the conversion in reads it and a producer of COFF
objects states on its own, beside the selection's fact. an unwind section
lives as a plain one does, by what its relocations and those into it name.
debug information, as the frame section gas gives each link-once function, is
cut into contributions that live with the code they describe, so that of a
dropped copy goes with it. any other is kept when something reaches it, which
no duplicates states

| Parameter | |
| :--- | :--- |
| `k` | the section's kind |
| `r` | the rule the selection asks for |
| **returns** | the disposition, none for a section that needs a symbol of its own to lead it, as its rule picks among copies and nothing names them, and for the associative rule, which follows another section. both conversions refuse such a section, so a producer refuses it too |

### stands_alone

```mach
pub fun stands_alone(k: *mink.model.section.Kind, f: mink.model.section.Flags, d: *mink.model.section.Disposition) bool
```

whether a section in no group of kind `k`, flags `f` and disposition `d` is
written as a NODUPLICATES COMDAT where a symbol names it: one a link keeps
only when something reaches it, which the conversion in would read as a root
of no COMDAT. the selection names no copy and reads back as a section in no
group kept when reached. a section a link keeps whatever reaches it, by its
retain flag, its kind's role or only describing code, stays plain, as a
linker drops a COMDAT nothing reaches and an initializer is reached by
nothing. so does an empty section that owns no other, which holds nothing
to keep, and which the caller tells apart

| Parameter | |
| :--- | :--- |
| `k` | the section's kind |
| `f` | its flags |
| `d` | how garbage collection treats it |
| **returns** | whether a COMDAT of its own states it |

### holds_nul

```mach
pub fun holds_nul(v: View) bool
```

whether `v` holds a NUL byte

### long_name

```mach
pub fun long_name(h: *mink.format.coff.model.model.Section, at: u64) err[Fail]
```

the header name of section `h` whose name lies in the string table at `at`,
counted from the table's size word: `/` and decimal digits, or past what
seven digits hold `//` and base 64 ones

### from_neutral

```mach
pub fun from_neutral(a: *std.allocator.Allocator, reg: *Registry, o: *Object, t: *Target, lowering: opt[*Lowering]) res[Coff, Fail]
```

the object model of `o` for the target `t`, laid out for the writer, the
records `o` states lowered into it in the encodings `lowering` names and its
relocations written through the rows of `reg`. `o` stays as it was

### normalize

```mach
pub fun normalize(rows: *Registry, given: *Object, out: *Object) res[bool, Fail]
```

the read form of `given`, an object a producer built in memory, into the
empty object `out`: each section that states a priority and no name named
for it, as the writer names it, so a link orders the C++ initializers by
their names as it orders those it reads. an object with no such section is
in read form already, which answers false. a priority COFF states no name
for, or a name that does not state its section's priority, is refused.
`given` stays as it was, and a refusal leaves `out` empty

