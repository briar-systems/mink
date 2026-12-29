[mink](../README.md) / [model](README.md) / **section**

# mink.model.section

the section kinds of the neutral model and the flags a section carries

a kind is the role a section plays, a row a format maps its own section
types and flags to, and names its use: whether a link lays the section out
as image content or takes it some other way. the linker reads what a row
declares and never which row it is.

Source: [`src/model/section.mach`](../../../src/model/section.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Flags`](#flags) | `def` |  |
| [`Roles`](#roles) | `def` |  |
| [`Use`](#use) | `rec` | what a link does with a section of a kind |
| [`Widths`](#widths) | `def` | the element sizes a kind is keyed by, bit w set for a size of w bytes |
| [`Equal`](#equal) | `tag` | what makes two entries of a kind equal |
| [`Entries`](#entries) | `rec` | how a section of mergeable entries is cut into entries, the rule its kind states, so a link merges a section by its kind and never by its format |
| [`Kind`](#kind) | `rec` | name:    the kind's spelling in a dump flags:   the flags a section of this kind starts with roles:   what the kind is to the linker use:     what a link does with a section of the kind widths:  the element sizes a section of the kind may hold, its entsize, for          a kind a format names from its element size as well, zero for a          kind keyed by none joins:   the kind whose output section a link lays a section of the kind          into, as merged strings are read-only data, nil for a kind whose          sections make their own entries: how a link cuts a section of the kind into the entries it merges,          nil for a kind whose sections a link places whole |
| [`Key`](#key) | `rec` | a kind and the element size a format names it by, zero for a kind keyed by none |
| [`Treats`](#treats) | `def` |  |
| [`Disposition`](#disposition) | `rec` | how garbage collection treats a section, a row a format chooses for each section it converts |

| Functions | |
| :--- | :--- |
| [`keyed`](#keyed) | whether a format names a section of kind `k` from its element size as well |
| [`takes`](#takes) | whether `entsize` is an element size kind `k` takes |
| [`key_of`](#key_of) | the key a section of kind `k` and element size `entsize` is named by |
| [`order`](#order) | how key `a` orders against key `b`: by kind name, then by element size |
| [`joined`](#joined) | the kind whose output section a section of kind `k` joins |
| [`merged`](#merged) | the keyed kind a section of `flags` and element size `entsize` is, none when no keyed kind starts with those flags and takes that size |
| [`key_count`](#key_count) | how many keys the kinds have: one per kind keyed by no size, and one per size of a keyed kind |
| [`key_at`](#key_at) | the key at `index` of key_count, the kinds in catalog order and a keyed kind's sizes ascending |
| [`count`](#count) | how many kinds there are |
| [`at`](#at) | the kind at `index`, below count |
| [`by_name`](#by_name) | the kind spelled `name` |
| [`treats`](#treats-1) | whether `d` asks every treatment of `t` |
| [`has`](#has) | whether `k` plays every role of `r` |
| [`describes`](#describes) | whether a section of the kind only describes code: its references keep nothing alive and mark no place in the sections they name |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `MAX_ALIGN_LOG` | `u64` | `30` | the largest alignment a reader takes from an input, as a power of two and in bytes: the largest page a supported architecture maps, past which no loader places anything and padding alone runs to gigabytes |
| `MAX_ALIGN` | `u64` | `1 << MAX_ALIGN_LOG` |  |
| `ALLOC` | `Flags` | `0x1` | occupies memory in the image |
| `WRITE` | `Flags` | `0x2` | writable at run time |
| `EXEC` | `Flags` | `0x4` | holds code |
| `RETAIN` | `Flags` | `0x8` | kept by garbage collection whether referenced or not |
| `MERGE` | `Flags` | `0x10` | equal entries of the section's entry size may be merged |
| `STRINGS` | `Flags` | `0x20` | entries are NUL-terminated strings |
| `TLS` | `Flags` | `0x40` | thread-local storage |
| `EXCLUDE` | `Flags` | `0x80` | left out of a final link's image whatever reaches it, and kept with this flag by a relocatable one |
| `SUPPORT` | `Flags` | `0x100` | an atom of it is kept by garbage collection while something it refers to is, whether or not anything refers to the atom |
| `BITS` | `Roles` | `0x1` | carries bytes in the file, rather than only a zero-fill size |
| `RELRO` | `Roles` | `0x2` | read only once relocations are applied at load |
| `UNWIND` | `Roles` | `0x4` | call frame or unwind tables |
| `DEBUG` | `Roles` | `0x8` | debugging information |
| `NOTE` | `Roles` | `0x10` | a system note |
| `INIT` | `Roles` | `0x20` | a table of functions run before the entry |
| `FINI` | `Roles` | `0x40` | a table of functions run at exit |
| `PREINIT` | `Roles` | `0x80` | a table of functions run before any shared object's initializers |
| `THREAD` | `Roles` | `0x100` | a table of functions the loader runs as each thread starts and exits |
| `RUNTIME` | `Roles` | `0x200` | a table of functions a language runtime runs, which it walks between bounds it lays around the table itself |
| `CONTENT` | `Use` | `Use{...}` |  |
| `IDENTIFICATION` | `Use` | `Use{...}` | NUL-terminated strings naming the tools that made the object, merged so the image holds each distinct one once |
| `STACK` | `Use` | `Use{...}` | what the stack must allow, stated by the section's flags: an executable stack by EXEC |
| `CONSUMED_UNWIND` | `Use` | `Use{...}` | records the link reads to build the image's own unwind table, such as Mach-O compact unwind, cut into one record per function described |
| `RESOURCES` | `Use` | `Use{...}` | a resource directory tree and the data its leaves name, which the link reads to build the image's one resource tree, as COFF .rsrc sections hold |
| `STRING_ENTRIES` | `Entries` | `Entries{...}` | strings of elements, each ending with its first element that is all zero |
| `CONSTANT_ENTRIES` | `Entries` | `Entries{...}` | constants of one element each |
| `POINTER_ENTRIES` | `Entries` | `Entries{...}` | pointers of one element each, equal when they point at the same target |
| `TEXT` | `Kind` | `Kind{...}` |  |
| `RODATA` | `Kind` | `Kind{...}` |  |
| `DATA` | `Kind` | `Kind{...}` |  |
| `RELRO_DATA` | `Kind` | `Kind{...}` |  |
| `BSS` | `Kind` | `Kind{...}` |  |
| `TLS_DATA` | `Kind` | `Kind{...}` |  |
| `TLS_BSS` | `Kind` | `Kind{...}` |  |
| `INIT_ARRAY` | `Kind` | `Kind{...}` |  |
| `FINI_ARRAY` | `Kind` | `Kind{...}` |  |
| `PREINIT_ARRAY` | `Kind` | `Kind{...}` |  |
| `THREAD_CALLBACKS` | `Kind` | `Kind{...}` | loaded read-only pointers to the functions the PE loader runs as each thread starts and exits, which the image's TLS directory names as one array between bounds read-only data holds, so they lay into read-only data |
| `RUNTIME_FUNCTIONS` | `Kind` | `Kind{...}` | loaded read-only pointers to the functions a language runtime runs at start or exit, which it walks between bounds of its own and nothing refers to, as the C runtime walks its C initializers, pre-terminators, terminators and thread-local initializers, so they lay into read-only data |
| `STACK_TRACE` | `Kind` | `Kind{...}` | loaded read-only records a stack tracer walks frames by, as SFrame's, of a form of their own that a link neither reads nor merges, so they lay into read-only data |
| `UNWIND_INFO` | `Kind` | `Kind{...}` |  |
| `NOTE_INFO` | `Kind` | `Kind{...}` |  |
| `DEBUG_INFO` | `Kind` | `Kind{...}` |  |
| `METADATA` | `Kind` | `Kind{...}` | bytes no image loads and no rule above names, such as a wasm custom section |
| `COMMENT_STRINGS` | `Kind` | `Kind{...}` |  |
| `STACK_NOTE` | `Kind` | `Kind{...}` |  |
| `UNWIND_RECORDS` | `Kind` | `Kind{...}` |  |
| `RESOURCE_TREE` | `Kind` | `Kind{...}` | a resource directory tree, or the resource data its leaves name, which the link merges into the image's one tree rather than laying out |
| `FUNCTION_TABLE` | `Kind` | `Kind{...}` | loaded records of a fixed size, one per function, each naming the function and its unwind data, which the image holds as laid out and relocated, sorted by function, as COFF function tables |
| `MERGED_STRINGS` | `Kind` | `Kind{...}` | loaded read-only NUL-terminated strings of 1, 2 or 4 byte elements whose addresses do not matter, so equal ones may be merged |
| `MERGED_CONSTANTS` | `Kind` | `Kind{...}` | loaded read-only constants of 4, 8, 16 or 32 bytes whose addresses do not matter, so equal ones may be merged |
| `MERGED_POINTERS` | `Kind` | `Kind{...}` | loaded pointers of 4 or 8 bytes, each relocated to its target, whose addresses do not matter, so pointers to one target may be merged |
| `RETAINED` | `Roles` | `NOTE \| INIT \| FINI \| PREINIT \| THREAD \| RUNTIME` | the roles of a section garbage collection keeps whether referenced or not: notes and the tables of functions the loader or a runtime runs |
| `KEEP` | `Treats` | `0x1` | kept whole whether referenced or not |
| `ATOMS` | `Treats` | `0x2` | one atom per defined symbol, each kept or dropped on its own |
| `FOLLOW` | `Treats` | `0x4` | lives exactly while the section it belongs to does |
| `CUT` | `Treats` | `0x8` | cut into unwind records, each living exactly while the function it describes does |
| `CONTRIBUTIONS` | `Treats` | `0x10` | cut into DWARF contributions, each living while what it describes does (mink.model.dwarf) |
| `ROOT` | `Disposition` | `Disposition{...}` |  |
| `WHOLE` | `Disposition` | `Disposition{...}` |  |
| `SPLIT` | `Disposition` | `Disposition{...}` | a split section whose atom boundaries cannot be trusted is one atom |
| `DEPENDENT` | `Disposition` | `Disposition{...}` |  |
| `RECORDS` | `Disposition` | `Disposition{...}` | an unwind section whose records cannot be read is kept whole |
| `UNITS` | `Disposition` | `Disposition{...}` | a DWARF section whose contributions cannot be read is kept whole |

## Types

### Flags

```mach
pub def Flags: u64
```

### Roles

```mach
pub def Roles: u64
```

### Use

```mach
pub rec Use {
    name:   str;
    placed: bool;
    marks:  bool;
}
```

what a link does with a section of a kind

| Field | Type | |
| :--- | :--- | :--- |
| `name` | `str` | the use's spelling in a diagnostic |
| `placed` | `bool` | the section's bytes are image content, laid out where its kind and flags put them. a use that is not placed is taken by the link's own row for it, and one the link has no row for is refused |
| `marks` | `bool` | a section of the use that is not placed is still cut into records by its disposition, each living with what it describes and a live one keeping what its relocations name, as the link reads the records of what survives |

### Widths

```mach
pub def Widths: u64
```

the element sizes a kind is keyed by, bit w set for a size of w bytes

### Equal

```mach
pub tag Equal: u8 {
    bytes;
    target;
}
```

what makes two entries of a kind equal

| Case | Payload | |
| :--- | :--- | :--- |
| `bytes` |  | their bytes, so a section that carries relocations is not cut, its bytes alone not saying what its entries hold |
| `target` |  | the one relocation each entry carries at its start, by the target it reaches and its addend, so an entry that carries none, carries more or carries one elsewhere is refused |

### Entries

```mach
pub rec Entries {
    name:  str;
    cut:   fun(*u8, u64, u64, u64) res[u64, Fail];
    equal: Equal;
    tails: bool;
}
```

how a section of mergeable entries is cut into entries, the rule its kind
states, so a link merges a section by its kind and never by its format

| Field | Type | |
| :--- | :--- | :--- |
| `name` | `str` | the rule's spelling in a diagnostic |
| `cut` | `fun(*u8, u64, u64, u64) res[u64, Fail]` | the size of the entry that starts `offset` bytes into the `len` bytes at `data`, whose elements are `width` bytes, refused when the bytes left hold no whole entry. entries lie end to end: a byte of the section is in exactly one |
| `equal` | `Equal` | what makes two entries equal |
| `tails` | `bool` | an entry may be kept as the tail of a longer one ending in the same elements, as a string may |

### Kind

```mach
pub rec Kind {
    name:    str;
    flags:   Flags;
    roles:   Roles;
    use:     *Use;
    widths:  Widths;
    joins:   *Kind;
    entries: *Entries;
}
```

name:    the kind's spelling in a dump
flags:   the flags a section of this kind starts with
roles:   what the kind is to the linker
use:     what a link does with a section of the kind
widths:  the element sizes a section of the kind may hold, its entsize, for
         a kind a format names from its element size as well, zero for a
         kind keyed by none
joins:   the kind whose output section a link lays a section of the kind
         into, as merged strings are read-only data, nil for a kind whose
         sections make their own
entries: how a link cuts a section of the kind into the entries it merges,
         nil for a kind whose sections a link places whole

### Key

```mach
pub rec Key {
    kind:    *Kind;
    entsize: u64;
}
```

a kind and the element size a format names it by, zero for a kind keyed by
none

### Treats

```mach
pub def Treats: u64
```

### Disposition

```mach
pub rec Disposition {
    name:     str;
    caps:     Treats;
    fallback: *Disposition;
}
```

how garbage collection treats a section, a row a format chooses for each
section it converts

| Field | Type | |
| :--- | :--- | :--- |
| `name` | `str` | the disposition's spelling in a dump |
| `caps` | `Treats` | what it asks of garbage collection |
| `fallback` | `*Disposition` | the disposition taken when the section cannot be treated as this one asks, nil for one that always can |

## Functions

### keyed

```mach
pub fun keyed(k: *Kind) bool
```

whether a format names a section of kind `k` from its element size as well

### takes

```mach
pub fun takes(k: *Kind, entsize: u64) bool
```

whether `entsize` is an element size kind `k` takes

### key_of

```mach
pub fun key_of(k: *Kind, entsize: u64) Key
```

the key a section of kind `k` and element size `entsize` is named by

### order

```mach
pub fun order(a: Key, b: Key) i64
```

how key `a` orders against key `b`: by kind name, then by element size

### joined

```mach
pub fun joined(k: *Kind) *Kind
```

the kind whose output section a section of kind `k` joins

### merged

```mach
pub fun merged(flags: Flags, entsize: u64) opt[*Kind]
```

the keyed kind a section of `flags` and element size `entsize` is, none
when no keyed kind starts with those flags and takes that size

### key_count

```mach
pub fun key_count() usize
```

how many keys the kinds have: one per kind keyed by no size, and one per
size of a keyed kind

### key_at

```mach
pub fun key_at(index: usize) Key
```

the key at `index` of key_count, the kinds in catalog order and a keyed
kind's sizes ascending

### count

```mach
pub fun count() usize
```

how many kinds there are

### at

```mach
pub fun at(index: usize) *Kind
```

the kind at `index`, below count

| Parameter | |
| :--- | :--- |
| `index` | the kind's position in the catalog |
| **returns** | the kind |

### by_name

```mach
pub fun by_name(name: str) res[*Kind, Fail]
```

the kind spelled `name`

| Parameter | |
| :--- | :--- |
| `name` | the kind's spelling in a dump |
| **returns** | the kind, refused when no kind has that name |

### treats

```mach
pub fun treats(d: *Disposition, t: Treats) bool
```

whether `d` asks every treatment of `t`

### has

```mach
pub fun has(k: *Kind, r: Roles) bool
```

whether `k` plays every role of `r`

### describes

```mach
pub fun describes(k: *Kind) bool
```

whether a section of the kind only describes code: its references keep
nothing alive and mark no place in the sections they name

