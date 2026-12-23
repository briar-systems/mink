[mink](../README.md) / [base](README.md) / **vectors**

# mink.base.vectors

growth over a std vector that fails as a Fail, for lists nothing names by id

a vector of plain values is a std vector, and bytes written out are a Sink.
every growth here refuses as `refused` with the allocator's error, and a
refused growth leaves the vector as it was.

Source: [`src/base/vectors.mach`](../../../src/base/vectors.mach)

| Functions | |
| :--- | :--- |
| [`reserve`](#reserve) | room for `n` more items without growing |
| [`push`](#push) | append `x` |
| [`insert`](#insert) | put `x` at index `at`, moving the items from there on up by one |
| [`remove`](#remove) | take out the item at index `at`, moving the items after it down by one |
| [`extend`](#extend) | append the `n` items at `p` |
| [`grow`](#grow) | append `n` zeroed items |
| [`truncate`](#truncate) | give back every item pushed since its length read `mark`, keeping the storage, so the vector holds what it held then |
| [`dnit`](#dnit) | give the storage back |

---

## Functions

### reserve

```mach
pub fun reserve[T](v: *Vector[T], n: usize) err[Fail]
```

room for `n` more items without growing

### push

```mach
pub fun push[T](v: *Vector[T], x: T) err[Fail]
```

append `x`

| Parameter | |
| :--- | :--- |
| `v` | the vector |
| `x` | the item, copied in |
| **returns** | nothing, or the failure of a refused allocation |

### insert

```mach
pub fun insert[T](v: *Vector[T], at: usize, x: T) err[Fail]
```

put `x` at index `at`, moving the items from there on up by one

### remove

```mach
pub fun remove[T](v: *Vector[T], at: usize) err[Fail]
```

take out the item at index `at`, moving the items after it down by one

### extend

```mach
pub fun extend[T](v: *Vector[T], p: *T, n: usize) err[Fail]
```

append the `n` items at `p`

### grow

```mach
pub fun grow[T](v: *Vector[T], n: usize) err[Fail]
```

append `n` zeroed items. a vector that owns no storage yet takes it zeroed from
the allocator, so the pages of a large one no item is written to stay untouched

### truncate

```mach
pub fun truncate[T](v: *Vector[T], mark: usize)
```

give back every item pushed since its length read `mark`, keeping the
storage, so the vector holds what it held then. a mark at or above the
length leaves it unchanged

### dnit

```mach
pub fun dnit[T](v: *Vector[T]) err[Fail]
```

give the storage back. the vector is empty after, and releasing it again
gives back nothing. a refused release leaves the vector as it was

