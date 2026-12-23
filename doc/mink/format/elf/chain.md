[mink](../../README.md) / [format](../README.md) / [elf](README.md) / **chain**

# mink.format.elf.chain

where the records of a version section lie

.gnu.version_d and .gnu.version_r each hold a chain of heads and, for each
head, a chain of entries. a head states how far past itself its first entry
and the next head lie, and an entry how far past itself the next entry
lies, so a producer may lay the records out in any order. the reader takes
the records in the order the chains name them, and the writer puts each
back where the chains place it. two heads may name one entry, as a library
named as the version it defines shares the name's, and the records then
hold it once for each. both hold a section to one rule: every byte of it is
one record's and no other's.

Source: [`src/format/elf/chain.mach`](../../../../src/format/elf/chain.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Spot`](#spot) | `rec` | where a record lies |
| [`Chain`](#chain) | `rec` | a walk of the chains of one version section |

| Functions | |
| :--- | :--- |
| [`init`](#init) | a walk of no section, before begin gives it one |
| [`begin`](#begin) | start the walk `c` at the first head of a section of `length` bytes |
| [`head`](#head) | take the bytes of the next head, of `size` bytes |
| [`entry`](#entry) | take the bytes of the next entry of the head last taken, or find them taken as the same entry of another head |
| [`follow_head`](#follow_head) | follow what the head at `at` states |
| [`follow_entry`](#follow_entry) | follow what the entry at `at` states |
| [`covers`](#covers) | whether the records taken hold every byte of a section of `length` bytes |
| [`dnit`](#dnit) | release the working table of `c` |

---

## Types

### Spot

```mach
pub rec Spot {
    at:    u64;
    again: bool;
}
```

where a record lies

| Field | Type | |
| :--- | :--- | :--- |
| `at` | `u64` | how far into the section |
| `again` | `bool` | another chain has named it before, only ever of an entry |

### Chain

```mach
pub rec Chain {
    taken: Vector[u8];
    left:  usize;
    turns: usize;
    head:  u64;
    entry: u64;
}
```

a walk of the chains of one version section

| Field | Type | |
| :--- | :--- | :--- |
| `taken` | `Vector[u8]` | what holds each unit of the section |
| `left` | `usize` | how many units no record holds yet |
| `turns` | `usize` | how many more entries the walk takes, which bounds the entries that heads naming the same ones can make of a small section |
| `head` | `u64` | where the next head lies |
| `entry` | `u64` | where the next entry of the head last taken lies |

## Functions

### init

```mach
pub fun init(a: *std.allocator.Allocator) Chain
```

a walk of no section, before begin gives it one

| Parameter | |
| :--- | :--- |
| `a` | the allocator of its working table |
| **returns** | the walk, released with dnit |

### begin

```mach
pub fun begin(c: *Chain, length: u64) err[Fail]
```

start the walk `c` at the first head of a section of `length` bytes

| Parameter | |
| :--- | :--- |
| `c` | the walk, which has begun no section |
| `length` | the section's size |
| **returns** | a failure to allocate the working table |

### head

```mach
pub fun head(c: *Chain, size: usize) opt[Spot]
```

take the bytes of the next head, of `size` bytes

| Parameter | |
| :--- | :--- |
| `c` | the walk |
| `size` | the size of a head |
| **returns** | where the head lies, none where its bytes are not all the section's or another record holds one of them |

### entry

```mach
pub fun entry(c: *Chain, size: usize) opt[Spot]
```

take the bytes of the next entry of the head last taken, or find them taken
as the same entry of another head

| Parameter | |
| :--- | :--- |
| `c` | the walk |
| `size` | the size of an entry, one for every entry of a section |
| **returns** | where the entry lies, none as head answers it or where the walk takes no more |

### follow_head

```mach
pub fun follow_head(c: *Chain, at: u64, aux: u32, next: u32)
```

follow what the head at `at` states

| Parameter | |
| :--- | :--- |
| `c` | the walk |
| `at` | where the head lies |
| `aux` | how far past it its first entry lies |
| `next` | how far past it the next head lies |

### follow_entry

```mach
pub fun follow_entry(c: *Chain, at: u64, next: u32)
```

follow what the entry at `at` states

| Parameter | |
| :--- | :--- |
| `c` | the walk |
| `at` | where the entry lies |
| `next` | how far past it the next entry lies |

### covers

```mach
pub fun covers(c: *Chain, length: u64) bool
```

whether the records taken hold every byte of a section of `length` bytes

### dnit

```mach
pub fun dnit(c: *Chain) err[Fail]
```

release the working table of `c`

