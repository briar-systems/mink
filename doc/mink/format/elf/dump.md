[mink](../../README.md) / [format](../README.md) / [elf](README.md) / **dump**

# mink.format.elf.dump

the text form of an ELF model

the file as the model holds it, in file order: the file header, the program
headers, the section headers with each compression header, then the
contents of the sections that hold records. every record and field takes the
name llvm-readobj gives it, so the output lines up field by field with what
llvm-readobj prints for the same file. the names and nesting are those of
LLVM 23, the release the ELF tables are generated from. what llvm-readobj
leaves out takes the specification's name: a PT_INTERP program header
carries the Interpreter it names. a value with a name prints its name and
its number, from the generic tables and from the tables of the machine the
file is for. a flags field prints the names of its bits,
and e_flags names its bits by the trait rows of the file's architecture.
the dump prints what the model holds and decodes nothing the reader did not,
so a value the model keeps raw prints raw.

Source: [`src/format/elf/dump.mach`](../../../../src/format/elf/dump.mach)

Uses types from [`mink.reloc.row`](../../reloc/row.md).

| Functions | |
| :--- | :--- |
| [`describe`](#describe) | the file as the model holds it, in file order: the file header, the program headers, the section headers, then the contents of the sections that hold records, each kind of content under the name llvm-readobj gives it |
| [`dump`](#dump) | the dump of a model of this format, for the format's registration |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `ELF_HEADER` | `u32` | `0` | the field keys of the dump, and the name each one prints, by key |
| `IDENT` | `u32` | `1` |  |
| `CLASS` | `u32` | `2` |  |
| `DATA_ENCODING` | `u32` | `3` |  |
| `FILE_VERSION` | `u32` | `4` |  |
| `OSABI` | `u32` | `5` |  |
| `ABI_VERSION` | `u32` | `6` |  |
| `UNUSED` | `u32` | `7` |  |
| `TYPE` | `u32` | `8` |  |
| `MACHINE` | `u32` | `9` |  |
| `VERSION` | `u32` | `10` |  |
| `ENTRY` | `u32` | `11` |  |
| `PH_OFFSET` | `u32` | `12` |  |
| `SH_OFFSET` | `u32` | `13` |  |
| `FLAGS` | `u32` | `14` |  |
| `HEADER_SIZE` | `u32` | `15` |  |
| `PH_ENTSIZE` | `u32` | `16` |  |
| `PH_COUNT` | `u32` | `17` |  |
| `SH_ENTSIZE` | `u32` | `18` |  |
| `SH_COUNT` | `u32` | `19` |  |
| `STRTAB_INDEX` | `u32` | `20` |  |
| `PROGRAM_HEADERS` | `u32` | `21` |  |
| `PROGRAM_HEADER` | `u32` | `22` |  |
| `OFFSET` | `u32` | `23` |  |
| `VADDR` | `u32` | `24` |  |
| `PADDR` | `u32` | `25` |  |
| `FILE_SIZE` | `u32` | `26` |  |
| `MEM_SIZE` | `u32` | `27` |  |
| `ALIGNMENT` | `u32` | `28` |  |
| `SECTIONS` | `u32` | `29` |  |
| `SECTION` | `u32` | `30` |  |
| `INDEX` | `u32` | `31` |  |
| `NAME` | `u32` | `32` |  |
| `ADDRESS` | `u32` | `33` |  |
| `SIZE` | `u32` | `34` |  |
| `LINK` | `u32` | `35` |  |
| `INFO` | `u32` | `36` |  |
| `ADDRALIGN` | `u32` | `37` |  |
| `ENTSIZE` | `u32` | `38` |  |
| `COMPRESSION` | `u32` | `39` |  |
| `RESERVED` | `u32` | `40` |  |
| `SYMBOLS` | `u32` | `41` |  |
| `DYNAMIC_SYMBOLS` | `u32` | `42` |  |
| `SYMBOL` | `u32` | `43` |  |
| `VALUE` | `u32` | `44` |  |
| `BINDING` | `u32` | `45` |  |
| `OTHER` | `u32` | `46` |  |
| `RELOCATIONS` | `u32` | `47` |  |
| `RELOCATION` | `u32` | `48` |  |
| `ADDEND` | `u32` | `49` |  |
| `WORD` | `u32` | `50` |  |
| `DYNAMIC_SECTION` | `u32` | `51` |  |
| `TAG` | `u32` | `52` |  |
| `NOTE_SECTIONS` | `u32` | `53` |  |
| `NOTE_SECTION` | `u32` | `54` |  |
| `NOTE` | `u32` | `55` |  |
| `OWNER` | `u32` | `56` |  |
| `DATA_SIZE` | `u32` | `57` |  |
| `DESCRIPTION` | `u32` | `58` |  |
| `PROPERTIES` | `u32` | `59` |  |
| `PROPERTY` | `u32` | `60` |  |
| `VERSION_SYMBOLS` | `u32` | `61` |  |
| `VERSION_DEFINITIONS` | `u32` | `62` |  |
| `DEFINITION` | `u32` | `63` |  |
| `AUXILIARY` | `u32` | `64` |  |
| `HASH` | `u32` | `65` |  |
| `VERSION_REQUIREMENTS` | `u32` | `66` |  |
| `DEPENDENCY` | `u32` | `67` |  |
| `COUNT` | `u32` | `68` |  |
| `FILE` | `u32` | `69` |  |
| `GROUPS` | `u32` | `70` |  |
| `GROUP` | `u32` | `71` |  |
| `MEMBERS` | `u32` | `72` |  |
| `MEMBER` | `u32` | `73` |  |
| `HASH_TABLE` | `u32` | `74` |  |
| `BUCKETS` | `u32` | `75` |  |
| `CHAINS` | `u32` | `76` |  |
| `GNU_HASH_TABLE` | `u32` | `77` |  |
| `SYMBOL_OFFSET` | `u32` | `78` |  |
| `BLOOM_SHIFT` | `u32` | `79` |  |
| `BLOOM_FILTERS` | `u32` | `80` |  |
| `HIDDEN` | `u32` | `81` |  |
| `OS` | `u32` | `82` |  |
| `ABI` | `u32` | `83` |  |
| `BUILD_ID` | `u32` | `84` |  |
| `SIGNATURE` | `u32` | `85` |  |
| `PREDECESSOR` | `u32` | `86` |  |
| `ENTRIES` | `u32` | `87` |  |
| `REASON` | `u32` | `88` |  |
| `RAW_BYTES` | `u32` | `89` |  |
| `INTERPRETER` | `u32` | `90` |  |
| `FIELD_COUNT` | `usize` | `91` |  |
| `FIELDS` | `[91]str` | `[91]str{...}` |  |

## Functions

### describe

```mach
pub fun describe(m: *Elf, rows: *mink.reloc.row.Registry, d: *Dumper)
```

the file as the model holds it, in file order: the file header, the program
headers, the section headers, then the contents of the sections that hold
records, each kind of content under the name llvm-readobj gives it

| Parameter | |
| :--- | :--- |
| `m` | the model to print |
| `rows` | the registry's index, which holds the relocation rows of its machine |
| `d` | the dumper that prints it |

### dump

```mach
pub fun dump(m: ptr, rows: *mink.reloc.row.Registry, d: *Dumper)
```

the dump of a model of this format, for the format's registration

