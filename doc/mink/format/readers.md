[mink](../README.md) / [format](README.md) / **readers**

# mink.format.readers

the readers index: what sniffing and reading an input take of every
registered format

the registry's generator writes the index from the registrations once it
has checked that no two formats' magics could both match one input, so a
magic selects at most one format, and the registry reads every input
through it. an input no magic claims is offered to every probe, and one
that two probes claim is refused, as is an input no format claims.

Source: [`src/format/readers.mach`](../../../src/format/readers.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Readers`](#readers) | `rec` | rows:  what each format reads with, in registration order, static count: how many |

| Functions | |
| :--- | :--- |
| [`count`](#count) | how many formats the index holds |
| [`at`](#at) | what the format at `index` of the index reads with, `index` below count |
| [`by_format`](#by_format) | what the format `f` reads with |
| [`sniff`](#sniff) | the one format `in` is a file of: the format whose magic it carries, or else the one format whose probe claims it |
| [`claims_shared`](#claims_shared) | whether some magic of `a` and some magic of `b` could both match one input |

---

## Types

### Readers

```mach
pub rec Readers {
    rows:  **Row;
    count: usize;
}
```

rows:  what each format reads with, in registration order, static
count: how many

## Functions

### count

```mach
pub fun count(r: *Readers) usize
```

how many formats the index holds

### at

```mach
pub fun at(r: *Readers, index: usize) *Row
```

what the format at `index` of the index reads with, `index` below count

### by_format

```mach
pub fun by_format(r: *Readers, f: *Format) res[*Row, Fail]
```

what the format `f` reads with

### sniff

```mach
pub fun sniff(r: *Readers, in: *Input) res[*Row, Fail]
```

the one format `in` is a file of: the format whose magic it carries, or else
the one format whose probe claims it

### claims_shared

```mach
pub fun claims_shared(a: *Identify, b: *Identify) bool
```

whether some magic of `a` and some magic of `b` could both match one input

