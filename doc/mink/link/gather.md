[mink](../README.md) / [link](README.md) / **gather**

# mink.link.gather

the gather phase: the caller's sources become the link's inputs

a given neutral object first takes the read form of the output format's
conversion, as a copy the set owns, when the conversion normalizes it, so
the link cuts and roots it the one way it does a file of the format. it
then enters with the records it states, such as line sequences, lowered in
place into sections and relocations in the output format's encoding, the
step the format's from_neutral takes, so the link takes them the one way it
takes a file's. an object in read form with no records enters as it is.
bytes are sniffed through the format
registry, read into their format's model and converted to a neutral object,
and the set keeps both. a container is kept whole for resolve to load its
members, except one whose members are chosen by architecture, which gives
the member for the link's architecture in its place. a file the set read
before, however it was named, appends nothing again. what this phase appends
is owned by the set the moment it is made, so a failure part way leaves
nothing unowned.

Source: [`src/link/gather.mach`](../../../src/link/gather.mach)

Uses types from [`mink.format.contract`](../format/contract.md).

| Type | | |
| :--- | :--- | :--- |
| [`In`](#in) | `rec` | reading: how each source is read sources: what the caller hands over, in order count:   how many crew:    the threads the sources are read on watch:   the stage the sources are read in, told each source in order |
| [`Reading`](#reading) | `rec` | how the link reads an input |

| Functions | |
| :--- | :--- |
| [`run`](#run) | read every source, then append what each gives in order |
| [`source`](#source) | append what the source `s` gives to `out` |
| [`load`](#load) | append what the bytes `src` hold to `out`, read through the registry, an object converted for the target and a container kept whole |

---

## Types

### In

```mach
pub rec In {
    reading: Reading;
    sources: *Source;
    count:   usize;
    crew:    *Crew;
    watch:   *Watch;
}
```

reading: how each source is read
sources: what the caller hands over, in order
count:   how many
crew:    the threads the sources are read on
watch:   the stage the sources are read in, told each source in order

### Reading

```mach
pub rec Reading {
    registry: *Registry;
    target:   Target;
    format:   *Format;
    lowering: opt[*Lowering];
    mapping:  opt[*Mapping];
    neutral:  opt[*Neutral];
    oldest:   opt[Version];
}
```

how the link reads an input

| Field | Type | |
| :--- | :--- | :--- |
| `registry` | `*Registry` | the formats the input is read and converted through |
| `target` | `Target` | the target the input is read for |
| `format` | `*Format` | the output format, whose encodings records are lowered in |
| `lowering` | `opt[*Lowering]` | its encodings |
| `mapping` | `opt[*Mapping]` | its mapping symbols for the target's architecture |
| `neutral` | `opt[*Neutral]` | the output format's conversion, whose normalize gives a given object its read form, none where it has none |
| `oldest` | `opt[Version]` | the oldest system version the image runs on, which a library's conversion answers for, none where neither the target nor the system states one |

## Functions

### run

```mach
pub fun run(in: *In, out: *Inputs) err[Fail]
```

read every source, then append what each gives in order. each source is
read alone, into objects and models nothing else reads, so the sources are
read on the crew's lanes at once, and only appending them, which numbers
the inputs, objects and models and knows a file met before, runs in order
on the caller's thread. the first source in order whose appending fails is
the phase's failure, and what the sources after it made is given back. a
watched link times each read, and tells the watch of each source it
appended, in order, with the time reading it took

### source

```mach
pub fun source(in: *Reading, s: *Source, out: *Inputs) err[Fail]
```

append what the source `s` gives to `out`

### load

```mach
pub fun load(in: *Reading, src: mink.format.contract.Input, out: *Inputs) err[Fail]
```

append what the bytes `src` hold to `out`, read through the registry, an
object converted for the target and a container kept whole. the object states the link's target only until its
conversion, which holds the file against it and states the file's own

