[mink](../README.md) / [base](README.md) / **diag**

# mink.base.diag

renders a failure, or a note of what a run did, in the form of mach's
command line: a headline of the tool's code and the message, then the place
after `@`, then what a refused part accepts as a note

    error[mink] read past the end of the data
      @ a.o, section header 7, offset 0x1c8

a message is a sentence. where it names the item it is about, `{}` stands for
the item, the subject or else the text given for the refused part, written in
backticks; where it names the file as its actor, `{at}` stands for the file.
an item or a file the message names leaves the place, and what the message
does not name stays there:

    error[target] no system is named `bogus`
      @ target, sys
      note it accepts linux, darwin, ...
    note[mink] main.o refers to `memcpy`

a failure the host refused names the host's reason after the message, and a
failure resting on an authority names it last, each in parentheses:

    error[mink] cannot read the file (not found)
      @ a.o

a note of what a run did is one line, what is left of its place in
parentheses, and a failure set into another tool's message is one line of the
same parts with no head: `summary`. a sink of notes holds them one a line,
and `line` reads each back without its head, for a tool that sets them
beneath a diagnostic of its own

Source: [`src/base/diag.mach`](../../../src/base/diag.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Line`](#line) | `rec` | one note of a sink of notes, which holds them one a line, each headed by NOTE and ended by a newline |

| Functions | |
| :--- | :--- |
| [`render`](#render) | append the diagnostic for `f`, headed by the caller's `code` as it spells it, nothing where nil, each of its lines ending in a newline, to `out` |
| [`summary`](#summary) | append the diagnostic for `f` as one line with no head and no newline, for a tool that sets it into a message of its own: the message, then the place in parentheses, then what a refused part accepts |
| [`said`](#said) | append the message of `f` alone, its item and file set in, with the host's reason and the authority, for a tool that writes the place in its own way |
| [`names_item`](#names_item) | whether the message of `f` names the item it is about, so a tool leaves it out of the place |
| [`note`](#note) | append a note of what a run did rather than a failure, about `subject` at `at`, and a newline to `out` |
| [`note_named`](#note_named) | append a note about the name `name`, whose bytes are borrowed only for the call, as `note` does |
| [`note_quoting`](#note_quoting) | append a note about the name `name`, none for none, as `note` does, its sentence followed by `quoted`, words an input states, on the one line, a line break in them written as a space |
| [`note_valued`](#note_valued) | append a note about `subject` and its value `value` at `at`, as `note` does |
| [`line`](#line-1) | the note of `notes` that starts at `at`, an offset below its length |
| [`record`](#record) | append the record `at` names, as `record` or `record index`, as every diagnostic writes it |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `PREFIX` | `*u8` | `"error[mink] "` | mink's own code, which heads every failure mink prints |
| `NOTE` | `*u8` | `"note[mink] "` | the head of every note of what a run did |

## Types

### Line

```mach
pub rec Line {
    text: View;
    next: usize;
}
```

one note of a sink of notes, which holds them one a line, each headed by
NOTE and ended by a newline

| Field | Type | |
| :--- | :--- | :--- |
| `text` | `View` | the note without its head or its newline, borrowed from the sink |
| `next` | `usize` | where the note after it starts, the sink's length after the last |

## Functions

### render

```mach
pub fun render(code: str, f: Fail, out: *Sink) err[Fail]
```

append the diagnostic for `f`, headed by the caller's `code` as it spells
it, nothing where nil, each of its lines ending in a newline, to `out`

### summary

```mach
pub fun summary(f: Fail, out: *Sink) err[Fail]
```

append the diagnostic for `f` as one line with no head and no newline, for a
tool that sets it into a message of its own: the message, then the place in
parentheses, then what a refused part accepts

### said

```mach
pub fun said(f: Fail, out: *Sink) err[Fail]
```

append the message of `f` alone, its item and file set in, with the host's reason
and the authority, for a tool that writes the place in its own way

### names_item

```mach
pub fun names_item(f: Fail) bool
```

whether the message of `f` names the item it is about, so a tool leaves it out of the place

### note

```mach
pub fun note(at: Location, subject: str, text: str, out: *Sink) err[Fail]
```

append a note of what a run did rather than a failure, about `subject` at
`at`, and a newline to `out`

### note_named

```mach
pub fun note_named(at: Location, name: View, text: str, out: *Sink) err[Fail]
```

append a note about the name `name`, whose bytes are borrowed only for the
call, as `note` does

### note_quoting

```mach
pub fun note_quoting(at: Location, name: opt[View], text: str, quoted: View, out: *Sink) err[Fail]
```

append a note about the name `name`, none for none, as `note` does, its
sentence followed by `quoted`, words an input states, on the one line, a
line break in them written as a space

### note_valued

```mach
pub fun note_valued(at: Location, subject: str, value: i128, text: str, out: *Sink) err[Fail]
```

append a note about `subject` and its value `value` at `at`, as `note` does

### line

```mach
pub fun line(notes: *Sink, at: usize) Line
```

the note of `notes` that starts at `at`, an offset below its length. a line
a writer left without the head is read whole, and the last without its
newline ends with the sink

### record

```mach
pub fun record(at: Location, out: *Sink) err[Fail]
```

append the record `at` names, as `record` or `record index`, as every
diagnostic writes it

