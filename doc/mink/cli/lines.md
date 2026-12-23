[mink](../README.md) / [cli](README.md) / **lines**

# mink.cli.lines

how every line mink prints for a person is laid out: a result, a log line
and a fact beneath one, and the one written form of a duration, a size, a
count and a path, the forms mach's readout writes

a result is a verb from one closed table and what it acted on, on one line,
then its fields beneath it, one a line, indented INDENT, each key padded to
the widest key shown and GAP before its value. a field with nothing to say
is left out, so a count of zero is never printed.

a log line is a stamp, the seconds since the command began to a hundredth
in brackets, then a label in LABEL_W columns and a time right-aligned in
TIME_W, and what follows them is the caller's. an item a stage processed is
indented two inside the label's column. a fact is indented to where a log
line's text starts, FACT_LEAD, its key in FACT_KEY_W columns and then its
value.

a number is rounded to the nearest of its last digit, and shows a tenth
while it is under ten of its unit: a size is exact bytes below a KiB, then
KiB, MiB or GiB (`1.5 KiB`, `51 KiB`); a duration is microseconds below a
millisecond, milliseconds below a second (`1.5ms`, `468ms`), seconds to a
tenth below a minute (`18.5s`), then minutes and whole seconds. a count of
one takes the singular noun. a path drops its leading `./`.

Source: [`src/cli/lines.mach`](../../../src/cli/lines.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Text`](#text) | `rec` | storage one written value lives in while its line is written |
| [`Verb`](#verb) | `def` | what a result says was done, the word that opens it |
| [`Field`](#field) | `rec` | one line of a result's block: what the value is, then the value |

| Functions | |
| :--- | :--- |
| [`count`](#count) | a count in decimal |
| [`nonzero`](#nonzero) | a count as a field's value: nil for none, which leaves the field out |
| [`duration`](#duration) | a measured duration, rounded to the nearest of its last digit: a tenth below ten of microseconds or milliseconds and whole above, seconds to a tenth below a minute, then minutes and whole seconds |
| [`size`](#size) | a size in bytes: exact below a KiB, then the largest binary unit it holds one of, rounded to the nearest tenth below ten of the unit and to the nearest whole above |
| [`noun`](#noun) | the noun a count takes |
| [`path`](#path) | a path as a line shows it, without a leading `./` |
| [`last`](#last) | the last component of the path `p`, borrowed from it, as a result names the file it wrote |
| [`result`](#result) | append a result to `out`: its verb and what it acted on on one line, then each of the `n` fields at `fields` that has a value on a line of its own, indented INDENT, its key padded to the widest key shown and GAP before its value |
| [`lead`](#lead) | append a log line's lead to `out`: the stamp of `since`, the time since the command began, then `label`, indented two for an item a stage processed, in its column, then `time` right-aligned in its column |
| [`fact`](#fact) | append a fact beneath a log line to `out`: its key in a column, then its value |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `TEXT_CAP` | `usize` | `48` | the room one written number, duration or size takes, its terminator included |
| `LINKED` | `Verb` | `0` |  |
| `FAILED` | `Verb` | `1` |  |
| `INDENT` | `usize` | `2` | the spaces a result's fields are indented by |
| `GAP` | `usize` | `2` | the spaces between a field's padded key and its value |
| `LABEL_W` | `usize` | `11` | a log line's label column, its time column, the stamp's digits, and the lead and key column of a fact beneath a log line |
| `TIME_W` | `usize` | `6` |  |
| `STAMP_W` | `usize` | `6` |  |
| `FACT_LEAD` | `usize` | `28` |  |
| `FACT_KEY_W` | `usize` | `12` |  |

## Types

### Text

```mach
pub rec Text {
    bytes: [TEXT_CAP]u8;
}
```

storage one written value lives in while its line is written

### Verb

```mach
pub def Verb: u8
```

what a result says was done, the word that opens it

### Field

```mach
pub rec Field {
    key:   str;
    value: str;
}
```

one line of a result's block: what the value is, then the value

| Field | Type | |
| :--- | :--- | :--- |
| `key` | `str` | the field's name, as `time` |
| `value` | `str` | what the result has for it, nil or empty for nothing, which leaves the field out |

## Functions

### count

```mach
pub fun count(t: *Text, n: u64) str
```

a count in decimal

### nonzero

```mach
pub fun nonzero(t: *Text, n: u64) str
```

a count as a field's value: nil for none, which leaves the field out

### duration

```mach
pub fun duration(t: *Text, d: Duration) str
```

a measured duration, rounded to the nearest of its last digit: a tenth below
ten of microseconds or milliseconds and whole above, seconds to a tenth
below a minute, then minutes and whole seconds. zero is `0us`

### size

```mach
pub fun size(t: *Text, bytes: u64) str
```

a size in bytes: exact below a KiB, then the largest binary unit it holds
one of, rounded to the nearest tenth below ten of the unit and to the
nearest whole above

### noun

```mach
pub fun noun(n: u64, one: str, many: str) str
```

the noun a count takes

### path

```mach
pub fun path(p: str) str
```

a path as a line shows it, without a leading `./`

### last

```mach
pub fun last(p: str) str
```

the last component of the path `p`, borrowed from it, as a result names
the file it wrote

### result

```mach
pub fun result(out: *Sink, v: Verb, subject: str, fields: *Field, n: usize) err[Fail]
```

append a result to `out`: its verb and what it acted on on one line, then
each of the `n` fields at `fields` that has a value on a line of its own,
indented INDENT, its key padded to the widest key shown and GAP before its
value

### lead

```mach
pub fun lead(out: *Sink, since: Duration, item: bool, label: str, time: str) err[Fail]
```

append a log line's lead to `out`: the stamp of `since`, the time since the
command began, then `label`, indented two for an item a stage processed,
in its column, then `time` right-aligned in its column. what follows on
the line is the caller's

### fact

```mach
pub fun fact(out: *Sink, key: str, value: str) err[Fail]
```

append a fact beneath a log line to `out`: its key in a column, then its
value

