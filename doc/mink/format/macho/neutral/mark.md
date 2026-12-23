[mink](../../../README.md) / [format](../../README.md) / [macho](../README.md) / [neutral](README.md) / **mark**

# mink.format.macho.neutral.mark

where a Mach-O object holds the mink note

the note is a section `__MINK,__ct` of type regular with S_ATTR_DEBUG, so
no image loads it and a linker that knows nothing of it drops it as it
drops debugging sections. its bytes are the payload lower.mark encodes,
nothing ahead of them, its fields the architecture's address width in the
file's byte order and relocated through the section's relocation records.
the section is no neutral section: from_neutral lowers the object's
constant-time ranges and the atoms of its copies into it and to_neutral
decodes them from it. a file without one carries no constant-time code and
no copy

Source: [`src/format/macho/neutral/mark.mach`](../../../../../src/format/macho/neutral/mark.mach)

| Functions | |
| :--- | :--- |
| [`holds`](#holds) | whether a section header's sixteen byte segment and section names are the note's |
| [`width_of`](#width_of) | the width of the note's fields in a file for the object's architecture, refused for one with no address width |
| [`lower`](#lower) | add to `low` the note section of `o`'s constant-time ranges, its bytes in the byte order `order`, adding nothing for an object with none |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `SEGMENT` | `str` | `"__MINK"` | the segment and section that hold the note, and the name a neutral section spells them as |
| `SECTION` | `str` | `"__ct"` |  |
| `NAME` | `str` | `"__MINK,__ct"` |  |

## Functions

### holds

```mach
pub fun holds(segname: *u8, sectname: *u8) bool
```

whether a section header's sixteen byte segment and section names are the
note's

### width_of

```mach
pub fun width_of(o: *Object) res[u8, Fail]
```

the width of the note's fields in a file for the object's architecture,
refused for one with no address width

### lower

```mach
pub fun lower(o: *Object, order: Order, low: *Lowered) err[Fail]
```

add to `low` the note section of `o`'s constant-time ranges, its bytes in
the byte order `order`, adding nothing for an object with none. a refusal
leaves `low` as it was

