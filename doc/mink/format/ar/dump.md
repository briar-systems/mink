[mink](../../README.md) / [format](../README.md) / [ar](README.md) / **dump**

# mink.format.ar.dump

the text form of an archive

the archive, then each member in order with its header fields as written,
and under a symbol table each of its entries.

Source: [`src/format/ar/dump.mach`](../../../../src/format/ar/dump.mach)

| Functions | |
| :--- | :--- |
| [`describe`](#describe) | write the text form of `arch` to `d`: its magic, then every member with its header fields and, under a symbol table, each of its entries |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `ARCHIVE` | `u32` | `0` |  |
| `MAGIC` | `u32` | `1` |  |
| `MEMBER` | `u32` | `2` |  |
| `NAME` | `u32` | `3` |  |
| `ROLE` | `u32` | `4` |  |
| `OFFSET` | `u32` | `5` |  |
| `DATE` | `u32` | `6` |  |
| `USER` | `u32` | `7` |  |
| `GROUP` | `u32` | `8` |  |
| `MODE` | `u32` | `9` |  |
| `SIZE` | `u32` | `10` |  |
| `SYMBOL` | `u32` | `11` |  |
| `MEMBER_OFFSET` | `u32` | `12` |  |
| `HELD` | `u32` | `13` |  |
| `FIELD_COUNT` | `usize` | `14` |  |
| `FIELDS` | `[14]str` | `[14]str{...}` |  |

## Functions

### describe

```mach
pub fun describe(arch: *Archive, d: *Dumper)
```

write the text form of `arch` to `d`: its magic, then every member with its
header fields and, under a symbol table, each of its entries

| Parameter | |
| :--- | :--- |
| `arch` | the archive to describe |
| `d` | the dumper the rows go to |

