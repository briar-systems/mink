[mink](../../README.md) / [catalog](../README.md) / [arch](README.md) / **list**

# mink.catalog.arch.list

every architecture of the catalog, and the lookups that read them

the one place the rows are enumerated. a new architecture is a family
file's row and its lines here.

Source: [`src/catalog/arch/list.mach`](../../../../src/catalog/arch/list.mach)

| Functions | |
| :--- | :--- |
| [`count`](#count) | how many architecture rows the catalog holds |
| [`at`](#at) | the `index`th architecture row |
| [`by_name`](#by_name) | the architecture row named `name` |
| [`member`](#member) | whether `a` is a row of this catalog |
| [`by_code`](#by_code) | the one row whose code in the format of `s` names what `s` states |
| [`hybrid_by_code`](#hybrid_by_code) | the hybrid whose code is what `s` states, none for a code no hybrid has |
| [`axis_by_name`](#axis_by_name) | the trait axis named `name` |

---

## Functions

### count

```mach
pub fun count() usize
```

how many architecture rows the catalog holds

| Parameter | |
| :--- | :--- |
| **returns** | the row count, for a walk with `at` |

### at

```mach
pub fun at(index: usize) *Arch
```

the `index`th architecture row

| Parameter | |
| :--- | :--- |
| `index` | the row's place, below `count` |
| **returns** | the row |

### by_name

```mach
pub fun by_name(name: str) res[*Arch, Fail]
```

the architecture row named `name`

| Parameter | |
| :--- | :--- |
| `name` | the row's spelling |
| **returns** | the row, or an unsupported failure when no row has the name |

### member

```mach
pub fun member(a: *Arch) bool
```

whether `a` is a row of this catalog

### by_code

```mach
pub fun by_code(s: *Stated) res[*Arch, Fail]
```

the one row whose code in the format of `s` names what `s` states. no row is
refused as unsupported, and two rows naming it as a defect of the catalog,
so a match never depends on row order

### hybrid_by_code

```mach
pub fun hybrid_by_code(s: *Stated) opt[*Hybrid]
```

the hybrid whose code is what `s` states, none for a code no hybrid has

### axis_by_name

```mach
pub fun axis_by_name(name: str) res[*Axis, Fail]
```

the trait axis named `name`

