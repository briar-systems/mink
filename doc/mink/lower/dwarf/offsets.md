[mink](../../README.md) / [lower](../README.md) / [dwarf](README.md) / **offsets**

# mink.lower.dwarf.offsets

the section offsets DWARF sections hold into one another

a unit's abbreviation offset, what a unit names by DW_FORM_strp,
DW_FORM_line_strp, DW_FORM_sec_offset or DW_FORM_ref_addr, each offset of a
string offsets table, the unit an address range or name lookup table
describes, the strings a line table's header names and the line table,
strings and other macro units a macro unit names are each a plain offset
into another debugging section. an ELF or COFF object states each with a
relocation. a Mach-O object states none, as ld64 never links DWARF, so a
link that concatenates the sections moves what the offsets name. this walk
finds every such field from the bytes, versions 2 through 5, 32 and 64-bit
DWARF, for a reader to state each as a section-relative relocation (DWARF 5,
6.1, 6.2.4, 6.3, 7.4, 7.5, 7.26; DWARF 4, 7.5).

a section whose bytes break DWARF or hold what the walk cannot read, as a
form it cannot size, a section offset of an attribute whose section it does
not know or a table of a version it does not read, is walked up to there and
reported, so a reader keeps what it found and marks the section as holding
offsets it did not state.
DW_FORM_strp_sup, DW_FORM_ref_sup4, DW_FORM_ref_sup8 and the GNU alternate
forms name a supplementary file, which no link moves.

Source: [`src/lower/dwarf/offsets.mach`](../../../../src/lower/dwarf/offsets.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Debug`](#debug) | `def` | a debugging section, by the part it plays |
| [`Offset`](#offset) | `rec` | a field holding an offset into another debugging section |
| [`Source`](#source) | `rec` | where the walk reads a section's bytes: none for a section the object does not hold |

| Functions | |
| :--- | :--- |
| [`walk`](#walk) | append to `out` every offset the debugging sections `src` holds state into another debugging section, each section walked in the order Debug numbers them and each field in the order it lies |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `ABBREV` | `Debug` | `0` |  |
| `INFO` | `Debug` | `1` |  |
| `STR` | `Debug` | `2` |  |
| `LINE_STR` | `Debug` | `3` |  |
| `LINE` | `Debug` | `4` |  |
| `LOC` | `Debug` | `5` |  |
| `LOCLISTS` | `Debug` | `6` |  |
| `RANGES` | `Debug` | `7` |  |
| `RNGLISTS` | `Debug` | `8` |  |
| `STR_OFFSETS` | `Debug` | `9` |  |
| `ADDR` | `Debug` | `10` |  |
| `MACRO` | `Debug` | `11` |  |
| `MACINFO` | `Debug` | `12` |  |
| `ARANGES` | `Debug` | `13` |  |
| `PUBNAMES` | `Debug` | `14` |  |
| `PUBTYPES` | `Debug` | `15` |  |
| `NAMES` | `Debug` | `16` |  |
| `DEBUG_COUNT` | `usize` | `17` | how many sections a Debug names |

## Types

### Debug

```mach
pub def Debug: u8
```

a debugging section, by the part it plays

### Offset

```mach
pub rec Offset {
    in:    Debug;
    at:    u64;
    width: u8;
    into:  Debug;
    value: u64;
}
```

a field holding an offset into another debugging section

| Field | Type | |
| :--- | :--- | :--- |
| `in` | `Debug` | the section holding the field |
| `at` | `u64` | where the field lies in it |
| `width` | `u8` | its bytes, 4 in 32-bit DWARF and 8 in 64-bit |
| `into` | `Debug` | the section the offset is into |
| `value` | `u64` | the offset the field holds |

### Source

```mach
pub rec Source {
    ctx:   ptr;
    bytes: fun(ptr, Debug) opt[Bytes];
}
```

where the walk reads a section's bytes: none for a section the object does
not hold

## Functions

### walk

```mach
pub fun walk(a: *std.allocator.Allocator, src: *Source, order: Order, out: *Vector[Offset], stopped: *bool) err[Fail]
```

append to `out` every offset the debugging sections `src` holds state into
another debugging section, each section walked in the order Debug numbers
them and each field in the order it lies. a section whose bytes break DWARF
or hold what the walk cannot read is walked up to there and marked in
`stopped`, by its Debug, as holding offsets past that the walk did not
find. only a refused allocation is refused

