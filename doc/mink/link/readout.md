[mink](../README.md) / [link](README.md) / **readout**

# mink.link.readout

what a link tells the caller who watches it: each stage of its work as it
closes, and each item a stage processed as it finishes

a stage is a span of the link a person reads as one step, the way mach's
readout reads a build's phases: reading the inputs, resolving their names,
laying out the image and writing it. each of the link's phases belongs to
one stage, the stages run in their table's order and each at most once, and
an archive, which resolves and lays out nothing, reads and writes. a stage
closes with its wall time and what it made, read through its row: a count
of its noun, or the bytes it wrote. a stage the link was refused in closes
with the errors it reported and no count, and no stage follows it.

a watcher is a function and its context. every event reaches it on the
thread that called the link, in the order the events happened, so it keeps
no lock, and what an event names is borrowed for the call alone. a link no
one watches reads no clock and makes no event. a new stage is a row of the
table and a new kind of event a variant of `Event`, which a watcher that
selects only what it knows reads without change.

Source: [`src/link/readout.mach`](../../../src/link/readout.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Stage`](#stage) | `def` | a stage of the link, an index into the table of stages |
| [`Measure`](#measure) | `def` | what the count a stage closes with measures |
| [`Row`](#row) | `rec` | one stage |
| [`Item`](#item) | `rec` | an item a stage finished, as the inputs it read |
| [`Close`](#close) | `rec` | a stage closed |
| [`Event`](#event) | `tag` | what a link tells its watcher |
| [`Watcher`](#watcher) | `rec` | who watches a link |
| [`Instant`](#instant) | `def` | an instant a duration is measured from, none when the clock refused it, so a duration measured from it is zero rather than invented |
| [`Watch`](#watch) | `rec` | the stage a link has open, as the link tells its watcher of it |

| Functions | |
| :--- | :--- |
| [`row`](#row-1) | the row of the stage `s` |
| [`sample`](#sample) | the instant now, none on a host with no clock or when the clock refused |
| [`elapsed`](#elapsed) | the time since `start`, zero when either sample is absent |
| [`watch`](#watch-1) | a watch of a link for `w`, nil for none |
| [`watched`](#watched) | whether anyone watches the link of `w`, so it times what it does |
| [`within`](#within) | whether `s` is the stage open in `w` |
| [`enter`](#enter) | open the stage `s` in `w`, once the stage open before it is closed |
| [`close`](#close-1) | close the stage open in `w`, which made `count` as its row measures, and tell the watcher |
| [`refused`](#refused) | close the stage open in `w` as the one the link was refused in, and tell the watcher |
| [`item`](#item-1) | tell the watcher of `w` that the stage open finished the item `name`, which took `took` |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `READ` | `Stage` | `0` |  |
| `RESOLVE` | `Stage` | `1` |  |
| `LAYOUT` | `Stage` | `2` |  |
| `WRITE` | `Stage` | `3` |  |
| `STAGE_COUNT` | `usize` | `4` |  |
| `COUNTED` | `Measure` | `0` | things of the stage's noun |
| `SIZED` | `Measure` | `1` | bytes |
| `LABEL_MAX` | `usize` | `11` | the longest label a stage has, the room a log line keeps for it |

## Types

### Stage

```mach
pub def Stage: u8
```

a stage of the link, an index into the table of stages

### Measure

```mach
pub def Measure: u8
```

what the count a stage closes with measures

### Row

```mach
pub rec Row {
    label:   str;
    measure: Measure;
    one:     str;
    many:    str;
}
```

one stage

| Field | Type | |
| :--- | :--- | :--- |
| `label` | `str` | its name in a log line, a word of at most LABEL_MAX bytes |
| `measure` | `Measure` | what its count measures |
| `one` | `str` | the noun of a count of one, nil for a sized stage |
| `many` | `str` | the noun of any other count, nil for a sized stage |

### Item

```mach
pub rec Item {
    stage:   Stage;
    name:    str;
    elapsed: Duration;
}
```

an item a stage finished, as the inputs it read

| Field | Type | |
| :--- | :--- | :--- |
| `stage` | `Stage` | the stage |
| `name` | `str` | the item, as its stage names it, borrowed for the call |
| `elapsed` | `Duration` | how long it took on the thread that ran it |

### Close

```mach
pub rec Close {
    stage:   Stage;
    elapsed: Duration;
    count:   u64;
    errors:  u32;
}
```

a stage closed

| Field | Type | |
| :--- | :--- | :--- |
| `stage` | `Stage` | the stage |
| `elapsed` | `Duration` | its wall time |
| `count` | `u64` | what it made, read through its row's measure, zero when it was refused |
| `errors` | `u32` | the errors it reported, so it made nothing after them |

### Event

```mach
pub tag Event: u8 {
    item:  Item;
    close: Close;
}
```

what a link tells its watcher

### Watcher

```mach
pub rec Watcher {
    context: ptr;
    on:      fun(ptr, *Event);
}
```

who watches a link

| Field | Type | |
| :--- | :--- | :--- |
| `context` | `ptr` | the watcher's own, handed back with each event |
| `on` | `fun(ptr, *Event)` | what reads each event |

### Instant

```mach
pub def Instant: opt[std.chrono.time.Instant]
```

an instant a duration is measured from, none when the clock refused it,
so a duration measured from it is zero rather than invented

### Watch

```mach
pub rec Watch {
    watcher: *Watcher;
    stage:   Stage;
    opened:  Instant;
    open:    bool;
}
```

the stage a link has open, as the link tells its watcher of it

| Field | Type | |
| :--- | :--- | :--- |
| `watcher` | `*Watcher` | who watches, nil for a link no one watches |
| `stage` | `Stage` | the stage open |
| `opened` | `Instant` | when it opened |
| `open` | `bool` | whether a stage is open |

## Functions

### row

```mach
pub fun row(s: Stage) *Row
```

the row of the stage `s`

### sample

```mach
pub fun sample() Instant
```

the instant now, none on a host with no clock or when the clock refused

### elapsed

```mach
pub fun elapsed(start: Instant) Duration
```

the time since `start`, zero when either sample is absent

### watch

```mach
pub fun watch(w: *Watcher) Watch
```

a watch of a link for `w`, nil for none

### watched

```mach
pub fun watched(w: *Watch) bool
```

whether anyone watches the link of `w`, so it times what it does

### within

```mach
pub fun within(w: *Watch, s: Stage) bool
```

whether `s` is the stage open in `w`

### enter

```mach
pub fun enter(w: *Watch, s: Stage)
```

open the stage `s` in `w`, once the stage open before it is closed

### close

```mach
pub fun close(w: *Watch, count: u64)
```

close the stage open in `w`, which made `count` as its row measures, and
tell the watcher. nothing is open after

### refused

```mach
pub fun refused(w: *Watch)
```

close the stage open in `w` as the one the link was refused in, and tell
the watcher. nothing is open after

### item

```mach
pub fun item(w: *Watch, name: str, took: Duration)
```

tell the watcher of `w` that the stage open finished the item `name`,
which took `took`

