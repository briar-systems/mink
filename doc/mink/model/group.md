[mink](../README.md) / [model](README.md) / **group**

# mink.model.group

the rules a group of sections is resolved by

ELF COMDAT groups and every COFF COMDAT selection are rows of one table.
when several objects define a group of one signature, the rule decides which
copy is kept and whether the copies must agree.

Source: [`src/model/group.mach`](../../../src/model/group.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Caps`](#caps) | `def` | what a rule asks of the copies of a group, a set of the bits below |
| [`Rule`](#rule) | `rec` | how copies of a group of one signature are resolved |

| Functions | |
| :--- | :--- |
| [`count`](#count) | how many rules there are |
| [`at`](#at) | the rule at `index`, below count |
| [`has`](#has) | whether `r` has every capability of `c` |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `UNIQUE` | `Caps` | `0x1` | a second definition of the signature is an error |
| `SAME_SIZE` | `Caps` | `0x2` | copies must have the same size |
| `SAME_CONTENTS` | `Caps` | `0x4` | copies must have the same contents |
| `LARGEST` | `Caps` | `0x8` | the largest copy is kept |
| `ASSOCIATIVE` | `Caps` | `0x10` | kept exactly when the section it is associated with is kept |
| `ANY` | `Rule` | `Rule{...}` | the rules a group is resolved by |
| `NODUPLICATE` | `Rule` | `Rule{...}` |  |
| `SAMESIZE` | `Rule` | `Rule{...}` |  |
| `EXACT` | `Rule` | `Rule{...}` |  |
| `ASSOCIATE` | `Rule` | `Rule{...}` |  |
| `LARGEST_ONE` | `Rule` | `Rule{...}` |  |

## Types

### Caps

```mach
pub def Caps: u64
```

what a rule asks of the copies of a group, a set of the bits below

### Rule

```mach
pub rec Rule {
    name: str;
    caps: Caps;
}
```

how copies of a group of one signature are resolved

| Field | Type | |
| :--- | :--- | :--- |
| `name` | `str` | the rule's spelling in a dump |
| `caps` | `Caps` | what the rule asks of the copies |

## Functions

### count

```mach
pub fun count() usize
```

how many rules there are

### at

```mach
pub fun at(index: usize) *Rule
```

the rule at `index`, below count

| Parameter | |
| :--- | :--- |
| `index` | the rule's position among the rules |
| **returns** | the rule |

### has

```mach
pub fun has(r: *Rule, c: Caps) bool
```

whether `r` has every capability of `c`

