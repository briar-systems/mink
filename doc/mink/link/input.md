[mink](../README.md) / [link](README.md) / **input**

# mink.link.input

the inputs of a link: the one form a caller names them in, and the set the
link reads them into

a caller names every input as a request, in link order: a source it holds,
a file at a path, or a library or a framework found by name, which the
link's search resolves to sources.

every input a link reads is one entry here, in the order it entered: first
what the caller hands over, then what the link makes itself. an entry holds
a neutral object, borrowed from the caller or owned by the set, or a
container kept whole, and the format model it was read from when it was
read from bytes. the set owns every object and model it holds and gives them
back in one release.

a file is one input however many times and however it is named: the set
knows each file it read by its identity, its absolute path lexically
cleaned, and a file named again enters nothing. the image loads it always
when any naming asks for that, and otherwise as its first naming states. a
symbolic link is not followed, so a file named through one and by its own
path is two files to the set, as two hard links to it are.

the set holds the link's input rule, so gather and resolve, which append
to it, refuse what a link does not take: a neutral object enters when its
kind is one a link takes as an object, or one it binds against as a library
the object describes. every other kind is refused naming the input and the
kind.

Source: [`src/link/input.mach`](../../../src/link/input.mach)

Uses types from [`mink.format.contract`](../format/contract.md).

| Type | | |
| :--- | :--- | :--- |
| [`Given`](#given) | `rec` | a neutral object the caller built, as a compiler hands its output over in memory, borrowed for as long as the link lives |
| [`Include`](#include) | `tag` | whether the image loads a library no live import references |
| [`Load`](#load) | `tag` | when the image loads a library |
| [`Included`](#included) | `rec` | bytes of the caller's with what it states of the library they describe |
| [`Source`](#source) | `tag` | what the caller hands a link |
| [`Form`](#form) | `tag` | what a link names by name |
| [`Prefer`](#prefer) | `tag` | which files a library's name is searched for, by the steps the system's naming states |
| [`Wanted`](#wanted) | `rec` | a library or a framework a link names |
| [`File`](#file) | `rec` | a file a link names by its path |
| [`Request`](#request) | `tag` | one input of a link as its caller names it |
| [`Claimant`](#claimant) | `rec` | what finds the files a link claim names, as the caller finds what it names itself |
| [`Directed`](#directed) | `rec` | a library or framework a library directive names |
| [`Held`](#held) | `tag` | where an entry's object lives |
| [`Content`](#content) | `tag` | what an entry is |
| [`Input`](#input) | `rec` | name:     the input's name, for every failure content:  what it is model:    the format model it was read from, none for a given object or one           the link made searched: it was found by a search rather than named include:  whether the image loads the library it describes when nothing           references it path:     the absolute path of the file it was read from, or of the           container it is a member of, nil when it was read from no file load:     when the image loads the library it describes |
| [`Appended`](#appended) | `rec` | a run of entries one phase appended |
| [`Inputs`](#inputs) | `rec` | texts: the names of inputs the link made itself, each a copy the set owns files: the identity of each file the set read runs:  per file, the entries it gave |
| [`Totals`](#totals) | `rec` | how many records the objects of a set hold together, the sizes of the tables a link merges them into |

| Functions | |
| :--- | :--- |
| [`source_name`](#source_name) | the name the source `s` goes by: a given object's name, or the file its bytes were read from |
| [`init`](#init) | an empty set of inputs |
| [`identity`](#identity) | the identity of the file at the absolute path `path`, by which a link knows one file however it is named: the path lexically cleaned, which the caller owns |
| [`again`](#again) | whether the file at the absolute path `path` entered the set before |
| [`entered`](#entered) | note the entries of `run` as those the file at the absolute path `path` gave, which again then knows it by |
| [`text`](#text) | a copy of the bytes `v` with a terminator, which the set owns, to name an input the link makes itself |
| [`count`](#count) | the number of entries in the set |
| [`objects`](#objects) | the number of entries in the set that are objects, the containers left out |
| [`totals`](#totals-1) | the records of every object in the set, counted again at each call as a link adds objects of its own |
| [`at`](#at) | the entry `id` of the set |
| [`object_of`](#object_of) | the neutral object of `id`, nil for a container |
| [`admit`](#admit) | refuse the object `o` of the input `name` unless a link takes it: as an object when its kind declares OBJECT and it describes no library, or as a library it binds against when its kind declares BINDS and it describes one |
| [`borrow`](#borrow) | append the caller's object `g`, refusing one a link does not take |
| [`take`](#take) | append `o` as an input named `name`, the set owning it from now on, even when appending it is refused, as one a link does not take is |
| [`contain`](#contain) | append the container read into the set's model `m` as an input named `name` |
| [`keep`](#keep) | hold `m` for the life of the link, the set owning it from now on, even when holding it is refused |
| [`dnit`](#dnit) | give back every owned object and every model, reporting the first refusal |

---

## Types

### Given

```mach
pub rec Given {
    name:   str;
    object: *Object;
}
```

a neutral object the caller built, as a compiler hands its output over in
memory, borrowed for as long as the link lives

### Include

```mach
pub tag Include: u8 {
    unstated;
    always;
    referenced;
}
```

whether the image loads a library no live import references

| Case | Payload | |
| :--- | :--- | :--- |
| `unstated` |  | as the output format's linking row loads such a library |
| `always` |  | it loads it whether or not a live import references it |
| `referenced` |  | it loads it only when a live import references it |

### Load

```mach
pub tag Load: u8 {
    eager;
    delayed;
}
```

when the image loads a library

| Case | Payload | |
| :--- | :--- | :--- |
| `eager` |  | at start |
| `delayed` |  | on the first call into it, as the link's delayed names load, by each name the loader knows a library the input describes by: a library's own, and in a container each one its import members name. an input that describes no library, or a format whose images load none so, is refused |

### Included

```mach
pub rec Included {
    input:    mink.format.contract.Input;
    include:  Include;
    searched: bool;
    path:     str;
    load:     Load;
}
```

bytes of the caller's with what it states of the library they describe

| Field | Type | |
| :--- | :--- | :--- |
| `input` | `mink.format.contract.Input` | the bytes, as a source's bytes are |
| `include` | `Include` | whether the image loads the library when nothing references it |
| `searched` | `bool` | the caller found them by searching for a library rather than naming them |
| `path` | `str` | the absolute path of the file they are, from which the link takes the directory a runtime search path names, nil for bytes that are no file |
| `load` | `Load` | when the image loads the library they describe |

### Source

```mach
pub tag Source: u8 {
    object:   Given;
    bytes:    mink.format.contract.Input;
    included: Included;
}
```

what the caller hands a link

| Case | Payload | |
| :--- | :--- | :--- |
| `object` | `Given` | a neutral object, linked as it is |
| `bytes` | `mink.format.contract.Input` | the bytes of an object, an archive or a library the caller named, sniffed through the format registry, borrowed for as long as the link lives |
| `included` | `Included` | bytes as `bytes` holds them, with how the image includes the library they describe and whether a search found them |

### Form

```mach
pub tag Form: u8 {
    system;
    framework;
}
```

what a link names by name

| Case | Payload | |
| :--- | :--- | :--- |
| `system` |  | a library, looked for as the naming's files in the library directories |
| `framework` |  | a framework, looked for as the naming's bundle files in the framework directories |

### Prefer

```mach
pub tag Prefer: u8 {
    shared_first;
    static_first;
    shared_only;
    static_only;
}
```

which files a library's name is searched for, by the steps the system's
naming states

| Case | Payload | |
| :--- | :--- | :--- |
| `shared_first` |  | the shared library first, falling back to the archive, as the system's linker searches |
| `static_first` |  | the archive first, falling back to the shared library |
| `shared_only` |  | a shared library or a refusal |
| `static_only` |  | a static library or a refusal |

### Wanted

```mach
pub rec Wanted {
    form:    Form;
    name:    str;
    include: Include;
    prefer:  Prefer;
    load:    Load;
}
```

a library or a framework a link names

| Field | Type | |
| :--- | :--- | :--- |
| `form` | `Form` | which it is |
| `name` | `str` | its name, as `m` names libm and `Cocoa` the Cocoa framework |
| `include` | `Include` | whether the image loads it when no live import references it |
| `prefer` | `Prefer` | which files a library's name is searched for. a framework is found by its bundle whichever comes first, and one kind alone holds the bundle's file to that kind |
| `load` | `Load` | when the image loads the library the files found describe |

### File

```mach
pub rec File {
    path:    str;
    include: Include;
    load:    Load;
}
```

a file a link names by its path

| Field | Type | |
| :--- | :--- | :--- |
| `path` | `str` | the path, borrowed for as long as the link's refusal is reported |
| `include` | `Include` | whether the image loads the library the file describes when no live import references it |
| `load` | `Load` | when the image loads the library the file describes |

### Request

```mach
pub tag Request: u8 {
    source:  Source;
    file:    File;
    library: Wanted;
}
```

one input of a link as its caller names it

| Case | Payload | |
| :--- | :--- | :--- |
| `source` | `Source` | what the caller holds, linked as the source states |
| `file` | `File` | a file at a path |
| `library` | `Wanted` | a library or a framework found by name |

### Claimant

```mach
pub rec Claimant {
    context:  ptr;
    find:     fun(ptr, *Claim, *Vector[Source]) res[bool, Fail];
    directed: fun(ptr, *Directed, *Vector[Source]) err[Fail];
}
```

what finds the files a link claim names, as the caller finds what it names
itself

| Field | Type | |
| :--- | :--- | :--- |
| `context` | `ptr` | the caller's state, handed back to find |
| `find` | `fun(ptr, *Claim, *Vector[Source]) res[bool, Fail]` | append to `out` the sources of what the claim names, found as the caller finds a requirement it states, a library by the claim's kind alone with no fallback and a framework in the framework directories the link is given alone, nothing for a claim it has found before. true when it holds what the claim names, false for a framework none of those directories holds, answered alike for every claim of the same form, kind, inclusion and name. a library or a file it finds nothing for is refused |
| `directed` | `fun(ptr, *Directed, *Vector[Source]) err[Fail]` | append to `out` the sources of the library or framework a library directive names, nothing for one found before. a library is a file of its name in a library directory, as a directive may spell a file, else the library of that name of either kind, the shared first, and a framework is the framework of that name. the image loads either only when a live import references it. one found nowhere is refused naming it |

### Directed

```mach
pub rec Directed {
    framework: bool;
    name:      View;
}
```

a library or framework a library directive names

| Field | Type | |
| :--- | :--- | :--- |
| `framework` | `bool` | it names a framework rather than a library |
| `name` | `View` | the name as the directive spells it |

### Held

```mach
pub tag Held: u8 {
    borrowed: *Object;
    owned:    Id[Object];
}
```

where an entry's object lives

| Case | Payload | |
| :--- | :--- | :--- |
| `borrowed` | `*Object` | the caller's |
| `owned` | `Id[Object]` | in the set's objects |

### Content

```mach
pub tag Content: u8 {
    object: Held;
    container;
}
```

what an entry is

| Case | Payload | |
| :--- | :--- | :--- |
| `object` | `Held` | a neutral object, and where it lives |
| `container` |  | a container kept whole, its model the entry's, whose members resolve loads as the link needs them |

### Input

```mach
pub rec Input {
    name:     str;
    content:  Content;
    model:    opt[Id[Model]];
    searched: bool;
    include:  Include;
    path:     str;
    load:     Load;
}
```

name:     the input's name, for every failure
content:  what it is
model:    the format model it was read from, none for a given object or one
          the link made
searched: it was found by a search rather than named
include:  whether the image loads the library it describes when nothing
          references it
path:     the absolute path of the file it was read from, or of the
          container it is a member of, nil when it was read from no file
load:     when the image loads the library it describes

### Appended

```mach
pub rec Appended {
    first: usize;
    count: usize;
}
```

a run of entries one phase appended

### Inputs

```mach
pub rec Inputs {
    a:       *std.allocator.Allocator;
    entries: Table[Input];
    objects: Table[Object];
    models:  Table[Model];
    texts:   Vector[str];
    files:   Interner;
    runs:    Vector[Appended];
}
```

texts: the names of inputs the link made itself, each a copy the set owns
files: the identity of each file the set read
runs:  per file, the entries it gave

### Totals

```mach
pub rec Totals {
    sections: usize;
    symbols:  usize;
    relocs:   usize;
}
```

how many records the objects of a set hold together, the sizes of the tables
a link merges them into

| Field | Type | |
| :--- | :--- | :--- |
| `sections` | `usize` | their sections |
| `symbols` | `usize` | their symbols |
| `relocs` | `usize` | their relocations |

## Functions

### source_name

```mach
pub fun source_name(s: *Source) str
```

the name the source `s` goes by: a given object's name, or the file its
bytes were read from

### init

```mach
pub fun init(a: *std.allocator.Allocator) Inputs
```

an empty set of inputs

| Parameter | |
| :--- | :--- |
| `a` | the allocator the set takes everything it owns from |
| **returns** | the set, given back with dnit |

### identity

```mach
pub fun identity(a: *std.allocator.Allocator, path: str) res[str, Fail]
```

the identity of the file at the absolute path `path`, by which a link knows
one file however it is named: the path lexically cleaned, which the caller
owns

### again

```mach
pub fun again(s: *Inputs, path: str, include: Include, load: Load) res[bool, Fail]
```

whether the file at the absolute path `path` entered the set before. when
it did and `include` says always, each entry it gave loads always, and when
`load` says delayed, each loads on the first call into it

### entered

```mach
pub fun entered(s: *Inputs, path: str, run: Appended) err[Fail]
```

note the entries of `run` as those the file at the absolute path `path`
gave, which again then knows it by

### text

```mach
pub fun text(s: *Inputs, v: View) res[str, Fail]
```

a copy of the bytes `v` with a terminator, which the set owns, to name an
input the link makes itself

### count

```mach
pub fun count(s: *Inputs) usize
```

the number of entries in the set

| Parameter | |
| :--- | :--- |
| `s` | the set |
| **returns** | how many inputs entered it |

### objects

```mach
pub fun objects(s: *Inputs) usize
```

the number of entries in the set that are objects, the containers left out

| Parameter | |
| :--- | :--- |
| `s` | the set |
| **returns** | how many objects entered it, named, loaded from a container or made by the link |

### totals

```mach
pub fun totals(s: *Inputs) Totals
```

the records of every object in the set, counted again at each call as a link
adds objects of its own

### at

```mach
pub fun at(s: *Inputs, id: Id[Input]) *Input
```

the entry `id` of the set

| Parameter | |
| :--- | :--- |
| `s` | the set |
| `id` | an entry of the set |
| **returns** | the entry, which stays where it is until the set next appends one |

### object_of

```mach
pub fun object_of(s: *Inputs, id: Id[Input]) *Object
```

the neutral object of `id`, nil for a container. an owned object stays
where it is until the set next takes one

### admit

```mach
pub fun admit(name: str, o: *Object) err[Fail]
```

refuse the object `o` of the input `name` unless a link takes it: as an
object when its kind declares OBJECT and it describes no library, or as a
library it binds against when its kind declares BINDS and it describes one

### borrow

```mach
pub fun borrow(s: *Inputs, g: Given) res[Id[Input], Fail]
```

append the caller's object `g`, refusing one a link does not take

### take

```mach
pub fun take(s: *Inputs, name: str, o: Object, model: opt[Id[Model]]) res[Id[Input], Fail]
```

append `o` as an input named `name`, the set owning it from now on, even
when appending it is refused, as one a link does not take is

### contain

```mach
pub fun contain(s: *Inputs, name: str, m: Id[Model]) res[Id[Input], Fail]
```

append the container read into the set's model `m` as an input named `name`

### keep

```mach
pub fun keep(s: *Inputs, m: Model) res[Id[Model], Fail]
```

hold `m` for the life of the link, the set owning it from now on, even when
holding it is refused

### dnit

```mach
pub fun dnit(s: *Inputs) err[Fail]
```

give back every owned object and every model, reporting the first refusal

