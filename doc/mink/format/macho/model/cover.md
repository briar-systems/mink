[mink](../../../README.md) / [format](../../README.md) / [macho](../README.md) / [model](README.md) / **cover**

# mink.format.macho.model.cover

the stretches of a blob its fields cover

a codec holds a blob as fields, and gives back every byte only when the
fields cover every byte that is not zero. a blob that holds anything else is
refused rather than silently reshaped.

Source: [`src/format/macho/model/cover.mach`](../../../../../src/format/macho/model/cover.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Range`](#range) | `rec` | a stretch of a blob a field covers |
| [`Cover`](#cover) | `rec` | the stretches covered, in order of their start |

| Functions | |
| :--- | :--- |
| [`init`](#init) | an empty cover |
| [`dnit`](#dnit) | give back the ranges of a cover |
| [`settle`](#settle) | the cover given back after the work that used it, whose failure comes first |
| [`add`](#add) | `len` bytes at `start` are covered |
| [`check`](#check) | the blob the reader spans is its covered stretches and zeros, and no two stretches overlap |

---

## Types

### Range

```mach
pub rec Range {
    start: u64;
    end:   u64;
}
```

a stretch of a blob a field covers

| Field | Type | |
| :--- | :--- | :--- |
| `start` | `u64` | the first byte |
| `end` | `u64` | the byte after the last |

### Cover

```mach
pub rec Cover {
    ranges: Vector[Range];
}
```

the stretches covered, in order of their start

## Functions

### init

```mach
pub fun init(a: *std.allocator.Allocator) Cover
```

an empty cover

| Parameter | |
| :--- | :--- |
| `a` | the allocator the ranges grow in |
| **returns** | a cover of no stretches, which the caller gives back with dnit |

### dnit

```mach
pub fun dnit(c: *Cover) err[Fail]
```

give back the ranges of a cover

| Parameter | |
| :--- | :--- |
| `c` | the cover |
| **returns** | ok, or the failure of releasing the ranges |

### settle

```mach
pub fun settle(c: *Cover, work: err[Fail]) err[Fail]
```

the cover given back after the work that used it, whose failure comes first

### add

```mach
pub fun add(c: *Cover, at: Location, start: u64, len: u64) err[Fail]
```

`len` bytes at `start` are covered. a stretch of no bytes covers nothing

### check

```mach
pub fun check(c: *Cover, r: *Reader) err[Fail]
```

the blob the reader spans is its covered stretches and zeros, and no two
stretches overlap

