[mink](../../README.md) / [format](../README.md) / [macho](README.md) / **dump**

# mink.format.macho.dump

the text form of a Mach-O model

a thin file prints in model order: the header, the load commands with the
sections and relocations of each segment, the symbol table, the indirect
symbol table and the link-edit blobs in file order. every record and field
takes the name llvm-readobj gives it, so the output lines up field by field
with what llvm-readobj prints for the same file. a load command llvm-readobj
prints raw takes the field names of \<mach-o/loader.h>, as the dyld info
offsets, or the existing field of its kind, as the Name of a dylinker
command. a thread command prints each state's flavor and count, then its
registers under the names of its flavor's structure in the cpu's
thread_status headers where mink knows that structure, or its words raw. a
value with a name prints its name and its number, the name taken from the
constant tables. a flags field prints the names of its bits.

the dump prints what the model holds and decodes nothing the reader did not.
a link-edit blob the model holds as decoded entries prints those entries, and
one it holds as raw bytes prints the bytes under the name Raw.

Source: [`src/format/macho/dump.mach`](../../../../src/format/macho/dump.mach)

| Functions | |
| :--- | :--- |
| [`describe`](#describe) | the file as the model holds it, in file order: the header, the load commands with the sections and relocations of each segment, the symbol tables and the link-edit blobs |
| [`describe_fat_header`](#describe_fat_header) | a fat file's header and architecture table, which the universal format's dump prints ahead of the slices |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `MACH_HEADER` | `u32` | `0` | the field keys of the dump, and the name each one prints, by key |
| `MAGIC` | `u32` | `1` |  |
| `CPU_TYPE` | `u32` | `2` |  |
| `CPU_SUBTYPE` | `u32` | `3` |  |
| `FILE_TYPE` | `u32` | `4` |  |
| `COMMAND_COUNT` | `u32` | `5` |  |
| `COMMANDS_SIZE` | `u32` | `6` |  |
| `FLAGS` | `u32` | `7` |  |
| `RESERVED` | `u32` | `8` |  |
| `LOAD_COMMANDS` | `u32` | `9` |  |
| `LOAD_COMMAND` | `u32` | `10` |  |
| `COMMAND_TYPE` | `u32` | `11` |  |
| `COMMAND_SIZE` | `u32` | `12` |  |
| `SEGMENT` | `u32` | `13` |  |
| `SEGMENT_NAME` | `u32` | `14` |  |
| `VM_ADDRESS` | `u32` | `15` |  |
| `VM_SIZE` | `u32` | `16` |  |
| `FILE_OFFSET` | `u32` | `17` |  |
| `FILE_SIZE` | `u32` | `18` |  |
| `MAX_PROT` | `u32` | `19` |  |
| `INIT_PROT` | `u32` | `20` |  |
| `SECTION_COUNT` | `u32` | `21` |  |
| `SEGMENT_FLAGS` | `u32` | `22` |  |
| `SECTIONS` | `u32` | `23` |  |
| `SECTION` | `u32` | `24` |  |
| `INDEX` | `u32` | `25` |  |
| `NAME` | `u32` | `26` |  |
| `SECTION_SEGMENT` | `u32` | `27` |  |
| `ADDRESS` | `u32` | `28` |  |
| `SIZE` | `u32` | `29` |  |
| `OFFSET` | `u32` | `30` |  |
| `ALIGNMENT` | `u32` | `31` |  |
| `RELOC_OFFSET` | `u32` | `32` |  |
| `RELOC_COUNT` | `u32` | `33` |  |
| `SECTION_TYPE` | `u32` | `34` |  |
| `ATTRIBUTES` | `u32` | `35` |  |
| `RESERVED1` | `u32` | `36` |  |
| `RESERVED2` | `u32` | `37` |  |
| `RESERVED3` | `u32` | `38` |  |
| `RELOCATIONS` | `u32` | `39` |  |
| `RELOCATION` | `u32` | `40` |  |
| `REL_OFFSET` | `u32` | `41` |  |
| `PCREL` | `u32` | `42` |  |
| `LENGTH` | `u32` | `43` |  |
| `EXTERN` | `u32` | `44` |  |
| `REL_TYPE` | `u32` | `45` |  |
| `SYMBOL_NUM` | `u32` | `46` |  |
| `SCATTERED` | `u32` | `47` |  |
| `VALUE` | `u32` | `48` |  |
| `SYMTAB` | `u32` | `49` |  |
| `SYMBOL_OFFSET` | `u32` | `50` |  |
| `SYMBOL_COUNT` | `u32` | `51` |  |
| `STRING_OFFSET` | `u32` | `52` |  |
| `STRING_SIZE` | `u32` | `53` |  |
| `SYMBOLS` | `u32` | `54` |  |
| `SYMBOL` | `u32` | `55` |  |
| `SYMBOL_NAME` | `u32` | `56` |  |
| `SYMBOL_TYPE` | `u32` | `57` |  |
| `SYMBOL_SECTION` | `u32` | `58` |  |
| `REF_TYPE` | `u32` | `59` |  |
| `SYMBOL_FLAGS` | `u32` | `60` |  |
| `SYMBOL_VALUE` | `u32` | `61` |  |
| `DYSYMTAB` | `u32` | `62` |  |
| `LOCAL_INDEX` | `u32` | `63` |  |
| `LOCAL_COUNT` | `u32` | `64` |  |
| `EXTERNAL_INDEX` | `u32` | `65` |  |
| `EXTERNAL_COUNT` | `u32` | `66` |  |
| `UNDEFINED_INDEX` | `u32` | `67` |  |
| `UNDEFINED_COUNT` | `u32` | `68` |  |
| `TOC_OFFSET` | `u32` | `69` |  |
| `TOC_COUNT` | `u32` | `70` |  |
| `MODULE_OFFSET` | `u32` | `71` |  |
| `MODULE_COUNT` | `u32` | `72` |  |
| `REFERENCE_OFFSET` | `u32` | `73` |  |
| `REFERENCE_COUNT` | `u32` | `74` |  |
| `INDIRECT_OFFSET` | `u32` | `75` |  |
| `INDIRECT_COUNT` | `u32` | `76` |  |
| `EXTREL_OFFSET` | `u32` | `77` |  |
| `EXTREL_COUNT` | `u32` | `78` |  |
| `LOCREL_OFFSET` | `u32` | `79` |  |
| `LOCREL_COUNT` | `u32` | `80` |  |
| `INDIRECT_SYMBOLS` | `u32` | `81` |  |
| `INDIRECT_SYMBOL` | `u32` | `82` |  |
| `LIBRARY` | `u32` | `83` |  |
| `LIBRARY_NAME` | `u32` | `84` |  |
| `TIMESTAMP` | `u32` | `85` |  |
| `CURRENT_VERSION` | `u32` | `86` |  |
| `COMPAT_VERSION` | `u32` | `87` |  |
| `RPATH` | `u32` | `88` |  |
| `UUID` | `u32` | `89` |  |
| `DATA_OFFSET` | `u32` | `90` |  |
| `DATA_SIZE` | `u32` | `91` |  |
| `ENTRY_OFFSET` | `u32` | `92` |  |
| `STACK_SIZE` | `u32` | `93` |  |
| `VERSION` | `u32` | `94` |  |
| `SDK` | `u32` | `95` |  |
| `BUILD_VERSION` | `u32` | `96` |  |
| `PLATFORM` | `u32` | `97` |  |
| `MINOS` | `u32` | `98` |  |
| `NUMBER_OF_TOOLS` | `u32` | `99` |  |
| `TOOL` | `u32` | `100` |  |
| `TOOL_VERSION` | `u32` | `101` |  |
| `RAW` | `u32` | `102` |  |
| `LINK_EDIT` | `u32` | `103` |  |
| `REBASES` | `u32` | `104` |  |
| `REBASE` | `u32` | `105` |  |
| `REBASE_TYPE` | `u32` | `106` |  |
| `BINDS` | `u32` | `107` |  |
| `BIND` | `u32` | `108` |  |
| `BIND_TYPE` | `u32` | `109` |  |
| `BIND_ORDINAL` | `u32` | `110` |  |
| `BIND_ADDEND` | `u32` | `111` |  |
| `BIND_FLAGS` | `u32` | `112` |  |
| `NAME_OFFSET` | `u32` | `113` |  |
| `EXPORTS` | `u32` | `114` |  |
| `EXPORT` | `u32` | `115` |  |
| `EXPORT_FLAGS` | `u32` | `116` |  |
| `EXPORT_ADDRESS` | `u32` | `117` |  |
| `EXPORT_OTHER` | `u32` | `118` |  |
| `EXPORT_IMPORT` | `u32` | `119` |  |
| `FUNCTION_STARTS` | `u32` | `120` |  |
| `FUNCTION_START` | `u32` | `121` |  |
| `DATA_IN_CODE` | `u32` | `122` |  |
| `DATA_IN_CODE_ENTRY` | `u32` | `123` |  |
| `DIC_OFFSET` | `u32` | `124` |  |
| `DIC_LENGTH` | `u32` | `125` |  |
| `DIC_KIND` | `u32` | `126` |  |
| `CHAINED` | `u32` | `127` |  |
| `FIXUPS_VERSION` | `u32` | `128` |  |
| `STARTS_OFFSET` | `u32` | `129` |  |
| `IMPORTS_OFFSET` | `u32` | `130` |  |
| `CHAINED_SYMBOLS_OFFSET` | `u32` | `131` |  |
| `IMPORTS_COUNT` | `u32` | `132` |  |
| `IMPORTS_FORMAT` | `u32` | `133` |  |
| `SYMBOLS_FORMAT` | `u32` | `134` |  |
| `SEGMENT_COUNT` | `u32` | `135` |  |
| `IMPORTS` | `u32` | `136` |  |
| `IMPORT` | `u32` | `137` |  |
| `IMPORT_ORDINAL` | `u32` | `138` |  |
| `IMPORT_WEAK` | `u32` | `139` |  |
| `IMPORT_NAME` | `u32` | `140` |  |
| `IMPORT_ADDEND` | `u32` | `141` |  |
| `CODE_SIGNATURE` | `u32` | `142` |  |
| `SIGNATURE_MAGIC` | `u32` | `143` |  |
| `SIGNATURE_LENGTH` | `u32` | `144` |  |
| `SIGNATURE_COUNT` | `u32` | `145` |  |
| `SIGNATURE_BLOBS` | `u32` | `146` |  |
| `SIGNATURE_BLOB` | `u32` | `147` |  |
| `BLOB_TYPE` | `u32` | `148` |  |
| `BLOB_OFFSET` | `u32` | `149` |  |
| `CS_MAGIC` | `u32` | `150` |  |
| `CS_LENGTH` | `u32` | `151` |  |
| `STRING_TABLE` | `u32` | `152` |  |
| `LOCAL_RELOCATIONS` | `u32` | `153` |  |
| `EXTERNAL_RELOCATIONS` | `u32` | `154` |  |
| `TOCS` | `u32` | `155` |  |
| `TOC` | `u32` | `156` |  |
| `TOC_SYMBOL` | `u32` | `157` |  |
| `TOC_MODULE` | `u32` | `158` |  |
| `MODULES` | `u32` | `159` |  |
| `MODULE` | `u32` | `160` |  |
| `REFERENCES` | `u32` | `161` |  |
| `REFERENCE` | `u32` | `162` |  |
| `HINTS` | `u32` | `163` |  |
| `HINT` | `u32` | `164` |  |
| `FAT_HEADER` | `u32` | `165` |  |
| `FAT_ARCHITECTURES` | `u32` | `166` |  |
| `FAT_ARCH` | `u32` | `167` |  |
| `FAT_SLICE` | `u32` | `168` |  |
| `FAT_OFFSET` | `u32` | `169` |  |
| `FAT_SIZE` | `u32` | `170` |  |
| `NUMBER` | `u32` | `171` |  |
| `ENTRY_INDEX` | `u32` | `172` |  |
| `SYMBOL_INDEX` | `u32` | `173` |  |
| `MIN_VERSION` | `u32` | `174` |  |
| `STYLE` | `u32` | `175` |  |
| `REASON` | `u32` | `176` |  |
| `CODE_DIRECTORY` | `u32` | `177` |  |
| `SPECIAL_SLOTS` | `u32` | `178` |  |
| `CODE_SLOTS` | `u32` | `179` |  |
| `CODE_LIMIT` | `u32` | `180` |  |
| `HASH_SIZE` | `u32` | `181` |  |
| `HASH_TYPE` | `u32` | `182` |  |
| `PAGE_SIZE` | `u32` | `183` |  |
| `HASH_OFFSET` | `u32` | `184` |  |
| `IDENT_OFFSET` | `u32` | `185` |  |
| `COMPACT_UNWIND` | `u32` | `186` |  |
| `UNWIND_ENTRY` | `u32` | `187` |  |
| `UNWIND_START` | `u32` | `188` |  |
| `UNWIND_ENCODING` | `u32` | `189` |  |
| `PERSONALITY` | `u32` | `190` |  |
| `UNWIND_LSDA` | `u32` | `191` |  |
| `UNWIND_FUNCTION` | `u32` | `192` |  |
| `THREAD_LOCALS` | `u32` | `193` |  |
| `TLV_ENTRY` | `u32` | `194` |  |
| `TLV_THUNK` | `u32` | `195` |  |
| `TLV_KEY` | `u32` | `196` |  |
| `UNWIND_INFO` | `u32` | `197` |  |
| `COMMON_ENCODINGS` | `u32` | `198` |  |
| `PERSONALITIES` | `u32` | `199` |  |
| `INDEX_ENTRIES` | `u32` | `200` |  |
| `LSDAS` | `u32` | `201` |  |
| `PAGES` | `u32` | `202` |  |
| `PAGE_RECORD` | `u32` | `203` |  |
| `PAGE_KIND` | `u32` | `204` |  |
| `ENCODINGS_OFFSET` | `u32` | `205` |  |
| `ENCODINGS` | `u32` | `206` |  |
| `UNWIND_PAGE` | `u32` | `207` |  |
| `WORDS` | `u32` | `208` |  |
| `REQUIREMENTS` | `u32` | `209` |  |
| `COMMON_OFFSET` | `u32` | `210` |  |
| `PERSONALITY_OFFSET` | `u32` | `211` |  |
| `INDEX_OFFSET` | `u32` | `212` |  |
| `ENCODINGS_WORD` | `u32` | `213` |  |
| `PERSONALITY_WORD` | `u32` | `214` |  |
| `ENTRIES` | `u32` | `215` |  |
| `COUNT` | `u32` | `216` |  |
| `CONTENTS` | `u32` | `217` |  |
| `SUBTYPE_CAPS` | `u32` | `218` |  |
| `REBASE_OFF` | `u32` | `219` |  |
| `REBASE_SIZE` | `u32` | `220` |  |
| `BIND_OFF` | `u32` | `221` |  |
| `BIND_SIZE` | `u32` | `222` |  |
| `WEAK_BIND_OFF` | `u32` | `223` |  |
| `WEAK_BIND_SIZE` | `u32` | `224` |  |
| `LAZY_BIND_OFF` | `u32` | `225` |  |
| `LAZY_BIND_SIZE` | `u32` | `226` |  |
| `EXPORT_OFF` | `u32` | `227` |  |
| `EXPORT_SIZE` | `u32` | `228` |  |
| `CRYPT_OFF` | `u32` | `229` |  |
| `CRYPT_SIZE` | `u32` | `230` |  |
| `CRYPT_ID` | `u32` | `231` |  |
| `DATA_OWNER` | `u32` | `232` |  |
| `ENTRY_ID` | `u32` | `233` |  |
| `THREAD_STATE` | `u32` | `234` |  |
| `FLAVOR` | `u32` | `235` |  |
| `LC_COUNT` | `u32` | `236` |  |
| `LC_OFFSET` | `u32` | `237` |  |
| `LC_SIZE` | `u32` | `238` |  |
| `MINOR_VERSION` | `u32` | `239` |  |
| `HEADER_ADDR` | `u32` | `240` |  |
| `NMODULES` | `u32` | `241` |  |
| `LINKED_MODULES` | `u32` | `242` |  |
| `INIT_ADDRESS` | `u32` | `243` |  |
| `INIT_MODULE` | `u32` | `244` |  |
| `ROUTINES_RESERVED` | `u32` | `245` |  |
| `NHINTS` | `u32` | `251` |  |
| `CKSUM` | `u32` | `252` |  |
| `TRIPLE` | `u32` | `253` |  |
| `OPTION` | `u32` | `254` |  |
| `IDENTIFIER` | `u32` | `255` |  |
| `SCATTER_OFFSET` | `u32` | `256` |  |
| `TEAM_OFFSET` | `u32` | `257` |  |
| `TEAM_IDENTIFIER` | `u32` | `258` |  |
| `CODE_LIMIT64` | `u32` | `259` |  |
| `EXEC_SEG_BASE` | `u32` | `260` |  |
| `EXEC_SEG_LIMIT` | `u32` | `261` |  |
| `EXEC_SEG_FLAGS` | `u32` | `262` |  |
| `RUNTIME` | `u32` | `263` |  |
| `PRE_ENCRYPT_OFFSET` | `u32` | `264` |  |
| `LINKAGE_HASH_TYPE` | `u32` | `265` |  |
| `LINKAGE_APPLICATION_TYPE` | `u32` | `266` |  |
| `LINKAGE_APPLICATION_SUBTYPE` | `u32` | `267` |  |
| `LINKAGE_OFFSET` | `u32` | `268` |  |
| `LINKAGE_SIZE` | `u32` | `269` |  |
| `ARCH_COUNT` | `u32` | `270` |  |
| `FIELD_COUNT` | `usize` | `271` |  |
| `FIELDS` | `[271]str` | `[271]str{...}` |  |

## Functions

### describe

```mach
pub fun describe(m: *MachO, d: *Dumper)
```

the file as the model holds it, in file order: the header, the load commands
with the sections and relocations of each segment, the symbol tables and the
link-edit blobs. a fat file's header prints through describe_fat_header

| Parameter | |
| :--- | :--- |
| `m` | the thin model to print |
| `d` | the dumper that prints it |

### describe_fat_header

```mach
pub fun describe_fat_header(f: *Fat, d: *Dumper)
```

a fat file's header and architecture table, which the universal format's
dump prints ahead of the slices

| Parameter | |
| :--- | :--- |
| `f` | the fat model to print |
| `d` | the dumper that prints it |

