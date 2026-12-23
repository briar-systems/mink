[mink](../README.md) / [link](README.md) / **formats**

# mink.link.formats

the link's table of formats: how the link builds the images of every
format it links, keyed by format

each row names the format's link rules, which live under mink.link.\<fmt>,
and the registry's generator checks every entry against the
registrations: a format listed once and registered, a format it links as
listed and linking by its own row, and every code template patched
through its pair's relocation rows. nothing is checked when mink runs. a
format that links as another states only its image writer and what its
images export, its images built by that format's link from that format's
objects.

Source: [`src/link/formats.mach`](../../../src/link/formats.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Entry`](#entry) | `rec` | format:   the format linking:  how the link builds its images links_as: the format whose link builds its images from that format's           objects, none for a format whose own row links them |

| Functions | |
| :--- | :--- |
| [`count`](#count) | how many formats the table holds |
| [`at`](#at) | the entry at `index` of the table, in the order count counts |
| [`of`](#of) | the entry of `f`, refused for a format the link builds no image of |
| [`builder`](#builder) | the entry whose link builds the images of `f`: the one it links as, else its own |
| [`objects`](#objects) | the format the objects an image of `f` links from are written in: the one it links as, as a flat image's objects are ELF, else `f` itself |
| [`archive`](#archive) | the variant a static library of `f`'s objects is written in, the variant of the format it links as for one that links as another, refused for a format whose objects mink archives in no variant |
| [`describes`](#describes) | whether the link of the format `f` makes the shared system library a claim names from the claim alone, as a two-level namespace format does, rather than finding it as a file |
| [`modules`](#modules) | whether an import of the format `f` names the module its host supplies it from, so a link claim may name one |
| [`describable`](#describable) | refuse `name` where the link of the format `f` describes the shared system library a claim names and names none by it, as describing the claim would |
| [`c_prefix`](#c_prefix) | the prefix a C symbol's name carries in an object for the architecture `a` that the link of the format `f` takes, empty for none: the pair's of the format whose link builds `f`'s images |

---

## Types

### Entry

```mach
pub rec Entry {
    format:   *Format;
    linking:  *Linking;
    links_as: opt[*Format];
}
```

format:   the format
linking:  how the link builds its images
links_as: the format whose link builds its images from that format's
          objects, none for a format whose own row links them

## Functions

### count

```mach
pub fun count() usize
```

how many formats the table holds

| Parameter | |
| :--- | :--- |
| **returns** | the number of entries, each reached by at |

### at

```mach
pub fun at(index: usize) *Entry
```

the entry at `index` of the table, in the order count counts

| Parameter | |
| :--- | :--- |
| `index` | the entry's position, below count, which is not checked |
| **returns** | the entry, static |

### of

```mach
pub fun of(f: *Format) res[*Entry, Fail]
```

the entry of `f`, refused for a format the link builds no image of

### builder

```mach
pub fun builder(f: *Format) res[*Entry, Fail]
```

the entry whose link builds the images of `f`: the one it links as, else
its own

### objects

```mach
pub fun objects(f: *Format) *Format
```

the format the objects an image of `f` links from are written in: the one
it links as, as a flat image's objects are ELF, else `f` itself

### archive

```mach
pub fun archive(g: *Registry, f: *Format) res[*Variant, Fail]
```

the variant a static library of `f`'s objects is written in, the variant
of the format it links as for one that links as another, refused for a
format whose objects mink archives in no variant

### describes

```mach
pub fun describes(f: *Format) res[bool, Fail]
```

whether the link of the format `f` makes the shared system library a claim
names from the claim alone, as a two-level namespace format does, rather
than finding it as a file. refused for a format with no linking rules

### modules

```mach
pub fun modules(f: *Format) res[bool, Fail]
```

whether an import of the format `f` names the module its host supplies it
from, so a link claim may name one. refused for a format with no linking
rules

### describable

```mach
pub fun describable(f: *Format, name: View) err[Fail]
```

refuse `name` where the link of the format `f` describes the shared system
library a claim names and names none by it, as describing the claim would.
any name passes a format whose shared libraries are always files

### c_prefix

```mach
pub fun c_prefix(g: *Registry, f: *Format, a: *Arch) res[str, Fail]
```

the prefix a C symbol's name carries in an object for the architecture `a`
that the link of the format `f` takes, empty for none: the pair's of the
format whose link builds `f`'s images. refused when the format has no
linking rules or states nothing for the architecture

