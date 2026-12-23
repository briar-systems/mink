[mink](../../README.md) / [format](../README.md) / [coff](README.md) / **dump**

# mink.format.coff.dump

the text form of a PE/COFF model

the file as the model holds it, in file order: the DOS header, the file header, the
optional header with its data directories, the section headers, the relocations of each
section, the symbol table with its auxiliary records, then the typed structures of the
data directories. every record and field takes the name llvm-readobj gives it, so the
output lines up field by field with what llvm-readobj prints for the same file, in the
LLVM output style of LLVM 23, the release the tables are generated from, except that
base relocation entries sit under the block that holds them, its page and size, as the
file lays them out. a value with a
name prints its name and its number, from the tables of the machine the file is for. a
directory the reader held raw prints its bytes raw. the dump prints what the model holds
and decodes nothing the reader did not.

Source: [`src/format/coff/dump.mach`](../../../../src/format/coff/dump.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Place`](#place) | `tag` | where the file holds relative virtual address `rva`: at a file offset, in no section, or in a section's zero fill, which holds no bytes of the file |
| [`At`](#at) | `tag` | the typed record at an address: a piece, outside every section, in zero fill, or at an address that starts no typed record |
| [`Name`](#name) | `tag` | the name at an address: its text, the raw bytes of a name that has no NUL before the end of its raw piece, or the reason it holds no raw name |
| [`Hinted`](#hinted) | `rec` | a hint and the name after it |
| [`HintName`](#hintname) | `tag` | the hint and name at an address: the hint with its text, the hint with the raw bytes of a name that has no NUL before the end of its raw piece, or the reason it holds no raw hint and name |
| [`Child`](#child) | `tag` | a child of a resource table: the directory it names, outside every section, or an address that holds no resource directory |
| [`Total`](#total) | `tag` | the data entries under a directory, or why they cannot be counted |
| [`Label`](#label) | `tag` | the name a resource entry holds: its UTF-16 units as the file holds them, or the reason it holds no name the dump can print |

| Functions | |
| :--- | :--- |
| [`describe_parsed`](#describe_parsed) | a model read from a file, whichever kind of file it was |
| [`describe_import`](#describe_import) | a short import object, its fields in the order and under the names llvm-readobj prints them |
| [`describe`](#describe) | the file as the model holds it, in file order, each part under the name llvm-readobj gives it |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `DOS_HEADER` | `u32` | `0` | the field keys of the dump, and the name each one prints, by key |
| `MAGIC` | `u32` | `1` |  |
| `USED_LAST_PAGE` | `u32` | `2` |  |
| `PAGES` | `u32` | `3` |  |
| `RELOC_ITEMS` | `u32` | `4` |  |
| `HEADER_PARAGRAPHS` | `u32` | `5` |  |
| `MIN_EXTRA` | `u32` | `6` |  |
| `MAX_EXTRA` | `u32` | `7` |  |
| `INITIAL_SS` | `u32` | `8` |  |
| `INITIAL_SP` | `u32` | `9` |  |
| `DOS_CHECKSUM` | `u32` | `10` |  |
| `INITIAL_IP` | `u32` | `11` |  |
| `INITIAL_CS` | `u32` | `12` |  |
| `RELOC_TABLE` | `u32` | `13` |  |
| `OVERLAY` | `u32` | `14` |  |
| `OEM_ID` | `u32` | `15` |  |
| `OEM_INFO` | `u32` | `16` |  |
| `NEW_HEADER` | `u32` | `17` |  |
| `FILE_HEADER` | `u32` | `18` |  |
| `BIGOBJ_HEADER` | `u32` | `19` |  |
| `MACHINE` | `u32` | `20` |  |
| `SECTION_COUNT` | `u32` | `21` |  |
| `TIMESTAMP` | `u32` | `22` |  |
| `SYMTAB_POINTER` | `u32` | `23` |  |
| `SYMBOL_COUNT` | `u32` | `24` |  |
| `STRTAB_SIZE` | `u32` | `25` |  |
| `OPTIONAL_SIZE` | `u32` | `26` |  |
| `CHARACTERISTICS` | `u32` | `27` |  |
| `VERSION` | `u32` | `28` |  |
| `CLASS_ID` | `u32` | `29` |  |
| `SIZE_OF_DATA` | `u32` | `30` |  |
| `FLAGS` | `u32` | `31` |  |
| `META_SIZE` | `u32` | `32` |  |
| `META_OFFSET` | `u32` | `33` |  |
| `OPTIONAL_HEADER` | `u32` | `34` |  |
| `MAJOR_LINKER` | `u32` | `35` |  |
| `MINOR_LINKER` | `u32` | `36` |  |
| `CODE_SIZE` | `u32` | `37` |  |
| `INITIALIZED_SIZE` | `u32` | `38` |  |
| `UNINITIALIZED_SIZE` | `u32` | `39` |  |
| `ENTRY_POINT` | `u32` | `40` |  |
| `BASE_OF_CODE` | `u32` | `41` |  |
| `BASE_OF_DATA` | `u32` | `42` |  |
| `IMAGE_BASE` | `u32` | `43` |  |
| `SECTION_ALIGNMENT` | `u32` | `44` |  |
| `FILE_ALIGNMENT` | `u32` | `45` |  |
| `OS_MAJOR` | `u32` | `46` |  |
| `OS_MINOR` | `u32` | `47` |  |
| `IMAGE_MAJOR` | `u32` | `48` |  |
| `IMAGE_MINOR` | `u32` | `49` |  |
| `SUBSYSTEM_MAJOR` | `u32` | `50` |  |
| `SUBSYSTEM_MINOR` | `u32` | `51` |  |
| `WIN32_VERSION` | `u32` | `52` |  |
| `IMAGE_SIZE` | `u32` | `53` |  |
| `HEADERS_SIZE` | `u32` | `54` |  |
| `CHECKSUM` | `u32` | `55` |  |
| `SUBSYSTEM` | `u32` | `56` |  |
| `STACK_RESERVE` | `u32` | `57` |  |
| `STACK_COMMIT` | `u32` | `58` |  |
| `HEAP_RESERVE` | `u32` | `59` |  |
| `HEAP_COMMIT` | `u32` | `60` |  |
| `LOADER_FLAGS` | `u32` | `61` |  |
| `DIRECTORY_COUNT` | `u32` | `62` |  |
| `DATA_DIRECTORY` | `u32` | `63` |  |
| `DIR_EXPORT_RVA` | `u32` | `64` |  |
| `DIR_EXPORT_SIZE` | `u32` | `65` |  |
| `DIR_IMPORT_RVA` | `u32` | `66` |  |
| `DIR_IMPORT_SIZE` | `u32` | `67` |  |
| `DIR_RESOURCE_RVA` | `u32` | `68` |  |
| `DIR_RESOURCE_SIZE` | `u32` | `69` |  |
| `DIR_EXCEPTION_RVA` | `u32` | `70` |  |
| `DIR_EXCEPTION_SIZE` | `u32` | `71` |  |
| `DIR_CERTIFICATE_RVA` | `u32` | `72` |  |
| `DIR_CERTIFICATE_SIZE` | `u32` | `73` |  |
| `DIR_BASERELOC_RVA` | `u32` | `74` |  |
| `DIR_BASERELOC_SIZE` | `u32` | `75` |  |
| `DIR_DEBUG_RVA` | `u32` | `76` |  |
| `DIR_DEBUG_SIZE` | `u32` | `77` |  |
| `DIR_ARCHITECTURE_RVA` | `u32` | `78` |  |
| `DIR_ARCHITECTURE_SIZE` | `u32` | `79` |  |
| `DIR_GLOBALPTR_RVA` | `u32` | `80` |  |
| `DIR_GLOBALPTR_SIZE` | `u32` | `81` |  |
| `DIR_TLS_RVA` | `u32` | `82` |  |
| `DIR_TLS_SIZE` | `u32` | `83` |  |
| `DIR_LOADCONFIG_RVA` | `u32` | `84` |  |
| `DIR_LOADCONFIG_SIZE` | `u32` | `85` |  |
| `DIR_BOUNDIMPORT_RVA` | `u32` | `86` |  |
| `DIR_BOUNDIMPORT_SIZE` | `u32` | `87` |  |
| `DIR_IAT_RVA` | `u32` | `88` |  |
| `DIR_IAT_SIZE` | `u32` | `89` |  |
| `DIR_DELAYIMPORT_RVA` | `u32` | `90` |  |
| `DIR_DELAYIMPORT_SIZE` | `u32` | `91` |  |
| `DIR_CLR_RVA` | `u32` | `92` |  |
| `DIR_CLR_SIZE` | `u32` | `93` |  |
| `DIR_RESERVED_RVA` | `u32` | `94` |  |
| `DIR_RESERVED_SIZE` | `u32` | `95` |  |
| `RES_TOTAL` | `u32` | `96` |  |
| `RES_BASE` | `u32` | `97` |  |
| `RES_STRING_COUNT` | `u32` | `98` |  |
| `RES_ID_COUNT` | `u32` | `99` |  |
| `RES_TABLE_OFFSET` | `u32` | `100` |  |
| `RES_ENTRY_OFFSET` | `u32` | `101` |  |
| `RES_LANGUAGE` | `u32` | `102` |  |
| `RES_DATA_RVA` | `u32` | `103` |  |
| `RES_DATA_SIZE` | `u32` | `104` |  |
| `RES_CODEPAGE` | `u32` | `105` |  |
| `RES_TIMESTAMP` | `u32` | `106` |  |
| `RES_MAJOR` | `u32` | `107` |  |
| `RES_MINOR` | `u32` | `108` |  |
| `RES_DATA` | `u32` | `109` |  |
| `SECTIONS` | `u32` | `110` |  |
| `SECTION` | `u32` | `111` |  |
| `NUMBER` | `u32` | `112` |  |
| `NAME` | `u32` | `113` |  |
| `VIRTUAL_SIZE` | `u32` | `114` |  |
| `VIRTUAL_ADDRESS` | `u32` | `115` |  |
| `RAW_SIZE` | `u32` | `116` |  |
| `RAW_POINTER` | `u32` | `117` |  |
| `RELOC_POINTER` | `u32` | `118` |  |
| `LINE_POINTER` | `u32` | `119` |  |
| `RELOC_COUNT` | `u32` | `120` |  |
| `LINE_COUNT` | `u32` | `121` |  |
| `RELOCATIONS` | `u32` | `122` |  |
| `RELOCATION` | `u32` | `123` |  |
| `RELOC_ADDRESS` | `u32` | `124` |  |
| `TYPE` | `u32` | `125` |  |
| `RELOC_SYMBOL` | `u32` | `126` |  |
| `LINE_NUMBERS` | `u32` | `127` |  |
| `LINE_ENTRY` | `u32` | `128` |  |
| `LINE_VALUE` | `u32` | `129` |  |
| `LINE_SYMBOL` | `u32` | `130` |  |
| `SYMBOLS` | `u32` | `131` |  |
| `SYMBOL` | `u32` | `132` |  |
| `SYM_NAME` | `u32` | `133` |  |
| `VALUE` | `u32` | `134` |  |
| `SYM_SECTION` | `u32` | `135` |  |
| `BASE_TYPE` | `u32` | `136` |  |
| `COMPLEX_TYPE` | `u32` | `137` |  |
| `STORAGE_CLASS` | `u32` | `138` |  |
| `AUX_COUNT` | `u32` | `139` |  |
| `AUX_SECTION` | `u32` | `140` |  |
| `AUX_FUNCTION` | `u32` | `141` |  |
| `AUX_BLOCK` | `u32` | `142` |  |
| `AUX_WEAK` | `u32` | `143` |  |
| `AUX_FILE` | `u32` | `144` |  |
| `AUX_CLR` | `u32` | `145` |  |
| `AUX_RAW` | `u32` | `146` |  |
| `LENGTH` | `u32` | `147` |  |
| `AUX_CHECKSUM` | `u32` | `148` |  |
| `SELECTION` | `u32` | `149` |  |
| `ASSOC_SECTION` | `u32` | `150` |  |
| `TAG_INDEX` | `u32` | `151` |  |
| `TOTAL_SIZE` | `u32` | `152` |  |
| `LINE_NUMBER_POINTER` | `u32` | `153` |  |
| `NEXT_FUNCTION` | `u32` | `154` |  |
| `BLOCK_LINE` | `u32` | `155` |  |
| `LINKED` | `u32` | `156` |  |
| `SEARCH` | `u32` | `157` |  |
| `FILE_NAME` | `u32` | `158` |  |
| `AUX_TYPE` | `u32` | `159` |  |
| `RESERVED` | `u32` | `160` |  |
| `SYMBOL_TABLE_INDEX` | `u32` | `161` |  |
| `BYTES` | `u32` | `162` |  |
| `IMPORT_DIRECTORY` | `u32` | `163` |  |
| `IMPORT` | `u32` | `164` |  |
| `IMPORT_NAME` | `u32` | `165` |  |
| `LOOKUP_RVA` | `u32` | `166` |  |
| `ADDRESS_RVA` | `u32` | `167` |  |
| `IMPORT_SYMBOL` | `u32` | `168` |  |
| `FORMAT` | `u32` | `169` |  |
| `NAME_TYPE` | `u32` | `170` |  |
| `EXPORT_NAME_LINE` | `u32` | `171` |  |
| `DELAY_DIRECTORY` | `u32` | `172` |  |
| `DELAY_IMPORT` | `u32` | `173` |  |
| `ATTRIBUTES` | `u32` | `174` |  |
| `MODULE_HANDLE` | `u32` | `175` |  |
| `DELAY_ADDRESS_TABLE` | `u32` | `176` |  |
| `DELAY_NAME_TABLE` | `u32` | `177` |  |
| `BOUND_TABLE` | `u32` | `178` |  |
| `UNLOAD_TABLE` | `u32` | `179` |  |
| `DELAY_TIMESTAMP` | `u32` | `180` |  |
| `EXPORTS` | `u32` | `181` |  |
| `EXPORT` | `u32` | `182` |  |
| `EXPORT_ORDINAL` | `u32` | `183` |  |
| `EXPORT_NAME` | `u32` | `184` |  |
| `EXPORT_RVA` | `u32` | `185` |  |
| `FORWARDED_TO` | `u32` | `186` |  |
| `BASE_RELOCATIONS` | `u32` | `187` |  |
| `BASE_ENTRY` | `u32` | `188` |  |
| `BASE_TYPE_NAME` | `u32` | `189` |  |
| `BASE_ADDRESS` | `u32` | `190` |  |
| `DEBUG_DIRECTORY` | `u32` | `191` |  |
| `DEBUG_ENTRY` | `u32` | `192` |  |
| `MAJOR_VERSION` | `u32` | `193` |  |
| `MINOR_VERSION` | `u32` | `194` |  |
| `DEBUG_SIZE` | `u32` | `195` |  |
| `ADDRESS_OF_RAW` | `u32` | `196` |  |
| `PDB_INFO` | `u32` | `197` |  |
| `PDB_SIGNATURE` | `u32` | `198` |  |
| `PDB_GUID` | `u32` | `199` |  |
| `PDB_AGE` | `u32` | `200` |  |
| `PDB_FILE_NAME` | `u32` | `201` |  |
| `TLS_DIRECTORY` | `u32` | `202` |  |
| `START_OF_RAW` | `u32` | `203` |  |
| `END_OF_RAW` | `u32` | `204` |  |
| `INDEX_ADDRESS` | `u32` | `205` |  |
| `CALLBACKS_ADDRESS` | `u32` | `206` |  |
| `ZERO_FILL_SIZE` | `u32` | `207` |  |
| `LOAD_CONFIG` | `u32` | `208` |  |
| `LC_SIZE` | `u32` | `209` |  |
| `LC_TIMESTAMP` | `u32` | `210` |  |
| `LC_MAJOR` | `u32` | `211` |  |
| `LC_MINOR` | `u32` | `212` |  |
| `LC_GLOBAL_FLAGS_CLEAR` | `u32` | `213` |  |
| `LC_GLOBAL_FLAGS_SET` | `u32` | `214` |  |
| `LC_CRITICAL_SECTION_TIMEOUT` | `u32` | `215` |  |
| `LC_DECOMMIT_FREE_THRESHOLD` | `u32` | `216` |  |
| `LC_DECOMMIT_TOTAL_FREE` | `u32` | `217` |  |
| `LC_LOCK_PREFIX_TABLE` | `u32` | `218` |  |
| `LC_MAX_ALLOCATION` | `u32` | `219` |  |
| `LC_VIRTUAL_MEMORY_THRESHOLD` | `u32` | `220` |  |
| `LC_AFFINITY_MASK` | `u32` | `221` |  |
| `LC_HEAP_FLAGS` | `u32` | `222` |  |
| `LC_CSD_VERSION` | `u32` | `223` |  |
| `LC_DEPENDENT_LOAD_FLAGS` | `u32` | `224` |  |
| `LC_EDIT_LIST` | `u32` | `225` |  |
| `LC_SECURITY_COOKIE` | `u32` | `226` |  |
| `LC_SEH_TABLE` | `u32` | `227` |  |
| `LC_SEH_COUNT` | `u32` | `228` |  |
| `LC_GUARD_CF_CHECK` | `u32` | `229` |  |
| `LC_GUARD_CF_DISPATCH` | `u32` | `230` |  |
| `LC_GUARD_CF_TABLE` | `u32` | `231` |  |
| `LC_GUARD_CF_COUNT` | `u32` | `232` |  |
| `LC_GUARD_FLAGS` | `u32` | `233` |  |
| `LC_INTEGRITY_FLAGS` | `u32` | `234` |  |
| `LC_INTEGRITY_CATALOG` | `u32` | `235` |  |
| `LC_INTEGRITY_CATALOG_OFFSET` | `u32` | `236` |  |
| `LC_INTEGRITY_RESERVED` | `u32` | `237` |  |
| `LC_GUARD_IAT_TABLE` | `u32` | `238` |  |
| `LC_GUARD_IAT_COUNT` | `u32` | `239` |  |
| `LC_GUARD_LONGJMP_TABLE` | `u32` | `240` |  |
| `LC_GUARD_LONGJMP_COUNT` | `u32` | `241` |  |
| `LC_DYNAMIC_RELOC_TABLE` | `u32` | `242` |  |
| `LC_CHPE_METADATA` | `u32` | `243` |  |
| `LC_GUARD_RF_FAILURE` | `u32` | `244` |  |
| `LC_GUARD_RF_FAILURE_POINTER` | `u32` | `245` |  |
| `LC_DYNAMIC_RELOC_OFFSET` | `u32` | `246` |  |
| `LC_DYNAMIC_RELOC_SECTION` | `u32` | `247` |  |
| `LC_RESERVED2` | `u32` | `248` |  |
| `LC_GUARD_RF_VERIFY_STACK` | `u32` | `249` |  |
| `LC_HOT_PATCH_OFFSET` | `u32` | `250` |  |
| `LC_RESERVED3` | `u32` | `251` |  |
| `LC_ENCLAVE` | `u32` | `252` |  |
| `LC_VOLATILE_METADATA` | `u32` | `253` |  |
| `LC_GUARD_EH_TABLE` | `u32` | `254` |  |
| `LC_GUARD_EH_COUNT` | `u32` | `255` |  |
| `LC_GUARD_XFG_CHECK` | `u32` | `256` |  |
| `LC_GUARD_XFG_DISPATCH` | `u32` | `257` |  |
| `LC_GUARD_XFG_TABLE_DISPATCH` | `u32` | `258` |  |
| `LC_CAST_GUARD_MODE` | `u32` | `259` |  |
| `LC_GUARD_MEMCPY` | `u32` | `260` |  |
| `RESOURCES` | `u32` | `261` |  |
| `UNWIND_INFORMATION` | `u32` | `262` |  |
| `RUNTIME_FUNCTION` | `u32` | `263` |  |
| `START_ADDRESS` | `u32` | `264` |  |
| `END_ADDRESS` | `u32` | `265` |  |
| `UNWIND_ADDRESS` | `u32` | `266` |  |
| `RAW_DIRECTORY` | `u32` | `267` |  |
| `DIRECTORY` | `u32` | `268` |  |
| `REASON` | `u32` | `269` |  |
| `RAW_BYTES` | `u32` | `270` |  |
| `RAW_OFFSET` | `u32` | `271` |  |
| `RAW_LENGTH` | `u32` | `272` |  |
| `BOUND_DIRECTORY` | `u32` | `273` |  |
| `BOUND_IMPORT` | `u32` | `274` |  |
| `BOUND_FORWARDER` | `u32` | `275` |  |
| `BOUND_NAME_OFFSET` | `u32` | `276` |  |
| `BOUND_MODULE` | `u32` | `277` |  |
| `BOUND_FORWARDER_COUNT` | `u32` | `278` |  |
| `BOUND_RESERVED` | `u32` | `279` |  |
| `IAT_ENTRY` | `u32` | `280` |  |
| `CERT_TABLE` | `u32` | `281` |  |
| `CERTIFICATE` | `u32` | `282` |  |
| `CERT_LENGTH` | `u32` | `283` |  |
| `CERT_REVISION` | `u32` | `284` |  |
| `CERT_TYPE` | `u32` | `285` |  |
| `CERT_DATA` | `u32` | `286` |  |
| `CERT_PADDING` | `u32` | `287` |  |
| `CLR_HEADER` | `u32` | `288` |  |
| `CLR_SIZE` | `u32` | `289` |  |
| `CLR_MAJOR` | `u32` | `290` |  |
| `CLR_MINOR` | `u32` | `291` |  |
| `CLR_METADATA` | `u32` | `292` |  |
| `CLR_FLAGS` | `u32` | `293` |  |
| `CLR_ENTRY` | `u32` | `294` |  |
| `CLR_RESOURCES` | `u32` | `295` |  |
| `CLR_STRONG_NAME` | `u32` | `296` |  |
| `CLR_CODE_MANAGER` | `u32` | `297` |  |
| `CLR_VTABLE_FIXUPS` | `u32` | `298` |  |
| `CLR_EXPORT_JUMPS` | `u32` | `299` |  |
| `CLR_MANAGED_NATIVE` | `u32` | `300` |  |
| `DIRECTORY_RVA` | `u32` | `301` |  |
| `DIRECTORY_SIZE` | `u32` | `302` |  |
| `CHPE_METADATA` | `u32` | `303` |  |
| `CHPE_VERSION` | `u32` | `304` |  |
| `CODE_MAP` | `u32` | `305` |  |
| `ENTRY_POINTS` | `u32` | `306` |  |
| `REDIRECTIONS` | `u32` | `307` |  |
| `EC_DISPATCH_CALL_NO_REDIRECT` | `u32` | `308` |  |
| `EC_DISPATCH_RET` | `u32` | `309` |  |
| `EC_DISPATCH_CALL` | `u32` | `310` |  |
| `EC_DISPATCH_ICALL` | `u32` | `311` |  |
| `EC_DISPATCH_ICALL_CFG` | `u32` | `312` |  |
| `EC_ALTERNATE_ENTRY` | `u32` | `313` |  |
| `EC_AUX_IAT` | `u32` | `314` |  |
| `EC_GET_X64` | `u32` | `315` |  |
| `EC_SET_X64` | `u32` | `316` |  |
| `EC_EXTRA_RFE` | `u32` | `317` |  |
| `EC_EXTRA_RFE_SIZE` | `u32` | `318` |  |
| `EC_DISPATCH_FPTR` | `u32` | `319` |  |
| `EC_AUX_IAT_COPY` | `u32` | `320` |  |
| `EC_HELPER0` | `u32` | `321` |  |
| `EC_HELPER1` | `u32` | `322` |  |
| `EC_HELPER2` | `u32` | `323` |  |
| `EC_HELPER3` | `u32` | `324` |  |
| `EC_HELPER4` | `u32` | `325` |  |
| `EC_HELPER5` | `u32` | `326` |  |
| `EC_HELPER6` | `u32` | `327` |  |
| `EC_HELPER7` | `u32` | `328` |  |
| `EC_HELPER8` | `u32` | `329` |  |
| `X86_EXCEPTION_HANDLER` | `u32` | `330` |  |
| `X86_DISPATCH_CALL` | `u32` | `331` |  |
| `X86_DISPATCH_INDIRECT` | `u32` | `332` |  |
| `X86_DISPATCH_INDIRECT_CFG` | `u32` | `333` |  |
| `X86_DISPATCH_RET` | `u32` | `334` |  |
| `X86_DISPATCH_RET_LEAF` | `u32` | `335` |  |
| `X86_DISPATCH_JUMP` | `u32` | `336` |  |
| `X86_COMPILER_IAT` | `u32` | `337` |  |
| `X86_RDTSC` | `u32` | `338` |  |
| `X86_UNKNOWN` | `u32` | `339` |  |
| `BASE_BLOCK` | `u32` | `340` |  |
| `PAGE_RVA` | `u32` | `341` |  |
| `BLOCK_SIZE` | `u32` | `342` |  |
| `DIR_UNKNOWN_RVA` | `u32` | `343` |  |
| `DIR_UNKNOWN_SIZE` | `u32` | `344` |  |
| `FIELD_COUNT` | `usize` | `345` | how many field keys there are, and the name each prints, by key |
| `FIELDS` | `[345]str` | `[345]str{...}` |  |

## Types

### Place

```mach
pub tag Place: u8 {
    file: u64;
    outside;
    zero_fill;
}
```

where the file holds relative virtual address `rva`: at a file offset, in no section,
or in a section's zero fill, which holds no bytes of the file

### At

```mach
pub tag At: u8 {
    piece: *Piece;
    outside;
    zero_fill;
    untyped;
}
```

the typed record at an address: a piece, outside every section, in zero fill, or at an
address that starts no typed record

### Name

```mach
pub tag Name: u8 {
    text: Bytes;
    outside;
    zero_fill;
    unterminated: Bytes;
    not_raw;
}
```

the name at an address: its text, the raw bytes of a name that has no NUL before the
end of its raw piece, or the reason it holds no raw name

### Hinted

```mach
pub rec Hinted {
    hint: u16;
    name: Bytes;
}
```

a hint and the name after it

### HintName

```mach
pub tag HintName: u8 {
    text: Hinted;
    outside;
    zero_fill;
    unterminated: Hinted;
    not_raw;
}
```

the hint and name at an address: the hint with its text, the hint with the raw bytes
of a name that has no NUL before the end of its raw piece, or the reason it holds no
raw hint and name

### Child

```mach
pub tag Child: u8 {
    dir: *ResourceDirectory;
    outside;
    other;
}
```

a child of a resource table: the directory it names, outside every section, or an
address that holds no resource directory

### Total

```mach
pub tag Total: u8 {
    total: u64;
    outside;
    other;
}
```

the data entries under a directory, or why they cannot be counted

### Label

```mach
pub tag Label: u8 {
    text: Bytes;
    outside;
    other: str;
}
```

the name a resource entry holds: its UTF-16 units as the file holds them, or the reason
it holds no name the dump can print

## Functions

### describe_parsed

```mach
pub fun describe_parsed(p: *Parsed, d: *Dumper)
```

a model read from a file, whichever kind of file it was

### describe_import

```mach
pub fun describe_import(i: *Import, d: *Dumper)
```

a short import object, its fields in the order and under the names llvm-readobj
prints them. the export name is none for an import by ordinal, and a name type the
specification does not name prints no export name

### describe

```mach
pub fun describe(m: *Coff, d: *Dumper)
```

the file as the model holds it, in file order, each part under the name llvm-readobj
gives it

| Parameter | |
| :--- | :--- |
| `m` | the model to print |
| `d` | the dumper that prints it |

