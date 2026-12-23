[mink](../README.md) / [base](README.md) / **rule**

# mink.base.rule

rule tables: rows a table selects among by capability masks

a row asks of each of its axes that a capability set hold every capability
the axis needs and none it denies. the rows of one table are pairwise
disjoint, so at most one row holds for any input and the order rows are
written in carries no meaning. two rows overlap when, on every axis, neither
denies what either of them needs, since some set then holds both. a refusal of
an overlapping pair names the first pair by the order rows are written in,
both rows of it.

a table a lookup runs on per input looks its rows up through an `Index`,
built once from the rows by `index`. the index is a tree of key bits, each
node reading the capability that splits its rows most evenly, chosen from
the rows alone, and a lookup follows the input's bits down to one bucket.
two rows that can both hold share the bucket of every input holding both,
so building the index proves the rows disjoint by checking pairs within
buckets only. `disjoint` checks every pair, for a table nothing looks up per
input and for a test that proves a table disjoint without its index.

Source: [`src/base/rule.mach`](../../../src/base/rule.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Axis`](#axis) | `rec` | what one axis of a row asks of a capability set: every capability of `need` and none of `deny` |
| [`Bit`](#bit) | `rec` | one capability of one axis an index keys its rows on |
| [`Split`](#split) | `rec` | a node that reads one key bit |
| [`Bucket`](#bucket) | `rec` | a node no key bit splits further: the rows from start up to end of entries |
| [`Node`](#node) | `tag` | a node of an index |
| [`Index`](#index) | `rec` | the rows of a disjoint table as a tree of key bits |

| Functions | |
| :--- | :--- |
| [`holds`](#holds) | whether the capability set `c` holds every capability `x` needs and none it denies |
| [`meets`](#meets) | whether some capability set holds both `a` and `b`, so what either needs neither denies |
| [`disjoint`](#disjoint) | refuse the `count` rows from `rows` when two of them can both hold, naming the first of the pair as the record and the second as the subject |
| [`index`](#index-1) | index the `count` rows from `rows` of the table named `table_name`, each with `axes` axes, refusing two rows that can both hold and rows that leave a bucket past its ceiling |
| [`find`](#find) | the place of the one row of `rows`, as indexed by `x`, whose every axis holds the capability set `caps` holds at that axis's place |
| [`dnit`](#dnit) | give back the nodes and entries of `x` |
| [`rows_meet`](#rows_meet) | whether some input holds both rows `p` and `q`, each with `axes` axes |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `NEVER` | `Axis` | `Axis{...}` | an axis no capability set holds, as it needs every capability and denies every one |

## Types

### Axis

```mach
pub rec Axis {
    need: u64;
    deny: u64;
}
```

what one axis of a row asks of a capability set: every capability of `need`
and none of `deny`. a zero axis holds for any set

### Bit

```mach
pub rec Bit {
    axis: usize;
    mask: u64;
}
```

one capability of one axis an index keys its rows on

### Split

```mach
pub rec Split {
    bit:     Bit;
    without: u32;
    with:    u32;
}
```

a node that reads one key bit

| Field | Type | |
| :--- | :--- | :--- |
| `bit` | `Bit` | the capability it reads |
| `without` | `u32` | the node an input lacking it reads next |
| `with` | `u32` | the node an input holding it reads next |

### Bucket

```mach
pub rec Bucket {
    start: u32;
    end:   u32;
}
```

a node no key bit splits further: the rows from start up to end of entries

### Node

```mach
pub tag Node: u8 {
    split:  Split;
    bucket: Bucket;
}
```

a node of an index

| Case | Payload | |
| :--- | :--- | :--- |
| `split` | `Split` | a node that reads one key bit and goes on to one of two nodes |
| `bucket` | `Bucket` | a node that ends a lookup at a run of entries |

### Index

```mach
pub rec Index {
    nodes:   Table[Node];
    entries: Vector[u32];
    root:    u32;
}
```

the rows of a disjoint table as a tree of key bits. a bucket holds every row
an input reaching it may hold, in the order the table writes them

| Field | Type | |
| :--- | :--- | :--- |
| `nodes` | `Table[Node]` | the nodes, every split after the nodes it reads next |
| `entries` | `Vector[u32]` | each bucket's rows by index |
| `root` | `u32` | the node a lookup reads first |

## Functions

### holds

```mach
pub fun holds(x: *Axis, c: u64) bool
```

whether the capability set `c` holds every capability `x` needs and none it
denies

### meets

```mach
pub fun meets(a: *Axis, b: *Axis) bool
```

whether some capability set holds both `a` and `b`, so what either needs
neither denies

### disjoint

```mach
pub fun disjoint[R](rows: *R, count: usize, meet: fun(*R, *R) bool, name: fun(*R) str) err[Fail]
```

refuse the `count` rows from `rows` when two of them can both hold, naming
the first of the pair as the record and the second as the subject

| Parameter | |
| :--- | :--- |
| `meet` | whether some input holds both rows, by `meets` on every axis |
| `name` | a row's name |

### index

```mach
pub fun index[R](a: *std.allocator.Allocator, table_name: str, rows: *R, count: usize, axes: usize, axis: fun(*R, usize) *Axis, name: fun(*R) str) res[Index, Fail]
```

index the `count` rows from `rows` of the table named `table_name`, each
with `axes` axes, refusing two rows that can both hold and rows that leave a
bucket past its ceiling

| Parameter | |
| :--- | :--- |
| `axis` | the axis of a row by its place, 0 up to axes |
| `name` | a row's name |

### find

```mach
pub fun find[R](x: *Index, rows: *R, axes: usize, axis: fun(*R, usize) *Axis, caps: *u64) opt[usize]
```

the place of the one row of `rows`, as indexed by `x`, whose every axis
holds the capability set `caps` holds at that axis's place

### dnit

```mach
pub fun dnit(x: *Index) err[Fail]
```

give back the nodes and entries of `x`

| Parameter | |
| :--- | :--- |
| `x` | the index |
| **returns** | nothing, or the first refused release |

### rows_meet

```mach
pub fun rows_meet[R](p: *R, q: *R, axes: usize, axis: fun(*R, usize) *Axis) bool
```

whether some input holds both rows `p` and `q`, each with `axes` axes

