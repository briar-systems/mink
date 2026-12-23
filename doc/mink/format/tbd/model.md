[mink](../../README.md) / [format](../README.md) / [tbd](README.md) / **model**

# mink.format.tbd.model

the model of a text-based dylib stub, as its documents state it

a text stub describes one library in its first document and, in the
documents after it, the libraries that one re-exports, each a document of
its own. a document states the library's install name, its versions and the
targets it is built for, and its lists, each list a set of targets and the
names it states for them: the libraries it re-exports, the symbols it
exports, the symbols it re-exports from other libraries and the symbols it
leaves undefined. a name is held as the file writes it, and which symbols
it stands for is the list's row. every name lives in the model's names.

Source: [`src/format/tbd/model.mach`](../../../../src/format/tbd/model.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Versions`](#versions) | `def` | the versions of the format the reader takes, as a bit each |
| [`Names`](#names) | `tag` | what the names of a list are |
| [`List`](#list) | `rec` | a key of a list section, and what the names under it stand for |
| [`Role`](#role) | `rec` | what a section of lists is to the library its document describes |
| [`Run`](#run) | `rec` | a run of a table's rows: the first and how many |
| [`Target`](#target) | `rec` | a target a document or a section names: its architecture and its platform, as the file spells them |
| [`Section`](#section) | `rec` | a section of lists: what it is to the library, its targets among the model's targets and its names among the model's entries |
| [`Entry`](#entry) | `rec` | one name a list states |
| [`Document`](#document) | `rec` | one document, the description of one library |
| [`Tbd`](#tbd) | `rec` | a whole text stub |

| Functions | |
| :--- | :--- |
| [`init`](#init) | an empty stub whose tables live in `a`, given back with dnit |
| [`dnit`](#dnit) | give everything the model owns back, reporting the first refusal |
| [`nth`](#nth) | the `k`th row of the run `r` of a table |
| [`document`](#document-1) | the document at index `i` in file order, unchecked |
| [`target`](#target-1) | the `k`th target of the run `r`, unchecked |
| [`section`](#section-1) | the `k`th section of the document `d`, unchecked |
| [`entry`](#entry-1) | the `k`th name of the section `s`, unchecked |
| [`names`](#names-1) | whether the version `v` of the format names what `of` is named in |
| [`list_of`](#list_of) | the list row named `key` in version `v`, none for a key no row names |
| [`role_of`](#role_of) | the role row named `key` in version `v`, none for a key no row names |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `V3` | `Versions` | `1` |  |
| `V4` | `Versions` | `2` |  |
| `BOTH` | `Versions` | `V3 \| V4` |  |
| `SYMBOLS` | `List` | `List{...}` | every list key of either version, as llvm's TextAPI reads them |
| `WEAK_SYMBOLS` | `List` | `List{...}` |  |
| `WEAK_DEF_SYMBOLS` | `List` | `List{...}` |  |
| `WEAK_REF_SYMBOLS` | `List` | `List{...}` |  |
| `THREAD_SYMBOLS` | `List` | `List{...}` |  |
| `OBJC_CLASSES` | `List` | `List{...}` |  |
| `OBJC_EH_TYPES` | `List` | `List{...}` |  |
| `OBJC_IVARS` | `List` | `List{...}` |  |
| `RE_EXPORTS` | `List` | `List{...}` |  |
| `LIBRARIES` | `List` | `List{...}` |  |
| `LIST_COUNT` | `usize` | `10` | every list above, in no order a reader depends on |
| `LISTS` | `[LIST_COUNT]*List` | `[LIST_COUNT]*List{...}` |  |
| `EXPORTS` | `Role` | `Role{...}` | the roles a section of lists takes |
| `REEXPORTS` | `Role` | `Role{...}` |  |
| `REEXPORTED_LIBRARIES` | `Role` | `Role{...}` |  |
| `UNDEFINEDS` | `Role` | `Role{...}` |  |
| `ROLE_COUNT` | `usize` | `4` | every role above |
| `ROLES` | `[ROLE_COUNT]*Role` | `[ROLE_COUNT]*Role{...}` |  |

## Types

### Versions

```mach
pub def Versions: u8
```

the versions of the format the reader takes, as a bit each

### Names

```mach
pub tag Names: u8 {
    libraries;
    symbols;
}
```

what the names of a list are

| Case | Payload | |
| :--- | :--- | :--- |
| `libraries` |  | install names of libraries the document re-exports |
| `symbols` |  | symbol names |

### List

```mach
pub rec List {
    key:      str;
    versions: Versions;
    names:    Names;
    prefixes: *str;
    count:    usize;
    weak:     bool;
    thread:   bool;
}
```

a key of a list section, and what the names under it stand for

| Field | Type | |
| :--- | :--- | :--- |
| `key` | `str` | the key, as the file writes it |
| `versions` | `Versions` | the versions of the format that name it |
| `names` | `Names` | what its names are |
| `prefixes` | `*str` | for symbols, the prefixes each name is spelled under, one symbol a prefix, as an Objective-C class names its class and its metaclass |
| `count` | `usize` | how many prefixes |
| `weak` | `bool` | the symbols are weak definitions |
| `thread` | `bool` | the symbols are thread-local variables |

### Role

```mach
pub rec Role {
    key:      str;
    versions: Versions;
    offers:   bool;
}
```

what a section of lists is to the library its document describes

| Field | Type | |
| :--- | :--- | :--- |
| `key` | `str` | the document's key that holds sections of the role |
| `versions` | `Versions` | the versions of the format that name it |
| `offers` | `bool` | the section's lists state names the library offers other images, as its exports and re-exports do, rather than what it needs |

### Run

```mach
pub rec Run {
    first: u32;
    count: u32;
}
```

a run of a table's rows: the first and how many

### Target

```mach
pub rec Target {
    arch:     Id[Name];
    platform: Id[Name];
}
```

a target a document or a section names: its architecture and its platform,
as the file spells them

### Section

```mach
pub rec Section {
    role:    *Role;
    targets: Run;
    entries: Run;
}
```

a section of lists: what it is to the library, its targets among the
model's targets and its names among the model's entries

### Entry

```mach
pub rec Entry {
    name: Id[Name];
    list: *List;
}
```

one name a list states

### Document

```mach
pub rec Document {
    version:  u32;
    install:  Id[Name];
    current:  u32;
    compat:   u32;
    targets:  Run;
    sections: Run;
}
```

one document, the description of one library

| Field | Type | |
| :--- | :--- | :--- |
| `version` | `u32` | the version of the format it is written in, 3 or 4 |
| `install` | `Id[Name]` | the library's install name |
| `current` | `u32` | its current version, packed as Mach-O packs a dylib version |
| `compat` | `u32` | its compatibility version, packed the same way |
| `targets` | `Run` | the targets it is built for, among the model's targets |
| `sections` | `Run` | its sections, among the model's sections |

### Tbd

```mach
pub rec Tbd {
    a:         *std.allocator.Allocator;
    names:     Interner;
    documents: Vector[Document];
    targets:   Vector[Target];
    sections:  Vector[Section];
    entries:   Vector[Entry];
}
```

a whole text stub

| Field | Type | |
| :--- | :--- | :--- |
| `a` | `*std.allocator.Allocator` | the allocator every table lives in |
| `names` | `Interner` | every name the documents state |
| `documents` | `Vector[Document]` | the documents in file order, the library the stub describes first |
| `targets` | `Vector[Target]` | every target the documents and sections name, run by run |
| `sections` | `Vector[Section]` | every section, run by document |
| `entries` | `Vector[Entry]` | every name of every list, run by section |

## Functions

### init

```mach
pub fun init(a: *std.allocator.Allocator) Tbd
```

an empty stub whose tables live in `a`, given back with dnit

| Parameter | |
| :--- | :--- |
| `a` | the allocator every table lives in |
| **returns** | the empty model |

### dnit

```mach
pub fun dnit(t: *Tbd) err[Fail]
```

give everything the model owns back, reporting the first refusal

| Parameter | |
| :--- | :--- |
| `t` | the model |
| **returns** | ok, or the first refusal of a table it gave back |

### nth

```mach
pub fun nth(r: Run, k: usize) usize
```

the `k`th row of the run `r` of a table

### document

```mach
pub fun document(t: *Tbd, i: usize) *Document
```

the document at index `i` in file order, unchecked

| Parameter | |
| :--- | :--- |
| `t` | the model |
| `i` | the document's index |
| **returns** | the document, valid until the model's documents grow |

### target

```mach
pub fun target(t: *Tbd, r: Run, k: usize) *Target
```

the `k`th target of the run `r`, unchecked

| Parameter | |
| :--- | :--- |
| `t` | the model |
| `r` | a run of the model's targets |
| `k` | the target's index within the run |
| **returns** | the target, valid until the model's targets grow |

### section

```mach
pub fun section(t: *Tbd, d: *Document, k: usize) *Section
```

the `k`th section of the document `d`, unchecked

| Parameter | |
| :--- | :--- |
| `t` | the model |
| `d` | the document |
| `k` | the section's index within the document |
| **returns** | the section, valid until the model's sections grow |

### entry

```mach
pub fun entry(t: *Tbd, s: *Section, k: usize) *Entry
```

the `k`th name of the section `s`, unchecked

| Parameter | |
| :--- | :--- |
| `t` | the model |
| `s` | the section |
| `k` | the name's index within the section |
| **returns** | the entry, valid until the model's entries grow |

### names

```mach
pub fun names(of: Versions, v: u32) bool
```

whether the version `v` of the format names what `of` is named in

### list_of

```mach
pub fun list_of(key: *u8, n: usize, v: u32) opt[*List]
```

the list row named `key` in version `v`, none for a key no row names

### role_of

```mach
pub fun role_of(key: *u8, n: usize, v: u32) opt[*Role]
```

the role row named `key` in version `v`, none for a key no row names

