[mink](../../README.md) / [format](../README.md) / [spirv](README.md) / **traits**

# mink.format.spirv.traits

how a SPIR-V module encodes the trait axes of its architecture

the header's version word states the version, the memory model
instruction states the addressing model and the memory model, and the
magic number states the byte order, each a word one row below maps to a
choice of its axis, the byte order's word the order itself. a module states
all four, though an object may leave the byte order to its axis's absent
value, and no section of a module holds traits, so an assembler states them
on the object and never writes the memory model instruction itself.

Source: [`src/format/spirv/traits.mach`](../../../../src/format/spirv/traits.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Word`](#word) | `rec` | a word a module writes for a choice of an axis |

| Functions | |
| :--- | :--- |
| [`choice_of`](#choice_of) | the choice of `x` the word `word` states, refusing a word no row maps |
| [`word_of`](#word_of) | the word a module writes for the choice `c` of `x` |
| [`stated_word`](#stated_word) | the word a module writes for `s`, the setting stated on `x`, refusing an axis left unstated |
| [`order_of`](#order_of) | the byte order `s`, the setting stated on the byte order axis, writes a module in, the axis's absent value when it states none |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `TRAITS` | `TraitCodec` | `TraitCodec{...}` | the codec of the traits a SPIR-V module states |

## Types

### Word

```mach
pub rec Word {
    axis:   *Axis;
    choice: *Choice;
    word:   u32;
}
```

a word a module writes for a choice of an axis

| Field | Type | |
| :--- | :--- | :--- |
| `axis` | `*Axis` | the trait axis |
| `choice` | `*Choice` | the choice of the axis |
| `word` | `u32` | the word a module writes for it |

## Functions

### choice_of

```mach
pub fun choice_of(x: *Axis, word: u32) res[*Choice, Fail]
```

the choice of `x` the word `word` states, refusing a word no row maps

### word_of

```mach
pub fun word_of(x: *Axis, c: *Choice) res[u32, Fail]
```

the word a module writes for the choice `c` of `x`

### stated_word

```mach
pub fun stated_word(x: *Axis, s: opt[Setting]) res[u32, Fail]
```

the word a module writes for `s`, the setting stated on `x`, refusing an
axis left unstated

### order_of

```mach
pub fun order_of(s: opt[Setting]) res[Order, Fail]
```

the byte order `s`, the setting stated on the byte order axis, writes a
module in, the axis's absent value when it states none

