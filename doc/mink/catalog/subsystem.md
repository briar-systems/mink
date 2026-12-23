[mink](../README.md) / [catalog](README.md) / **subsystem**

# mink.catalog.subsystem

the PE image subsystems

a subsystem is what a PE image's optional header says runs it. each is one
row keyed by its name, spelled as the linkers' subsystem option spells it,
with the number the header holds. a target states one by its row, and a host
names its default by the same row.

Source: [`src/catalog/subsystem.mach`](../../../src/catalog/subsystem.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Subsystem`](#subsystem) | `rec` | name:   its spelling number: the optional header's Subsystem value |

| Functions | |
| :--- | :--- |
| [`count`](#count) | how many subsystem rows the catalog holds |
| [`at`](#at) | the `index`th subsystem row |
| [`by_name`](#by_name) | the subsystem named `name` |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `NATIVE` | `Subsystem` | `Subsystem{...}` | a driver or native process, which takes no subsystem |
| `WINDOWS` | `Subsystem` | `Subsystem{...}` | a Windows graphical program |
| `CONSOLE` | `Subsystem` | `Subsystem{...}` | a Windows console program |
| `POSIX` | `Subsystem` | `Subsystem{...}` | a POSIX console program |
| `EFI_APPLICATION` | `Subsystem` | `Subsystem{...}` | an EFI application |
| `EFI_BOOT_SERVICE_DRIVER` | `Subsystem` | `Subsystem{...}` | an EFI driver with boot services |
| `EFI_RUNTIME_DRIVER` | `Subsystem` | `Subsystem{...}` | an EFI driver with run-time services |
| `EFI_ROM` | `Subsystem` | `Subsystem{...}` | an EFI ROM image |
| `XBOX` | `Subsystem` | `Subsystem{...}` | an Xbox program |
| `BOOT_APPLICATION` | `Subsystem` | `Subsystem{...}` | a Windows boot application |

## Types

### Subsystem

```mach
pub rec Subsystem {
    name:   str;
    number: u16;
}
```

name:   its spelling
number: the optional header's Subsystem value

## Functions

### count

```mach
pub fun count() usize
```

how many subsystem rows the catalog holds

| Parameter | |
| :--- | :--- |
| **returns** | the row count, for a walk with `at` |

### at

```mach
pub fun at(index: usize) *Subsystem
```

the `index`th subsystem row

| Parameter | |
| :--- | :--- |
| `index` | the row's place, below `count` |
| **returns** | the row |

### by_name

```mach
pub fun by_name(name: str) res[*Subsystem, Fail]
```

the subsystem named `name`

