[mink](../../README.md) / [lower](../README.md) / [dwarf](README.md) / **header**

# mink.lower.dwarf.header

the headers DWARF sections open their contributions with, decoded once for
the walk of section offsets and the reader of line tables

a contribution to a section states its own length, whose width says whether
its offsets take four bytes or eight (DWARF 5, 7.4). a line table goes on
with a header of versions 2 through 5 (DWARF 5, 6.2.4), whose version 5
directory and file tables each state the forms of their entries and how many
entries follow. what is read here is where fields lie. what a field means,
and which values a reader takes, is the reader's.

Source: [`src/lower/dwarf/header.mach`](../../../../src/lower/dwarf/header.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Contribution`](#contribution) | `rec` | how far a contribution runs |
| [`Line`](#line) | `rec` | a line table's header, up to its directory table |
| [`Format`](#format) | `rec` | one field of each entry of a version 5 directory or file table |
| [`Entries`](#entries) | `rec` | the head of a version 5 directory or file table |

| Functions | |
| :--- | :--- |
| [`contribution`](#contribution-1) | read the unit length at `at` of a section, leaving the reader past it |
| [`line`](#line-1) | read the header of the line table at `at`, leaving the reader at its directory table |
| [`entries`](#entries-1) | read the head of a version 5 line table's directory or file table, leaving the reader at its first entry |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `FORMATS_MAX` | `usize` | `255` | the most entry formats a directory or file table states, its count being one byte |

## Types

### Contribution

```mach
pub rec Contribution {
    width: u8;
    end:   u64;
}
```

how far a contribution runs

| Field | Type | |
| :--- | :--- | :--- |
| `width` | `u8` | the bytes its section offsets take, 4 in 32-bit DWARF and 8 in 64-bit |
| `end` | `u64` | the offset past it in its section |

### Line

```mach
pub rec Line {
    version:    u16;
    width:      u8;
    address:    u8;
    selector:   u8;
    minimum:    u8;
    operations: u8;
    statement:  bool;
    base:       i8;
    range:      u8;
    opcode:     u8;
    lengths:    *u8;
    program:    u64;
    end:        u64;
}
```

a line table's header, up to its directory table

| Field | Type | |
| :--- | :--- | :--- |
| `version` | `u16` | its DWARF version, 2 to 5 |
| `width` | `u8` | the bytes a section offset takes |
| `address` | `u8` | the bytes an address takes, zero before version 5, which states none |
| `selector` | `u8` | the bytes a segment selector takes, zero before version 5 |
| `minimum` | `u8` | its minimum instruction length |
| `operations` | `u8` | its maximum operations per instruction, one before version 4 |
| `statement` | `bool` | its default is_stmt |
| `base` | `i8` | its line base |
| `range` | `u8` | its line range, as stated, so possibly zero |
| `opcode` | `u8` | its opcode base, never zero |
| `lengths` | `*u8` | the operand count of each standard opcode from 1, one fewer than `opcode`, borrowed from the section |
| `program` | `u64` | where its line program starts, at most `end` |
| `end` | `u64` | the offset past the table |

### Format

```mach
pub rec Format {
    content: u64;
    form:    u64;
}
```

one field of each entry of a version 5 directory or file table

| Field | Type | |
| :--- | :--- | :--- |
| `content` | `u64` | what the field states, a DW_LNCT code |
| `form` | `u64` | how it is held, a DW_FORM code |

### Entries

```mach
pub rec Entries {
    formats: usize;
    count:   u64;
}
```

the head of a version 5 directory or file table

| Field | Type | |
| :--- | :--- | :--- |
| `formats` | `usize` | how many formats each entry follows |
| `count` | `u64` | how many entries follow, no more than the header has bytes for |

## Functions

### contribution

```mach
pub fun contribution(t: *Reader, at: u64) res[Contribution, Fail]
```

read the unit length at `at` of a section, leaving the reader past it

| Parameter | |
| :--- | :--- |
| `t` | the reader of the whole section, from its first byte |
| `at` | where the contribution starts |
| **returns** | how far it runs, or a malformed failure for a reserved length or one running past the section |

### line

```mach
pub fun line(t: *Reader, at: u64) res[Line, Fail]
```

read the header of the line table at `at`, leaving the reader at its
directory table

| Parameter | |
| :--- | :--- |
| `t` | the reader of the whole section, from its first byte |
| `at` | where the table starts |
| **returns** | the header, or a malformed failure for a version that is not read, a header running past its table or an opcode base of zero |

### entries

```mach
pub fun entries(t: *Reader, h: *Line, formats: *Format) res[Entries, Fail]
```

read the head of a version 5 line table's directory or file table, leaving
the reader at its first entry

each entry states at least a path, which takes a byte or more in every form.
a count past the bytes the header has left is therefore false, and refusing
it bounds what a reader does for a table whose entries take no bytes.

| Parameter | |
| :--- | :--- |
| `t` | the reader, at the table |
| `h` | the header of the line table |
| `formats` | the formats of an entry in order, room for FORMATS_MAX |
| **returns** | how many formats and entries there are, or a malformed failure for more entries than the header can hold |

