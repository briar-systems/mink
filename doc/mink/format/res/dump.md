[mink](../../README.md) / [format](../README.md) / [res](README.md) / **dump**

# mink.format.res.dump

the text form of a resource file

each resource in file order: where its header starts, its two sizes, and
its header's fields, a string key quoted with every code unit outside
printable ascii written as \\u and four hex digits, or why its header is
held raw.

Source: [`src/format/res/dump.mach`](../../../../src/format/res/dump.mach)

| Functions | |
| :--- | :--- |
| [`describe`](#describe) | describe the resource file `m` to `d`, each resource in file order |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `FILE` | `u32` | `0` |  |
| `RESOURCE` | `u32` | `1` |  |
| `OFFSET` | `u32` | `2` |  |
| `DATA_SIZE` | `u32` | `3` |  |
| `HEADER_SIZE` | `u32` | `4` |  |
| `TYPE` | `u32` | `5` |  |
| `NAME` | `u32` | `6` |  |
| `DATA_VERSION` | `u32` | `7` |  |
| `MEMORY_FLAGS` | `u32` | `8` |  |
| `LANGUAGE` | `u32` | `9` |  |
| `VERSION` | `u32` | `10` |  |
| `CHARACTERISTICS` | `u32` | `11` |  |
| `REASON` | `u32` | `12` |  |
| `FIELD_COUNT` | `usize` | `13` |  |
| `FIELDS` | `[FIELD_COUNT]str` | `[FIELD_COUNT]str{...}` |  |

## Functions

### describe

```mach
pub fun describe(m: *Res, d: *Dumper)
```

describe the resource file `m` to `d`, each resource in file order

