[mink](../README.md) / [base](README.md) / **index**

# mink.base.index

the sorted indexes every catalog and relocation set is looked up through

an index is an array of pointers to the rows themselves, sorted by a key the
comparator reads from each row, so no key and no position is copied out of a
row. lookups are std's binary search over it. a catalog's index is static
and written beside its rows, and `verify` proves it sorted, free of a key
twice and complete: every row once. a set of rows that is itself data is
indexed when it is registered, into a table the registry owns, and `seal`
sorts it and finds a key two rows share. a key that two rows share is refused
when the index is made, so a lookup never depends on row order.

Source: [`src/base/index.mach`](../../../src/base/index.mach)

| Functions | |
| :--- | :--- |
| [`find`](#find) | the row of `at` that `probe` orders equal to under `cmp`, by binary search |
| [`seal`](#seal) | sort the `len` rows at `at` under `cmp`, returning a row that orders equal to the one before it, none when every key is distinct |
| [`verify`](#verify) | whether the static index `at` of `len` entries is strictly ascending under `cmp` and holds each of the `count` rows at `rows` once |

---

## Functions

### find

```mach
pub fun find[T](at: **T, len: usize, probe: *T, cmp: fun(**T, **T) i64) opt[*T]
```

the row of `at` that `probe` orders equal to under `cmp`, by binary search.
`probe` is a row with only the fields `cmp` reads set

### seal

```mach
pub fun seal[T](at: **T, len: usize, cmp: fun(**T, **T) i64) opt[*T]
```

sort the `len` rows at `at` under `cmp`, returning a row that orders equal to
the one before it, none when every key is distinct

### verify

```mach
pub fun verify[T](at: **T, len: usize, rows: **T, count: usize, cmp: fun(**T, **T) i64) err[Fail]
```

whether the static index `at` of `len` entries is strictly ascending under
`cmp` and holds each of the `count` rows at `rows` once

