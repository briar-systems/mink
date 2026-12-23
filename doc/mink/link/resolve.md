[mink](../README.md) / [link](README.md) / **resolve**

# mink.link.resolve

the resolve phase: every reference binds to exactly one definition, and
archives contribute the members the link needs

resolution runs in three passes. loading notes what every input defines and
refers to, in input order, and searches each archive for the names still
undefined when the search reaches it, pulling a member only for a strong
reference and repeating to a fixed point. grouping keeps one copy of every
group signature by what its rule row declares, and a definition in a copy it
discards, placed or an entry's, leaves resolution. binding picks each name's
winning definition: a strong one over a common one, a common one over a weak
one, and any object's over a shared library's, and merges the commons of a
name to the largest size and alignment any of them asks for. a name an
object's symbol binds within the output by its visibility takes no shared
library's definition, on a format whose visibility does.

a weak reference nothing defines whose symbol names a fallback, a COFF weak
external, binds to what its fallback binds to: its search row says whether
the reference pulls an archive member that defines the name, whether its
fallback, once loaded, stands in for a definition so that no member is pulled
for the name by any reference, as a member is extracted only for a name
nothing defines, and whether a fallback that is itself undefined is followed
on to its own fallback, a cycle being refused.

an object input's include directive refers to its name as a strong reference
does, pulling the archive member that defines it and being an undefined
reference of the object where nothing does, and its delay directive names a
library the image loads on the first call into it, as the options' delayed
names do, which asks the archives for the binder the format's delaying names,
as include asks for its name. an input stated to load on the first call names
the libraries it describes so: the library it is, or each one its container's
members describe or name, as the format's delaying reads a member naming one,
and one that describes none is refused.

a shared library binds nothing, and a strong reference of it pulls the
archive member that defines the name as an object's does, but one nothing
defines stands, since another library may define it at load time.

an object input's alternate directive binds a name nothing defines once
binding is done to what the name it gives binds to, as a weak external's
fallback does. the archives are asked for that name once their search leaves
the first undefined, and where it is bound to nothing the first stays
undefined. a fallback that reaches no definition is an undefined reference of
the input that declares it.

the phase refuses a clash, and records the undefined references for judge,
which keeps those the code collection kept makes and refuses them, as a
reference only collected code makes is no part of the image, and keeps a name
the link defines itself only where kept code names it. a format's conventions
reach the phase only as search capabilities and the hooks below, never as a
question of which format it is. a refusal over one link name, a clash, an
undefined reference (the first, every one named to the notes), a claim or a
fallback, carries it as its subject as the notes spell it, so a caller that
knows where it declared the name can point the refusal there.

loading reads the link claims of each object input as it notes it, an
archive member only once it is pulled, and what they name enters right
after it. a shared system library a claim names, on a format whose hooks
describe one, is the library the claim describes, made by the format from
the claim alone with no file looked for: the claims of one record's bytes
make it once, and the claims of other objects naming the library each make
a library input of the same loader name, which the dynamic phase takes as
one library. a name two such libraries of different loader names provide
is refused. every other claim names files, found by the caller's claimant as
the requests it states are, but a framework, which the claimant looks for
only in the framework directories the link is given: one none of them holds
is made from the claim as a shared system library is.

the copies of a merged definition (model/merged) are compared in archive
members the link does not load as well, since a member is pulled only for a
name nothing defines yet, so a second library's copy of a name the first
defined would otherwise never be read. once binding is done, every member
whose archive index offers the name of a bound copy and that the link left
unloaded is read for its symbols and groups, and never loaded: its copies
are compared with the kept one, and the first two holders of the name, in
command line order, that differ are refused as loaded copies would be. a
member mink reads no format of is not part of the link and is passed over.
one of a format mink reads that claims a copy's name and cannot be read is
refused, as the archive then claims a definition of the name that cannot be
compared.

inputs made after resolution join through extend, which resolves only them
against the answers already bound, and judges their undefined references
at once when they are made after collection and kept whole.

Source: [`src/link/resolve.mach`](../../../src/link/resolve.mach)

Uses types from [`mink.link.boundary`](boundary.md), [`mink.link.gather`](gather.md), [`mink.model.section`](../model/section.md).

| Type | | |
| :--- | :--- | :--- |
| [`Caps`](#caps) | `def` | how a format's linker searches archives, one bit per rule |
| [`Hooks`](#hooks) | `rec` | the points where a format's own resolution rules join the phase |
| [`Describer`](#describer) | `rec` | how a format makes the interface of a shared system library from the claim that names it, with no file: what an image importing from it needs, which is the library the loader knows by the claim's name, at the versions the claim states, defining each symbol the claim provides as the format's import of a symbol of its sort is defined |
| [`Weak`](#weak) | `tag` | how a format resolves a reference to a weak symbol nothing defines |
| [`In`](#in) | `rec` | what the resolve phase works from |
| [`Delaying`](#delaying) | `rec` | how a format's image loads a library on the first call into it rather than at start |
| [`Binding`](#binding) | `rec` | where a name is defined: the winning symbol of an input, and the visibility every symbol of the name merges to |
| [`Won`](#won) | `rec` | a winning definition: its binding's id, and the binding, whose input and symbol define it |
| [`Import`](#import) | `rec` | a name a loader binds at run time, and the library that defines it |
| [`Member`](#member) | `rec` | an archive member the link loaded: the archive's input, the member's, and the member's name in the archive, valid while the archive's model is held |
| [`Storage`](#storage) | `rec` | a name whose winning definition is common, and the storage its commons merge to: the largest size and the largest alignment any of them asks for |
| [`Party`](#party) | `tag` | who holds a definition a clash is over: an input of the link, or an archive member it compared without loading, by the offset of its spelling `archive(member)` in the resolution's spellings |
| [`Clash`](#clash) | `rec` | two holders the link cannot take together over one name: a symbol both define strongly, a group signature both hold where the rule refuses it, or copies of a merged definition that differ |
| [`Reference`](#reference) | `rec` | an input that refers to a name |
| [`Resolved`](#resolved) | `rec` | the resolve phase's output |
| [`Lending`](#lending) | `rec` | a run of lent: where it starts and how many it holds |
| [`Linked`](#linked) | `rec` | a name the link defines itself, and the row of the format's bound symbols that places it |
| [`Context`](#context) | `rec` | what a hook reads, and the phase's own state |

| Functions | |
| :--- | :--- |
| [`init`](#init) | an empty resolution, before the phase runs |
| [`run`](#run) | resolve the inputs: load them and search the archives, keep one copy of each group, bind every name, compare the copies unloaded members hold, then publish the answers into `out` |
| [`judge`](#judge) | keep of the undefined references of `out` those `kept` marks, the ones the code collection kept makes, and of the names the link defines itself those `reached` marks or its row defines whatever reaches it, then refuse the undefined references unless the output kind keeps such references |
| [`ask`](#ask) | ask the archives for the member that defines `name`, as a reference would, without the link needing it: a name nothing defines stays undefined and refuses nothing |
| [`offer`](#offer) | offer `name`, which the shared library `library` defines, to the link |
| [`shared`](#shared) | whether the input `id` describes a shared library, offering each symbol it exports under the library's loader name when it does: under the names it resolves under, so a versioned reference finds its version and an unversioned one only the default version |
| [`loader`](#loader) | the name the loader knows the shared library `id` by: the one it states, or when it states none, as an ELF library without a DT_SONAME, its file's name when a search found it and the name it was given by otherwise |
| [`linked_of`](#linked_of) | the link's own definition of `name`, none when an input defines it or nothing does |
| [`linked_at`](#linked_at) | where the link's own definition of `name` lies among the names it defines, none when an input defines it or nothing does |
| [`sectioned`](#sectioned) | whether some name the link defines itself lies at an output section |
| [`unplaced`](#unplaced) | settle where each name the link defines at an output section lies: at its row's place when `landed` marks the section, by the section's name id |
| [`bound`](#bound) | the winning definition of `name`, none when nothing defines it in an object |
| [`import_of`](#import_of) | the import of `name`, none for a name no shared library defines for the link |
| [`confined`](#confined) | whether an object's symbol of `name`, which nothing in the output defines, binds it there, so no loader may bind it to another image's definition |
| [`winning`](#winning) | the winning definition of what the symbol `s` of the input `in` names, none for a local symbol or a name nothing defines in an object |
| [`beaten_by`](#beaten_by) | the binding that beats the definition the symbol `s` of the input `id` makes at the entry `e`, none when its name keeps that entry, by `s` or by another name of it, or keeps none |
| [`keeps`](#keeps) | whether the section `s` of `in`, an input the phase resolved, is kept: it is in no group or in a group whose copy was kept |
| [`keeps_symbol`](#keeps_symbol) | whether the symbol `sym` of `in`, an input the phase resolved, is kept: it starts no atom copy, or one of a group whose copy was kept |
| [`library`](#library) | whether the input `in` is a shared library |
| [`link_name`](#link_name) | the link name the symbol `s` of the object input `in` resolves under, none for a local symbol |
| [`dnit`](#dnit) | release everything the resolution owns |
| [`lent_of`](#lent_of) | the library inputs whose exports the shared library `id` offers as its own, the libraries it re-exports and theirs in turn |
| [`module_of`](#module_of) | the import module a claim names for the link name `name`, none for none |
| [`unversioned`](#unversioned) | the base name of the link name `name`, which spells it without a version, `name` itself for a link name of none, and none when the link holds no such base name |
| [`extend`](#extend) | resolve the inputs from `first` on, which a synthesizer made after resolution had run, against the answers `out` already holds |
| [`plain_name`](#plain_name) | the plain name hook: the link name of `s` is its own name |
| [`no_record`](#no_record) | the plain imported hook, which records nothing of an import |
| [`asks_none`](#asks_none) | the plain asked hook, which asks the link for no name |
| [`loaded_member`](#loaded_member) | archive members append in increasing input order as pull loads each file |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `REVISIT` | `Caps` | `0x1` | every archive is searched again while a later input leaves a name undefined, as one group, rather than once where it stands |
| `COMMON_PULL` | `Caps` | `0x2` | an archive member that defines a name as data is pulled to replace a common definition of it, as when a name is undefined, rather than the commons standing as the definition |
| `CONFINES` | `Caps` | `0x4` | a symbol whose visibility withholds preemption binds its name within the output, so no shared library's definition answers it and an output that may leave references for a loader to bind may not leave that one, as the ELF gABI states of a symbol that is not of default visibility |
| `PLAIN` | `Hooks` | `Hooks{...}` | the hooks of a format with no rules of its own: a symbol resolves under its own name, a shared library offers what its neutral object exports, an import records nothing more and the link asks for no name |
| `UNDEFINED` | `Identity` | `Identity{...}` | the refusal of references to names nothing defines, about the first of them, each named in the notes |

## Types

### Caps

```mach
pub def Caps: u64
```

how a format's linker searches archives, one bit per rule

### Hooks

```mach
pub rec Hooks {
    name:      fun(*Context, *Object, *Symbol) res[Id[Name], Fail];
    library:   fun(*Context, Id[Input]) res[bool, Fail];
    imported:  fun(*Context, Id[Import]) err[Fail];
    asked:     fun(*Context) err[Fail];
    describes: opt[*Describer];
}
```

the points where a format's own resolution rules join the phase

| Field | Type | |
| :--- | :--- | :--- |
| `name` | `fun(*Context, *Object, *Symbol) res[Id[Name], Fail]` | the link name a symbol of an object resolves under, as a versioned name maps to its base name and version |
| `library` | `fun(*Context, Id[Input]) res[bool, Fail]` | whether an input is a shared library, offering its definitions through offer when it is |
| `imported` | `fun(*Context, Id[Import]) err[Fail]` | called once for every name the link imports, as a two-level namespace records the library ordinal it binds through |
| `asked` | `fun(*Context) err[Fail]` | called before any archive is searched, and asks the link for each name the format's image needs through ask |
| `describes` | `opt[*Describer]` | how the format makes the shared library a claim describes, none for a format whose shared libraries are always files |

### Describer

```mach
pub rec Describer {
    describe: fun(*Object, *Claim, *Host) err[Fail];
    named:    fun(View) err[Fail];
}
```

how a format makes the interface of a shared system library from the claim
that names it, with no file: what an image importing from it needs, which
is the library the loader knows by the claim's name, at the versions the
claim states, defining each symbol the claim provides as the format's
import of a symbol of its sort is defined

| Field | Type | |
| :--- | :--- | :--- |
| `describe` | `fun(*Object, *Claim, *Host) err[Fail]` | fill the empty object `o`, of the stub kind, with the library the claim `cl` describes for an image the host `h` runs |
| `named` | `fun(View) err[Fail]` | refuse a name the format names no library a claim describes by, which describe refuses as well, so a producer can check a name where it states it |

### Weak

```mach
pub tag Weak: u8 {
    zero;
    fallback;
    unruled;
}
```

how a format resolves a reference to a weak symbol nothing defines

| Case | Payload | |
| :--- | :--- | :--- |
| `zero` |  | the reference has the value zero |
| `fallback` |  | the reference resolves to what its fallback binds to, as resolution binds it, and one that reaches no definition is refused |
| `unruled` |  | the format states no rule |

### In

```mach
pub rec In {
    inputs:        *Inputs;
    names:         *Interner;
    registry:      *Registry;
    reading:       mink.link.gather.Reading;
    host:          *Host;
    arch:          *Arch;
    kind:          *Kind;
    search:        Caps;
    hooks:         *Hooks;
    bounds:        mink.link.boundary.Bounds;
    notes:         *Sink;
    directed:      bool;
    claimant:      opt[*Claimant];
    modules:       bool;
    delayed:       *str;
    delayed_count: usize;
    delaying:      opt[*Delaying];
}
```

what the resolve phase works from

| Field | Type | |
| :--- | :--- | :--- |
| `inputs` | `*Inputs` | the set to resolve, which archive members are appended to |
| `names` | `*Interner` | the link's names |
| `registry` | `*Registry` | the formats archive members are read and converted through |
| `reading` | `mink.link.gather.Reading` | how the link reads an input, which pulled members and found claims are read by |
| `host` | `*Host` | the host the image runs on, which a format's describer reads |
| `arch` | `*Arch` | the architecture a member's object is converted for |
| `kind` | `*Kind` | the output kind, which says whether undefined references may stay |
| `search` | `Caps` | how the format's linker searches archives |
| `hooks` | `*Hooks` | the format's resolution rules |
| `bounds` | `mink.link.boundary.Bounds` | the names the format's link defines at places of its layout |
| `notes` | `*Sink` | the caller's sink, where a refusal writes what its failure cannot carry, such as the link's own names |
| `directed` | `bool` | the format's link exports by directive, not by visibility, so an export directive leaves the visibility of its name as it is. otherwise the name an object input's export directive is about takes the default visibility, which shows it exported |
| `claimant` | `opt[*Claimant]` | what finds the files the link claims of an object input name, none for a link that finds none, which refuses an input stating a claim that names a file |
| `modules` | `bool` | an import of the format names the module its host supplies it from: a module claim names the module of each symbol it provides, and an import nothing defines stays where a claim or the host names its module. otherwise a module claim is refused |
| `delayed` | `*str` | the names the options state of the libraries the image loads on the first call into one |
| `delayed_count` | `usize` | how many |
| `delaying` | `opt[*Delaying]` | how the format's image loads a library so, none for a format whose images load none so, which refuses a delayed name |

### Delaying

```mach
pub rec Delaying {
    binder:     str;
    descriptor: fun(*Object) res[opt[View], Fail];
}
```

how a format's image loads a library on the first call into it rather than
at start

| Field | Type | |
| :--- | :--- | :--- |
| `binder` | `str` | the function each import of such a library binds through on that call, which an input of the link defines, as a PE image's binds through __delayLoadHelper2 ("Linker support for delay-loaded DLLs") |
| `descriptor` | `fun(*Object) res[opt[View], Fail]` | the name the loader knows the library by that a member of a container states apart from any library it describes, none for a member that states none, as a PE import library's import descriptor names its DLL |

### Binding

```mach
pub rec Binding {
    name:       Id[Name];
    input:      Id[Input];
    symbol:     Id[Symbol];
    visibility: *Visibility;
    alias:      bool;
    own:        Id[Name];
}
```

where a name is defined: the winning symbol of an input, and the visibility
every symbol of the name merges to. `alias` marks the binding of a base name
a default version's definition answers, which stands bound under its own
versioned link name as well, so an image names it once, by that. `own` is
that link name, and `name` itself for any other binding

### Won

```mach
pub rec Won {
    id:      Id[Binding];
    binding: *Binding;
}
```

a winning definition: its binding's id, and the binding, whose input and
symbol define it

### Import

```mach
pub rec Import {
    name:    Id[Name];
    library: Id[Name];
}
```

a name a loader binds at run time, and the library that defines it

### Member

```mach
pub rec Member {
    archive: Id[Input];
    loaded:  Id[Input];
    name:    Bytes;
}
```

an archive member the link loaded: the archive's input, the member's, and
the member's name in the archive, valid while the archive's model is held

### Storage

```mach
pub rec Storage {
    name:    Id[Name];
    binding: Id[Binding];
    size:    u64;
    align:   u64;
}
```

a name whose winning definition is common, and the storage its commons
merge to: the largest size and the largest alignment any of them asks for

### Party

```mach
pub tag Party: u8 {
    input:  Id[Input];
    member: usize;
}
```

who holds a definition a clash is over: an input of the link, or an archive
member it compared without loading, by the offset of its spelling
`archive(member)` in the resolution's spellings

### Clash

```mach
pub rec Clash {
    name:   Id[Name];
    first:  Party;
    second: Party;
    why:    str;
    held:   str;
}
```

two holders the link cannot take together over one name: a symbol both
define strongly, a group signature both hold where the rule refuses it, or
copies of a merged definition that differ

| Field | Type | |
| :--- | :--- | :--- |
| `why` | `str` | the refusal, static, `{}` the name |
| `held` | `str` | a note's sentence of what one holder holds, `{at}` its file and `{}` the name, static |

### Reference

```mach
pub rec Reference {
    name:  Id[Name];
    input: Id[Input];
}
```

an input that refers to a name

### Resolved

```mach
pub rec Resolved {
    bindings:  Table[Binding];
    imports:   Table[Import];
    importing: Vector[u32];
    members:   Vector[Member];
    named:     Vector[u32];
    commons:   Vector[Storage];
    kept:      Vector[bool];
    firsts:    Vector[u32];
    clashes:   Vector[Clash];
    undefined: Vector[Reference];
    libraries: Vector[bool];
    links:     Vector[u32];
    starts:    Vector[u32];
    linked:    Table[Linked];
    linking:   Vector[u32];
    lent:      Vector[Id[Input]];
    spelled:   Vector[u8];
    lending:   Vector[Lending];
    modules:   Vector[u32];
    delayed:   Vector[Id[Name]];
    confined:  Vector[bool];
}
```

the resolve phase's output

| Field | Type | |
| :--- | :--- | :--- |
| `bindings` | `Table[Binding]` | every defined name's winning definition, in the order names were first seen |
| `imports` | `Table[Import]` | every name a shared library defines for the link |
| `importing` | `Vector[u32]` | each import's index plus one, indexed by the link's name id, zero for a name with none |
| `members` | `Vector[Member]` | the archive members loaded, in load order |
| `named` | `Vector[u32]` | each binding's index plus one, indexed by the link's name id, zero for a name with none |
| `commons` | `Vector[Storage]` | every name bound to a common definition, in binding order, and the storage its commons merge to. a name later given a definition by extend leaves it |
| `kept` | `Vector[bool]` | whether each group of each input is kept, input by input |
| `firsts` | `Vector[u32]` | the index in kept of each input's first group |
| `clashes` | `Vector[Clash]` | what the link was refused for, holding both inputs |
| `undefined` | `Vector[Reference]` | every input that refers strongly to a name nothing defines, grouped by name in the order names were first referred to and each name's inputs in input order. once judge has run, only the references kept code makes, a refusal unless the output kind keeps such references |
| `libraries` | `Vector[bool]` | whether each input is a shared library, indexed by input, an input past its end being none |
| `links` | `Vector[u32]` | the link name of each symbol of each object input and shared library, its id plus one, zero for a local symbol |
| `starts` | `Vector[u32]` | the index in links of each input's first symbol |
| `linked` | `Table[Linked]` | every name the link defines itself, at a place of its layout, in the order names were first seen |
| `linking` | `Vector[u32]` | each linked name's index in linked plus one, indexed by the link's name id, zero for a name with none |
| `lent` | `Vector[Id[Input]]` | every library input whose exports a shared library offers as its own, as one it re-exports, each re-exporter's together |
| `spelled` | `Vector[u8]` | the spellings of the archive members a clash names and of the link names refusals are about, each ended by a zero byte |
| `lending` | `Vector[Lending]` | where each input's run of lent starts and how many it holds, indexed by input, an input past its end lending none |
| `modules` | `Vector[u32]` | per link name, the name of the import module a claim names for it, plus one, zero for none |
| `delayed` | `Vector[Id[Name]]` | the names the loader knows each library by that the image loads on the first call into it, the options' and then each delay directive's, each once |
| `confined` | `Vector[bool]` | per link name, whether an object's symbol of it binds it within the output and nothing there defines it, so no loader binds it |

### Lending

```mach
pub rec Lending {
    first: u32;
    count: u32;
}
```

a run of lent: where it starts and how many it holds

### Linked

```mach
pub rec Linked {
    name:    Id[Name];
    bound:   *Bound;
    weak:    bool;
    section: opt[Id[Name]];
    missing: opt[*mink.model.section.Kind];
}
```

a name the link defines itself, and the row of the format's bound symbols
that places it

| Field | Type | |
| :--- | :--- | :--- |
| `weak` | `bool` | only weak references reach it, so it stays undefined where its place names an output section no kept section is laid into |
| `section` | `opt[Id[Name]]` | the name of the output section its place names, none for a place at no one section |
| `missing` | `opt[*mink.model.section.Kind]` | the kind the format's naming convention gives that section where no kept section is laid into it, which layout binds an empty range of where the section would land, none where one is |

### Context

```mach
pub rec Context {
    in:        *In;
    out:       *Resolved;
    slots:     Vector[Slot];
    order:     Vector[Id[Name]];
    pending:   Vector[Id[Name]];
    offers:    Table[Import];
    archives:  Table[Archive];
    refs:      Vector[Reference];
    stays:     Vector[bool];
    loaders:   Vector[u32];
    indexed:   usize;
    states:    Vector[u8];
    walked:    Vector[u32];
    claimed:   Interner;
    providers: Vector[u32];
    pulled:    Vector[u64];

    # the default libraries an object names that the link does not search for
    unsearched:     Vector[View];
    unsearched_all: bool;
}
```

what a hook reads, and the phase's own state

| Field | Type | |
| :--- | :--- | :--- |
| `in` | `*In` | the phase's input |
| `out` | `*Resolved` | the phase's output |
| `slots` | `Vector[Slot]` | what the phase knows of each name, by the link's name id |
| `order` | `Vector[Id[Name]]` | each name in the order first seen |
| `pending` | `Vector[Id[Name]]` | the names queued for an archive search |
| `offers` | `Table[Import]` | each name a shared library offers, and its loader name |
| `archives` | `Table[Archive]` | each archive of the link, in the order it was met |
| `refs` | `Vector[Reference]` | each input's strong reference to a name, and each weak one no fallback resolves, before the undefined are picked out |
| `stays` | `Vector[bool]` | per symbol of the input being bound, a staying import names it |
| `loaders` | `Vector[u32]` | per loader name, the first library input of it plus one |
| `indexed` | `usize` | how many inputs loaders has indexed |
| `states` | `Vector[u8]` | per input, where a walk of re-exports stands: zero unseen, one on the way and two done |
| `walked` | `Vector[u32]` | the inputs the walk of re-exports marked |
| `claimed` | `Interner` | the bytes of each claim that made a described library |
| `providers` | `Vector[u32]` | per link name, the loader name of the described library that provides it, plus one, zero for none |
| `pulled` | `Vector[u64]` | per input pulled from an archive, its place in command line order, zero for an input given where it stands |

## Functions

### init

```mach
pub fun init(a: *std.allocator.Allocator) Resolved
```

an empty resolution, before the phase runs

| Parameter | |
| :--- | :--- |
| `a` | the allocator its tables grow in |
| **returns** | the record, owned by the caller and released with dnit |

### run

```mach
pub fun run(in: *In, out: *Resolved) err[Fail]
```

resolve the inputs: load them and search the archives, keep one copy of
each group, bind every name, compare the copies unloaded members hold, then
publish the answers into `out`

| Parameter | |
| :--- | :--- |
| `in` | what the phase reads, whose inputs pulled members join |
| `out` | the resolution, filled |
| **returns** | the first refusal, a clash, its holders written to the notes |

### judge

```mach
pub fun judge(in: *In, out: *Resolved, kept: *Vector[bool], reached: *Vector[bool]) err[Fail]
```

keep of the undefined references of `out` those `kept` marks, the ones the
code collection kept makes, and of the names the link defines itself those
`reached` marks or its row defines whatever reaches it, then refuse the
undefined references unless the output kind keeps such references

| Parameter | |
| :--- | :--- |
| `in` | what the phase read |
| `out` | the resolution, whose undefined references are kept as `kept` says |
| `kept` | per undefined reference of `out`, in its order, whether kept code makes it |
| `reached` | per link name, whether kept code or a root names it |
| **returns** | the refusal of an undefined reference, each written to the notes |

### ask

```mach
pub fun ask(c: *Context, name: Id[Name]) err[Fail]
```

ask the archives for the member that defines `name`, as a reference would,
without the link needing it: a name nothing defines stays undefined and
refuses nothing. the asked hook calls it

### offer

```mach
pub fun offer(c: *Context, name: Id[Name], library: Id[Name]) err[Fail]
```

offer `name`, which the shared library `library` defines, to the link. the
library hook calls it for each name a library input exports

### shared

```mach
pub fun shared(c: *Context, id: Id[Input]) res[bool, Fail]
```

whether the input `id` describes a shared library, offering each symbol it
exports under the library's loader name when it does: under the names it
resolves under, so a versioned reference finds its version and an
unversioned one only the default version. a library offering one name at
several versions offers each under its own versioned name

### loader

```mach
pub fun loader(inputs: *Inputs, names: *Interner, id: Id[Input]) res[Id[Name], Fail]
```

the name the loader knows the shared library `id` by: the one it states, or
when it states none, as an ELF library without a DT_SONAME, its file's name
when a search found it and the name it was given by otherwise

### linked_of

```mach
pub fun linked_of(r: *Resolved, name: Id[Name]) opt[*Linked]
```

the link's own definition of `name`, none when an input defines it or
nothing does

### linked_at

```mach
pub fun linked_at(r: *Resolved, name: Id[Name]) opt[Id[Linked]]
```

where the link's own definition of `name` lies among the names it defines,
none when an input defines it or nothing does

### sectioned

```mach
pub fun sectioned(r: *Resolved) bool
```

whether some name the link defines itself lies at an output section

### unplaced

```mach
pub fun unplaced(r: *Resolved, names: *Interner, landed: *Vector[bool], naming: opt[*Naming], notes: *Sink) err[Fail]
```

settle where each name the link defines at an output section lies: at its
row's place when `landed` marks the section, by the section's name id. a
name whose section no kept section is laid into is left undefined when only
weak references reach it, as the gABI resolves an undefined weak
reference. a strong reference to one takes the kind its row states or
`naming` gives the section's name, and layout binds it to an empty range
where that section would land. one neither gives a kind is refused, the
section named to `notes`, and the refusal leaves `r` as it was

### bound

```mach
pub fun bound(r: *Resolved, name: Id[Name]) opt[Won]
```

the winning definition of `name`, none when nothing defines it in an object

### import_of

```mach
pub fun import_of(r: *Resolved, name: Id[Name]) opt[Id[Import]]
```

the import of `name`, none for a name no shared library defines for the link

### confined

```mach
pub fun confined(r: *Resolved, name: Id[Name]) bool
```

whether an object's symbol of `name`, which nothing in the output defines,
binds it there, so no loader may bind it to another image's definition

### winning

```mach
pub fun winning(r: *Resolved, in: Id[Input], s: Id[Symbol]) opt[Won]
```

the winning definition of what the symbol `s` of the input `in` names, none
for a local symbol or a name nothing defines in an object

### beaten_by

```mach
pub fun beaten_by(r: *Resolved, inputs: *Inputs, id: Id[Input], s: Id[Symbol], e: Id[Entry]) opt[Id[Binding]]
```

the binding that beats the definition the symbol `s` of the input `id` makes
at the entry `e`, none when its name keeps that entry, by `s` or by another
name of it, or keeps none

| Parameter | |
| :--- | :--- |
| `r` | the resolution |
| `inputs` | the inputs the phase resolved |
| `id` | the input of the symbol |
| `s` | the symbol |
| `e` | the entry it defines |
| **returns** | the winning binding, none when the definition stands |

### keeps

```mach
pub fun keeps(r: *Resolved, in: Id[Input], s: *Section) bool
```

whether the section `s` of `in`, an input the phase resolved, is kept: it
is in no group or in a group whose copy was kept

### keeps_symbol

```mach
pub fun keeps_symbol(r: *Resolved, in: Id[Input], sym: *Symbol) bool
```

whether the symbol `sym` of `in`, an input the phase resolved, is kept: it
starts no atom copy, or one of a group whose copy was kept

### library

```mach
pub fun library(r: *Resolved, in: Id[Input]) bool
```

whether the input `in` is a shared library

### link_name

```mach
pub fun link_name(r: *Resolved, in: Id[Input], s: Id[Symbol]) opt[Id[Name]]
```

the link name the symbol `s` of the object input `in` resolves under, none
for a local symbol

### dnit

```mach
pub fun dnit(r: *Resolved) err[Fail]
```

release everything the resolution owns

| Parameter | |
| :--- | :--- |
| `r` | the resolution |
| **returns** | the first failure releasing its tables, after every one is released |

### lent_of

```mach
pub fun lent_of(r: *Resolved, id: Id[Input]) Lending
```

the library inputs whose exports the shared library `id` offers as its own,
the libraries it re-exports and theirs in turn

### module_of

```mach
pub fun module_of(r: *Resolved, name: Id[Name]) opt[Id[Name]]
```

the import module a claim names for the link name `name`, none for none

### unversioned

```mach
pub fun unversioned(names: *Interner, name: Id[Name]) opt[Id[Name]]
```

the base name of the link name `name`, which spells it without a version,
`name` itself for a link name of none, and none when the link holds no
such base name

### extend

```mach
pub fun extend(in: *In, out: *Resolved, first: usize, kept: bool) err[Fail]
```

resolve the inputs from `first` on, which a synthesizer made after resolution
had run, against the answers `out` already holds. the inputs before `first`
are not read again: each name's standing is rebuilt from its binding, so a
definition among the new inputs wins or loses against it by the same ranks,
and the bindings, imports, commons and undefined references are written
again, every earlier name keeping its place. archives are not searched
again, since a new input may not enlarge the link, so a strong reference
among them to a name nothing defines is an undefined reference like any
other. a new input holds no group, since its copy could displace one that
bindings already stand on. `in` supplies the inputs, names, kind and hooks.
`kept`: collection is over and the new inputs are kept whole, so every
undefined reference is judged now, else judge does once collection ran

### plain_name

```mach
pub fun plain_name(c: *Context, o: *Object, s: *Symbol) res[Id[Name], Fail]
```

the plain name hook: the link name of `s` is its own name

| Parameter | |
| :--- | :--- |
| `c` | the phase |
| `o` | the object holding the symbol |
| `s` | the symbol |
| **returns** | the name, interned in the link's names, or a refusal to intern it |

### no_record

```mach
pub fun no_record(c: *Context, id: Id[Import]) err[Fail]
```

the plain imported hook, which records nothing of an import

| Parameter | |
| :--- | :--- |
| `c` | the phase |
| `id` | the import |
| **returns** | never a failure |

### asks_none

```mach
pub fun asks_none(c: *Context) err[Fail]
```

the plain asked hook, which asks the link for no name

| Parameter | |
| :--- | :--- |
| `c` | the phase |
| **returns** | never a failure |

### loaded_member

```mach
pub fun loaded_member(r: *Resolved, id: Id[Input]) opt[*Member]
```

archive members append in increasing input order as pull loads each file

