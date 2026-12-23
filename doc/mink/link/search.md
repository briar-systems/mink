[mink](../README.md) / [link](README.md) / **search**

# mink.link.search

a link's inputs as its caller names them

a link names each input as a file at a path, as a library or a framework by
name, or as a source it holds in memory, in link order, each library with
whether the image loads it when no live import references it, and whether
its name is searched for shared or static first or for one kind alone. a
name is looked for
through the search the catalog states for the link's system, environment
and architecture, in the directories the link adds, then in the system's
directories under the sysroot. the naming states the steps of the search
for each preference, and each step tries every directory before the next
begins: one for each of its files in order, or one for the files of each
single-number major version present, the highest first. a file the loader
loads is tried only for an output kind that imports, and is taken only
when it is a shared library for the link's architecture, a container with
such a member for it, an archive whose members state no architecture, as
an import library is, or, for a file of a plain name, a linker script.
any other candidate is skipped, and an archive is skipped only when its
model states another architecture. a library a shared library the search
entered re-exports is looked for by its install name where no library
entered has it: its text stub beside it under the sysroot, then the file
itself, then a file of its name in each library directory, the stub
first. one so found enters as a library the image loads only when a
reference binds to it, since the link binds what it offers through the
library re-exporting it, and its own re-exports are followed in turn. one
found nowhere is left to the link, which offers nothing for it.
a search for one kind walks the order that kind comes first in, the
catalog's one statement of the files of a name, and takes a file by what its
contents are, never by how it is spelled. a shared library is a file a link
binds against, an archive holding any member its format says is bound
against, as an import library is, or a linker script naming any file that is
one. a static library is an object, any other archive, or any other script
that names a file. a script's entries are found as reading it finds them and
are sorted by the same rule, those inside AS_NEEDED and scripts it names
included, and one found nowhere is refused as reading it refuses it, since
what the script is cannot be told without it. a script naming no file is
neither kind. a file of the other kind or of neither is
skipped, leaves nothing held, and the rest of the search goes on, since
another directory may hold the kind asked for under the same name. no file
of the other kind is ever taken: a search that takes nothing is refused,
naming every such file to the notes and telling a wrong kind from a miss in
its text. a file for another architecture counts as absent, as does an
archive whose members are for one. a linker script
answers the name that found it, so its `-l<name>` entries are searched by the
preference of the kind asked for, whether reading or sorting it, and are not
held to the kind.
a file no format reads is read as a GNU linker script where the naming says
the system's linker reads them: its GROUP and INPUT entries enter in order,
as the script is included, and those inside AS_NEEDED only when referenced.
OUTPUT_FORMAT names nothing the link needs, since every file an entry names
is checked for the link's architecture as it is read, and any other command
is refused naming it. an entry `-l<name>` is a library by name, an absolute
path lies under the sysroot when the script does, and a relative one is
looked for in the working directory, then in the library directories. a
name or an entry found nowhere is refused naming it, with every directory
searched written to the link's notes. every file the search reads enters
with its absolute path, from which the link takes the directory a runtime
search path names.
a link claim an input states is found as the request it states is, a
library by its kind alone with no fallback and a local file by its path, and
the re-exports of what it enters are followed in turn. a framework a claim
names is looked for only in the framework directories the link is given,
never the system's, and one none of them holds is told to the link, which
makes it from the claim. the claims of one form, kind, inclusion and name
are found once.
every file the search enters is listed once in what it found, by its
identity, with whether a search found it and whether it is the file a
request named by its path, so the caller knows every file the link read.

Source: [`src/link/search.mach`](../../../src/link/search.mach)

Uses types from [`mink.catalog.os`](../catalog/os.md).

| Type | | |
| :--- | :--- | :--- |
| [`Kept`](#kept) | `rec` | room for one name the failure of a link borrows, zero terminated |
| [`Read`](#read) | `rec` | a file the link read |
| [`Found`](#found) | `rec` | what a link's search made and loaded, which the sources it hands the link point into, and the names of the failure the link returns, which outlive the link's state |
| [`Finding`](#finding) | `rec` | a search under way: what resolves a link's requests to sources and finds what the inputs' link claims name while the link runs |

| Functions | |
| :--- | :--- |
| [`hold`](#hold) | the failure `f` a link returns, every name it borrows copied into `found`, so it borrows nothing the link frees and holds until `found` is released or holds the next |
| [`init`](#init) | an empty found set, before any search |
| [`dnit`](#dnit) | give back every file loaded and every path made, reporting the first refusal |
| [`finding_init`](#finding_init) | open a search at `c` for the link `o` states through the formats of `g`, what it makes held in `f` and the directories a refused search tried written to `notes` |
| [`find`](#find) | resolve the `count` requests at `requests` in order to the sources they name, appended to the search's resolved sources, and follow the re-exports of what they enter |
| [`claimant`](#claimant) | what finds the files the inputs' link claims name through the search `c`, for as long as it is open |
| [`finding_dnit`](#finding_dnit) | give back what the search holds beside what it found, reporting the first refusal |

---

## Types

### Kept

```mach
pub rec Kept {
    bytes: [NAME_ROOM]u8;
}
```

room for one name the failure of a link borrows, zero terminated

### Read

```mach
pub rec Read {
    path:      str;
    searched:  bool;
    requested: bool;
}
```

a file the link read

| Field | Type | |
| :--- | :--- | :--- |
| `path` | `str` | its identity, as the input set knows it |
| `searched` | `bool` | a search found it |
| `requested` | `bool` | it is the file a request named by its path |

### Found

```mach
pub rec Found {
    a:       *std.allocator.Allocator;
    paths:   Vector[str];
    loaded:  Vector[Loaded];
    read:    Vector[Read];
    file:    Kept;
    record:  Kept;
    subject: Kept;
    given:   Kept;
}
```

what a link's search made and loaded, which the sources it hands the link
point into, and the names of the failure the link returns, which outlive
the link's state

| Field | Type | |
| :--- | :--- | :--- |
| `a` | `*std.allocator.Allocator` | the allocator everything it holds lives in |
| `paths` | `Vector[str]` | the paths and names it made, each a zero after it |
| `loaded` | `Vector[Loaded]` | the files it loaded |
| `read` | `Vector[Read]` | each file it entered, once |
| `file` | `Kept` | the file the link's failure names |
| `record` | `Kept` | the record it names |
| `subject` | `Kept` | the subject it names |
| `given` | `Kept` | the text its refused value was given as |

### Finding

```mach
pub rec Finding {
    found:    *Found;
    registry: *Registry;
    options:  *Options;
    notes:    *Sink;
    resolved: Vector[Source];
    sources:  *Vector[Source];
    search:   mink.catalog.os.Search;
    libdirs:  Vector[str];
    fwdirs:   Vector[str];
    given:    Vector[str];
    listed:   bool;
    depth:    usize;
    prefer:   Prefer;
    cwd:      str;
    follow:   Following;
    claims:   Interner;
    unheld:   Vector[bool];
    entered:  Interner;
    load:     Load;
}
```

a search under way: what resolves a link's requests to sources and finds
what the inputs' link claims name while the link runs. it stays where it
is opened until it is closed, as the claimant and its own sources point
into it

| Field | Type | |
| :--- | :--- | :--- |
| `found` | `*Found` | where what the search makes is held |
| `registry` | `*Registry` | the formats a file is sniffed and converted through |
| `options` | `*Options` | the link's options, borrowed while the search is open |
| `notes` | `*Sink` | where the directories a refused search tried are written |
| `resolved` | `Vector[Source]` | the sources the requests resolve to, in link order |
| `sources` | `*Vector[Source]` | where the request being resolved appends its sources: resolved, or what a claim gives |
| `search` | `mink.catalog.os.Search` | where the target's host finds a library or a framework by name |
| `libdirs` | `Vector[str]` | the directories a library is searched in, in order, once listed |
| `fwdirs` | `Vector[str]` | the directories a framework a request names is searched in, in order, once listed: those the link is given, then the system's |
| `given` | `Vector[str]` | the framework directories the link is given, where a framework a claim names is searched, in order, once listed |
| `listed` | `bool` | whether they are |
| `depth` | `usize` | how many linker scripts the one being read lies inside |
| `prefer` | `Prefer` | which files a linker script's `-l<name>` entries are searched for first, as the request being resolved states |
| `cwd` | `str` | the working directory a relative path lies in, once read |
| `follow` | `Following` | what the following of re-exports knows, across the requests and the claims the link finds |
| `claims` | `Interner` | each claim found, by its form, kind, inclusion and name |
| `unheld` | `Vector[bool]` | per claim, a framework no given directory holds |
| `entered` | `Interner` | the identity of each file entered, parallel to what it found |
| `load` | `Load` | when the image loads what the request being resolved names, eager for every file a claim, a directive or a re-export names |

## Functions

### hold

```mach
pub fun hold(found: *Found, f: Fail) Fail
```

the failure `f` a link returns, every name it borrows copied into `found`,
so it borrows nothing the link frees and holds until `found` is released or
holds the next. what its refused value accepts is read from rows the
link's caller owns

### init

```mach
pub fun init(a: *std.allocator.Allocator) Found
```

an empty found set, before any search

| Parameter | |
| :--- | :--- |
| `a` | the allocator what the search makes and loads lives in |
| **returns** | the set, owned by the caller and released with dnit once the link and any failure it returned are done with |

### dnit

```mach
pub fun dnit(f: *Found) err[Fail]
```

give back every file loaded and every path made, reporting the first
refusal

### finding_init

```mach
pub fun finding_init(c: *Finding, f: *Found, g: *Registry, o: *Options, notes: *Sink)
```

open a search at `c` for the link `o` states through the formats of `g`,
what it makes held in `f` and the directories a refused search tried
written to `notes`. the search is given back by finding_dnit

### find

```mach
pub fun find(c: *Finding, requests: *Request, count: usize) err[Fail]
```

resolve the `count` requests at `requests` in order to the sources they
name, appended to the search's resolved sources, and follow the re-exports
of what they enter. the file a request names by its path is listed as
requested

### claimant

```mach
pub fun claimant(c: *Finding) Claimant
```

what finds the files the inputs' link claims name through the search `c`,
for as long as it is open

### finding_dnit

```mach
pub fun finding_dnit(c: *Finding) err[Fail]
```

give back what the search holds beside what it found, reporting the first
refusal

