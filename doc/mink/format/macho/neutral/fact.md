[mink](../../../README.md) / [format](../../README.md) / [macho](../README.md) / [neutral](README.md) / **fact**

# mink.format.macho.neutral.fact

the facts only Mach-O states

a fact is keyed by one of Mach-O's own keys below, and holds what the
neutral model has no field for, so an object read from a file converts back
to a file that states the same. a fact about one section or symbol names it
by its neutral index in the high bits of its value. the settle rows of the
Mach-O linking rules name every key here, so a link of two objects of the
format settles each.

Source: [`src/format/macho/neutral/fact.mach`](../../../../../src/format/macho/neutral/fact.mach)

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `HEADER_FLAGS` | `u32` | `0` | HEADER_FLAGS:       the mach header flags the conversion does not derive,                     MH_SUBSECTIONS_VIA_SYMBOLS coming from the dispositions SUBTYPE_CAPS:       the cpusubtype capability bits no trait row maps SECTION_TYPE:       a section whose type is not the one its kind is written                     with: the section's index in the high word and the type                     in the low SECTION_ATTRIBUTES: a section's attributes past the ones its kind and flags                     write: the index in the high word, the bits in the low SECTION_RESERVED:   a section's reserved words: the index the value, the                     twelve bytes of the three words the data, little endian SYMBOL_DESC:        a symbol's n_desc bits past the ones its binding,                     retention and alternate entry write: the index in the                     high bits and the bits in the low sixteen BUILD_TOOL:         one tool of LC_BUILD_VERSION: the tool in the high word                     and its version in the low VERSION_MIN:        the target's version was stated by an LC_VERSION_MIN                     command: its cmd LINKER_HINT:        one linker optimization hint: its kind, and the places of                     the instructions it names the data, a section's index                     and an offset in it each, as two little endian words SEGMENT:            the object's segment states a name, protections or                     flags of its own: maxprot in the high word and initprot                     in the low, the sixteen bytes of the name then the                     flags as a little endian word the data DATA_IN_CODE:       one data in code entry: the section's index in the high                     word and the entry's offset within the section in the                     low, its length and kind the data as two little endian                     halfwords LOCAL_RECORD:       a relocation the file writes as a local record naming a                     section, which the object states by the atom holding                     its target: the relocation's index the value |
| `SUBTYPE_CAPS` | `u32` | `1` |  |
| `SECTION_TYPE` | `u32` | `2` |  |
| `SECTION_ATTRIBUTES` | `u32` | `3` |  |
| `SECTION_RESERVED` | `u32` | `4` |  |
| `SYMBOL_DESC` | `u32` | `5` |  |
| `BUILD_TOOL` | `u32` | `6` |  |
| `VERSION_MIN` | `u32` | `7` |  |
| `LINKER_HINT` | `u32` | `8` |  |
| `SEGMENT` | `u32` | `9` |  |
| `DATA_IN_CODE` | `u32` | `10` |  |
| `LOCAL_RECORD` | `u32` | `11` |  |
| `COUNT` | `usize` | `12` |  |

