[mink](../../../README.md) / [format](../../README.md) / [macho](../README.md) / [linkedit](README.md) / **starts**

# mink.format.macho.linkedit.starts

the function starts and the data in code of the link-edit data

function starts are a ULEB delta list from the start of __TEXT, ended by a
zero delta and zero padded. data in code is a table of fixed records. both
are pure functions over bytes and entries.

Source: [`src/format/macho/linkedit/starts.mach`](../../../../../src/format/macho/linkedit/starts.mach)

| Functions | |
| :--- | :--- |
| [`decode_starts`](#decode_starts) | the offsets from the start of __TEXT the reader's list of deltas names |
| [`encode_starts`](#encode_starts) | the list of deltas for `offsets`, which ascend, ended by a zero delta and zero padded to `align` |
| [`decode_data_in_code`](#decode_data_in_code) | the data in code entries the reader spans |
| [`encode_data_in_code`](#encode_data_in_code) | write the data in code records for `entries`, in their order |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `DATA_IN_CODE_SIZE` | `usize` | `8` | the width of a data in code record |

## Functions

### decode_starts

```mach
pub fun decode_starts(a: *std.allocator.Allocator, r: *Reader) res[Vector[u64], Fail]
```

the offsets from the start of __TEXT the reader's list of deltas names

### encode_starts

```mach
pub fun encode_starts(s: *Sink, offsets: *Vector[u64], align: usize) err[Fail]
```

the list of deltas for `offsets`, which ascend, ended by a zero delta and
zero padded to `align`

### decode_data_in_code

```mach
pub fun decode_data_in_code(a: *std.allocator.Allocator, r: *Reader) res[Vector[DataInCode], Fail]
```

the data in code entries the reader spans

### encode_data_in_code

```mach
pub fun encode_data_in_code(s: *Sink, entries: *Vector[DataInCode]) err[Fail]
```

write the data in code records for `entries`, in their order

| Parameter | |
| :--- | :--- |
| `s` | the sink the records are written to |
| `entries` | the entries |
| **returns** | ok, or the failure of the sink |

