[mink](../README.md) / [base](README.md) / **intern**

# mink.base.intern

interns byte strings to stable ids, one id per distinct name

a refused allocation is a failure and leaves the interner as it was, never
an empty name.

Source: [`src/base/intern.mach`](../../../src/base/intern.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Name`](#name) | `rec` | where a name's bytes sit in the store, and their hash |
| [`Interner`](#interner) | `rec` | bytes: every name's bytes, end to end names: each name, indexed by its id slots: the open-addressed index, each slot an id plus one, zero when empty |

| Functions | |
| :--- | :--- |
| [`init`](#init) | an empty interner that allocates through `a` |
| [`count`](#count) | how many distinct names the interner holds |
| [`intern`](#intern) | the id of the `n` bytes at `p`, interning them when new |
| [`intern_str`](#intern_str) | the id of the nul-terminated string `s`, interning it when new, as `intern` does |
| [`find`](#find) | the id of the `n` bytes at `p`, none when they were never interned |
| [`bytes_of`](#bytes_of) | the bytes of `id`, valid until the next intern |
| [`truncate`](#truncate) | give back every name interned since `count` read `mark`, so the interner holds what it held then |
| [`dnit`](#dnit) | give every table and vector back, reporting the first refusal |

---

## Types

### Name

```mach
pub rec Name {
    start: usize;
    len:   usize;
    hash:  u64;
}
```

where a name's bytes sit in the store, and their hash

### Interner

```mach
pub rec Interner {
    bytes: Vector[u8];
    names: Table[Name];
    slots: Vector[u32];
}
```

bytes: every name's bytes, end to end
names: each name, indexed by its id
slots: the open-addressed index, each slot an id plus one, zero when empty

## Functions

### init

```mach
pub fun init(a: *std.allocator.Allocator) Interner
```

an empty interner that allocates through `a`

| Parameter | |
| :--- | :--- |
| `a` | the allocator every table and vector of the interner uses, borrowed |
| **returns** | the interner, owned by the caller and given back with `dnit` |

### count

```mach
pub fun count(i: *Interner) usize
```

how many distinct names the interner holds

| Parameter | |
| :--- | :--- |
| `i` | the interner |
| **returns** | the number of names, which is also the next id |

### intern

```mach
pub fun intern(i: *Interner, p: *u8, n: usize) res[Id[Name], Fail]
```

the id of the `n` bytes at `p`, interning them when new

### intern_str

```mach
pub fun intern_str(i: *Interner, s: str) res[Id[Name], Fail]
```

the id of the nul-terminated string `s`, interning it when new, as `intern`
does

| Parameter | |
| :--- | :--- |
| `i` | the interner |
| `s` | the string, its bytes copied in without the nul |
| **returns** | the name's id, or an overflow failure past the id range or the failure of a refused allocation or release |

### find

```mach
pub fun find(i: *Interner, p: *u8, n: usize) opt[Id[Name]]
```

the id of the `n` bytes at `p`, none when they were never interned

### bytes_of

```mach
pub fun bytes_of(i: *Interner, id: Id[Name]) View
```

the bytes of `id`, valid until the next intern

### truncate

```mach
pub fun truncate(i: *Interner, mark: usize)
```

give back every name interned since `count` read `mark`, so the interner
holds what it held then. a mark at or above the count leaves it unchanged

### dnit

```mach
pub fun dnit(i: *Interner) err[Fail]
```

give every table and vector back, reporting the first refusal

