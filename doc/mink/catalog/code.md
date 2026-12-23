[mink](../README.md) / [catalog](README.md) / **code**

# mink.catalog.code

the code models

a code model is how far code reaches the address of a symbol, as a psABI
names it, such as x86-64's small or risc-v's medany. whether an image is
position independent is its output kind's, never a code model. each is one
row in its family's file, and a host lists the rows a target on it may pick
and the one it takes when it names none. a consumer keys what it makes of a
code model by its row, never by its name.

Source: [`src/catalog/code.mach`](../../../src/catalog/code.mach)

| Type | | |
| :--- | :--- | :--- |
| [`CodeModel`](#codemodel) | `rec` | name:   its spelling, which a target names it by source: the document and section that state it reach:  where code under it reaches a symbol, which bounds where an image         linked at its address may lie |
| [`Reach`](#reach) | `tag` | where code under a code model reaches a symbol |
| [`Window`](#window) | `rec` | the addresses an absolute code model forms, read signed at the address width, from low to high inclusive |
| [`Taken`](#taken) | `tag` | the code model a target takes when it names none |
| [`Offered`](#offered) | `rec` | the code models a host offers a target |

| Functions | |
| :--- | :--- |
| [`unreached`](#unreached) | the first address of a span of bytes at an address width that a model does not reach, none where it reaches all of it, as an image linked there needs: a model that reaches a symbol by its distance reaches any, an absolute one those its window holds |
| [`named`](#named) | the row of `o` named `name`, none when `o` lists none of that name |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `NONE` | `Offered` | `Offered{...}` | what a host with no code models offers |

## Types

### CodeModel

```mach
pub rec CodeModel {
    name:   str;
    source: str;
    reach:  Reach;
}
```

name:   its spelling, which a target names it by
source: the document and section that state it
reach:  where code under it reaches a symbol, which bounds where an image
        linked at its address may lie

### Reach

```mach
pub tag Reach: u8 {
    near;
    absolute: Window;
}
```

where code under a code model reaches a symbol

| Case | Payload | |
| :--- | :--- | :--- |
| `near` |  | within the model's distance of the code, wherever the image lies |
| `absolute` | `Window` | at an address the model's immediates form, within a window |

### Window

```mach
pub rec Window {
    low:  i64;
    high: i64;
}
```

the addresses an absolute code model forms, read signed at the address
width, from low to high inclusive. a window as wide as the address space
reaches every address of it

### Taken

```mach
pub tag Taken: u8 {
    unstated;
    none;
    row: *CodeModel;
}
```

the code model a target takes when it names none

| Case | Payload | |
| :--- | :--- | :--- |
| `unstated` |  | the row states nothing, a defect of the catalog |
| `none` |  | none, as the host has no code models |
| `row` | `*CodeModel` | this row |

### Offered

```mach
pub rec Offered {
    rows:    **CodeModel;
    count:   usize;
    default: Taken;
}
```

the code models a host offers a target

| Field | Type | |
| :--- | :--- | :--- |
| `rows` | `**CodeModel` | the rows a target may name, borrowed static data |
| `count` | `usize` | how many |
| `default` | `Taken` | the code model a target takes when it names none |

## Functions

### unreached

```mach
pub fun unreached(m: *CodeModel, width: u32, address: u64, size: u64) opt[u64]
```

the first address of a span of bytes at an address width that a model does
not reach, none where it reaches all of it, as an image linked there needs:
a model that reaches a symbol by its distance reaches any, an absolute one
those its window holds

### named

```mach
pub fun named(o: *Offered, name: str) opt[*CodeModel]
```

the row of `o` named `name`, none when `o` lists none of that name

