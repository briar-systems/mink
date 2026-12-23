[mink](../README.md) / [base](README.md) / **fail**

# mink.base.fail

the one failure of mink

a failure never allocates, so building one cannot itself fail, and it stays
small, as every fallible call returns one by value. its words, reason and cite
are static. its file, record, subject and refused value are borrowed:
static, or owned by the scope that called the operation returning it, and a
failure lives no longer than the names it borrows.

so no operation frees what a failure it returns borrows. an operation that
owns names it fails on and frees them as it returns, as a link does, copies
them first into room its caller owns.

Source: [`src/base/fail.mach`](../../../src/base/fail.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Cause`](#cause) | `tag` | why an operation failed |
| [`Location`](#location) | `rec` | where a failure points: a file, a record within it and a byte offset |
| [`Fail`](#fail) | `rec` | a failure, as every fallible operation of mink returns one |
| [`Identity`](#identity) | `rec` | a refusal a caller may act on, one static row declared by the module that refuses |
| [`Option`](#option) | `def` | an option of an operation, by the row the operation defines for it, so a caller that knows where it stated each option can point a refusal of one there |
| [`Asked`](#asked) | `rec` | the option a refusal is of, and which of its elements when it lists several |
| [`Accepts`](#accepts) | `rec` | what a part refused in a failure accepts in its place, read a name at a time |
| [`Refused`](#refused) | `rec` | a value given for one part of what was asked and refused |
| [`Words`](#words) | `rec` | a message's words with its holes, which diag fills: no str a caller can print, so the message is read only through diag.said and the printer |

| Functions | |
| :--- | :--- |
| [`malformed`](#malformed) | a failure saying the input breaks its specification |
| [`unsupported`](#unsupported) | a failure saying the input asks for what mink does not do |
| [`truncated`](#truncated) | a failure saying a read ran past the end of its span |
| [`overflow`](#overflow) | a failure saying arithmetic over untrusted quantities overflowed |
| [`refused`](#refused-1) | a failure saying an allocation or a release was refused |
| [`io`](#io) | a failure saying the file system refused an open, read or write |
| [`missing`](#missing) | a failure saying a file or library the input names does not exist |
| [`overlong`](#overlong) | a failure saying a path is longer than the host names a file by |
| [`internal`](#internal) | a failure saying mink broke an invariant of its own |
| [`in_file`](#in_file) | the same failure in `file` |
| [`in_record`](#in_record) | the same failure inside the record `record`, the innermost record winning |
| [`in_indexed`](#in_indexed) | the same failure inside the `index`th `record`, the innermost record winning |
| [`at_offset`](#at_offset) | the same failure at byte `offset`, the innermost offset winning |
| [`about`](#about) | the same failure about `subject`, the innermost subject winning |
| [`cited`](#cited) | the same failure resting on the authority `cite`, the innermost winning |
| [`because`](#because) | the same failure for the host's reason `reason`, the innermost winning |
| [`valued`](#valued) | the same failure about the number `v`, the innermost number winning |
| [`refusing`](#refusing) | the same failure refusing `r`, the innermost refusal winning |
| [`of_option`](#of_option) | the same failure refusing the caller's option `row`, the innermost option winning |
| [`of_element`](#of_element) | the same failure refusing the `index`th element of the caller's option `row`, the innermost option winning |
| [`identified`](#identified) | the same failure as the refusal `row`, the innermost identity winning |
| [`is_refused`](#is_refused) | whether the failure is a refused allocation or release |
| [`kept`](#kept) | the outcome of two steps run in turn whatever the first gave: the first failure, or `next` when `first` did not fail |
| [`malformed_at`](#malformed_at) | the input breaks its specification at the `index`th `record`, which holds the number `v` as written, such as an index outside the table it names |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `NO_OPTION` | `Option` | `0` | the option of a failure that refuses none |

## Types

### Cause

```mach
pub tag Cause: u8 {
    malformed;
    unsupported;
    truncated;
    overflow;
    refused: std.allocator.Error;
    io;
    missing;
    overlong;
    internal;
}
```

why an operation failed

| Case | Payload | |
| :--- | :--- | :--- |
| `malformed` |  | the input breaks its specification |
| `unsupported` |  | the input is valid but asks for what mink does not do |
| `truncated` |  | a read past the end of its span |
| `overflow` |  | arithmetic over untrusted counts, sizes or offsets overflowed |
| `refused` | `std.allocator.Error` | an allocation or a release was refused |
| `io` |  | the file system refused to open, read or write a file |
| `missing` |  | a file or library the input names does not exist |
| `overlong` |  | a path its caller gave is longer than the host names a file by |
| `internal` |  | mink broke an invariant of its own |

### Location

```mach
pub rec Location {
    file:    str;
    record:  str;
    index:   u64;
    indexed: bool;
    offset:  u64;
    placed:  bool;
}
```

where a failure points: a file, a record within it and a byte offset. each
part is optional, a nil file or record is absent

| Field | Type | |
| :--- | :--- | :--- |
| `file` | `str` | the input's name, borrowed |
| `record` | `str` | the record the failure is in, such as "section header", borrowed |
| `index` | `u64` | the record's index, when indexed |
| `indexed` | `bool` | whether the record names an index |
| `offset` | `u64` | the absolute byte offset of the bad field, when placed |
| `placed` | `bool` | whether an offset is known |

### Fail

```mach
pub rec Fail {
    cause:    Cause;
    words:    Words;
    at:       Location;
    subject:  str;
    value:    opt[i128];
    reason:   str;
    cite:     str;
    refused:  opt[Refused];
    option:   Asked;
    identity: *Identity;
}
```

a failure, as every fallible operation of mink returns one

| Field | Type | |
| :--- | :--- | :--- |
| `cause` | `Cause` | what went wrong |
| `words` | `Words` | the message, holes and all, static |
| `at` | `Location` | where it went wrong |
| `subject` | `str` | the name of the item it is about, borrowed, nil when absent |
| `value` | `opt[i128]` | the one number it is about, absent when none |
| `reason` | `str` | why the host refused, static, nil when absent |
| `cite` | `str` | the authority a refusal rests on, static, nil when absent |
| `refused` | `opt[Refused]` | the value it refuses for one part of what was asked, absent when none |
| `option` | `Asked` | the option of the operation's caller it refuses, NO_OPTION when none |
| `identity` | `*Identity` | which refusal it is, where its caller may act on that, nil when it is only for a reader |

### Identity

```mach
pub rec Identity {
    name: str;
}
```

a refusal a caller may act on, one static row declared by the module that
refuses. a failure is that refusal when its identity is the row's address, so
neither its words nor its cause tell them apart

| Field | Type | |
| :--- | :--- | :--- |
| `name` | `str` | what is refused, for a reader |

### Option

```mach
pub def Option: u8
```

an option of an operation, by the row the operation defines for it, so a
caller that knows where it stated each option can point a refusal of one
there. NO_OPTION names none

### Asked

```mach
pub rec Asked {
    row:     Option;
    index:   u64;
    indexed: bool;
}
```

the option a refusal is of, and which of its elements when it lists several

| Field | Type | |
| :--- | :--- | :--- |
| `row` | `Option` | the option, NO_OPTION when the failure refuses none |
| `index` | `u64` | the element, when indexed |
| `indexed` | `bool` | whether the failure names one element of the option |

### Accepts

```mach
pub rec Accepts {
    name:   fun(*Accepts, usize) str;
    rows:   ptr;
    key:    ptr;
    within: ptr;
}
```

what a part refused in a failure accepts in its place, read a name at a
time

| Field | Type | |
| :--- | :--- | :--- |
| `name` | `fun(*Accepts, usize) str` | the name at an index of what `rows` lists for `key` under `within`, nil past the last |
| `rows` | `ptr` | the rows the names are read from, borrowed, nil when static |
| `key` | `ptr` | the row of another table they are listed for, borrowed, nil when none |
| `within` | `ptr` | what narrows them, borrowed, nil when nothing does |

### Refused

```mach
pub rec Refused {
    part:    str;
    given:   View;
    accepts: opt[Accepts];
}
```

a value given for one part of what was asked and refused

| Field | Type | |
| :--- | :--- | :--- |
| `part` | `str` | the part's name, static |
| `given` | `View` | the text given for it, borrowed, empty where it was left out |
| `accepts` | `opt[Accepts]` | what the part accepts in its place, none where nothing is listed |

### Words

```mach
pub rec Words {
    held: ptr;
}
```

a message's words with its holes, which diag fills: no str a caller can
print, so the message is read only through diag.said and the printer

| Field | Type | |
| :--- | :--- | :--- |
| `held` | `ptr` | the words, static |

## Functions

### malformed

```mach
pub fun malformed(text: str) Fail
```

a failure saying the input breaks its specification

| Parameter | |
| :--- | :--- |
| `text` | the message, static, holes filled by diag |
| **returns** | the failure, with no location or subject yet |

### unsupported

```mach
pub fun unsupported(text: str) Fail
```

a failure saying the input asks for what mink does not do

| Parameter | |
| :--- | :--- |
| `text` | the message, static, holes filled by diag |
| **returns** | the failure, with no location or subject yet |

### truncated

```mach
pub fun truncated(text: str) Fail
```

a failure saying a read ran past the end of its span

| Parameter | |
| :--- | :--- |
| `text` | the message, static, holes filled by diag |
| **returns** | the failure, with no location or subject yet |

### overflow

```mach
pub fun overflow(text: str) Fail
```

a failure saying arithmetic over untrusted quantities overflowed

| Parameter | |
| :--- | :--- |
| `text` | the message, static, holes filled by diag |
| **returns** | the failure, with no location or subject yet |

### refused

```mach
pub fun refused(e: std.allocator.Error) Fail
```

a failure saying an allocation or a release was refused

| Parameter | |
| :--- | :--- |
| `e` | the allocator's error |
| **returns** | the failure, with no location or subject yet |

### io

```mach
pub fun io(text: str) Fail
```

a failure saying the file system refused an open, read or write

| Parameter | |
| :--- | :--- |
| `text` | the message, static, holes filled by diag |
| **returns** | the failure, with no location or subject yet |

### missing

```mach
pub fun missing(text: str) Fail
```

a failure saying a file or library the input names does not exist

| Parameter | |
| :--- | :--- |
| `text` | the message, static, holes filled by diag |
| **returns** | the failure, with no location or subject yet |

### overlong

```mach
pub fun overlong(text: str) Fail
```

a failure saying a path is longer than the host names a file by

| Parameter | |
| :--- | :--- |
| `text` | the message, static, holes filled by diag |
| **returns** | the failure, with no location or subject yet |

### internal

```mach
pub fun internal(text: str) Fail
```

a failure saying mink broke an invariant of its own

| Parameter | |
| :--- | :--- |
| `text` | the message, static, holes filled by diag |
| **returns** | the failure, with no location or subject yet |

### in_file

```mach
pub fun in_file(f: Fail, file: str) Fail
```

the same failure in `file`. a failure that already names a file keeps it

| Parameter | |
| :--- | :--- |
| `f` | the failure |
| `file` | the name of the file, borrowed |
| **returns** | the failure with that stated |

### in_record

```mach
pub fun in_record(f: Fail, record: str) Fail
```

the same failure inside the record `record`, the innermost record winning

| Parameter | |
| :--- | :--- |
| `f` | the failure |
| `record` | the name of the record, borrowed |
| **returns** | the failure with that stated |

### in_indexed

```mach
pub fun in_indexed(f: Fail, record: str, index: u64) Fail
```

the same failure inside the `index`th `record`, the innermost record winning

| Parameter | |
| :--- | :--- |
| `f` | the failure |
| `record` | the name of the record, borrowed |
| `index` | which one it is |
| **returns** | the failure with that stated |

### at_offset

```mach
pub fun at_offset(f: Fail, offset: u64) Fail
```

the same failure at byte `offset`, the innermost offset winning

| Parameter | |
| :--- | :--- |
| `f` | the failure |
| `offset` | the absolute byte offset of the bad field |
| **returns** | the failure with that stated |

### about

```mach
pub fun about(f: Fail, subject: str) Fail
```

the same failure about `subject`, the innermost subject winning

| Parameter | |
| :--- | :--- |
| `f` | the failure |
| `subject` | the name of the item, borrowed |
| **returns** | the failure with that stated |

### cited

```mach
pub fun cited(f: Fail, cite: str) Fail
```

the same failure resting on the authority `cite`, the innermost winning

| Parameter | |
| :--- | :--- |
| `f` | the failure |
| `cite` | the authority, static |
| **returns** | the failure with that stated |

### because

```mach
pub fun because(f: Fail, reason: str) Fail
```

the same failure for the host's reason `reason`, the innermost winning

| Parameter | |
| :--- | :--- |
| `f` | the failure |
| `reason` | the reason, static |
| **returns** | the failure with that stated |

### valued

```mach
pub fun valued(f: Fail, v: i128) Fail
```

the same failure about the number `v`, the innermost number winning

| Parameter | |
| :--- | :--- |
| `f` | the failure |
| `v` | the number |
| **returns** | the failure with that stated |

### refusing

```mach
pub fun refusing(f: Fail, r: Refused) Fail
```

the same failure refusing `r`, the innermost refusal winning

| Parameter | |
| :--- | :--- |
| `f` | the failure |
| `r` | the value refused and the part it was given for |
| **returns** | the failure with that stated |

### of_option

```mach
pub fun of_option(f: Fail, row: Option) Fail
```

the same failure refusing the caller's option `row`, the innermost option
winning

| Parameter | |
| :--- | :--- |
| `f` | the failure |
| `row` | the option |
| **returns** | the failure with that stated |

### of_element

```mach
pub fun of_element(f: Fail, row: Option, index: u64) Fail
```

the same failure refusing the `index`th element of the caller's option
`row`, the innermost option winning

| Parameter | |
| :--- | :--- |
| `f` | the failure |
| `row` | the option |
| `index` | the element |
| **returns** | the failure with that stated |

### identified

```mach
pub fun identified(f: Fail, row: *Identity) Fail
```

the same failure as the refusal `row`, the innermost identity winning

| Parameter | |
| :--- | :--- |
| `f` | the failure |
| `row` | the refusal, static |
| **returns** | the failure with that stated |

### is_refused

```mach
pub fun is_refused(f: Fail) bool
```

whether the failure is a refused allocation or release

| Parameter | |
| :--- | :--- |
| `f` | the failure |
| **returns** | true for one `refused` made |

### kept

```mach
pub fun kept(first: err[Fail], next: err[Fail]) err[Fail]
```

the outcome of two steps run in turn whatever the first gave: the first
failure, or `next` when `first` did not fail

| Parameter | |
| :--- | :--- |
| `first` | the outcome of the first step |
| `next` | the outcome of the step after it |
| **returns** | the outcome of both |

### malformed_at

```mach
pub fun malformed_at(text: str, record: str, index: u64, v: i128) Fail
```

the input breaks its specification at the `index`th `record`, which holds the
number `v` as written, such as an index outside the table it names

| Parameter | |
| :--- | :--- |
| `text` | the message, static, holes filled by diag |
| `record` | the name of the record, borrowed |
| `index` | which one it is |
| `v` | the number |
| **returns** | the failure, with no file or subject yet |

