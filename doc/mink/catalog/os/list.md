[mink](../../README.md) / [catalog](../README.md) / [os](README.md) / **list**

# mink.catalog.os.list

every operating system of the catalog, and the lookups that read them

the one place the rows are enumerated. a new system is a system file's row
and its lines here.

Source: [`src/catalog/os/list.mach`](../../../../src/catalog/os/list.mach)

| Functions | |
| :--- | :--- |
| [`count`](#count) | how many system rows the catalog holds |
| [`at`](#at) | the `index`th system row |
| [`by_name`](#by_name) | the system row named `name` |
| [`env_count`](#env_count) | how many environments the catalog holds, over every system |
| [`env_at`](#env_at) | the `index`th environment |
| [`env_by_name`](#env_by_name) | the environment of `s` named `name` |

---

## Functions

### count

```mach
pub fun count() usize
```

how many system rows the catalog holds

| Parameter | |
| :--- | :--- |
| **returns** | the row count, for a walk with `at` |

### at

```mach
pub fun at(index: usize) *System
```

the `index`th system row

| Parameter | |
| :--- | :--- |
| `index` | the row's place, below `count` |
| **returns** | the row |

### by_name

```mach
pub fun by_name(name: str) res[*System, Fail]
```

the system row named `name`

| Parameter | |
| :--- | :--- |
| `name` | the system's spelling |
| **returns** | the row, or an unsupported failure when no system has the name |

### env_count

```mach
pub fun env_count() usize
```

how many environments the catalog holds, over every system

| Parameter | |
| :--- | :--- |
| **returns** | the environment count, for a walk with `env_at` |

### env_at

```mach
pub fun env_at(index: usize) *Env
```

the `index`th environment

| Parameter | |
| :--- | :--- |
| `index` | the environment's place, below `env_count` |
| **returns** | the environment |

### env_by_name

```mach
pub fun env_by_name(s: *System, name: str) res[*Env, Fail]
```

the environment of `s` named `name`

