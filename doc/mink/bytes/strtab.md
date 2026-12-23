[mink](../README.md) / [bytes](README.md) / **strtab**

# mink.bytes.strtab

the string table builder every format's name table is made with

names are collected and deduplicated, then finish lays them out with tail
merging: a name that is a suffix of another shares its bytes, as `bar` inside
`foobar`. whether the table starts with a NUL byte and what ends a name are
the format's, stated by its Convention. finish fixes every offset and the
size once, and write emits exactly that layout.

Source: [`src/bytes/strtab.mach`](../../../src/bytes/strtab.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Convention`](#convention) | `rec` | lead: whether the table starts with a NUL byte, which names the empty string term: the byte that ends every name |
| [`Strtab`](#strtab) | `rec` | conv:     the format's conventions names:    the distinct names, one id each order:    the names by reversed bytes, after finish offsets:  each name's offset in the table, by id, after finish size:     the size of the table, after finish finished: whether finish ran |

| Functions | |
| :--- | :--- |
| [`init`](#init) | an empty string table that allocates through `a` |
| [`add`](#add) | the id of the `n` bytes at `p`, equal names sharing one |
| [`add_str`](#add_str) | the id of the nul-terminated string `t`, as `add` does |
| [`finish`](#finish) | fix every offset and the size, merging each name that is a suffix of another |
| [`size`](#size) | the size of the table |
| [`offset`](#offset) | where `id` starts in the table |
| [`write`](#write) | append the table to `k` |
| [`dnit`](#dnit) | give every table back, reporting the first refusal |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `NUL` | `u8` | `0` | the terminator of a table of nul-terminated names |
| `NEWLINE` | `u8` | `10` | the terminator of a table that ends each name with a newline |

## Types

### Convention

```mach
pub rec Convention {
    lead: bool;
    term: u8;
}
```

lead: whether the table starts with a NUL byte, which names the empty string
term: the byte that ends every name

### Strtab

```mach
pub rec Strtab {
    conv:     Convention;
    names:    Interner;
    order:    Vector[Slot];
    offsets:  Vector[u64];
    size:     u64;
    finished: bool;
}
```

conv:     the format's conventions
names:    the distinct names, one id each
order:    the names by reversed bytes, after finish
offsets:  each name's offset in the table, by id, after finish
size:     the size of the table, after finish
finished: whether finish ran

## Functions

### init

```mach
pub fun init(a: *std.allocator.Allocator, conv: Convention) Strtab
```

an empty string table that allocates through `a`

| Parameter | |
| :--- | :--- |
| `a` | the allocator its tables live in, borrowed |
| `conv` | the format's conventions |
| **returns** | the table, owned by the caller and given back with `dnit` |

### add

```mach
pub fun add(s: *Strtab, p: *u8, n: usize) res[Id[Name], Fail]
```

the id of the `n` bytes at `p`, equal names sharing one. a name holding the
terminator cannot be told from two names and is malformed, and adding to a
finished table is a defect of the caller

### add_str

```mach
pub fun add_str(s: *Strtab, t: str) res[Id[Name], Fail]
```

the id of the nul-terminated string `t`, as `add` does

| Parameter | |
| :--- | :--- |
| `s` | the table, not yet finished |
| `t` | the name |
| **returns** | the name's id, or an internal failure when the table is finished, a malformed one when the name holds the terminator, an overflow failure past the id range, or the failure of a refused allocation or release |

### finish

```mach
pub fun finish(s: *Strtab) err[Fail]
```

fix every offset and the size, merging each name that is a suffix of another

### size

```mach
pub fun size(s: *Strtab) u64
```

the size of the table

### offset

```mach
pub fun offset(s: *Strtab, id: Id[Name]) u64
```

where `id` starts in the table. `id` was issued by this table, after finish

### write

```mach
pub fun write(s: *Strtab, k: *Sink) err[Fail]
```

append the table to `k`

### dnit

```mach
pub fun dnit(s: *Strtab) err[Fail]
```

give every table back, reporting the first refusal

