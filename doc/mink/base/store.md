[mink](../README.md) / [base](README.md) / **store**

# mink.base.store

the bytes a model holds

a model holds bytes one way: borrowed from an input that outlives it, or
owned in its store. owned bytes are named by their place in the store, so
they stay valid as the store grows.

Source: [`src/base/store.mach`](../../../src/base/store.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Bytes`](#bytes) | `def` | bytes borrowed from an input |
| [`Span`](#span) | `rec` | bytes in a store |
| [`Held`](#held) | `tag` | bytes a model holds |
| [`Why`](#why) | `tag` | why bytes are held raw |
| [`Raw`](#raw) | `rec` | bytes held as they were read, and why |
| [`Store`](#store) | `rec` | the bytes a model owns, end to end |

| Functions | |
| :--- | :--- |
| [`why_name`](#why_name) | the word a reason is printed as |
| [`init`](#init) | an empty store that allocates through `a` |
| [`reserve`](#reserve) | room for `n` more bytes without growing |
| [`own`](#own) | a copy of the `n` bytes at `p` the store owns |
| [`bytes`](#bytes-1) | the bytes of `h` |
| [`base`](#base) | where the store's owned bytes begin, valid until it next owns bytes |
| [`at`](#at) | the bytes of `h` when the owned bytes of whoever holds it begin at `base`, as a store's or a table of bytes' do |
| [`size`](#size) | how many bytes the store owns, a mark `truncate` gives back to |
| [`truncate`](#truncate) | give back the bytes owned since `size` read `mark`, so the store holds what it held then |
| [`dnit`](#dnit) | give the store's bytes back |

---

## Types

### Bytes

```mach
pub def Bytes: View
```

bytes borrowed from an input

### Span

```mach
pub rec Span {
    start: usize;
    len:   usize;
}
```

bytes in a store

### Held

```mach
pub tag Held: u8 {
    borrowed: Bytes;
    owned:    Span;
}
```

bytes a model holds

| Case | Payload | |
| :--- | :--- | :--- |
| `borrowed` | `Bytes` | bytes of an input |
| `owned` | `Span` | bytes in the model's store |

### Why

```mach
pub tag Why: u8 {
    opaque;
    unsupported;
    irreproducible;
}
```

why bytes are held raw

| Case | Payload | |
| :--- | :--- | :--- |
| `opaque` |  | no codec decodes bytes of this kind |
| `unsupported` |  | a codec declined bytes of a kind it decodes |
| `irreproducible` |  | a codec decoded them, but its entries do not encode back to these bytes |

### Raw

```mach
pub rec Raw {
    bytes: Held;
    why:   Why;
}
```

bytes held as they were read, and why

### Store

```mach
pub rec Store {
    bytes: Vector[u8];
}
```

the bytes a model owns, end to end

| Field | Type | |
| :--- | :--- | :--- |
| `bytes` | `Vector[u8]` | every owned byte, each run named by its Span |

## Functions

### why_name

```mach
pub fun why_name(w: *Why) str
```

the word a reason is printed as

### init

```mach
pub fun init(a: *std.allocator.Allocator) Store
```

an empty store that allocates through `a`

| Parameter | |
| :--- | :--- |
| `a` | the allocator the bytes live in, borrowed |
| **returns** | the store, owned by the caller and given back with `dnit` |

### reserve

```mach
pub fun reserve(s: *Store, n: usize) err[Fail]
```

room for `n` more bytes without growing

### own

```mach
pub fun own(s: *Store, p: *u8, n: usize) res[Held, Fail]
```

a copy of the `n` bytes at `p` the store owns

### bytes

```mach
pub fun bytes(s: *Store, h: *Held) Bytes
```

the bytes of `h`. owned bytes stay valid until the store next owns bytes

### base

```mach
pub fun base(s: *Store) *u8
```

where the store's owned bytes begin, valid until it next owns bytes

### at

```mach
pub fun at(base: *u8, h: *Held) Bytes
```

the bytes of `h` when the owned bytes of whoever holds it begin at `base`,
as a store's or a table of bytes' do

### size

```mach
pub fun size(s: *Store) usize
```

how many bytes the store owns, a mark `truncate` gives back to

### truncate

```mach
pub fun truncate(s: *Store, mark: usize)
```

give back the bytes owned since `size` read `mark`, so the store holds what
it held then. a mark at or above the size leaves it unchanged

### dnit

```mach
pub fun dnit(s: *Store) err[Fail]
```

give the store's bytes back. a refused release leaves the store as it was

| Parameter | |
| :--- | :--- |
| `s` | the store |
| **returns** | nothing, or the failure of a refused release |

