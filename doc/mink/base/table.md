[mink](../README.md) / [base](README.md) / **table**

# mink.base.table

the table of mink's linked records: a std vector of T indexed by a typed id

a Table holds records that other records name by id, sections, symbols,
relocations and rows alike. ids are issued by push and are only meaningful in
the table that issued them. a list nothing names by id is a std vector grown
through mink.base.vectors, and bytes written out are a Sink. a table is
released by dnit, and is empty after.

Source: [`src/base/table.mach`](../../../src/base/table.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Id`](#id) | `rec` | the index of a T in its table |
| [`Table`](#table) | `rec` | vec: the items, in id order |

| Functions | |
| :--- | :--- |
| [`init`](#init) | an empty table that allocates through `a` |
| [`nth`](#nth) | the id of the `index`th item, for a walk over 0 to count |
| [`count`](#count) | how many items the table holds |
| [`allocator`](#allocator) | the allocator the items live in |
| [`at`](#at) | the item `id` names |
| [`items`](#items) | the storage of every item, valid until the table next grows |
| [`reserve`](#reserve) | room for `n` more items without growing |
| [`push`](#push) | append `v` and issue its id |
| [`insert`](#insert) | put `v` at index `at`, moving the items from there on up by one, for a table kept in key order |
| [`remove`](#remove) | take out the item at index `at`, moving the items after it down by one, for a table kept in key order |
| [`extend`](#extend) | append the `n` items at `p`, returning the id of the first |
| [`grow`](#grow) | append `n` zeroed items, returning the id of the first |
| [`truncate`](#truncate) | give back every item pushed since `count` read `mark`, keeping the storage, so the table holds what it held then |
| [`clear`](#clear) | drop every item and keep the storage |
| [`dnit`](#dnit) | give the storage back |

---

## Types

### Id

```mach
pub rec Id[T] {
    index: u32;
}
```

the index of a T in its table

### Table

```mach
pub rec Table[T] {
    vec: Vector[T];
}
```

vec: the items, in id order

## Functions

### init

```mach
pub fun init[T](a: *std.allocator.Allocator) Table[T]
```

an empty table that allocates through `a`

| Parameter | |
| :--- | :--- |
| `a` | the allocator the items live in, borrowed |
| **returns** | the table, owned by the caller and given back with `dnit` |

### nth

```mach
pub fun nth[T](index: usize) Id[T]
```

the id of the `index`th item, for a walk over 0 to count

### count

```mach
pub fun count[T](t: *Table[T]) usize
```

how many items the table holds

| Parameter | |
| :--- | :--- |
| `t` | the table |
| **returns** | the number of items, the id `push` issues next |

### allocator

```mach
pub fun allocator[T](t: *Table[T]) *std.allocator.Allocator
```

the allocator the items live in

### at

```mach
pub fun at[T](t: *Table[T], id: Id[T]) *T
```

the item `id` names. `id` was issued by this table

### items

```mach
pub fun items[T](t: *Table[T]) *T
```

the storage of every item, valid until the table next grows

### reserve

```mach
pub fun reserve[T](t: *Table[T], n: usize) err[Fail]
```

room for `n` more items without growing

### push

```mach
pub fun push[T](t: *Table[T], v: T) res[Id[T], Fail]
```

append `v` and issue its id

| Parameter | |
| :--- | :--- |
| `t` | the table |
| `v` | the item, copied in |
| **returns** | the new item's id, or an overflow failure past the id range or the failure of a refused allocation |

### insert

```mach
pub fun insert[T](t: *Table[T], at: usize, v: T) err[Fail]
```

put `v` at index `at`, moving the items from there on up by one, for a
table kept in key order. ids of the moved items name other items after

### remove

```mach
pub fun remove[T](t: *Table[T], at: usize) err[Fail]
```

take out the item at index `at`, moving the items after it down by one, for
a table kept in key order. ids of the moved items name other items after

### extend

```mach
pub fun extend[T](t: *Table[T], p: *T, n: usize) res[Id[T], Fail]
```

append the `n` items at `p`, returning the id of the first

### grow

```mach
pub fun grow[T](t: *Table[T], n: usize) res[Id[T], Fail]
```

append `n` zeroed items, returning the id of the first

### truncate

```mach
pub fun truncate[T](t: *Table[T], mark: usize)
```

give back every item pushed since `count` read `mark`, keeping the storage,
so the table holds what it held then. a mark at or above the count leaves
it unchanged

### clear

```mach
pub fun clear[T](t: *Table[T])
```

drop every item and keep the storage

### dnit

```mach
pub fun dnit[T](t: *Table[T]) err[Fail]
```

give the storage back. the table is empty after, and releasing it again
gives back nothing. a refused release leaves the table as it was

