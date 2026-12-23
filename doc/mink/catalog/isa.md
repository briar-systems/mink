[mink](../README.md) / [catalog](README.md) / **isa**

# mink.catalog.isa

ISA strings of named extensions, at versions where they are written

an ISA string names an architecture as its base and register width, then its
extensions, as RISC-V names one: `rv64i2p1_m2p0_zicsr2p0`, or `rv64imac`
with no versions. the first extension is the base integer set, or a
shorthand standing for it with others, as `g` does. single-letter
extensions run together or are joined by `_`, a multi-letter one is
preceded by `_`, and each may carry its major version, a `p` and its minor
version. a grammar row states the spelling
and the canonical order of the extensions, so an architecture that names its
extensions this way adds a row rather than code. two strings merge into
every extension either names, at the higher of the versions both name, in
canonical order, so the image's string names every extension any of its code
needs.

Source: [`src/catalog/isa.mach`](../../../src/catalog/isa.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Base`](#base) | `rec` | a base a string may begin with: the prefix, the register width and the base integer set, and the architecture row it names, by the row's name |
| [`Grammar`](#grammar) | `rec` | prefix:          the text the string begins with, its register width following bases:           the bases a string may begin with, the first extension being the                  base integer set base_count:      how many single:          the single-letter extensions in canonical order |
| [`Shorthand`](#shorthand) | `rec` | a letter a string may name in place of the extensions it stands for, as RISC-V's g stands for imafd, zicsr and zifencei |

| Functions | |
| :--- | :--- |
| [`names`](#names) | whether the string `s` names the extension `name`, the base integer set among them, itself or through a shorthand that stands for it |
| [`base_of`](#base_of) | the base the string `s` begins with: the prefix, the register width and the single letter of the base integer set or of a shorthand standing for it |
| [`spelled_base`](#spelled_base) | the base the string `s` begins with, where the grammar spells the whole of it |
| [`base_for`](#base_for) | the base of `g` that names the architecture row named `arch`, none when no base does |
| [`merge`](#merge) | the strings `x` and `y` merged under `g` and appended to `out`: every extension either names, at the higher of the versions both name, in canonical order |

---

## Types

### Base

```mach
pub rec Base {
    spelling: str;
    arch:     str;
}
```

a base a string may begin with: the prefix, the register width and the
base integer set, and the architecture row it names, by the row's name

| Field | Type | |
| :--- | :--- | :--- |
| `spelling` | `str` | the base as a string spells it, such as `rv32e` |
| `arch` | `str` | the name of the architecture row the base names |

### Grammar

```mach
pub rec Grammar {
    prefix:          str;
    bases:           *Base;
    base_count:      usize;
    single:          str;
    multi:           str;
    ranked:          str;
    shorthands:      *Shorthand;
    shorthand_count: usize;
}
```

prefix:          the text the string begins with, its register width following
bases:           the bases a string may begin with, the first extension being the
                 base integer set
base_count:      how many
single:          the single-letter extensions in canonical order. a letter it
                 does not list sorts after every listed one, alphabetically
multi:           the letters a multi-letter extension begins with, in canonical
                 order
ranked:          the leading letters whose extensions sort by the canonical rank
                 of their second letter before their name
shorthands:      the letters that stand for several extensions
shorthand_count: how many

### Shorthand

```mach
pub rec Shorthand {
    name:  u8;
    names: *str;
    count: usize;
}
```

a letter a string may name in place of the extensions it stands for, as
RISC-V's g stands for imafd, zicsr and zifencei

| Field | Type | |
| :--- | :--- | :--- |
| `name` | `u8` | the letter |
| `names` | `*str` | the extensions it stands for, the base integer set first |
| `count` | `usize` | how many |

## Functions

### names

```mach
pub fun names(g: *Grammar, s: Bytes, name: str) res[bool, Fail]
```

whether the string `s` names the extension `name`, the base integer set
among them, itself or through a shorthand that stands for it. a string the
walk refuses is refused as malformed

### base_of

```mach
pub fun base_of(g: *Grammar, s: Bytes) opt[*Base]
```

the base the string `s` begins with: the prefix, the register width and the
single letter of the base integer set or of a shorthand standing for it.
none when it begins with no base the grammar spells

### spelled_base

```mach
pub fun spelled_base(g: *Grammar, s: Bytes) res[*Base, Fail]
```

the base the string `s` begins with, where the grammar spells the whole of
it. a string the walk refuses is refused as malformed

### base_for

```mach
pub fun base_for(g: *Grammar, arch: str) opt[*Base]
```

the base of `g` that names the architecture row named `arch`, none when no
base does

### merge

```mach
pub fun merge(a: *std.allocator.Allocator, g: *Grammar, x: Bytes, y: Bytes, out: *Sink) res[bool, Fail]
```

the strings `x` and `y` merged under `g` and appended to `out`: every
extension either names, at the higher of the versions both name, in
canonical order. false, with nothing appended, when their register widths
differ. a string the grammar does not spell is refused as malformed

