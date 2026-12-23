[mink](../../../README.md) / [format](../../README.md) / [coff](../README.md) / [neutral](README.md) / **literal**

# mink.format.coff.neutral.literal

the merged strings and constants of an object, written as MSVC writes them

COFF has no merge section. MSVC gives each string and constant a select-any
COMDAT .rdata section of its own, led by an external symbol named for its
bytes, so a link keeps one copy of each name. `split` cuts each section of
merged strings or constants into its entries by its kind's entry rule and
gives each entry such a section: a string of 1 or 4 byte elements is
`??_C@_0`, of 2 byte elements `??_C@_1`, then its byte length and the
JamCRC of its bytes in MSVC's number spelling and its first 32 bytes, 64 for
2 byte elements, mangled, and a constant of 4 or 8 bytes is `__real@`, of 16
`__xmm@` and of 32 `__ymm@`, then its value in lowercase hex. an entry
aligns to its element size, so a section aligned past that is left whole.
every entry is select-any, as MSVC's are, since a linker refuses copies of
one name whose selections differ. a name spells a constant and a string of
at most 32 bytes, 64 for 2 byte elements, whole. a longer string's name
spells its start, length and JamCRC, so two such strings of different bytes
share a name only where their checksums collide, which MSVC accepts too.
equal entries of one object share a section, and two of one name and
different bytes in one object are refused.

every reference to a symbol in a cut section is pointed at the symbol of
the entry the byte it names lies in, as the link names the byte a section
symbol's addend counts to, and each symbol in it moves to its entry's
section. the first entry given a section of its own takes the cut section's
place. a section is left whole where its bytes alone do not say what it
holds or what it ties to: one that carries relocations, that a difference
subtracts a symbol of, that holds a symbol other than a local one or its
section symbol, that owns another or that a COFF fact names.

Source: [`src/format/coff/neutral/literal.mach`](../../../../../src/format/coff/neutral/literal.mach)

Uses types from [`mink.model.section`](../../../model/section.md).

| Functions | |
| :--- | :--- |
| [`holds`](#holds) | whether `o` holds a section of merged strings or constants, which `split` may cut |
| [`split`](#split) | cut each section of merged strings or constants of `o` into a select-any COMDAT section per entry, its relocations written by `set` |
| [`spelled`](#spelled) | whether `name` is the name `split` gives the entry of the `len` bytes at `data`, of a section of merged kind `k` and element size `entsize`, so a reader tells a section `split` made from any other select-any section |

---

## Functions

### holds

```mach
pub fun holds(o: *Object) bool
```

whether `o` holds a section of merged strings or constants, which `split`
may cut

### split

```mach
pub fun split(o: *Object, set: *Lookup) err[Fail]
```

cut each section of merged strings or constants of `o` into a select-any
COMDAT section per entry, its relocations written by `set`

### spelled

```mach
pub fun spelled(k: *mink.model.section.Kind, entsize: u64, data: *u8, len: usize, name: View) bool
```

whether `name` is the name `split` gives the entry of the `len` bytes at
`data`, of a section of merged kind `k` and element size `entsize`, so a
reader tells a section `split` made from any other select-any section

