[mink](../../README.md) / [format](../README.md) / [elf](README.md) / **property**

# mink.format.elf.property

the GNU properties of an ELF file as one set

a file may state its GNU properties in several notes, as gcc and gas each
write one, and their properties are one set of facts. a type one note
states is the file's as that note states it. a word type several notes
state merges bit by bit through the trait rows, each bit by its axis's
rule, and a bit no row maps carries nothing, so it must be clear in every
note. any other type several notes state carries nothing either, so its
data must be all zero bytes in every note. what is refused names the type.

Source: [`src/format/elf/property.mach`](../../../../src/format/elf/property.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Merged`](#merged) | `rec` | a GNU property of a file, what its notes state merged |
| [`Set`](#set) | `rec` | merged: every type once, in the order of the types order:  the types in the order the file first states them |

| Functions | |
| :--- | :--- |
| [`init`](#init) | an empty set of properties |
| [`dnit`](#dnit) | give back the storage of a set, both vectors even when the first refuses |
| [`find`](#find) | the property of `type` in `s`, none when the file states none |
| [`gather`](#gather) | add to `out` the properties of every GNU property note of `m`, a file for `a`, merged |
| [`gather_notes`](#gather_notes) | add to `out` the properties of each GNU property note of `notes`, of a file for `a` in byte order `order`, merged as `gather` merges them |
| [`words`](#words) | add to `out` every property of `s` whose data is one word, the part of the notes the trait rows read |

---

## Types

### Merged

```mach
pub rec Merged {
    type: u32;
    data: Bytes;
    word: u32;
    note: usize;
}
```

a GNU property of a file, what its notes state merged

| Field | Type | |
| :--- | :--- | :--- |
| `type` | `u32` | its type |
| `data` | `Bytes` | its data as the first note that states it holds it, borrowed from the model |
| `word` | `u32` | its merged value when its data is one word |
| `note` | `usize` | the last note that states it, counted across the file |

### Set

```mach
pub rec Set {
    merged: Vector[Merged];
    order:  Vector[u32];
}
```

merged: every type once, in the order of the types
order:  the types in the order the file first states them

## Functions

### init

```mach
pub fun init(a: *std.allocator.Allocator) Set
```

an empty set of properties

| Parameter | |
| :--- | :--- |
| `a` | the allocator the set grows in |
| **returns** | the set, which the caller releases with dnit |

### dnit

```mach
pub fun dnit(s: *Set) err[Fail]
```

give back the storage of a set, both vectors even when the first refuses

| Parameter | |
| :--- | :--- |
| `s` | the set |
| **returns** | the first refusal of either release, or ok |

### find

```mach
pub fun find(s: *Set, type: u32) opt[*Merged]
```

the property of `type` in `s`, none when the file states none

### gather

```mach
pub fun gather(m: *Elf, a: *Arch, out: *Set) err[Fail]
```

add to `out` the properties of every GNU property note of `m`, a file for
`a`, merged. a type one note states twice is malformed, and notes whose
values of a type do not merge are refused, naming it

### gather_notes

```mach
pub fun gather_notes(notes: *Vector[Note], base: *u8, order: Order, a: *Arch, out: *Set, n: *usize) err[Fail]
```

add to `out` the properties of each GNU property note of `notes`, of a file
for `a` in byte order `order`, merged as `gather` merges them. what the
notes hold and own lies at `base`, and `n` counts the notes across the file

### words

```mach
pub fun words(s: *Set, out: *Words) err[Fail]
```

add to `out` every property of `s` whose data is one word, the part of the
notes the trait rows read

