[mink](../README.md) / [model](README.md) / **symbol**

# mink.model.symbol

the bindings, visibilities and kinds of a neutral symbol, and the searches
of a weak external's fallback

each is a table of rows a format maps its own codes to, read through what a
row declares.

Source: [`src/model/symbol.mach`](../../../src/model/symbol.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Caps`](#caps) | `def` | a set of the capabilities of a binding, visibility, kind or search |
| [`Binding`](#binding) | `rec` | how far a symbol is visible across objects |
| [`Visibility`](#visibility) | `rec` | how far a symbol is visible across images |
| [`Kind`](#kind) | `rec` | what a symbol names |
| [`Search`](#search) | `rec` | how the link looks for a definition of a weak external before its fallback stands in for it |
| [`Visibilities`](#visibilities) | `rec` | what a format makes of a symbol's visibility, which its writer reads to write a symbol and a producer reads ahead of time, as it reads the format's lowering |

| Functions | |
| :--- | :--- |
| [`binding_count`](#binding_count) | how many bindings there are |
| [`binding_at`](#binding_at) | the binding at `index`, below binding_count |
| [`visibility_count`](#visibility_count) | how many visibilities there are |
| [`visibility_at`](#visibility_at) | the visibility at `index`, below visibility_count |
| [`kind_count`](#kind_count) | how many kinds there are |
| [`kind_at`](#kind_at) | the kind at `index`, below kind_count |
| [`search_count`](#search_count) | how many searches there are |
| [`search_at`](#search_at) | the search at `index`, below search_count |
| [`binds`](#binds) | whether `b` has every capability of `c` |
| [`shows`](#shows) | whether `v` has every capability of `c` |
| [`names`](#names) | whether `k` has every capability of `c` |
| [`looks`](#looks) | whether `s` has every capability of `c` |
| [`merged`](#merged) | the visibility two symbols merged into one carry: the more constraining |
| [`written_as`](#written_as) | the visibility a format of `f` writes a symbol of visibility `v` with: `v` itself when the format carries it, otherwise the most constraining one it carries of the same effect there, none when it carries none that meets `v` |
| [`written`](#written) | the visibility a format of `f` writes a symbol of visibility `v` with, an export directive being about the symbol when `exported` |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `EXTERNAL` | `Caps` | `0x1` | binding: other objects may refer to the symbol |
| `WEAK` | `Caps` | `0x2` | binding: a strong definition elsewhere overrides it, and it may stay undefined |
| `UNIQUE` | `Caps` | `0x4` | binding: one definition is used across the whole process |
| `EXPORTED` | `Caps` | `0x8` | visibility: the symbol is exported from the image |
| `PREEMPTIBLE` | `Caps` | `0x10` | visibility: a definition in another image may preempt it |
| `CODE` | `Caps` | `0x20` | kind: names code |
| `OBJECT` | `Caps` | `0x40` | kind: names data |
| `SECTION` | `Caps` | `0x80` | kind: names a section |
| `FILE` | `Caps` | `0x100` | kind: names the source file |
| `THREAD` | `Caps` | `0x200` | kind: names thread-local data |
| `COMMON` | `Caps` | `0x400` | kind: a common block the linker allocates |
| `ENTRY` | `Caps` | `0x800` | kind: names an entry of an index space |
| `CELL` | `Caps` | `0x2000` | kind: names the cell the loader fills with another symbol's address, as a PE `__imp_` symbol names its import address table entry |
| `NATIVE` | `Caps` | `0x10000` | kind: names what a native caller of an image holding code of two conventions reaches an import through, as an ARM64EC import's auxiliary address cell and the `#` code that jumps through it do, apart from the cell and the code an emulated caller reaches it through |
| `PULLS` | `Caps` | `0x4000` | search: the link pulls an archive member that defines the symbol before its fallback stands in |
| `UNCHAINED` | `Caps` | `0x8000` | search: the fallback is followed one step only, never chained through a fallback of its own |
| `STANDS` | `Caps` | `0x20000` | search: once an input the link takes holds the reference, its fallback stands in for a definition of the name, so no archive member is pulled for the name by any reference, as a COFF weak external that searches no library or aliases its default defines the name |
| `COMPUTED` | `Caps` | `0x40000` | kind: names the code that computes, as the image loads, the address a reference to the symbol reaches, so its own address is never the one a reference takes |
| `LOCAL` | `Binding` | `Binding{...}` | a binding seen by its own object alone |
| `GLOBAL` | `Binding` | `Binding{...}` | a binding every input sees |
| `WEAKLY` | `Binding` | `Binding{...}` | a binding a strong one of the name replaces |
| `UNIQUELY` | `Binding` | `Binding{...}` | a binding of one definition a process shares |
| `DEFAULT` | `Visibility` | `Visibility{...}` | exported and preemptible |
| `PROTECTED` | `Visibility` | `Visibility{...}` | exported and never preempted |
| `HIDDEN` | `Visibility` | `Visibility{...}` | not exported |
| `INTERNAL` | `Visibility` | `Visibility{...}` | not exported, and reached from its own output alone |
| `NOTYPE` | `Kind` | `Kind{...}` | a symbol of no stated kind |
| `FUNCTION` | `Kind` | `Kind{...}` | code |
| `DATA` | `Kind` | `Kind{...}` | a data object |
| `SECTIONS` | `Kind` | `Kind{...}` | the symbol of a section |
| `SOURCE` | `Kind` | `Kind{...}` | the name of a source file |
| `TLS` | `Kind` | `Kind{...}` | a thread local object |
| `COMMONS` | `Kind` | `Kind{...}` | a common block |
| `INDEXED` | `Kind` | `Kind{...}` | an entry of an index space |
| `ADDRESS` | `Kind` | `Kind{...}` | a cell holding an address |
| `NATIVE_ADDRESS` | `Kind` | `Kind{...}` | the cell and the code a native caller reaches an import through |
| `NATIVE_FUNCTION` | `Kind` | `Kind{...}` | the code a native caller reaches an import through |
| `INDIRECT` | `Kind` | `Kind{...}` | the code that computes the address references to the symbol reach, as ELF's STT_GNU_IFUNC names a function its resolver chooses |
| `NO_LIBRARY` | `Search` | `Search{...}` | no archive is searched, and the fallback stands in (PE format, auxiliary format 3: weak externals) |
| `LIBRARY` | `Search` | `Search{...}` | a library search pulls an archive member that defines the name before the fallback stands in (PE format, auxiliary format 3: weak externals) |
| `ALIAS` | `Search` | `Search{...}` | the fallback is another name of the symbol |
| `ANTI_DEPENDENCY` | `Search` | `Search{...}` | an anti-dependency stands its fallback in for the name unless an input the link takes defines the name, and makes the link take nothing for it: the reference states no dependency on a definition of the name, as an ARM64EC plain name binds to its `#` definition unless an x64 definition of it is linked |
| `VISIBILITY_COUNT` | `usize` | `4` | every visibility, which a format carrying them all names as it carries |
| `VISIBILITIES` | `[VISIBILITY_COUNT]*Visibility` | `[VISIBILITY_COUNT]*Visibility{...}` | every visibility, VISIBILITY_COUNT of them |

## Types

### Caps

```mach
pub def Caps: u64
```

a set of the capabilities of a binding, visibility, kind or search

### Binding

```mach
pub rec Binding {
    name: str;
    caps: Caps;
}
```

how far a symbol is visible across objects

### Visibility

```mach
pub rec Visibility {
    name: str;
    caps: Caps;
    rank: u8;
}
```

how far a symbol is visible across images. merging two symbols keeps the
visibility of higher rank

### Kind

```mach
pub rec Kind {
    name: str;
    caps: Caps;
}
```

what a symbol names

### Search

```mach
pub rec Search {
    name: str;
    caps: Caps;
}
```

how the link looks for a definition of a weak external before its fallback
stands in for it. the caps state what the link does, whatever the format's
own words for the search

### Visibilities

```mach
pub rec Visibilities {
    carried:  **Visibility;
    count:    usize;
    withheld: Caps;
    apart:    bool;
}
```

what a format makes of a symbol's visibility, which its writer reads to
write a symbol and a producer reads ahead of time, as it reads the format's
lowering. a visibility asks that a symbol not be exported or not be
preempted, by the caps it lacks, and the format meets it with a visibility
it carries that has the same effect there

| Field | Type | |
| :--- | :--- | :--- |
| `carried` | `**Visibility` | the visibilities its symbol table states, static |
| `count` | `usize` | how many |
| `withheld` | `Caps` | the caps no symbol has in the format whatever its visibility, as a COFF image exports only what an export directive names and never preempts a definition |
| `apart` | `bool` | an export directive exports to a host apart from the images the visibility governs, so one about a symbol whose visibility withholds export contradicts nothing, as wasm's WASM_SYMBOL_EXPORTED stands apart from its visibility |

## Functions

### binding_count

```mach
pub fun binding_count() usize
```

how many bindings there are

### binding_at

```mach
pub fun binding_at(index: usize) *Binding
```

the binding at `index`, below binding_count

| Parameter | |
| :--- | :--- |
| `index` | its position among the bindings |
| **returns** | the binding |

### visibility_count

```mach
pub fun visibility_count() usize
```

how many visibilities there are

### visibility_at

```mach
pub fun visibility_at(index: usize) *Visibility
```

the visibility at `index`, below visibility_count

| Parameter | |
| :--- | :--- |
| `index` | its position among the visibilities |
| **returns** | the visibility |

### kind_count

```mach
pub fun kind_count() usize
```

how many kinds there are

### kind_at

```mach
pub fun kind_at(index: usize) *Kind
```

the kind at `index`, below kind_count

| Parameter | |
| :--- | :--- |
| `index` | its position among the kinds |
| **returns** | the kind |

### search_count

```mach
pub fun search_count() usize
```

how many searches there are

### search_at

```mach
pub fun search_at(index: usize) *Search
```

the search at `index`, below search_count

| Parameter | |
| :--- | :--- |
| `index` | its position among the searches |
| **returns** | the search |

### binds

```mach
pub fun binds(b: *Binding, c: Caps) bool
```

whether `b` has every capability of `c`

### shows

```mach
pub fun shows(v: *Visibility, c: Caps) bool
```

whether `v` has every capability of `c`

### names

```mach
pub fun names(k: *Kind, c: Caps) bool
```

whether `k` has every capability of `c`

### looks

```mach
pub fun looks(s: *Search, c: Caps) bool
```

whether `s` has every capability of `c`

### merged

```mach
pub fun merged(a: *Visibility, b: *Visibility) *Visibility
```

the visibility two symbols merged into one carry: the more constraining

### written_as

```mach
pub fun written_as(f: *Visibilities, v: *Visibility) opt[*Visibility]
```

the visibility a format of `f` writes a symbol of visibility `v` with: `v`
itself when the format carries it, otherwise the most constraining one it
carries of the same effect there, none when it carries none that meets `v`

### written

```mach
pub fun written(f: *Visibilities, v: *Visibility, exported: bool) res[*Visibility, Fail]
```

the visibility a format of `f` writes a symbol of visibility `v` with, an
export directive being about the symbol when `exported`. a directive that
exports a symbol its visibility withholds export from contradicts it and is
refused, unless the format exports apart from visibility, as is a
visibility the format carries nothing to meet

