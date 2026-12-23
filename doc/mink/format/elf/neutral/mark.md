[mink](../../../README.md) / [format](../../README.md) / [elf](../README.md) / [neutral](README.md) / **mark**

# mink.format.elf.neutral.mark

where an ELF file holds the mink note

the note lives in a non-alloc SHT_NOTE section named `.note.mink.ct`, one
note of the owner "mink" whose descriptor is the payload lower.mark
encodes, its fields the architecture's address width in the file's byte
order and relocated through the section's relocation section. the section
is no neutral section: from_neutral lowers the object's constant-time
ranges into it and to_neutral decodes them from it. a linker that merges
several such sections, as `ld -r` does, leaves several notes in one, and
each is read. a file without one carries no constant-time code.

Source: [`src/format/elf/neutral/mark.mach`](../../../../../src/format/elf/neutral/mark.mach)

Uses types from [`mink.format.elf.model.model`](../model/model.md).

| Type | | |
| :--- | :--- | :--- |
| [`Payload`](#payload) | `rec` | one note's payload and where it starts in its section |

| Functions | |
| :--- | :--- |
| [`holds`](#holds) | whether the section `s`, named `name`, holds the note |
| [`width_of`](#width_of) | the width of the note's fields in a file for the object's architecture, refused for one with no address width |
| [`lower`](#lower) | add to `low` the note section of `o`'s constant-time ranges, its bytes in the byte order `order`, adding nothing for an object with none |
| [`payloads`](#payloads) | append to `out` the payload of each note the note section `s` of `m` holds, in section order, borrowed from `m`, refusing a section whose bytes are not notes or that holds a note of another owner or type |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `SECTION` | `str` | `".note.mink.ct"` | the name of the section that holds the note |
| `NT_MINK_CT` | `u32` | `1` | the note's type among the notes of the owner "mink" |

## Types

### Payload

```mach
pub rec Payload {
    bytes: Bytes;
    at:    u64;
}
```

one note's payload and where it starts in its section

## Functions

### holds

```mach
pub fun holds(name: Bytes, s: *mink.format.elf.model.model.Section) bool
```

whether the section `s`, named `name`, holds the note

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

### payloads

```mach
pub fun payloads(m: *Elf, s: *mink.format.elf.model.model.Section, out: *Vector[Payload]) err[Fail]
```

append to `out` the payload of each note the note section `s` of `m` holds,
in section order, borrowed from `m`, refusing a section whose bytes are not
notes or that holds a note of another owner or type. an empty section, as
one written to give a symbol its place, holds none

