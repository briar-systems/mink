[mink](../README.md) / [link](README.md) / **settle**

# mink.link.settle

the settle phase: the inputs' machine flags and attributes become the one
set the output carries, and inputs that cannot combine are refused

every object input is for the link's architecture, or for the one it joins,
as an x64 object is in an ARM64EC link. one for another, as an RV64E object
is in an RV64I link, is refused naming it and the first input for the
link's. an object of the joined architecture merges no trait, as the
image's axes are its own architecture's.

the link is for the caller's resolved target and never chooses a host from
its inputs. each object input of the link's architecture is checked
against what the target states, its calling convention's settings, the
setting its host is chosen under and its host's ceilings, and one that
disagrees is refused naming it, the axis and what the target states.

each trait axis merges by its catalog rule across every object input that
states it. an input that leaves an axis unstated places no constraint on
it. every rule is order-free: the same inputs in any order settle to the
same record, or are refused alike. an axis whose rule drops it on a
disagreement is recorded as dropped, with the inputs that disagree, and
stays dropped whatever later inputs state. each fact of the output format
combines by the format's fact rules, a fact of another format has no rule,
and a fact that describes one section
or symbol travels with its input. a shared library is not merged, since it
is linked against rather than into the image. the sections an input holds
that are not image content are taken through the link's row for their use,
all of an input with its traits and facts or none. settling folds the
inputs it has not seen yet, so the link settles again after a phase appends
inputs, as resolve does with archive members.

Source: [`src/link/settle.mach`](../../../src/link/settle.mach)

Uses types from [`mink.catalog.merge`](../catalog/merge.md), [`mink.link.consume`](consume.md), [`mink.link.input`](input.md).

| Type | | |
| :--- | :--- | :--- |
| [`In`](#in) | `rec` | inputs: the inputs to settle target: the caller's resolved target, which each input is checked against format: the output format, the one format whose facts settle combines facts:  how its facts combine uses:   how it takes the sections that are not image content |
| [`Dropped`](#dropped) | `rec` | a trait axis the link carries no value of, as its inputs state different values and its rule drops it |
| [`Ignored`](#ignored) | `rec` | a format fact the link drops, as its rule drops what no tool must understand |
| [`Settled`](#settled) | `rec` | facts:    the settled facts, keyed by format as an object's are, in the order           of their format's name, their key and what tells facts of the key           apart store:    the bytes those facts and the traits' values own traits:   the merged value of each trait axis the inputs hold a value of,           none where that value is what leaving the axis unstated means dropped:  each axis dropped, in the order of the axes' names ignored:  each fact the link drops, in the order the inputs state them consumed: what the sections that are not image content state folded:   how many inputs, in input order, the traits merge objects:  how many of those are objects, whose traits merged |

| Functions | |
| :--- | :--- |
| [`init`](#init) | an empty settled record, before any input is folded |
| [`dropped`](#dropped-1) | the record of `x` dropped, none when the link has not dropped it |
| [`report`](#report) | append to `out` a line for each axis the link dropped, naming the inputs of `inputs` that state different values of it, then a line for each format fact it drops, naming the input that states it |
| [`run`](#run) | merge every input not merged yet, in input order |
| [`dnit`](#dnit) | release everything the settled record owns |

---

## Types

### In

```mach
pub rec In {
    inputs: *Inputs;
    target: *Target;
    format: *Format;
    facts:  *mink.catalog.merge.Rules;
    uses:   *mink.link.consume.Uses;
}
```

inputs: the inputs to settle
target: the caller's resolved target, which each input is checked against
format: the output format, the one format whose facts settle combines
facts:  how its facts combine
uses:   how it takes the sections that are not image content

### Dropped

```mach
pub rec Dropped {
    axis: *Axis;
    held: Id[mink.link.input.Input];
    next: Id[mink.link.input.Input];
}
```

a trait axis the link carries no value of, as its inputs state different
values and its rule drops it

| Field | Type | |
| :--- | :--- | :--- |
| `axis` | `*Axis` | the axis |
| `held` | `Id[mink.link.input.Input]` | an earlier input that states one value |
| `next` | `Id[mink.link.input.Input]` | the input that states another |

### Ignored

```mach
pub rec Ignored {
    input:  Id[mink.link.input.Input];
    format: *Format;
    key:    u32;
    value:  u64;
}
```

a format fact the link drops, as its rule drops what no tool must
understand

| Field | Type | |
| :--- | :--- | :--- |
| `input` | `Id[mink.link.input.Input]` | the input that states it |
| `format` | `*Format` | the format whose fact it is |
| `key` | `u32` | its key |
| `value` | `u64` | its value |

### Settled

```mach
pub rec Settled {
    facts:    Table[Fact];
    store:    Vector[u8];
    traits:   Vector[Trait];
    dropped:  Vector[Dropped];
    ignored:  Vector[Ignored];
    consumed: Consumed;
    folded:   usize;
    objects:  usize;
}
```

facts:    the settled facts, keyed by format as an object's are, in the order
          of their format's name, their key and what tells facts of the key
          apart
store:    the bytes those facts and the traits' values own
traits:   the merged value of each trait axis the inputs hold a value of,
          none where that value is what leaving the axis unstated means
dropped:  each axis dropped, in the order of the axes' names
ignored:  each fact the link drops, in the order the inputs state them
consumed: what the sections that are not image content state
folded:   how many inputs, in input order, the traits merge
objects:  how many of those are objects, whose traits merged

## Functions

### init

```mach
pub fun init(a: *std.allocator.Allocator) Settled
```

an empty settled record, before any input is folded

| Parameter | |
| :--- | :--- |
| `a` | the allocator its tables grow in |
| **returns** | the record, owned by the caller and released with dnit |

### dropped

```mach
pub fun dropped(s: *Settled, x: *Axis) opt[*Dropped]
```

the record of `x` dropped, none when the link has not dropped it

### report

```mach
pub fun report(s: *Settled, inputs: *Inputs, out: *Sink) err[Fail]
```

append to `out` a line for each axis the link dropped, naming the inputs
of `inputs` that state different values of it, then a line for each format
fact it drops, naming the input that states it

### run

```mach
pub fun run(in: *In, out: *Settled) err[Fail]
```

merge every input not merged yet, in input order. an input for another
architecture, a library among them, or one that cannot be merged is
refused, naming it, the earlier input it clashes with and the axis or fact,
and leaves the settled record as it was

### dnit

```mach
pub fun dnit(s: *Settled) err[Fail]
```

release everything the settled record owns

| Parameter | |
| :--- | :--- |
| `s` | the record |
| **returns** | the first failure releasing its tables, after every one is released |

