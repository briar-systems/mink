[mink](../README.md) / [model](README.md) / **claim**

# mink.model.claim

the link claims an object carries for whoever links it

a claim is a requirement of the object's link: a system library or a
framework by name, a local file by its path, or an import module a host
supplies by its name, with the kind a library
named must be, whether the image loads it when no live import references
it, the versions of a shared library where the producer states them, and
the symbols it provides, each with whether the producer knows it as code or
as data. a producer states them with a writer, one call per requirement,
and the writer adds them to the object as one section named `.mink.claims`
of the metadata kind, flagged excluded, so every image leaves it out and a
format carries it as it carries any section the link drops. its bytes are
the same on every format: a sequence of records, each a version byte, the
form, the kind and the inclusion as one byte each, the name as a ULEB128
length and its bytes, a byte that is one where the versions follow, the
current and the compatibility version each as a ULEB128, then the number of
symbols as a ULEB128 and each symbol as its sort byte, a length and its
bytes. each record states its version, so sections a linker concatenated
read as one sequence. no record relies on an address, so the section
carries no relocation.

Source: [`src/model/claim.mach`](../../../src/model/claim.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Form`](#form) | `tag` | what a claim names |
| [`LibraryKind`](#librarykind) | `tag` | the one kind a library a claim names by name must be, with no fallback |
| [`Sort`](#sort) | `tag` | what the producer knows a symbol a claim provides to be |
| [`Provided`](#provided) | `rec` | a symbol a claim provides |
| [`Claim`](#claim) | `rec` | form:         what it names name:         the library's or framework's name, or the file's path kind:         the kind a library or framework must be, none for a local               file, whose contents state its kind, and for a module |
| [`Writer`](#writer) | `rec` | what states an object's claims until they are added to it |
| [`Records`](#records) | `rec` | the records of one claims section, read in order |

| Functions | |
| :--- | :--- |
| [`writer`](#writer-1) | a writer of the claims of `o` |
| [`add`](#add) | state the claim `c` |
| [`finish`](#finish) | add the claims `w` states to its object as one section, nothing for none, and give back what `w` holds |
| [`holds`](#holds) | whether the section `s` of `o` holds claims |
| [`records`](#records-1) | the records of the claims section `s` of `o`, refused for a zero fill of a nonzero size, which holds no bytes to read |
| [`next`](#next) | read the next claim of `rs` into `out`, its symbols held in `symbols`, which is emptied first and whose names they borrow, as the name and the record do, from the section's bytes, until either is next written |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `NAME` | `str` | `".mink.claims"` | the name of the section that holds an object's claims, on every format |
| `VERSION` | `u8` | `2` | the record version this module writes and reads |

## Types

### Form

```mach
pub tag Form: u8 {
    system;
    framework;
    local;
    module;
}
```

what a claim names

| Case | Payload | |
| :--- | :--- | :--- |
| `system` |  | a library, found by its name in the library directories |
| `framework` |  | a framework, found by its name in the framework directories |
| `local` |  | a file, at its path |
| `module` |  | an import module the image's host supplies, by its name, from which each symbol the claim provides is imported, as a wasm module imports a function from the module its import names |

### LibraryKind

```mach
pub tag LibraryKind: u8 {
    shared;
    static;
}
```

the one kind a library a claim names by name must be, with no fallback

### Sort

```mach
pub tag Sort: u8 {
    unstated;
    code;
    data;
}
```

what the producer knows a symbol a claim provides to be

| Case | Payload | |
| :--- | :--- | :--- |
| `unstated` |  | nothing, as of a name a manifest attributes for an archive |
| `code` |  | a function |
| `data` |  | a variable |

### Provided

```mach
pub rec Provided {
    name: View;
    sort: Sort;
}
```

a symbol a claim provides

| Field | Type | |
| :--- | :--- | :--- |
| `name` | `View` | its link name, as the object names it |
| `sort` | `Sort` | what the producer knows it to be |

### Claim

```mach
pub rec Claim {
    form:         Form;
    name:         View;
    kind:         opt[LibraryKind];
    referenced:   bool;
    versions:     opt[Versions];
    symbols:      *Provided;
    symbol_count: usize;
    record:       View;
}
```

form:         what it names
name:         the library's or framework's name, or the file's path
kind:         the kind a library or framework must be, none for a local
              file, whose contents state its kind, and for a module. a producer stating none
              for a library claims a shared one
referenced:   the image loads the library only when a live import
              references it, rather than whether or not one does
versions:     the versions of a shared library, as a Mach-O load command
              names them, none where the producer states none
symbols:      the symbols it provides
symbol_count: how many
record:       the bytes of the record a claim was read from, which name it
              whole, empty for a claim a producer states

### Writer

```mach
pub rec Writer {
    o:     *Object;
    out:   Sink;
    count: usize;
}
```

what states an object's claims until they are added to it

| Field | Type | |
| :--- | :--- | :--- |
| `o` | `*Object` | the object they are added to |
| `out` | `Sink` | the records written so far |
| `count` | `usize` | how many |

### Records

```mach
pub rec Records {
    r:     Reader;
    index: u64;
}
```

the records of one claims section, read in order

| Field | Type | |
| :--- | :--- | :--- |
| `r` | `Reader` | what is left to read |
| `index` | `u64` | the next claim's index in the section |

## Functions

### writer

```mach
pub fun writer(o: *Object) Writer
```

a writer of the claims of `o`

### add

```mach
pub fun add(w: *Writer, c: *Claim) err[Fail]
```

state the claim `c`. a name or symbol that is empty or holds a NUL is
refused, as is a kind or versions stated for a local file or a module. a refusal
leaves `w` as it was

### finish

```mach
pub fun finish(w: *Writer) err[Fail]
```

add the claims `w` states to its object as one section, nothing for none,
and give back what `w` holds. an object that holds a claims section already
is refused and left as it was

### holds

```mach
pub fun holds(o: *Object, s: *Section) bool
```

whether the section `s` of `o` holds claims

### records

```mach
pub fun records(o: *Object, s: *Section) res[Records, Fail]
```

the records of the claims section `s` of `o`, refused for a zero fill of
a nonzero size, which holds no bytes to read

### next

```mach
pub fun next(rs: *Records, out: *Claim, symbols: *Vector[Provided]) res[bool, Fail]
```

read the next claim of `rs` into `out`, its symbols held in `symbols`,
which is emptied first and whose names they borrow, as the name and the
record do, from the section's bytes, until either is next written. false at
the end. a record cut short, of an unknown form, kind, inclusion or sort, of
a kind or versions its form takes none of, or whose name or a symbol is
empty or holds a NUL, is refused, as is a record of a later version

