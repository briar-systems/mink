[mink](../../README.md) / [format](../README.md) / [wasm](README.md) / **dump**

# mink.format.wasm.dump

the text form of a wasm module

the file header, then the sections in file order, each with the entries the
reader decoded: types, imports, functions, tables, memories, globals,
exports, the start function, element segments, each function body's size
and local declarations, data segments, tags, and the name, producers,
target_features and linking sections' entries. then the relocation records
of every reloc.* section and the symbols of the linking section. every
record and field takes the name llvm-readobj gives it, so the output lines
up field by field with what llvm-readobj prints for the same file, and the
entries llvm-readobj leaves out take the names LLVM's object model gives
them: an import its Module, Field and Kind, an export its Name, Kind and
Index, a type its ParamTypes and ReturnTypes. a value type prints as the
one word of its name, and a value with a name prints its name and its
number, from the tables. the dump prints what the model holds: a body's
instructions are not disassembled, its local declarations read as the
reader reads a value type, and a constant expression prints the one value
or index it holds or `Extended`. a body held raw prints why.

Source: [`src/format/wasm/dump.mach`](../../../../src/format/wasm/dump.mach)

Uses types from [`mink.reloc.row`](../../reloc/row.md).

| Functions | |
| :--- | :--- |
| [`describe`](#describe) | write the text form of `m` to `d`: the format, the architecture its memories' address width names and its address size, the version, then the sections, the relocations and the symbols |
| [`dump`](#dump) | the dump of a model of this format, for the format's registration |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `FORMAT` | `u32` | `0` |  |
| `ARCH` | `u32` | `1` |  |
| `ADDRESS_SIZE` | `u32` | `2` |  |
| `VERSION` | `u32` | `3` |  |
| `SECTIONS` | `u32` | `4` |  |
| `SECTION` | `u32` | `5` |  |
| `TYPE` | `u32` | `6` |  |
| `SIZE` | `u32` | `7` |  |
| `OFFSET` | `u32` | `8` |  |
| `NAME` | `u32` | `9` |  |
| `SEGMENTS` | `u32` | `10` |  |
| `SEGMENT` | `u32` | `11` |  |
| `MEMORIES` | `u32` | `12` |  |
| `MEMORY` | `u32` | `13` |  |
| `MIN_PAGES` | `u32` | `14` |  |
| `MAX_PAGES` | `u32` | `15` |  |
| `INIT_FUNCTIONS` | `u32` | `16` |  |
| `RELOCATIONS` | `u32` | `17` |  |
| `RELOCATION` | `u32` | `18` |  |
| `SYMBOL` | `u32` | `19` |  |
| `INDEX` | `u32` | `20` |  |
| `ADDEND` | `u32` | `21` |  |
| `SYMBOLS` | `u32` | `22` |  |
| `FLAGS` | `u32` | `23` |  |
| `IMPORT_NAME` | `u32` | `24` |  |
| `IMPORT_MODULE` | `u32` | `25` |  |
| `ELEMENT_INDEX` | `u32` | `26` |  |
| `GLOBAL` | `u32` | `27` |  |
| `REASON` | `u32` | `28` |  |
| `IMPORTS` | `u32` | `29` |  |
| `IMPORT` | `u32` | `30` |  |
| `MODULE` | `u32` | `31` |  |
| `FIELD` | `u32` | `32` |  |
| `KIND` | `u32` | `33` |  |
| `SIG_INDEX` | `u32` | `34` |  |
| `MINIMUM` | `u32` | `35` |  |
| `MAXIMUM` | `u32` | `36` |  |
| `MUTABLE` | `u32` | `37` |  |
| `EXPORTS` | `u32` | `38` |  |
| `EXPORT` | `u32` | `39` |  |
| `START_FUNCTION` | `u32` | `40` |  |
| `TYPES` | `u32` | `41` |  |
| `PARAM_TYPES` | `u32` | `42` |  |
| `RETURN_TYPES` | `u32` | `43` |  |
| `FUNCTIONS` | `u32` | `44` |  |
| `FUNCTION` | `u32` | `45` |  |
| `TABLES` | `u32` | `46` |  |
| `TABLE` | `u32` | `47` |  |
| `ELEM_TYPE` | `u32` | `48` |  |
| `GLOBALS` | `u32` | `49` |  |
| `GLOBAL_TYPE` | `u32` | `50` |  |
| `INIT_EXPR` | `u32` | `51` |  |
| `ELEM_SEGMENTS` | `u32` | `52` |  |
| `MODE` | `u32` | `53` |  |
| `TABLE_NUMBER` | `u32` | `54` |  |
| `ELEM_KIND` | `u32` | `55` |  |
| `INIT_EXPRS` | `u32` | `56` |  |
| `LOCALS` | `u32` | `57` |  |
| `LOCAL` | `u32` | `58` |  |
| `COUNT` | `u32` | `59` |  |
| `MEMORY_INDEX` | `u32` | `60` |  |
| `NAMES` | `u32` | `61` |  |
| `SUBSECTION` | `u32` | `62` |  |
| `FIELDS_LIST` | `u32` | `63` |  |
| `VALUES` | `u32` | `64` |  |
| `VALUE` | `u32` | `65` |  |
| `FEATURES` | `u32` | `66` |  |
| `FEATURE` | `u32` | `67` |  |
| `PREFIX` | `u32` | `68` |  |
| `TAGS` | `u32` | `69` |  |
| `TAG` | `u32` | `70` |  |
| `ATTRIBUTE` | `u32` | `71` |  |
| `SUPERTYPES` | `u32` | `72` |  |
| `FORM` | `u32` | `73` |  |
| `REC_GROUP` | `u32` | `74` |  |
| `VALUE_TYPE` | `u32` | `75` |  |
| `SEGMENT_INFO` | `u32` | `76` |  |
| `ALIGNMENT` | `u32` | `77` |  |
| `COMDATS` | `u32` | `78` |  |
| `COMDAT` | `u32` | `79` |  |
| `ENTRIES` | `u32` | `80` |  |
| `ENTRY` | `u32` | `81` |  |
| `PAGE_SIZE` | `u32` | `82` |  |
| `FUNCTION_INDEX` | `u32` | `83` |  |
| `FIELD_COUNT` | `usize` | `84` |  |
| `FIELDS` | `[84]str` | `[84]str{...}` |  |

## Functions

### describe

```mach
pub fun describe(m: *Module, d: *Dumper)
```

write the text form of `m` to `d`: the format, the architecture its
memories' address width names and its address size, the version, then the
sections, the relocations and the symbols. a failure finding the
architecture or its pointer width is kept in `d` and ends the dump there

### dump

```mach
pub fun dump(m: ptr, rows: *mink.reloc.row.Registry, d: *Dumper)
```

the dump of a model of this format, for the format's registration

