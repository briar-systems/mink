[mink](../../README.md) / [link](../README.md) / [coff](README.md) / **supplied**

# mink.link.coff.supplied

the structures a PE loader reads through a data directory, which a CRT
input supplies under a name of its own

the loader reads the load configuration ("The Load Configuration Structure
(Image Only)") and the TLS directory ("The TLS Directory") through the
image's data directories, never through a reference, so no input refers to
either. each row names the structure as a CRT supplies it, bare and with the
C prefix of a machine whose symbols carry one, and the rows are the one
account of them: collection keeps the definition an input holds by either
spelling as a root of an image that imports (CALLS), and the link writes the
image's directory from that definition, or lays the structure itself where
no object input supplies it. a structure the writer reads from an input is a
row here, so collection never drops what the writer then looks for.

Source: [`src/link/coff/supplied.mach`](../../../../src/link/coff/supplied.mach)

Uses types from [`mink.link.collect`](../collect.md), [`mink.link.resolve`](../resolve.md).

| Type | | |
| :--- | :--- | :--- |
| [`Supplied`](#supplied) | `rec` | a structure the loader reads through a data directory |

| Functions | |
| :--- | :--- |
| [`spelling`](#spelling) | the name the structure `s` goes by on a machine whose C symbols carry `prefix`: its bare name where `prefix` is empty, and otherwise its prefixed one, which must spell the bare name behind `prefix` |
| [`name_of`](#name_of) | the link name of the structure `s` on a machine whose C symbols carry `prefix`, interned |
| [`supplied`](#supplied-1) | the definition of the structure `s` an object input holds on a machine whose C symbols carry `prefix`, as defined says |
| [`defined`](#defined) | the definition of the name `text` an object input of the link holds, none when only a library or the link itself defines it, or nothing does |
| [`defined_name`](#defined_name) | the definition of the link name `nm` an object input holds, as defined says |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `LOAD_CONFIG` | `Supplied` | `Supplied{...}` |  |
| `TLS_DIRECTORY` | `Supplied` | `Supplied{...}` |  |
| `CALLS` | `mink.link.collect.Calls` | `collect.Calls{...}` | every spelling of every supplied structure, each a root of an image that imports |

## Types

### Supplied

```mach
pub rec Supplied {
    bare:     Called;
    prefixed: Called;
}
```

a structure the loader reads through a data directory

| Field | Type | |
| :--- | :--- | :--- |
| `bare` | `Called` | the root under the name a CRT supplies it by |
| `prefixed` | `Called` | the root under that name behind the C prefix of a machine whose symbols carry one |

## Functions

### spelling

```mach
pub fun spelling(s: *Supplied, prefix: str) res[str, Fail]
```

the name the structure `s` goes by on a machine whose C symbols carry
`prefix`: its bare name where `prefix` is empty, and otherwise its prefixed
one, which must spell the bare name behind `prefix`

### name_of

```mach
pub fun name_of(names: *Interner, s: *Supplied, prefix: str) res[Id[Name], Fail]
```

the link name of the structure `s` on a machine whose C symbols carry
`prefix`, interned

### supplied

```mach
pub fun supplied(names: *Interner, resolved: *Resolved, s: *Supplied, prefix: str) res[opt[mink.link.resolve.Won], Fail]
```

the definition of the structure `s` an object input holds on a machine
whose C symbols carry `prefix`, as defined says

### defined

```mach
pub fun defined(names: *Interner, resolved: *Resolved, text: str) opt[mink.link.resolve.Won]
```

the definition of the name `text` an object input of the link holds, none
when only a library or the link itself defines it, or nothing does

### defined_name

```mach
pub fun defined_name(resolved: *Resolved, nm: Id[Name]) opt[mink.link.resolve.Won]
```

the definition of the link name `nm` an object input holds, as defined says

