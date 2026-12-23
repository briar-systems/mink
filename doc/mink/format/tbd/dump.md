[mink](../../README.md) / [format](../README.md) / [tbd](README.md) / **dump**

# mink.format.tbd.dump

the text form of a text stub

each document in file order, its install name, versions and targets, then
each of its sections by its role, with its targets and each name of each
list under the list's key.

Source: [`src/format/tbd/dump.mach`](../../../../src/format/tbd/dump.mach)

| Functions | |
| :--- | :--- |
| [`describe`](#describe) | write the text form of the stub `t` to the dumper `d` |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `STUB` | `u32` | `0` |  |
| `DOCUMENT` | `u32` | `1` |  |
| `VERSION` | `u32` | `2` |  |
| `INSTALL` | `u32` | `3` |  |
| `CURRENT` | `u32` | `4` |  |
| `COMPATIBILITY` | `u32` | `5` |  |
| `TARGETS` | `u32` | `6` |  |
| `SECTION` | `u32` | `7` |  |
| `ROLE` | `u32` | `8` |  |
| `NAME` | `u32` | `9` |  |
| `FIELD_COUNT` | `usize` | `10` |  |
| `FIELDS` | `[FIELD_COUNT]str` | `[FIELD_COUNT]str{...}` |  |

## Functions

### describe

```mach
pub fun describe(t: *Tbd, d: *Dumper)
```

write the text form of the stub `t` to the dumper `d`

| Parameter | |
| :--- | :--- |
| `t` | the stub |
| `d` | the dumper the text goes to |

