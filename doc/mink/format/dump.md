[mink](../README.md) / [format](README.md) / **dump**

# mink.format.dump

the text form of any format's model

a format's dump walks its model in model order and names each field by a
key into the format's own field table, so the names can follow what
llvm-readobj prints. records nest as `Name {` ... `}`, one field per line,
indented two spaces a level. names are quoted with every byte outside
printable ascii, and every quote and backslash, written as an escape. the
dumper keeps the first failure of a dump and writes nothing after it, so a
format's walk calls its writes one after another and the dump's owner asks
for the failure once, at the end.

Source: [`src/format/dump.mach`](../../../src/format/dump.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Dumper`](#dumper) | `rec` | out:         where the text goes fields:      the format's field names, by key field_count: how many depth:       how many records are open failed:      the first failure of the dump, after which every write does              nothing |

| Functions | |
| :--- | :--- |
| [`make`](#make) | a dumper writing to `out` at depth zero with no failure kept |
| [`keep`](#keep) | keep `f` as the dump's failure unless an earlier one is kept |
| [`keep_outcome`](#keep_outcome) | keep the failure of `w`, when it failed, unless an earlier one is kept |
| [`result`](#result) | the first failure of the dump, ok when it wrote everything |
| [`begin`](#begin) | open a record named by `key` |
| [`labelled_begin`](#labelled_begin) | open a record named by `prefix` and the `n` bytes at `p`, `prefix NAME {` |
| [`end`](#end) | close the innermost record |
| [`list_begin`](#list_begin) | open a list named by `key`, `Key [`, whose items follow one per line |
| [`valued_list_begin`](#valued_list_begin) | open a list named by `key` that carries a value, `Key [ (0x..)` |
| [`nest`](#nest) | open a nested level without a record of its own, for a caller that writes its own lead line and closes it with list_end |
| [`block_begin`](#block_begin) | open a block named by `key`, `Key (`, whose lines follow one per line |
| [`block_end`](#block_end) | close the innermost block |
| [`row`](#row) | the indentation of a line the caller writes itself, inside a block or a list |
| [`list_end`](#list_end) | close the innermost list |
| [`item`](#item) | one item of a list, `Name (0x..)`, the name as the caller spells it |
| [`decimal`](#decimal) | one field `key` with `v` in decimal, `Key: N` |
| [`signed`](#signed) | one field `key` with `v` in signed decimal, a minus before a negative value |
| [`hex`](#hex) | one field `key` with `v` in hexadecimal, `Key: 0x..` |
| [`flag`](#flag) | one single-bit constant `name` of `bit`, printed when `rest` holds its bit and cleared from `rest` |
| [`masked`](#masked) | one value `name` of a field of several bits, printed when the bits of `rest` under `mask` hold `value` and cleared from `rest` |
| [`flags_rest`](#flags_rest) | the bits `rest` keeps after the flags named, then the whole value `v`, closing a flags field whose lead `field` printed |
| [`named`](#named) | a number that prints its name before it, `Key: NAME (0x..)`, or `Key: 0x..` when it has none |
| [`labelled`](#labelled) | a number with the bytes `label` before it, `Key: LABEL (N)`, for a value that names a string of the file |
| [`digits`](#digits) | the `n` bytes at `p` as one run of hex digits, no separators |
| [`string`](#string) | the `n` bytes at `p` as a value, unquoted, for a name a format prints as it is |
| [`unread`](#unread) | why the part the field holds was not read, the message of `f` as diag says it |
| [`raw`](#raw) | the `n` bytes at `p`, as they are and with no key or line end |
| [`char`](#char) | one byte of text, as it is |
| [`decimal_value`](#decimal_value) | `v` in decimal, with no key or line end |
| [`text`](#text) | the text `t`, as it is, for a value a format prints by hand |
| [`hex_value`](#hex_value) | `v` in hexadecimal with its 0x prefix, and no key or line end |
| [`name`](#name) | the `n` bytes at `p` as a quoted, escaped name |
| [`escape`](#escape) | one byte of a quoted name, escaped as a name's bytes are, with no key or quotes |
| [`bytes`](#bytes) | the `n` bytes at `p` as space-separated hex pairs |
| [`field`](#field) | indentation and `Name: `, the lead of a field whose value the caller prints |
| [`reason`](#reason) | the field `key` naming why a piece is held raw |

---

## Types

### Dumper

```mach
pub rec Dumper {
    out:         *Sink;
    fields:      *str;
    field_count: usize;
    depth:       usize;
    failed:      opt[Fail];
}
```

out:         where the text goes
fields:      the format's field names, by key
field_count: how many
depth:       how many records are open
failed:      the first failure of the dump, after which every write does
             nothing

## Functions

### make

```mach
pub fun make(out: *Sink, fields: *str, field_count: usize) Dumper
```

a dumper writing to `out` at depth zero with no failure kept

| Parameter | |
| :--- | :--- |
| `out` | where the text goes, which the caller owns |
| `fields` | the format's field names, by key |
| `field_count` | how many names `fields` holds |
| **returns** | the dumper |

### keep

```mach
pub fun keep(d: *Dumper, f: Fail)
```

keep `f` as the dump's failure unless an earlier one is kept

### keep_outcome

```mach
pub fun keep_outcome(d: *Dumper, w: err[Fail])
```

keep the failure of `w`, when it failed, unless an earlier one is kept

### result

```mach
pub fun result(d: *Dumper) err[Fail]
```

the first failure of the dump, ok when it wrote everything

### begin

```mach
pub fun begin(d: *Dumper, key: u32)
```

open a record named by `key`

### labelled_begin

```mach
pub fun labelled_begin(d: *Dumper, prefix: str, p: *u8, n: usize)
```

open a record named by `prefix` and the `n` bytes at `p`, `prefix NAME {`

### end

```mach
pub fun end(d: *Dumper)
```

close the innermost record

### list_begin

```mach
pub fun list_begin(d: *Dumper, key: u32)
```

open a list named by `key`, `Key [`, whose items follow one per line

### valued_list_begin

```mach
pub fun valued_list_begin(d: *Dumper, key: u32, v: u64)
```

open a list named by `key` that carries a value, `Key [ (0x..)`

### nest

```mach
pub fun nest(d: *Dumper)
```

open a nested level without a record of its own, for a caller that writes its
own lead line and closes it with list_end

### block_begin

```mach
pub fun block_begin(d: *Dumper, key: u32)
```

open a block named by `key`, `Key (`, whose lines follow one per line

### block_end

```mach
pub fun block_end(d: *Dumper)
```

close the innermost block

### row

```mach
pub fun row(d: *Dumper)
```

the indentation of a line the caller writes itself, inside a block or a list

### list_end

```mach
pub fun list_end(d: *Dumper)
```

close the innermost list

### item

```mach
pub fun item(d: *Dumper, name: str, v: u64)
```

one item of a list, `Name (0x..)`, the name as the caller spells it

### decimal

```mach
pub fun decimal(d: *Dumper, key: u32, v: u64)
```

one field `key` with `v` in decimal, `Key: N`

### signed

```mach
pub fun signed(d: *Dumper, key: u32, v: i64)
```

one field `key` with `v` in signed decimal, a minus before a negative value

### hex

```mach
pub fun hex(d: *Dumper, key: u32, v: u64)
```

one field `key` with `v` in hexadecimal, `Key: 0x..`

### flag

```mach
pub fun flag(d: *Dumper, rest: *u64, bit: u64, name: str)
```

one single-bit constant `name` of `bit`, printed when `rest` holds its bit and
cleared from `rest`. a multi-bit constant is a mask, not a flag, and is skipped

### masked

```mach
pub fun masked(d: *Dumper, rest: *u64, mask: u64, value: u64, name: str)
```

one value `name` of a field of several bits, printed when the bits of `rest`
under `mask` hold `value` and cleared from `rest`. a value of no bits names
nothing set and is skipped

### flags_rest

```mach
pub fun flags_rest(d: *Dumper, rest: u64, v: u64)
```

the bits `rest` keeps after the flags named, then the whole value `v`, closing
a flags field whose lead `field` printed

### named

```mach
pub fun named(d: *Dumper, key: u32, v: u64, name: opt[str])
```

a number that prints its name before it, `Key: NAME (0x..)`, or `Key: 0x..`
when it has none

### labelled

```mach
pub fun labelled(d: *Dumper, key: u32, v: u64, label: *u8, n: usize)
```

a number with the bytes `label` before it, `Key: LABEL (N)`, for a value
that names a string of the file

### digits

```mach
pub fun digits(d: *Dumper, key: u32, p: *u8, n: usize)
```

the `n` bytes at `p` as one run of hex digits, no separators

### string

```mach
pub fun string(d: *Dumper, key: u32, p: *u8, n: usize)
```

the `n` bytes at `p` as a value, unquoted, for a name a format prints as it is

### unread

```mach
pub fun unread(d: *Dumper, key: u32, f: Fail)
```

why the part the field holds was not read, the message of `f` as diag says it

### raw

```mach
pub fun raw(d: *Dumper, p: *u8, n: usize)
```

the `n` bytes at `p`, as they are and with no key or line end

### char

```mach
pub fun char(d: *Dumper, c: u8)
```

one byte of text, as it is

### decimal_value

```mach
pub fun decimal_value(d: *Dumper, v: u64)
```

`v` in decimal, with no key or line end

### text

```mach
pub fun text(d: *Dumper, t: str)
```

the text `t`, as it is, for a value a format prints by hand

### hex_value

```mach
pub fun hex_value(d: *Dumper, v: u64)
```

`v` in hexadecimal with its 0x prefix, and no key or line end

### name

```mach
pub fun name(d: *Dumper, key: u32, p: *u8, n: usize)
```

the `n` bytes at `p` as a quoted, escaped name

### escape

```mach
pub fun escape(d: *Dumper, b: u8)
```

one byte of a quoted name, escaped as a name's bytes are, with no key or quotes

### bytes

```mach
pub fun bytes(d: *Dumper, key: u32, p: *u8, n: usize)
```

the `n` bytes at `p` as space-separated hex pairs

### field

```mach
pub fun field(d: *Dumper, key: u32)
```

indentation and `Name: `, the lead of a field whose value the caller prints

### reason

```mach
pub fun reason(d: *Dumper, key: u32, w: *Why)
```

the field `key` naming why a piece is held raw

