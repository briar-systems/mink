[mink](../README.md) / [bytes](README.md) / **plan**

# mink.bytes.plan

a file layout every format writer sizes its output through

a writer places every region it will write in a Plan, seals it, allocates
exactly the sealed total once, and writes each region at the offset the plan
recorded. nothing after sealing recomputes an offset: sealing moves the
regions into a Layout, which has queries and no mutator. a region written
through a running cursor is closed against its planned end, so a measure pass
and a write pass that drift apart is a failure, never a corrupt file.

placement is checked and a refusal names its region. nothing is clamped.

Source: [`src/bytes/plan.mach`](../../../src/bytes/plan.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Region`](#region) | `rec` | label:   what the region is, for diagnostics section: the section that owns the region, when one does align:   the alignment the region was placed at offset:  where the region starts in the file size:    how many bytes the region holds |
| [`Plan`](#plan) | `rec` | regions: what has been placed, in order cursor:  the next unplaced offset limit:   the largest end any region may have sealed:  whether the plan was sealed |
| [`Layout`](#layout) | `rec` | a sealed plan: every offset is fixed |

| Functions | |
| :--- | :--- |
| [`init`](#init) | a plan of a format whose regions end at or before `limit` |
| [`place`](#place) | place a region at the next offset that satisfies `align`, the gap padding |
| [`place_at`](#place_at) | place a region at the stated `offset`, the gap padding |
| [`seal`](#seal) | fix every offset |
| [`cursor`](#cursor) | the next unplaced offset |
| [`dnit`](#dnit) | give back the regions of a plan that was never sealed |
| [`total`](#total) | the size of the laid out file |
| [`region_of`](#region_of) | the region `id` names |
| [`offset`](#offset) | where the region `id` starts in the file |
| [`size`](#size) | how many bytes the region `id` holds |
| [`end`](#end) | where the region `id` ends in the file |
| [`close`](#close) | a region written through a running cursor ends where it was planned to |
| [`close_size`](#close_size) | a region filled by a writer that reports the bytes it produced |
| [`layout_dnit`](#layout_dnit) | give back the regions of a layout |
| [`field_u32`](#field_u32) | `v` narrowed to a 32-bit field |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `LIMIT_32` | `u64` | `0xffff_ffff` | the largest size of a format with 32-bit offsets and sizes |
| `LIMIT_64` | `u64` | `0xffff_ffff_ffff_ffff` | the largest size a 64-bit format can carry |

## Types

### Region

```mach
pub rec Region {
    label:   str;
    section: opt[u32];
    align:   u64;
    offset:  u64;
    size:    u64;
}
```

label:   what the region is, for diagnostics
section: the section that owns the region, when one does
align:   the alignment the region was placed at
offset:  where the region starts in the file
size:    how many bytes the region holds

### Plan

```mach
pub rec Plan {
    regions: Table[Region];
    cursor:  u64;
    limit:   u64;
    sealed:  bool;
}
```

regions: what has been placed, in order
cursor:  the next unplaced offset
limit:   the largest end any region may have
sealed:  whether the plan was sealed

### Layout

```mach
pub rec Layout {
    regions: Table[Region];
    total:   u64;
}
```

a sealed plan: every offset is fixed

| Field | Type | |
| :--- | :--- | :--- |
| `regions` | `Table[Region]` | the placed regions, in order |
| `total` | `u64` | the size of the file |

## Functions

### init

```mach
pub fun init(a: *std.allocator.Allocator, limit: u64) Plan
```

a plan of a format whose regions end at or before `limit`

### place

```mach
pub fun place(p: *Plan, label: str, section: opt[u32], align: u64, size: u64) res[Id[Region], Fail]
```

place a region at the next offset that satisfies `align`, the gap padding

### place_at

```mach
pub fun place_at(p: *Plan, label: str, section: opt[u32], offset: u64, size: u64) res[Id[Region], Fail]
```

place a region at the stated `offset`, the gap padding. it may not start
before the end of the regions ahead of it

### seal

```mach
pub fun seal(p: *Plan) res[Layout, Fail]
```

fix every offset. the plan is spent and its regions are the layout's

### cursor

```mach
pub fun cursor(p: *Plan) u64
```

the next unplaced offset

### dnit

```mach
pub fun dnit(p: *Plan) err[Fail]
```

give back the regions of a plan that was never sealed. a sealed plan holds
none, so this gives back nothing

| Parameter | |
| :--- | :--- |
| `p` | the plan |
| **returns** | nothing, or the failure of a refused release |

### total

```mach
pub fun total(l: *Layout) u64
```

the size of the laid out file

| Parameter | |
| :--- | :--- |
| `l` | the layout |
| **returns** | the end of the last region placed, padding included |

### region_of

```mach
pub fun region_of(l: *Layout, id: Id[Region]) Region
```

the region `id` names

| Parameter | |
| :--- | :--- |
| `l` | the layout |
| `id` | a region placed in the plan sealed into `l` |
| **returns** | a copy of the region |

### offset

```mach
pub fun offset(l: *Layout, id: Id[Region]) u64
```

where the region `id` starts in the file

| Parameter | |
| :--- | :--- |
| `l` | the layout |
| `id` | a region placed in the plan sealed into `l` |
| **returns** | the region's file offset |

### size

```mach
pub fun size(l: *Layout, id: Id[Region]) u64
```

how many bytes the region `id` holds

| Parameter | |
| :--- | :--- |
| `l` | the layout |
| `id` | a region placed in the plan sealed into `l` |
| **returns** | the region's size |

### end

```mach
pub fun end(l: *Layout, id: Id[Region]) u64
```

where the region `id` ends in the file

| Parameter | |
| :--- | :--- |
| `l` | the layout |
| `id` | a region placed in the plan sealed into `l` |
| **returns** | the offset one past the region's last byte |

### close

```mach
pub fun close(l: *Layout, id: Id[Region], cursor: u64) err[Fail]
```

a region written through a running cursor ends where it was planned to

### close_size

```mach
pub fun close_size(l: *Layout, id: Id[Region], written: u64) err[Fail]
```

a region filled by a writer that reports the bytes it produced

### layout_dnit

```mach
pub fun layout_dnit(l: *Layout) err[Fail]
```

give back the regions of a layout

| Parameter | |
| :--- | :--- |
| `l` | the layout |
| **returns** | nothing, or the failure of a refused release |

### field_u32

```mach
pub fun field_u32(what: str, v: u64) res[u32, Fail]
```

`v` narrowed to a 32-bit field

| Parameter | |
| :--- | :--- |
| `what` | the field, named as the failure's record |
| `v` | the value |
| **returns** | the value as u32, or an overflow failure when it exceeds 32 bits |

