[mink](../README.md) / [bytes](README.md) / **sink**

# mink.bytes.sink

a growable output buffer every writer appends to

a refused allocation while growing is a failure, and the bytes already
written stay as they were.

Source: [`src/bytes/sink.mach`](../../../src/bytes/sink.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Sink`](#sink) | `rec` | bytes: what has been written order: the byte order of multi-byte writes |

| Functions | |
| :--- | :--- |
| [`init`](#init) | an empty sink that allocates through `a` |
| [`len`](#len) | how many bytes have been written |
| [`data`](#data) | the bytes written, valid until the sink next grows |
| [`bytes`](#bytes) | append the `n` bytes at `p` |
| [`text`](#text) | append the bytes of the nul-terminated string `t`, without the nul |
| [`zeros`](#zeros) | `n` zero bytes |
| [`room`](#room) | room for `n` bytes past the end, unwritten and not yet part of the output, which `commit` takes in |
| [`commit`](#commit) | append the first `n` bytes written into the room `room` gave |
| [`fill`](#fill) | `n` bytes of the value `v` |
| [`lay`](#lay) | copy the `n` bytes at `src` over the zeros at `dst`, as `zeros` appended them |
| [`pad_to`](#pad_to) | zero bytes up to the next multiple of `align`, a power of two |
| [`u8`](#u8) | append `v` as one byte in the sink's order |
| [`u16`](#u16) | append `v` as 2 bytes in the sink's order |
| [`u32`](#u32) | append `v` as 4 bytes in the sink's order |
| [`u64`](#u64) | append `v` as 8 bytes in the sink's order |
| [`uint`](#uint) | an unsigned integer of `size` bytes, 1 to 8, in the sink's order |
| [`uleb`](#uleb) | append `v` as unsigned LEB128 |
| [`sleb`](#sleb) | append `v` as signed LEB128 |
| [`number`](#number) | `v` as text in `radix`, 10 or 16, lowercase |
| [`signed`](#signed) | `v` as decimal text, with a leading `-` when negative |
| [`truncate`](#truncate) | give back every byte written since `len` read `mark`, keeping the storage, so the sink holds what it held then |
| [`patch`](#patch) | overwrite `size` bytes at `pos` with `v`, the bytes already written |
| [`writer`](#writer) | a std writer appending to `s`, a refused allocation failing the write as resource exhausted with nothing written |
| [`dnit`](#dnit) | give the sink's bytes back |

---

## Types

### Sink

```mach
pub rec Sink {
    bytes: Vector[u8];
    order: Order;
}
```

bytes: what has been written
order: the byte order of multi-byte writes

## Functions

### init

```mach
pub fun init(a: *std.allocator.Allocator, order: Order) Sink
```

an empty sink that allocates through `a`

| Parameter | |
| :--- | :--- |
| `a` | the allocator the bytes live in, borrowed |
| `order` | the byte order of multi-byte writes |
| **returns** | the sink, owned by the caller and given back with `dnit` |

### len

```mach
pub fun len(s: *Sink) usize
```

how many bytes have been written

| Parameter | |
| :--- | :--- |
| `s` | the sink |
| **returns** | the length of the output, a mark `truncate` gives back to |

### data

```mach
pub fun data(s: *Sink) *u8
```

the bytes written, valid until the sink next grows

### bytes

```mach
pub fun bytes(s: *Sink, p: *u8, n: usize) err[Fail]
```

append the `n` bytes at `p`

| Parameter | |
| :--- | :--- |
| `s` | the sink |
| `p` | the bytes, copied |
| `n` | how many |
| **returns** | nothing, or the failure of a refused allocation |

### text

```mach
pub fun text(s: *Sink, t: str) err[Fail]
```

append the bytes of the nul-terminated string `t`, without the nul

| Parameter | |
| :--- | :--- |
| `s` | the sink |
| `t` | the string |
| **returns** | nothing, or the failure of a refused allocation |

### zeros

```mach
pub fun zeros(s: *Sink, n: usize) err[Fail]
```

`n` zero bytes

### room

```mach
pub fun room(s: *Sink, n: usize) res[*u8, Fail]
```

room for `n` bytes past the end, unwritten and not yet part of the output,
which `commit` takes in. storage never written is never touched

| Parameter | |
| :--- | :--- |
| `s` | the sink |
| `n` | how many |
| **returns** | the first byte of the room, valid until the sink next grows |

### commit

```mach
pub fun commit(s: *Sink, n: usize) err[Fail]
```

append the first `n` bytes written into the room `room` gave

| Parameter | |
| :--- | :--- |
| `s` | the sink |
| `n` | how many, no more than the room holds |
| **returns** | nothing, or a failure when `n` passes the room |

### fill

```mach
pub fun fill(s: *Sink, v: u8, n: usize) err[Fail]
```

`n` bytes of the value `v`

### lay

```mach
pub fun lay(dst: *u8, src: *u8, n: usize)
```

copy the `n` bytes at `src` over the zeros at `dst`, as `zeros` appended them.
a block of zeros is left as it is, so storage never written stays untouched

| Parameter | |
| :--- | :--- |
| `dst` | where the bytes go, all zero |
| `src` | the bytes |
| `n` | how many |

### pad_to

```mach
pub fun pad_to(s: *Sink, align: usize) err[Fail]
```

zero bytes up to the next multiple of `align`, a power of two

### u8

```mach
pub fun u8(s: *Sink, v: u8) err[Fail]
```

append `v` as one byte in the sink's order

| Parameter | |
| :--- | :--- |
| `s` | the sink |
| `v` | the value |
| **returns** | nothing, or the failure of a refused allocation |

### u16

```mach
pub fun u16(s: *Sink, v: u16) err[Fail]
```

append `v` as 2 bytes in the sink's order

| Parameter | |
| :--- | :--- |
| `s` | the sink |
| `v` | the value |
| **returns** | nothing, or the failure of a refused allocation |

### u32

```mach
pub fun u32(s: *Sink, v: u32) err[Fail]
```

append `v` as 4 bytes in the sink's order

| Parameter | |
| :--- | :--- |
| `s` | the sink |
| `v` | the value |
| **returns** | nothing, or the failure of a refused allocation |

### u64

```mach
pub fun u64(s: *Sink, v: u64) err[Fail]
```

append `v` as 8 bytes in the sink's order

| Parameter | |
| :--- | :--- |
| `s` | the sink |
| `v` | the value |
| **returns** | nothing, or the failure of a refused allocation |

### uint

```mach
pub fun uint(s: *Sink, v: u64, size: usize) err[Fail]
```

an unsigned integer of `size` bytes, 1 to 8, in the sink's order

### uleb

```mach
pub fun uleb(s: *Sink, v: u64) err[Fail]
```

append `v` as unsigned LEB128

| Parameter | |
| :--- | :--- |
| `s` | the sink |
| `v` | the value |
| **returns** | nothing, or the failure of a refused allocation |

### sleb

```mach
pub fun sleb(s: *Sink, v: i64) err[Fail]
```

append `v` as signed LEB128

| Parameter | |
| :--- | :--- |
| `s` | the sink |
| `v` | the value |
| **returns** | nothing, or the failure of a refused allocation |

### number

```mach
pub fun number(s: *Sink, v: u64, radix: u64) err[Fail]
```

`v` as text in `radix`, 10 or 16, lowercase

### signed

```mach
pub fun signed(s: *Sink, v: i128) err[Fail]
```

`v` as decimal text, with a leading `-` when negative

### truncate

```mach
pub fun truncate(s: *Sink, mark: usize)
```

give back every byte written since `len` read `mark`, keeping the storage,
so the sink holds what it held then. a mark at or above the length leaves
it unchanged

### patch

```mach
pub fun patch(s: *Sink, pos: usize, v: u64, size: usize) err[Fail]
```

overwrite `size` bytes at `pos` with `v`, the bytes already written

### writer

```mach
pub fun writer(s: *Sink) Writer
```

a std writer appending to `s`, a refused allocation failing the write as
resource exhausted with nothing written

### dnit

```mach
pub fun dnit(s: *Sink) err[Fail]
```

give the sink's bytes back

| Parameter | |
| :--- | :--- |
| `s` | the sink |
| **returns** | nothing, or the failure of a refused release |

