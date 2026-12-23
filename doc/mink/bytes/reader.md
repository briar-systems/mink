[mink](../README.md) / [bytes](README.md) / **reader**

# mink.bytes.reader

a bounded cursor over a byte span

every read is checked against the span's end and a read past it is a
truncated failure at the absolute offset it was asked for. the reader knows
nothing of any format: endianness is a parameter, not a type.

Source: [`src/bytes/reader.mach`](../../../src/bytes/reader.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Order`](#order) | `def` | the byte order of a file's integers, std's, so its readers and writers take it |
| [`Reader`](#reader) | `rec` | file:  the input's name, carried into every failure data:  the span's first byte len:   the span's length pos:   the next byte to read, relative to data base:  the absolute offset of data in the file order: the byte order of multi-byte reads |

| Functions | |
| :--- | :--- |
| [`make`](#make) | a reader at the start of a span that is itself at file offset zero |
| [`offset`](#offset) | the absolute offset of the next byte |
| [`here`](#here) | the location of the next byte |
| [`remaining`](#remaining) | how many bytes of the span are left to read |
| [`seek`](#seek) | move to `pos` in the span, which may be its end |
| [`sub`](#sub) | the `n` bytes at `pos` as a reader of their own, reporting absolute offsets |
| [`bytes`](#bytes) | the next `n` bytes, borrowed from the span |
| [`u8`](#u8) | the next byte as an unsigned integer in the reader's order |
| [`u16`](#u16) | the next 2 bytes as an unsigned integer in the reader's order |
| [`u32`](#u32) | the next 4 bytes as an unsigned integer in the reader's order |
| [`u64`](#u64) | the next 8 bytes as an unsigned integer in the reader's order |
| [`uint`](#uint) | an unsigned integer of `size` bytes, 1 to 8, in the reader's order |
| [`uleb`](#uleb) | the next unsigned LEB128 value |
| [`sleb`](#sleb) | the next signed LEB128 value |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `LITTLE` | `Order` | `binary.LITTLE` |  |
| `BIG` | `Order` | `binary.BIG` |  |

## Types

### Order

```mach
pub def Order: std.encoding.binary.Order
```

the byte order of a file's integers, std's, so its readers and writers take it

### Reader

```mach
pub rec Reader {
    file:  str;
    data:  *u8;
    len:   usize;
    pos:   usize;
    base:  u64;
    order: Order;
}
```

file:  the input's name, carried into every failure
data:  the span's first byte
len:   the span's length
pos:   the next byte to read, relative to data
base:  the absolute offset of data in the file
order: the byte order of multi-byte reads

## Functions

### make

```mach
pub fun make(file: str, data: *u8, len: usize, order: Order) Reader
```

a reader at the start of a span that is itself at file offset zero

| Parameter | |
| :--- | :--- |
| `file` | the input's name, carried into every failure, borrowed |
| `data` | the span's first byte, borrowed |
| `len` | the span's length |
| `order` | the byte order of multi-byte reads |
| **returns** | the reader |

### offset

```mach
pub fun offset(r: *Reader) u64
```

the absolute offset of the next byte

### here

```mach
pub fun here(r: *Reader) Location
```

the location of the next byte

### remaining

```mach
pub fun remaining(r: *Reader) usize
```

how many bytes of the span are left to read

| Parameter | |
| :--- | :--- |
| `r` | the reader |
| **returns** | the bytes from the next one to the span's end |

### seek

```mach
pub fun seek(r: *Reader, pos: u64) res[usize, Fail]
```

move to `pos` in the span, which may be its end

### sub

```mach
pub fun sub(r: *Reader, pos: u64, n: u64) res[Reader, Fail]
```

the `n` bytes at `pos` as a reader of their own, reporting absolute offsets

### bytes

```mach
pub fun bytes(r: *Reader, n: u64) res[*u8, Fail]
```

the next `n` bytes, borrowed from the span

### u8

```mach
pub fun u8(r: *Reader) res[u8, Fail]
```

the next byte as an unsigned integer in the reader's order

| Parameter | |
| :--- | :--- |
| `r` | the reader, moved past the value |
| **returns** | the value, or a truncated failure at the read's offset |

### u16

```mach
pub fun u16(r: *Reader) res[u16, Fail]
```

the next 2 bytes as an unsigned integer in the reader's order

| Parameter | |
| :--- | :--- |
| `r` | the reader, moved past the value |
| **returns** | the value, or a truncated failure at the read's offset |

### u32

```mach
pub fun u32(r: *Reader) res[u32, Fail]
```

the next 4 bytes as an unsigned integer in the reader's order

| Parameter | |
| :--- | :--- |
| `r` | the reader, moved past the value |
| **returns** | the value, or a truncated failure at the read's offset |

### u64

```mach
pub fun u64(r: *Reader) res[u64, Fail]
```

the next 8 bytes as an unsigned integer in the reader's order

| Parameter | |
| :--- | :--- |
| `r` | the reader, moved past the value |
| **returns** | the value, or a truncated failure at the read's offset |

### uint

```mach
pub fun uint(r: *Reader, size: usize) res[u64, Fail]
```

an unsigned integer of `size` bytes, 1 to 8, in the reader's order

### uleb

```mach
pub fun uleb(r: *Reader) res[u64, Fail]
```

the next unsigned LEB128 value

| Parameter | |
| :--- | :--- |
| `r` | the reader, moved past the value |
| **returns** | the value, or a truncated failure when it runs past the span or a malformed one when it exceeds 64 bits, at the value's offset |

### sleb

```mach
pub fun sleb(r: *Reader) res[i64, Fail]
```

the next signed LEB128 value

| Parameter | |
| :--- | :--- |
| `r` | the reader, moved past the value |
| **returns** | the value, or a truncated failure when it runs past the span or a malformed one when it exceeds 64 bits, at the value's offset |

