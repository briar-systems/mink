[mink](../../README.md) / [format](../README.md) / [macho](README.md) / **pairs**

# mink.format.macho.pairs

the (Mach-O, architecture) pairs: what Mach-O states for each architecture
it names, which the Mach-O registration lists

a record's row key composes its type, length and pcrel bit, as key.mach
has it, and a record is written back from the key. a C symbol's name
carries an underscore. no relocation names no target, so no pair writes
one, and the thread pointer lies as no pair states, since a thread-local
variable is reached through its descriptor rather than an offset.

Source: [`src/format/macho/pairs.mach`](../../../../src/format/macho/pairs.mach)

| Functions | |
| :--- | :--- |
| [`counts_from_section`](#counts_from_section) | whether the field of a record of `p` with the key `key` counts from the start of its section |
| [`of`](#of) | the pair of `a` |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `COUNT` | `usize` | `3` |  |
| `PAIRS` | `[COUNT]Pair` | `[COUNT]Pair{...}` |  |

## Functions

### counts_from_section

```mach
pub fun counts_from_section(p: *Pair, key: u32) bool
```

whether the field of a record of `p` with the key `key` counts from the
start of its section

### of

```mach
pub fun of(a: *Arch) res[*Pair, Fail]
```

the pair of `a`

