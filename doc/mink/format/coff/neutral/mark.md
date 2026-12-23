[mink](../../../README.md) / [format](../../README.md) / [coff](../README.md) / [neutral](README.md) / **mark**

# mink.format.coff.neutral.mark

where a COFF object holds the mink note

COFF has no note records, so the payload lower.mark encodes is the whole of
a section named `.mink.ct`, its fields the architecture's address width,
little-endian, relocated by the section's own relocations. the section is
IMAGE_SCN_LNK_INFO and IMAGE_SCN_LNK_REMOVE, as .drectve is, so a linker
drops it and applies none of its relocations. it is no neutral section:
from_neutral lowers the object's constant-time ranges into it and
to_neutral decodes them from it. a file that holds several such sections
states the ranges of each, and a file without one carries no constant-time
code.

Source: [`src/format/coff/neutral/mark.mach`](../../../../../src/format/coff/neutral/mark.mach)

| Functions | |
| :--- | :--- |
| [`width_of`](#width_of) | the width of the payload's fields in a file for the object's architecture, refused for one with no address width |
| [`lower`](#lower) | add to `low` the section of `o`'s constant-time ranges, adding nothing for an object with none |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `SECTION` | `str` | `".mink.ct"` | the name of the section that holds the payload |
| `CHARACTERISTICS` | `u64` | `tables.IMAGE_SCN_LNK_INFO.value \| tables.IMAGE_SCN_LNK_REMOVE.value \| tables.IMAGE_SCN_ALIGN_4BYTES.value` | the characteristics the section is written with |

## Functions

### width_of

```mach
pub fun width_of(o: *Object) res[u8, Fail]
```

the width of the payload's fields in a file for the object's architecture,
refused for one with no address width

### lower

```mach
pub fun lower(o: *Object, low: *Lowered) err[Fail]
```

add to `low` the section of `o`'s constant-time ranges, adding nothing for
an object with none. a refusal leaves `low` as it was

