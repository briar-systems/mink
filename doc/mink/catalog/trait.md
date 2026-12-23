[mink](../README.md) / [catalog](README.md) / **trait**

# mink.catalog.trait

the trait catalog

a trait is an ABI fact of an architecture that the producer of an object
states and a link merges, such as a float ABI, compressed code or a branch
protection feature. each axis is a row with the kind of value it takes,
what an object that leaves it unstated means, the rule its merge follows
and who states its value, and an axis of one of N values lists a row for
each value. an architecture row lists the axes it has, and each format
encodes them through its own rows keyed by these rows, never deciding
itself what an unstated axis means. an axis's name is its key, unique across
the catalog, and a set of traits is kept in the order of its axes' names.

Source: [`src/catalog/trait.mach`](../../../src/catalog/trait.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Value`](#value) | `tag` | the kind of value an axis takes |
| [`Absent`](#absent) | `tag` | what an object that leaves an axis unstated means |
| [`Owner`](#owner) | `tag` | who states an axis's value |
| [`Choice`](#choice) | `rec` | a value of an axis of one of N |
| [`Axis`](#axis) | `rec` | name:    the axis's spelling value:   the kind of value it takes absent:  what an object that leaves it unstated means merge:   how a link combines its inputs' values owner:   who states its value choices: the values of an axis of one of N, none for the rest count:   how many |
| [`Paired`](#paired) | `rec` | a number and a string of bytes, owned in the store of whoever holds the trait or borrowed from an input that outlives it |
| [`Setting`](#setting) | `tag` | what is stated on an axis |
| [`Trait`](#trait) | `rec` | one axis and what is stated on it |

| Functions | |
| :--- | :--- |
| [`fits`](#fits) | whether `s` is a value of `x`: a choice it lists, or a setting of its kind |
| [`bytes_held`](#bytes_held) | whether a setting's value lies in bytes held beside it, a text, a pair or a set |
| [`same`](#same) | whether two settings are the same value |
| [`absent_value`](#absent_value) | what an object that leaves `x` unstated holds on it, none when that places no constraint |
| [`unstated`](#unstated) | whether stating `s` on `x` means what leaving `x` unstated means, so an object that states it holds nothing for it |
| [`order`](#order) | the order of two axes by name, the key every index of axes is sorted by |
| [`find`](#find) | the trait `ts` states on `x`, none when it states none |
| [`add`](#add) | add `t` to `ts` in key order, refusing a setting its axis does not have and a second value for an axis already stated |
| [`state`](#state) | add `t` to `ts` as `add` does, holding nothing when its setting means what leaving its axis unstated means |
| [`remove`](#remove) | take the trait `ts` states on `x` out of it, refusing an axis it does not state |
| [`choice_named`](#choice_named) | the choice of `x` named `name`, none when it has none |
| [`merge`](#merge) | what a link carries for `x` when it holds `held` and an input states `next`, for an axis whose values do not lie in bytes |
| [`at_most`](#at_most) | whether choice `a` of the ordered axis `x` lies within choice `b` |
| [`consistent`](#consistent) | whether an axis row is consistent |

---

## Types

### Value

```mach
pub tag Value: u8 {
    choice;
    flag;
    number;
    text;
    pair;
    set;
}
```

the kind of value an axis takes

| Case | Payload | |
| :--- | :--- | :--- |
| `choice` |  | one of the axis's choices |
| `flag` |  | set or clear |
| `number` |  | an unsigned number |
| `text` |  | a string of bytes |
| `pair` |  | a number and a string of bytes, as some build attributes hold |
| `set` |  | named members each in a state, written as the axis's set rule writes a set |

### Absent

```mach
pub tag Absent: u8 {
    unconstrained;
    clear;
    value: Setting;
}
```

what an object that leaves an axis unstated means

| Case | Payload | |
| :--- | :--- | :--- |
| `unconstrained` |  | nothing, so a link takes no constraint from it and a format that cannot leave the axis unstated needs it stated |
| `clear` |  | a flag axis is clear |
| `value` | `Setting` | the axis holds this value |

### Owner

```mach
pub tag Owner: u8 {
    selection;
    convention;
    source;
    derived;
    fixed;
}
```

who states an axis's value

| Case | Payload | |
| :--- | :--- | :--- |
| `selection` |  | the producer derives it from the object's selection of the instruction set |
| `convention` |  | the producer states it from the ABI row it was given |
| `source` |  | the assembly source states it, or a default of the axis applies |
| `derived` |  | it is computed from the code written, as the union of what the code uses |
| `fixed` |  | the architecture row states it, one value per row, so an object states none |

### Choice

```mach
pub rec Choice {
    name:        str;
    wider:       **Choice;
    wider_count: usize;
}
```

a value of an axis of one of N

| Field | Type | |
| :--- | :--- | :--- |
| `name` | `str` | its spelling |
| `wider` | `**Choice` | the choices of an ordered axis that directly contain it, none for the rest |
| `wider_count` | `usize` | how many |

### Axis

```mach
pub rec Axis {
    name:    str;
    value:   Value;
    absent:  Absent;
    merge:   *Merge;
    owner:   Owner;
    choices: **Choice;
    count:   usize;
}
```

name:    the axis's spelling
value:   the kind of value it takes
absent:  what an object that leaves it unstated means
merge:   how a link combines its inputs' values
owner:   who states its value
choices: the values of an axis of one of N, none for the rest
count:   how many

### Paired

```mach
pub rec Paired {
    number: u64;
    text:   Held;
}
```

a number and a string of bytes, owned in the store of whoever holds the
trait or borrowed from an input that outlives it

### Setting

```mach
pub tag Setting: u8 {
    choice: *Choice;
    flag:   bool;
    number: u64;
    text:   Held;
    pair:   Paired;
    set:    Held;
}
```

what is stated on an axis

| Case | Payload | |
| :--- | :--- | :--- |
| `choice` | `*Choice` | one of the axis's choices |
| `flag` | `bool` | whether a flag axis is set |
| `number` | `u64` | the number a number axis holds |
| `text` | `Held` | the bytes a text axis holds, owned in the store of whoever holds the trait or borrowed from an input that outlives it |
| `pair` | `Paired` | the number and bytes a pair axis holds |
| `set` | `Held` | the members a set axis holds, written as its rule writes a set and held as a text is |

### Trait

```mach
pub rec Trait {
    axis:    *Axis;
    setting: Setting;
}
```

one axis and what is stated on it

## Functions

### fits

```mach
pub fun fits(x: *Axis, s: Setting) bool
```

whether `s` is a value of `x`: a choice it lists, or a setting of its kind

### bytes_held

```mach
pub fun bytes_held(s: Setting) bool
```

whether a setting's value lies in bytes held beside it, a text, a pair or
a set

### same

```mach
pub fun same(a: Setting, b: Setting) bool
```

whether two settings are the same value. bytes are the same only at the
same place, as they live with whoever holds them

### absent_value

```mach
pub fun absent_value(x: *Axis) opt[Setting]
```

what an object that leaves `x` unstated holds on it, none when that places
no constraint

### unstated

```mach
pub fun unstated(x: *Axis, s: Setting) bool
```

whether stating `s` on `x` means what leaving `x` unstated means, so an
object that states it holds nothing for it

### order

```mach
pub fun order(a: **Axis, b: **Axis) i64
```

the order of two axes by name, the key every index of axes is sorted by

### find

```mach
pub fun find(ts: *Vector[Trait], x: *Axis) opt[*Trait]
```

the trait `ts` states on `x`, none when it states none

### add

```mach
pub fun add(ts: *Vector[Trait], t: Trait) err[Fail]
```

add `t` to `ts` in key order, refusing a setting its axis does not have and
a second value for an axis already stated

### state

```mach
pub fun state(ts: *Vector[Trait], t: Trait) err[Fail]
```

add `t` to `ts` as `add` does, holding nothing when its setting means what
leaving its axis unstated means

### remove

```mach
pub fun remove(ts: *Vector[Trait], x: *Axis) err[Fail]
```

take the trait `ts` states on `x` out of it, refusing an axis it does not state

### choice_named

```mach
pub fun choice_named(x: *Axis, name: str) opt[*Choice]
```

the choice of `x` named `name`, none when it has none

### merge

```mach
pub fun merge(x: *Axis, held: Setting, next: Setting) Joined[Setting]
```

what a link carries for `x` when it holds `held` and an input states
`next`, for an axis whose values do not lie in bytes. an axis whose values
lie in bytes merges through catalog_merge.merge_bytes over its rule

### at_most

```mach
pub fun at_most(x: *Axis, a: *Choice, b: *Choice) bool
```

whether choice `a` of the ordered axis `x` lies within choice `b`

### consistent

```mach
pub fun consistent(x: *Axis) bool
```

whether an axis row is consistent. only a flag merges by union or
intersection, only a text by extensions, only a set by its set rule, only a
number by highest over a usable order, and any value by equal or agreed.
only an axis of one of N merges by ordered, its choices' relation a partial
order whose merge is order-free, and only its choices state a relation. an
axis of one of N lists at least two choices, each once, and the rest list
none. only a flag is clear when unstated, an unstated value is one of the
axis's that lies in no bytes, and an axis its architecture row fixes leaves
nothing to an unstated object

