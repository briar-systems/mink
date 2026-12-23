[mink](../README.md) / [format](README.md) / **registry**

# mink.format.registry

the registry of formats

every format mink knows is one registration, listed on one line in the
registry's generator, the only list of formats. the generator checks every
registration and writes the tables the registry is, in format/builtin: the
registrations, the readers index the link phases sniff inputs through and
the relocation lookups of every pair. it refuses a registration whose pairs
do not hold, so nothing is built or checked when mink runs.

the registry sits below the link phases, and every input is read and
every model converted through it, with one argument order: the registry,
then the allocator a result lives in, then what is read or converted. it
answers what takes the registrations: the format of an input, a file read,
converted, loaded or saved whole, relocation lookups and trait encodings,
so no dependent names a format's own modules.

Source: [`src/format/registry.mach`](../../../src/format/registry.mach)

Uses types from [`mink.format.file`](file.md), [`mink.reloc.row`](../reloc/row.md).

| Type | | |
| :--- | :--- | :--- |
| [`Registry`](#registry) | `rec` | entries: the registrations, static count:   how many readers: what reading each format's files takes, static relocs:  the relocation lookups of every pair, static |
| [`Loaded`](#loaded) | `rec` | a file read whole and read as the format it is sniffed as, given back with `unload` |
| [`Relocations`](#relocations) | `rec` | the relocation rows of one (format, architecture) pair, valid while the registry lives |

| Functions | |
| :--- | :--- |
| [`builtin`](#builtin) | the formats mink is built with |
| [`count`](#count) | how many registrations `g` lists |
| [`at`](#at) | the registration at `index` of `g`, `index` below count |
| [`by_format`](#by_format) | the registration of the format `f`, refused naming it when it is not registered |
| [`by_name`](#by_name) | the registration of the format named `name`, refused naming it when no format is |
| [`traits`](#traits) | how the format `f` encodes trait axes, refused for a format with no objects |
| [`encodes`](#encodes) | append to `out` each trait axis of `a` the format `f` encodes, each with whether a file must state it, answered from the codec's own rows |
| [`holds_traits`](#holds_traits) | whether the format `f` writes the traits of an object for `a` in the section named `name`, so what that section holds is the format's and never a producer's, refused for a format with no objects |
| [`attribute`](#attribute) | the axis of `a` whose encoding in `f` is the attribute `t` names, none when none is, refused for a format with no objects |
| [`setting`](#setting) | what the value `v` written for the attribute that encodes `x` in the format `f` states on it, mapped through the axis's encoding row |
| [`raise`](#raise) | state on `out` the traits of an object for `a` that the section named `name` holds in `data`, as the format `f` decodes them, refused for a format with no objects, a section of `f` that holds no traits of `a` and, naming it, what no row maps |
| [`naming`](#naming) | how the format `f` names sections, refused for a format with none |
| [`cut`](#cut) | where a linker may cut the files the format `f` writes, refused for a format with no conversion |
| [`sniff`](#sniff) | the one registered format `in` is a file of |
| [`read`](#read) | the model of `in`, read as the format it is sniffed as |
| [`to_neutral`](#to_neutral) | add what `m` holds to the empty neutral object `o`, its relocations read through the registry's rows, and state its kind on `o` |
| [`from_neutral`](#from_neutral) | the model of the format `f`, in `a`, that holds the neutral object `o`, of the kind and built for the target `o` states, its relocations written through the registry's rows |
| [`load`](#load) | the file at `path`, read as the format it is sniffed as, refused naming the path when it cannot be read or no one format claims it |
| [`unload`](#unload) | give back what `l` holds, its model first, which may already be released |
| [`save`](#save) | `m` written through its format's codec to the file at `path`, replacing it, refused naming the path |
| [`relocations`](#relocations-1) | the relocation rows of the pair (`f`, `a`), refused naming both when the format is not registered or states nothing for the architecture |
| [`relocation_by_kind`](#relocation_by_kind) | the row of `rs` the neutral kind `k` maps to, refused naming the kind when none does |

---

## Types

### Registry

```mach
pub rec Registry {
    entries: **Registration;
    count:   usize;
    readers: Readers;
    relocs:  mink.reloc.row.Registry;
}
```

entries: the registrations, static
count:   how many
readers: what reading each format's files takes, static
relocs:  the relocation lookups of every pair, static

### Loaded

```mach
pub rec Loaded {
    file:  mink.format.file.Loaded;
    model: Model;
}
```

a file read whole and read as the format it is sniffed as, given back with
`unload`. a container's model answers its members through contract.members

| Field | Type | |
| :--- | :--- | :--- |
| `file` | `mink.format.file.Loaded` | the file's bytes, which the model and what is converted from it borrow |
| `model` | `Model` | the file as its format reads it, whose reader names the format |

### Relocations

```mach
pub rec Relocations {
    pair: *Pair;
    rows: *mink.reloc.row.Lookup;
}
```

the relocation rows of one (format, architecture) pair, valid while the
registry lives

| Field | Type | |
| :--- | :--- | :--- |
| `pair` | `*Pair` | the pair |
| `rows` | `*mink.reloc.row.Lookup` | its rows, indexed by key and by kind when the registry was built |

## Functions

### builtin

```mach
pub fun builtin() *Registry
```

the formats mink is built with

### count

```mach
pub fun count(g: *Registry) usize
```

how many registrations `g` lists

### at

```mach
pub fun at(g: *Registry, index: usize) *Registration
```

the registration at `index` of `g`, `index` below count

### by_format

```mach
pub fun by_format(g: *Registry, f: *Format) res[*Registration, Fail]
```

the registration of the format `f`, refused naming it when it is not
registered

### by_name

```mach
pub fun by_name(g: *Registry, name: str) res[*Registration, Fail]
```

the registration of the format named `name`, refused naming it when no
format is

### traits

```mach
pub fun traits(g: *Registry, f: *Format) res[*TraitCodec, Fail]
```

how the format `f` encodes trait axes, refused for a format with no
objects. contract.encodes answers which axes it needs of an architecture

### encodes

```mach
pub fun encodes(g: *Registry, f: *Format, a: *Arch, out: *Vector[Encoded]) err[Fail]
```

append to `out` each trait axis of `a` the format `f` encodes, each with
whether a file must state it, answered from the codec's own rows. refused,
naming the format and the architecture and leaving `out` as it was, for a
format with no objects and an architecture it has no code for. the only
way a producer learns which axes a format needs

### holds_traits

```mach
pub fun holds_traits(g: *Registry, f: *Format, a: *Arch, name: Bytes) res[bool, Fail]
```

whether the format `f` writes the traits of an object for `a` in the
section named `name`, so what that section holds is the format's and never
a producer's, refused for a format with no objects

### attribute

```mach
pub fun attribute(g: *Registry, f: *Format, a: *Arch, t: Tag) res[opt[*Axis], Fail]
```

the axis of `a` whose encoding in `f` is the attribute `t` names, none when
none is, refused for a format with no objects

### setting

```mach
pub fun setting(g: *Registry, f: *Format, x: *Axis, v: Written) res[Setting, Fail]
```

what the value `v` written for the attribute that encodes `x` in the
format `f` states on it, mapped through the axis's encoding row. refused
for a format with no objects, an axis no attribute of `f` encodes and,
naming the axis and the value, a value no row maps

### raise

```mach
pub fun raise(g: *Registry, f: *Format, a: *Arch, name: Bytes, data: Bytes, out: *Vector[Trait]) err[Fail]
```

state on `out` the traits of an object for `a` that the section named
`name` holds in `data`, as the format `f` decodes them, refused for a
format with no objects, a section of `f` that holds no traits of `a` and,
naming it, what no row maps. a text is borrowed from `data`, and a refusal
leaves `out` as it was

### naming

```mach
pub fun naming(g: *Registry, f: *Format) res[*Naming, Fail]
```

how the format `f` names sections, refused for a format with none

### cut

```mach
pub fun cut(g: *Registry, f: *Format) res[Cut, Fail]
```

where a linker may cut the files the format `f` writes, refused for a
format with no conversion

### sniff

```mach
pub fun sniff(g: *Registry, in: *Input) res[*Registration, Fail]
```

the one registered format `in` is a file of

### read

```mach
pub fun read(g: *Registry, a: *std.allocator.Allocator, in: *Input) res[Model, Fail]
```

the model of `in`, read as the format it is sniffed as

### to_neutral

```mach
pub fun to_neutral(g: *Registry, m: *Model, o: *Object) err[Fail]
```

add what `m` holds to the empty neutral object `o`, its relocations read
through the registry's rows, and state its kind on `o`. a container is
refused, as are a kind the format does not convert and a conversion that
leaves the target's architecture unset, which leaves `o` empty. `o` may
borrow bytes of the model's input rather than own a copy, so the input
outlives `o` as it outlives the model, which `o` may outlive, until `o`
adopts the input's buffer (object.adopt), which ends that obligation. a
copy of `o` (object.copy) owns a copy of each buffer `o` adopted and
borrows from it, so it outlives `o` too, and borrows what `o` borrows of
an input `o` did not adopt, which then outlives the copy as well

### from_neutral

```mach
pub fun from_neutral(g: *Registry, a: *std.allocator.Allocator, f: *Format, o: *Object) res[Model, Fail]
```

the model of the format `f`, in `a`, that holds the neutral object `o`, of
the kind and built for the target `o` states, its relocations written
through the registry's rows. a format that reads no files or writes none is
refused, as are an object that states no kind or one the format does not
convert, one stating a part the format's files of that kind have no place
for, one stating a frame destination the format does not offer, and one
whose contents build a file of another kind than it states

### load

```mach
pub fun load(g: *Registry, a: *std.allocator.Allocator, path: str) res[Loaded, Fail]
```

the file at `path`, read as the format it is sniffed as, refused naming the
path when it cannot be read or no one format claims it

### unload

```mach
pub fun unload(l: *Loaded) err[Fail]
```

give back what `l` holds, its model first, which may already be released

### save

```mach
pub fun save(m: *Model, path: str) err[Fail]
```

`m` written through its format's codec to the file at `path`, replacing it,
refused naming the path

### relocations

```mach
pub fun relocations(g: *Registry, f: *Format, a: *Arch) res[Relocations, Fail]
```

the relocation rows of the pair (`f`, `a`), refused naming both when the
format is not registered or states nothing for the architecture

### relocation_by_kind

```mach
pub fun relocation_by_kind(rs: *Relocations, k: *Kind) res[*Row, Fail]
```

the row of `rs` the neutral kind `k` maps to, refused naming the kind when
none does

