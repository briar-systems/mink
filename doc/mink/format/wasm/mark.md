[mink](../../README.md) / [format](../README.md) / [wasm](README.md) / **mark**

# mink.format.wasm.mark

where a wasm object holds the mink note

the note is a custom section `mink.ct` whose bytes are the payload
lower.mark encodes, nothing ahead of them, its fields four bytes little
endian. each field is anchored by a record of the section's `reloc.mink.ct`
section from a local symbol only the note names, of the kind the tool
conventions' Linking document gives what the field lies in: a function
offset record from a function symbol for a place in a function body, its
addend the offset in the body, and a memory address record from a data
symbol at the start of a segment for a place in a segment, its addend the
offset in the segment. the fields are four bytes on wasm32 and wasm64
alike: the section offset and function offset records the convention
defines at 32 bits bound them, and a memory address record of 32 bits names
the segment and offset its field lies at whatever the address. the section
is no neutral section: from lowers the object's constant-time ranges into
it and to decodes them from it. it carries the sections the link drops too,
which wasm has no flag for, each by a field at its start: a function body
or segment anchored as a range is, a custom section by a section offset
record from a section symbol of its own, as the document gives section
symbols to custom sections alone. a linker that merges custom sections of
one name concatenates their payloads, and each is read by the length its
head states. a file without one carries no constant-time code and no
section the link drops.

Source: [`src/format/wasm/mark.mach`](../../../../src/format/wasm/mark.mach)

| Functions | |
| :--- | :--- |
| [`holds`](#holds) | whether a custom section named `name` holds the note |
| [`lower`](#lower) | add to `low` the note section of `o`'s constant-time ranges and of the sections the link drops, which wasm has no flag for, adding nothing for an object with neither |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `SECTION` | `str` | `"mink.ct"` | the name of the custom section that holds the note |
| `WIDTH` | `u8` | `4` | the width of the note's fields |

## Functions

### holds

```mach
pub fun holds(name: Bytes) bool
```

whether a custom section named `name` holds the note

### lower

```mach
pub fun lower(o: *Object, low: *Lowered) err[Fail]
```

add to `low` the note section of `o`'s constant-time ranges and of the
sections the link drops, which wasm has no flag for, adding nothing for an
object with neither. a refusal leaves `low` as it was

