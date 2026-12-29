[mink](../../README.md) / [link](../README.md) / [layout](README.md) / **order**

# mink.link.layout.order

contribution and image ordering under the selected format rules

Source: [`src/link/layout/order.mach`](../../../../src/link/layout/order.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Entry`](#entry) | `rec` | an input section in the order its output section takes it, `after` when its kind joins the output section behind the sections of its own kind |
| [`Rank`](#rank) | `rec` | an output section in image order |

| Functions | |
| :--- | :--- |
| [`same`](#same) | whether the `n` bytes at `a` equal those at `b` |
| [`source_file`](#source_file) | only formats that group contributions by file need an archive lookup |
| [`entry_order`](#entry_order) | the order of two entries of an output section |
| [`priority_of`](#priority_of) | the place the priority of section `s` gives it among its output section's under the format's rules `r`: its number where the format orders the tables by their numbers, and past every number for one that states none or where its name orders it |
| [`ordered`](#ordered) | the order of two unlike values, the first ahead when `less` |
| [`rank_order`](#rank_order) | the order of two output sections, field by field of their ranks |

---

## Types

### Entry

```mach
pub rec Entry {
    landing:  u32;
    merged:   u32;
    priority: u64;
    gather:   usize;
    opens:    u64;
    key:      *u8;
    key_len:  usize;
    align:    u64;
    after:    bool;
    lead:     u64;
    filed:    bool;
    archive:  u32;
    file:     Bytes;
}
```

an input section in the order its output section takes it, `after` when
its kind joins the output section behind the sections of its own kind.
`priority` orders a table of functions the loader runs among those of its
output section, a lower one first and one that states none behind every
one that does, as the gABI's arrays are ordered by their priority names.
`gather` puts it behind the output section's own sections where a row of the
rules' gathers laid it there, a later row's behind an earlier one's, and
`opens` is what the first section of such a row aligns to at least.
`key` orders it among the sections of its priority by the bytes of its
name past the rules' cut, nil for a name with no cut, which goes ahead of
every keyed one, an empty key too, as the PE format sorts contributions by
their whole object-section names, so .tls lies ahead of .tls$ (PE Format,
Grouped Sections). `filed` orders it among the sections of its key by the
file it came from, `archive` the input of that file's archive, or of the
file where it is no member, then `file` its member name, or the input's
name where it is no member, as the rules' by_file asks

### Rank

```mach
pub rec Rank {
    image:  u8;
    apart:  u8;
    own:    u32;
    empty:  u8;
    rank:   u32;
    stated: u8;
    chosen: u8;
    order:  u32;
    index:  u32;
}
```

an output section in image order

| Field | Type | |
| :--- | :--- | :--- |
| `image` | `u8` | 0 for a section a format's segment loads, 1 for a table's own segment, 2 for a section no segment loads |
| `apart` | `u8` | 1 for a section of a segment that takes no memory of the running image, which is laid after every section that does, so a segment the image runs with is never cut in two by one it does not |
| `own` | `u32` | the name of the segment an object gave the section of its own plus one, zero for a section of a segment of the format's, which is laid before it |
| `empty` | `u8` | 1 for a loaded section with no file bytes and no thread-local template, which is laid after every section with bytes so no file stores its zeros |
| `rank` | `u32` | its class's rank |
| `stated` | `u8` | 0 where a constraint states its order, which lays it first |
| `chosen` | `u8` | 1 where layout chose its region, which lays it after the sections the constraints place |
| `order` | `u32` | the order its constraint states |
| `index` | `u32` | the output section |

## Functions

### same

```mach
pub fun same(a: *u8, b: *u8, n: usize) bool
```

whether the `n` bytes at `a` equal those at `b`

### source_file

```mach
pub fun source_file(e: *Entry, rules: *Rules, o: *Object, s: *Section, inputs: *Inputs, r: *Resolved, id: Id[Input])
```

only formats that group contributions by file need an archive lookup

### entry_order

```mach
pub fun entry_order(a: *Entry, b: *Entry) i64
```

the order of two entries of an output section

### priority_of

```mach
pub fun priority_of(r: *Rules, s: *Section) res[u64, Fail]
```

the place the priority of section `s` gives it among its output section's
under the format's rules `r`: its number where the format orders the tables
by their numbers, and past every number for one that states none or where
its name orders it. a format with no such table refuses a priority

### ordered

```mach
pub fun ordered(less: bool) i64
```

the order of two unlike values, the first ahead when `less`

### rank_order

```mach
pub fun rank_order(a: *Rank, b: *Rank) i64
```

the order of two output sections, field by field of their ranks

