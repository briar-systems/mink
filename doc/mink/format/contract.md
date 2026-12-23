[mink](../README.md) / [format](README.md) / **contract**

# mink.format.contract

the low contract every format module fills

a format module declares the rows below and its registration names them:
the codec that reads, writes and dumps its files, the conversion to and from
a neutral object, the member operations of a container, and the lowering of
the records a neutral object states. a model is read, converted and
written through the registry, which reaches these rows.

a model holds the codec, conversion and container rows it was read with,
never the registration. every model answers its kind, a row of the kind
catalog, and whoever takes the input asks that row's capabilities. a
conversion states the kinds it takes, whatever a link may do with them, and
the neutral object it fills records the kind. it states the fields its
format codes an architecture by, which the architecture catalog looks up. a
member answers its own kind, states its own fields and converts through its
own format, so a container states no architecture and converts only through
its members.

Source: [`src/format/contract.mach`](../../../src/format/contract.mach)

Uses types from [`mink.model.object`](../model/object.md), [`mink.model.section`](../model/section.md), [`mink.reloc.row`](../reloc/row.md).

| Type | | |
| :--- | :--- | :--- |
| [`Input`](#input) | `rec` | an input: its name, for every failure, and its bytes, borrowed for as long as any model read from it, or any neutral object converted from such a model, or copied from one, that has not adopted its buffer, lives |
| [`Magic`](#magic) | `rec` | the bytes at `offset` that identify a format's files, compared under `mask`, where a nil mask compares every bit |
| [`Magics`](#magics) | `rec` | rows:  the magics, static count: how many |
| [`Probe`](#probe) | `def` | whether an input is a file of the format, for a format no fixed bytes tell apart, such as a linker script |
| [`Identify`](#identify) | `tag` | how a format's files are told apart from every other format's |
| [`Revision`](#revision) | `rec` | the exact revision of one specification a format implements |
| [`ToNeutral`](#toneutral) | `def` | state on the object what a model of the format holds, its relocations read through the rows |
| [`FromNeutral`](#fromneutral) | `def` | a model of the format that states the object for the target, its records written in the lowering's encodings |
| [`Normalize`](#normalize) | `def` | the read form of `given`, a neutral object of the format a producer built in memory, which may hold its contents otherwise than the format's reader gives a file of them, as a SPIR-V module held whole in one section |
| [`Writes`](#writes) | `def` | lay a model out through the layout plan and return its bytes, in a sink the format builds in its own byte order |
| [`Codec`](#codec) | `rec` | what a format module does with its own files, over its own model behind an opaque pointer |
| [`Cut`](#cut) | `tag` | where a linker may cut a format's files into the pieces it moves and drops on their own, which bounds what a producer may resolve itself: a reference it resolves leaves no relocation, so it holds only while its place and its target lie in one piece |
| [`Converted`](#converted) | `rec` | one kind of file a conversion takes |
| [`Kinds`](#kinds) | `rec` | the kinds of file a conversion takes |
| [`Neutral`](#neutral) | `rec` | how a format converts its files to neutral objects and back |
| [`KindFor`](#kindfor) | `def` | the key a section of a name, of the type the format's own word names, of the neutral flags and of the element size, takes, as the format's reader gives it to a section of that header |
| [`Naming`](#naming) | `rec` | how a format names sections, for an assembler's conventions and for the sections a producer states only the key of |
| [`Borrowed`](#borrowed) | `rec` | a key a format has no row of its own for and its row `R` a section of the key is written as, which reads back as that row's key, as a format with no merging form for a key writes it as plain read-only data |
| [`Encoding`](#encoding) | `rec` | one encoding a format has of a trait axis |
| [`Encoded`](#encoded) | `rec` | an axis a format encodes for an architecture, the answer `encodes` gives |
| [`Tag`](#tag) | `tag` | how an assembler names an attribute: by its name or by its number |
| [`Attribute`](#attribute) | `def` | the axis an attribute of the format names for an architecture, none when no encoding of the architecture's axes is that attribute |
| [`Holds`](#holds) | `def` | whether the format writes the traits of an object for the architecture in the section of the name, so what that section holds is the format's and never a producer's |
| [`Written`](#written) | `tag` | a value an assembler writes for an attribute |
| [`Valued`](#valued) | `def` | what the value written for the attribute that encodes an axis states on it, mapped through the axis's encoding row |
| [`Raise`](#raise) | `def` | state on `out` the traits of an object for the architecture that the section of the name holds in its bytes, through the rows the format's reader decodes it with, refusing a section that holds no traits, one whose bytes state none of the values a trait borrows and, naming it, a bit, tag or record no row maps |
| [`TraitCodec`](#traitcodec) | `rec` | how a format encodes the trait axes an object states |
| [`Reading`](#reading) | `rec` | what one encoding of an axis states in a file |
| [`Rows`](#rows) | `rec` | the encodings of `x` in `c`: where the first lies among them, and how many |
| [`Member`](#member) | `rec` | one file a container holds |
| [`Entry`](#entry) | `rec` | one name a container's index lists |
| [`Index`](#index) | `def` | append to `out` every entry of the container's index in index order, answering false when the container carries no index |
| [`Container`](#container) | `rec` | what a container format does besides its codec |
| [`Reader`](#reader) | `rec` | what reading a format's files takes, as its registration names it |
| [`Model`](#model) | `rec` | a model read or built by a registered format |

| Functions | |
| :--- | :--- |
| [`binds_nothing`](#binds_nothing) | the binds of a format no file of which is linked against |
| [`borrowed_key`](#borrowed_key) | the key a borrowed row is for |
| [`borrowed_of`](#borrowed_of) | the row of the `count` borrowed rows at `rows`, ascending by key, for key `k`, none for none |
| [`spelled`](#spelled) | the row spelled `name`, or failing that, spelled as the longest start of `name` that ends before a `separator` byte, or at it, as a convention names a section and its suffixed relatives alike |
| [`encodings_of`](#encodings_of) | the encodings `c` has of `x` |
| [`consistent_codec`](#consistent_codec) | whether a codec is consistent: its encodings ascend by axis name and each names an axis |
| [`encodes`](#encodes) | append to `out` each axis of `a` that `c` encodes, in the order of the architecture's axes, each once, required when any of its encodings is |
| [`reconcile`](#reconcile) | state on `out` each axis the readings `rs` state, which this orders by axis, keeping the order the format read them in among one axis's |
| [`unwritable`](#unwritable) | the refusal of writing a file of the format `f`, which mink only reads |
| [`write`](#write) | the bytes of `m`, laid out by its format's codec |
| [`describe`](#describe) | the dump of `m`, appended to `out`, its relocations named through the rows of `rows` |
| [`locate`](#locate) | where in `m` byte `offset` falls |
| [`kind`](#kind) | the kind of file `m` is |
| [`stated`](#stated) | what `m` states in the fields its format codes an architecture by, none for a file that states no one architecture, as a container whose members state their own |
| [`converted`](#converted-1) | the row of the conversion `n` for the kind `k`, none where it takes none |
| [`takes`](#takes) | whether the conversion `n` takes the kind `k` |
| [`refuse_uncarried`](#refuse_uncarried) | refuse an object stating a part that a file of the format `f`, which carries `carries`, has no place for |
| [`dnit`](#dnit) | give back everything `m` owns through its format's codec and clear its data, so a second call does nothing |
| [`is_container`](#is_container) | whether `m` holds other files: its format takes containers and its kind is one |
| [`members`](#members) | append the members of `m`, the container named `file`, to `out` |
| [`indexed`](#indexed) | append to `out` every entry of the index of `m`, the container named `file`, answering false when `m` carries no index, so its members are scanned instead |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `NO_TRAITS` | `TraitCodec` | `TraitCodec{...}` | the codec of a format that encodes no trait axis, whose view of every architecture is empty |

## Types

### Input

```mach
pub rec Input {
    file: str;
    data: *u8;
    len:  usize;
}
```

an input: its name, for every failure, and its bytes, borrowed for as long
as any model read from it, or any neutral object converted from such a
model, or copied from one, that has not adopted its buffer, lives

### Magic

```mach
pub rec Magic {
    offset: usize;
    bytes:  *u8;
    mask:   *u8;
    len:    usize;
}
```

the bytes at `offset` that identify a format's files, compared under `mask`,
where a nil mask compares every bit

### Magics

```mach
pub rec Magics {
    rows:  *Magic;
    count: usize;
}
```

rows:  the magics, static
count: how many

### Probe

```mach
pub def Probe: fun(*Input) bool
```

whether an input is a file of the format, for a format no fixed bytes tell
apart, such as a linker script

### Identify

```mach
pub tag Identify: u8 {
    magics: Magics;
    probe:  Probe;
}
```

how a format's files are told apart from every other format's

| Case | Payload | |
| :--- | :--- | :--- |
| `magics` | `Magics` | fixed bytes, which every registered format's magics tell apart |
| `probe` | `Probe` | a test of the input, run only when no magic matches |

### Revision

```mach
pub rec Revision {
    spec:     str;
    revision: str;
}
```

the exact revision of one specification a format implements

### ToNeutral

```mach
pub def ToNeutral: fun(ptr, *mink.reloc.row.Registry, *Object) err[Fail]
```

state on the object what a model of the format holds, its relocations read
through the rows

### FromNeutral

```mach
pub def FromNeutral: fun(*std.allocator.Allocator, *mink.reloc.row.Registry, *Object, *Target, opt[*Lowering]) res[ptr, Fail]
```

a model of the format that states the object for the target, its records
written in the lowering's encodings

### Normalize

```mach
pub def Normalize: fun(*mink.reloc.row.Registry, *Object, *Object) res[bool, Fail]
```

the read form of `given`, a neutral object of the format a producer built
in memory, which may hold its contents otherwise than the format's reader
gives a file of them, as a SPIR-V module held whole in one section. it fills
the empty object `out`, in the allocator `out` lives in, with the object
to_neutral gives a file of the same contents, of the kind `given` states,
its relocations read through the rows of the registry, and answers true. an
object already in that form answers false and leaves `out` empty. what
`given` holds that a file of the format has no place for is refused, never
dropped. `given` stays as it was, and a refusal leaves `out` empty

### Writes

```mach
pub def Writes: fun(*std.allocator.Allocator, ptr) res[Sink, Fail]
```

lay a model out through the layout plan and return its bytes, in a sink the
format builds in its own byte order

### Codec

```mach
pub rec Codec {
    identify: Identify;
    read:     fun(*std.allocator.Allocator, *Input) res[ptr, Fail];
    write:    opt[Writes];
    dump:     fun(ptr, *mink.reloc.row.Registry, *Dumper);
    kind:     fun(ptr) res[*Kind, Fail];
    stated:   fun(ptr) opt[Stated];
    binds:    fun(*Input) res[bool, Fail];
    locate:   fun(ptr, u64) res[Location, Fail];
    release:  fun(*std.allocator.Allocator, ptr) err[Fail];
}
```

what a format module does with its own files, over its own model behind an
opaque pointer

| Field | Type | |
| :--- | :--- | :--- |
| `identify` | `Identify` | how its files are told apart |
| `read` | `fun(*std.allocator.Allocator, *Input) res[ptr, Fail]` | parse an input into a model, refusing what the specification forbids with a located failure |
| `write` | `opt[Writes]` | lay a model out as the bytes of a file, none for a format mink reads and never writes |
| `dump` | `fun(ptr, *mink.reloc.row.Registry, *Dumper)` | describe a model, field by field in model order, naming its relocations through the rows of the registry's index, any failure kept in the dumper |
| `kind` | `fun(ptr) res[*Kind, Fail]` | the kind of file a model is, refusing a file whose kind the format cannot tell without guessing |
| `stated` | `fun(ptr) opt[Stated]` | what a model states in the fields its format codes an architecture by, the one place the format reads them, none for a file that states no one architecture, as a container whose members state their own |
| `binds` | `fun(*Input) res[bool, Fail]` | whether an input of the format makes the archive holding it a library a link binds against, told from its headers alone, as the question is put to every member and no member's model is built for it. a format whose files never do so names binds_nothing. the search reads a file of no container only when this holds, to follow what a library re-exports |
| `locate` | `fun(ptr, u64) res[Location, Fail]` | the model record holding byte `offset` of the bytes the model reads and writes, its offset placed, and a nil record for an offset no record covers, or why the records were not read |
| `release` | `fun(*std.allocator.Allocator, ptr) err[Fail]` | give back everything a model owns |

### Cut

```mach
pub tag Cut: u8 {
    sections;
    symbols;
}
```

where a linker may cut a format's files into the pieces it moves and drops
on their own, which bounds what a producer may resolve itself: a reference
it resolves leaves no relocation, so it holds only while its place and its
target lie in one piece. every other reference stays a relocation

| Case | Payload | |
| :--- | :--- | :--- |
| `sections` |  | only between sections, so a section is one piece whatever its disposition, as an ELF or COFF section, whose groups and COMDATs hold whole sections, or a wasm function's body |
| `symbols` |  | at every symbol of every section, the bytes before a section's first symbol a piece of their own and an assembler temporary, which the file holds as no symbol, starting none, as Mach-O's MH_SUBSECTIONS_VIA_SYMBOLS states. the writer states it of a file once the file is laid out, from whether it splits a section, so a producer makes every file of the format as one that states it |

### Converted

```mach
pub rec Converted {
    kind:    *Kind;
    carries: mink.model.object.Parts;
}
```

one kind of file a conversion takes

| Field | Type | |
| :--- | :--- | :--- |
| `kind` | `*Kind` | a row of the kind catalog |
| `carries` | `mink.model.object.Parts` | the parts of a neutral object of the kind `from` writes into its model. an object stating any other is refused, so none is dropped |

### Kinds

```mach
pub rec Kinds {
    rows:  *Converted;
    count: usize;
}
```

the kinds of file a conversion takes

| Field | Type | |
| :--- | :--- | :--- |
| `rows` | `*Converted` | each kind, once |
| `count` | `usize` | how many |

### Neutral

```mach
pub rec Neutral {
    to:         ToNeutral;
    from:       opt[FromNeutral];
    cut:        Cut;
    kinds:      Kinds;
    normalize:  opt[Normalize];
    visibility: opt[*Visibilities];
}
```

how a format converts its files to neutral objects and back. both read
relocation rows from the registry's one index, never building their own

| Field | Type | |
| :--- | :--- | :--- |
| `to` | `ToNeutral` | add what a model of one of the kinds holds to an empty neutral object, which a refusal leaves empty. to sets the object's target from the file, and to_neutral its kind |
| `from` | `opt[FromNeutral]` | build a model of the object's kind, one of the kinds, from a neutral object for the target `t`, its records lowered into the model in the encodings the lowering names, leaving the object as it was. none for a format whose files only convert to objects |
| `cut` | `Cut` | where a linker may cut its files |
| `kinds` | `Kinds` | the kinds it converts, whatever a link may do with them. a container's kind is never one, as its members are the files |
| `normalize` | `opt[Normalize]` | the read form of an object a producer built in memory, none for a format whose producers build only that form |
| `visibility` | `opt[*Visibilities]` | what from makes of a symbol's visibility, none for a format whose conversion writes no files |

### KindFor

```mach
pub def KindFor: fun(Bytes, str, mink.model.section.Flags, u64) res[mink.model.section.Key, Fail]
```

the key a section of a name, of the type the format's own word names, of
the neutral flags and of the element size, takes, as the format's reader
gives it to a section of that header. a word the format has no type row for
is refused naming it, as is a header the format gives no neutral section or
classifies by nothing it has

### Naming

```mach
pub rec Naming {
    kind_of:  fun(Bytes) opt[mink.model.section.Key];
    kind_for: KindFor;
    name_of:  fun(mink.model.section.Key) res[str, Fail];
    written:  fun(mink.model.section.Key) res[mink.model.section.Key, Fail];
}
```

how a format names sections, for an assembler's conventions and for the
sections a producer states only the key of. a kind keyed by its element
size is named from the pair, and a format with no merging form for a pair
states in its rows what it writes instead, or refuses it, so no caller
special-cases a format

| Field | Type | |
| :--- | :--- | :--- |
| `kind_of` | `fun(Bytes) opt[mink.model.section.Key]` | the key a section of the name takes by the format's convention, none when no convention names it |
| `kind_for` | `KindFor` | the key a section of the name, type word, neutral flags and element size takes, as the format's reader classifies it |
| `name_of` | `fun(mink.model.section.Key) res[str, Fail]` | the name a section of the key that states none takes, refused for a key the format has no name for |
| `written` | `fun(mink.model.section.Key) res[mink.model.section.Key, Fail]` | the key a section of the key that states no name reads back as, written by the row the format writes the key by, so two keys written alike are one spelling, or the key itself where the format's writer lowers it to sections of its own, as COFF cuts merged strings and constants into select-any ones. refused for a key the format has no row for |

### Borrowed

```mach
pub rec Borrowed[R] {
    kind:    *mink.model.section.Kind;
    entsize: u64;
    as:      *R;
    source:  str;
}
```

a key a format has no row of its own for and its row `R` a section of the
key is written as, which reads back as that row's key, as a format with no
merging form for a key writes it as plain read-only data

| Field | Type | |
| :--- | :--- | :--- |
| `source` | `str` | the toolchain behaviour the row follows |

### Encoding

```mach
pub rec Encoding {
    axis:     *Axis;
    required: bool;
}
```

one encoding a format has of a trait axis. an axis may have several, as
AArch64 states branch protection both in a GNU property and in a build
attribute, and the format writes each. the format's own row of where the
value lives holds this one

| Field | Type | |
| :--- | :--- | :--- |
| `axis` | `*Axis` | the axis |
| `required` | `bool` | whether an object the format writes must state the axis, as the encoding always holds a value of it and an object that leaves the axis unstated means another |

### Encoded

```mach
pub rec Encoded {
    axis:     *Axis;
    required: bool;
}
```

an axis a format encodes for an architecture, the answer `encodes` gives

| Field | Type | |
| :--- | :--- | :--- |
| `axis` | `*Axis` | the axis |
| `required` | `bool` | whether an object the format writes for the architecture must state it, as one of its encodings requires it |

### Tag

```mach
pub tag Tag: u8 {
    name:   str;
    number: u64;
}
```

how an assembler names an attribute: by its name or by its number

### Attribute

```mach
pub def Attribute: fun(*Arch, Tag) opt[*Axis]
```

the axis an attribute of the format names for an architecture, none when
no encoding of the architecture's axes is that attribute

### Holds

```mach
pub def Holds: fun(*Arch, Bytes) bool
```

whether the format writes the traits of an object for the architecture in
the section of the name, so what that section holds is the format's and
never a producer's

### Written

```mach
pub tag Written: u8 {
    number: u64;
    text:   Bytes;
}
```

a value an assembler writes for an attribute

| Case | Payload | |
| :--- | :--- | :--- |
| `number` | `u64` | a number |
| `text` | `Bytes` | a string, its bytes without a terminator |

### Valued

```mach
pub def Valued: fun(*Axis, Written) res[Setting, Fail]
```

what the value written for the attribute that encodes an axis states on
it, mapped through the axis's encoding row. a value no row maps is refused
naming the axis and the value, as is an axis no attribute encodes. a text
is borrowed from where the value lies

### Raise

```mach
pub def Raise: fun(*Arch, Bytes, Bytes, *Vector[Trait]) err[Fail]
```

state on `out` the traits of an object for the architecture that the
section of the name holds in its bytes, through the rows the format's
reader decodes it with, refusing a section that holds no traits, one whose
bytes state none of the values a trait borrows and, naming it, a bit, tag
or record no row maps. a section states only what it
holds, so of an axis with an encoding in another section it states only
its own. a text is borrowed from the bytes, and a refusal leaves `out` as
it was

### TraitCodec

```mach
pub rec TraitCodec {
    encodings: **Encoding;
    count:     usize;
    attribute: Attribute;
    setting:   Valued;
    holds:     Holds;
    raise:     Raise;
}
```

how a format encodes the trait axes an object states. a producer learns
which axes a format needs only through these rows

| Field | Type | |
| :--- | :--- | :--- |
| `encodings` | `**Encoding` | every encoding, ascending by axis name, static |
| `count` | `usize` | how many |
| `attribute` | `Attribute` | the axis an attribute names, for an assembler's attribute directive |
| `setting` | `Valued` | what a value written for an attribute states on its axis |
| `holds` | `Holds` | whether a section of a name holds an object's traits |
| `raise` | `Raise` | the traits a section that holds them states in its bytes |

### Reading

```mach
pub rec Reading {
    encoding: *Encoding;
    setting:  Setting;
    place:    str;
}
```

what one encoding of an axis states in a file

| Field | Type | |
| :--- | :--- | :--- |
| `encoding` | `*Encoding` | the encoding |
| `setting` | `Setting` | what it states |
| `place` | `str` | what holds it in the file, for a refusal to name |

### Rows

```mach
pub rec Rows {
    at:    usize;
    count: usize;
}
```

the encodings of `x` in `c`: where the first lies among them, and how many

### Member

```mach
pub rec Member {
    name:  Bytes;
    input: Input;
    arch:  opt[Stated];
}
```

one file a container holds

| Field | Type | |
| :--- | :--- | :--- |
| `name` | `Bytes` | its name in the container, valid while the container's model lives |
| `input` | `Input` | its bytes, named by the container's file |
| `arch` | `opt[Stated]` | the architecture it is for, as the container's fields code it, for a member chosen by architecture rather than by the symbols it defines |

### Entry

```mach
pub rec Entry {
    name:   Bytes;
    member: Id[Member];
    ec:     bool;
}
```

one name a container's index lists

| Field | Type | |
| :--- | :--- | :--- |
| `name` | `Bytes` | the name as the index spells it, valid while the container's model lives |
| `member` | `Id[Member]` | the member defining it, its id as members issues it |
| `ec` | `bool` | the entry is of an EC symbol map, the index of the ARM64EC and x64 members that an ARM64EC link reads in place of the other entries |

### Index

```mach
pub def Index: fun(ptr, *Vector[Entry]) res[bool, Fail]
```

append to `out` every entry of the container's index in index order,
answering false when the container carries no index

### Container

```mach
pub rec Container {
    members: fun(ptr, str, *Table[Member]) err[Fail];
    index:   opt[Index];
}
```

what a container format does besides its codec

| Field | Type | |
| :--- | :--- | :--- |
| `members` | `fun(ptr, str, *Table[Member]) err[Fail]` | append every member to `out` in container order, each input named by the container's file |
| `index` | `opt[Index]` | the entries of its index, none for a format that never carries one. a container without one is scanned instead |

### Reader

```mach
pub rec Reader {
    format:      *Format;
    codec:       *Codec;
    neutral:     opt[*Neutral];
    lowering:    opt[*Lowering];
    container:   opt[*Container];
    fields:      *str;
    field_count: usize;
}
```

what reading a format's files takes, as its registration names it

| Field | Type | |
| :--- | :--- | :--- |
| `format` | `*Format` | the format's identity |
| `codec` | `*Codec` | its codec |
| `neutral` | `opt[*Neutral]` | its conversion, none for a format that has none |
| `lowering` | `opt[*Lowering]` | the encodings its conversion lowers records in, none for a format with none |
| `container` | `opt[*Container]` | its member operations, none for a format whose files hold no other files |
| `fields` | `*str` | the names its dump prints, indexed by the module's field keys |
| `field_count` | `usize` | how many |

### Model

```mach
pub rec Model {
    reader: *Reader;
    a:      *std.allocator.Allocator;
    data:   ptr;
}
```

a model read or built by a registered format

| Field | Type | |
| :--- | :--- | :--- |
| `reader` | `*Reader` | what its format reads with |
| `a` | `*std.allocator.Allocator` | the allocator it lives in |
| `data` | `ptr` | the format's own model |

## Functions

### binds_nothing

```mach
pub fun binds_nothing(in: *Input) res[bool, Fail]
```

the binds of a format no file of which is linked against

### borrowed_key

```mach
pub fun borrowed_key[R](u: *Borrowed[R]) mink.model.section.Key
```

the key a borrowed row is for

### borrowed_of

```mach
pub fun borrowed_of[R](rows: *Borrowed[R], count: usize, k: mink.model.section.Key) opt[*Borrowed[R]]
```

the row of the `count` borrowed rows at `rows`, ascending by key, for key
`k`, none for none

### spelled

```mach
pub fun spelled[R](rows: **R, count: usize, name: Bytes, separator: u8, spelling: fun(*R) str) opt[*R]
```

the row spelled `name`, or failing that, spelled as the longest start of
`name` that ends before a `separator` byte, or at it, as a convention names
a section and its suffixed relatives alike. `rows` ascend by spelling, and
a separator of zero takes the whole name alone. none when no row is
spelled so

### encodings_of

```mach
pub fun encodings_of(c: *TraitCodec, x: *Axis) Rows
```

the encodings `c` has of `x`

### consistent_codec

```mach
pub fun consistent_codec(c: *TraitCodec) bool
```

whether a codec is consistent: its encodings ascend by axis name and each
names an axis

### encodes

```mach
pub fun encodes(c: *TraitCodec, a: *Arch, out: *Vector[Encoded]) err[Fail]
```

append to `out` each axis of `a` that `c` encodes, in the order of the
architecture's axes, each once, required when any of its encodings is. an
axis the architecture's row fixes has no encoding, as no object states it

### reconcile

```mach
pub fun reconcile(rs: *Vector[Reading], base: *u8, out: *Vector[Trait]) err[Fail]
```

state on `out` each axis the readings `rs` state, which this orders by axis,
keeping the order the format read them in among one axis's. what lies in
bytes and is owned lies at `base`. readings of one axis that state
different values are refused naming the places of both, as are a setting
its axis does not have and an axis `out` already states. a value that means
what leaving its axis unstated means is held as nothing. a refusal leaves
`out` as it was

### unwritable

```mach
pub fun unwritable(f: *Format) Fail
```

the refusal of writing a file of the format `f`, which mink only reads

### write

```mach
pub fun write(m: *Model) res[Sink, Fail]
```

the bytes of `m`, laid out by its format's codec

| Parameter | |
| :--- | :--- |
| `m` | the model to write |
| **returns** | a sink holding the bytes, which the caller owns, or why the format writes no file or the codec refused the model |

### describe

```mach
pub fun describe(m: *Model, rows: *mink.reloc.row.Registry, out: *Sink) err[Fail]
```

the dump of `m`, appended to `out`, its relocations named through the rows
of `rows`

### locate

```mach
pub fun locate(m: *Model, offset: u64) res[Location, Fail]
```

where in `m` byte `offset` falls

### kind

```mach
pub fun kind(m: *Model) res[*Kind, Fail]
```

the kind of file `m` is

### stated

```mach
pub fun stated(m: *Model) opt[Stated]
```

what `m` states in the fields its format codes an architecture by, none
for a file that states no one architecture, as a container whose members
state their own. arch.list.by_code finds the row they name

### converted

```mach
pub fun converted(n: *Neutral, k: *Kind) opt[*Converted]
```

the row of the conversion `n` for the kind `k`, none where it takes none

### takes

```mach
pub fun takes(n: *Neutral, k: *Kind) bool
```

whether the conversion `n` takes the kind `k`

### refuse_uncarried

```mach
pub fun refuse_uncarried(f: *Format, carries: mink.model.object.Parts, o: *Object) err[Fail]
```

refuse an object stating a part that a file of the format `f`, which carries
`carries`, has no place for

### dnit

```mach
pub fun dnit(m: *Model) err[Fail]
```

give back everything `m` owns through its format's codec and clear its data,
so a second call does nothing

| Parameter | |
| :--- | :--- |
| `m` | the model to release |
| **returns** | ok, or the codec's failure to release |

### is_container

```mach
pub fun is_container(m: *Model) res[bool, Fail]
```

whether `m` holds other files: its format takes containers and its kind
is one

### members

```mach
pub fun members(m: *Model, file: str, out: *Table[Member]) err[Fail]
```

append the members of `m`, the container named `file`, to `out`. a model of
a format that is not a container has none to give and is refused

### indexed

```mach
pub fun indexed(m: *Model, file: str, out: *Vector[Entry]) res[bool, Fail]
```

append to `out` every entry of the index of `m`, the container named
`file`, answering false when `m` carries no index, so its members are
scanned instead

