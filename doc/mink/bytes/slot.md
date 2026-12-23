[mink](../README.md) / [bytes](README.md) / **slot**

# mink.bytes.slot

where a field lies in a fixed record

a format's shape tables name each field of a record by its slot, so one
record layout serves every class and byte order of the format.

Source: [`src/bytes/slot.mach`](../../../src/bytes/slot.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Slot`](#slot) | `rec` | where a field lies in its record |
| [`Cell`](#cell) | `rec` | the fields of one record being written, the first refusal kept |

| Functions | |
| :--- | :--- |
| [`field`](#field) | the field `s` of the record at `p`, in `order` |
| [`set_field`](#set_field) | set the field `s` of the record at `p` to the low bytes of `v`, in `order` |
| [`cell`](#cell-1) | a cell over the record at `p`, with no refusal yet |
| [`refuse`](#refuse) | keep the refusal `f` of the record being written, unless it was refused before |
| [`put`](#put) | set the field `s` to `v`, refusing a value its width cannot hold |
| [`put_signed`](#put_signed) | set the field `s` to the signed `v` in two's complement, refusing a value its width cannot hold |
| [`done`](#done) | the first refusal of the record `index` of `record`, or ok |

---

## Types

### Slot

```mach
pub rec Slot {
    offset: u8;
    width:  u8;
}
```

where a field lies in its record. a width of zero is a field the record
does not have

### Cell

```mach
pub rec Cell {
    p:     *u8;
    order: Order;
    bad:   bool;
    first: Fail;
}
```

the fields of one record being written, the first refusal kept

## Functions

### field

```mach
pub fun field(p: *u8, s: Slot, order: Order) u64
```

the field `s` of the record at `p`, in `order`

### set_field

```mach
pub fun set_field(p: *u8, s: Slot, order: Order, v: u64)
```

set the field `s` of the record at `p` to the low bytes of `v`, in `order`

### cell

```mach
pub fun cell(p: *u8, order: Order) Cell
```

a cell over the record at `p`, with no refusal yet

| Parameter | |
| :--- | :--- |
| `p` | the record's first byte, borrowed |
| `order` | the byte order of its fields |
| **returns** | the cell |

### refuse

```mach
pub fun refuse(w: *Cell, f: Fail)
```

keep the refusal `f` of the record being written, unless it was refused
before. every put after it is ignored

| Parameter | |
| :--- | :--- |
| `w` | the record |
| `f` | why it is refused |

### put

```mach
pub fun put(w: *Cell, s: Slot, v: u64)
```

set the field `s` to `v`, refusing a value its width cannot hold

### put_signed

```mach
pub fun put_signed(w: *Cell, s: Slot, v: i64)
```

set the field `s` to the signed `v` in two's complement, refusing a value
its width cannot hold

| Parameter | |
| :--- | :--- |
| `w` | the cell, which keeps the first refusal and ignores puts after it |
| `s` | the field |
| `v` | the value |

### done

```mach
pub fun done(w: *Cell, record: str, index: u64) err[Fail]
```

the first refusal of the record `index` of `record`, or ok

