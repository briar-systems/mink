# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

Each release groups its entries under `Added`, `Changed`, `Deprecated`, `Removed`, `Fixed` and `Security`, and marks a breaking change inside the entry.

## [Unreleased]

## [0.12.1] - 2026-12-30

### Fixed

- In DWARF, an inlined call with no variables or nested calls no longer declares an empty list of children. `llvm-dwarfdump --verify` warned about those entries (#921).

## [0.12.0] - 2026-12-29

### Added

- A Mach-O linker optimization hint is a fact of its own, `LINKER_HINT`, that names each instruction by its section and offset. A relocatable link keeps the hints and moves them with their sections. It dropped them (#917).
- `section.SUPPORT` marks a section whose atoms a dead stripping link keeps while something they refer to is kept (#916).

### Removed

- `LINKER_HINTS`, the hints of an object as one run of bytes. Read or state each as a `LINKER_HINT` (#917).

### Fixed

- `--gc-sections` dropped the atoms of a Mach-O section marked `live_support` although what they refer to was kept (#916).
- A linker optimization hint that is cut short, names an address in no section or is followed by stray bytes is refused (#917).

## [0.11.11] - 2026-12-29

### Added

- A Mach-O section in a segment of the object's own naming gets a segment of that name in the image, so an object of clang's `-fcoverage-mapping` links. It was refused. A segment that holds both code and written data is refused, where `ld64.lld` links it (#911).

### Fixed

- The first call of a function imported from a delay loaded DLL on x64 Windows lost what the caller passed in `r10`, `r11`, `xmm4`, `xmm5` and the upper parts of the vector registers, and overwrote 32 bytes of the caller's frame when the caller reserved no home slots. Mach's own convention passes values there, and `__vectorcall` passes 32 byte vectors (#913).
- A Mach-O symbol marked as an alternate entry starts no atom, so dead stripping and folding keep the code behind it with the function it is part of. Such a section was kept whole (#909).

## [0.11.10] - 2026-12-28

### Fixed

- A Mach-O link that dropped a call frame record left every later record of an arm64 `__eh_frame` naming the wrong code, where the assembler writes the record's pointers as differences from a label of the table. An x86_64 table written as data was wrong in the same way (#906).
- clang's arm64 Mach-O objects with an `__eh_frame`, as `-fasynchronous-unwind-tables` gives, were refused as "an unwind address lies outside its section" or as having no FDE (#906).

## [0.11.9] - 2026-12-28

### Added

- The AArch64 COFF pair names the mapping symbols gas writes, `$x` and `$d`, so a consumer can tell them from labels. `Mapping` has a new field, `expected`: whether an object of the pair is expected to carry them. It is false for COFF, as clang writes none for Windows. A consumer that writes mapping symbols wherever a pair has a `Mapping` must ask it first (#903).

## [0.11.8] - 2026-12-28

### Added

- The COFF fact `FUNCTION` states a function definition record after a symbol, as gas writes one, and whether it starts a chain of its own (#896, #898).

### Changed

- `disposition_led` gives a debug section only its own section symbol leads the disposition `units`, so `.debug_frame$name` lives with the function it describes and goes with a dropped copy of it (#896).

### Fixed

- The COFF reader refused most objects a mingw GCC writes: those with a function definition record, with an auxiliary record after a static function, or with a `.debug_frame$name` section (#896).
- The COFF reader refused a COMDAT section whose section definition was stripped, as Debian ships the mingw runtime. An unwind or debug section is read as one that asks for any copy, as GNU ld takes it, and written back without a definition. The fact `SELECTION` states that with the code zero. A section of another kind is still refused (#898).
- A relocatable COFF output of several objects held one `@feat.00` symbol for each, which some readers refuse. It holds one, with the flags every input states (#894).
- A link of an object with a large DWARF unit took time by the product of the unit's references to a table and the addresses in it. A 4.4 MB object linked alone went from 41.7 s to 0.2 s with a debug build (#899).

## [0.11.7] - 2026-12-28

### Added

- `mink.format.coff.neutral.neutral` has `disposition_led`, how garbage collection treats a COFF section only its own section symbol leads. It is public with `rule_of` and `selection_of`, for a producer of COFF objects that states such a selection (#890).

### Fixed

- A COFF COMDAT section only its own section symbol leads, as mingw compilers write `.pdata$name` and `.xdata$name`, keeps its selection when an object is read and written again, stated by the fact `SELECTION`. It was written as a plain section, so a link of the result kept every copy (#890).
- A link that does not collect, as every relocatable one, drops the unwind data only the records of discarded functions name, such as the `.xdata$name` of a dropped copy (#890).
- A link that collects keeps the records of live functions in a COFF unwind section of a no duplicates selection with no symbol, which it dropped (#890).
- The COFF writer refuses a selection without a symbol on a section the reader would refuse to read back (#890).

## [0.11.6] - 2026-12-28

### Added

- `mink.model.debug.Base` has `known_as`, the name debuggers know a base type by where that is not the type's own (#878). The type is written as a typedef of its name over a base type of the known one, so gdb prints a `bf16` as `bf16` and reads its value as a `__bf16`. A base type that leaves it out is written as it was.

### Fixed

- The Mach-O writer uses the undefined symbol an object already has for the start of a section, where it added a second one of the same name each time an object was read and written again (briar-systems/masc#817).
- The Mach-O relocation rows no record states are named as their kinds are, `secrel32`, `secrel64` and `pc64`, so a listing that states one by name reads back (briar-systems/masc#817).

## [0.11.5] - 2026-12-26

### Added

- `mink.model.debug.Located` has `address`, for a variable in memory at the address its steps give rather than one whose value they give. The address may be in a register, spilled whole to a frame slot or a constant. A location that leaves it out means what it did.

## [0.11.4] - 2026-12-25

### Changed

- mink requires std `^11.10.0`.

## [0.11.3] - 2026-12-24

### Changed

- mink requires std `^11.6.0`.

## [0.11.2] - 2026-12-23

### Changed

- mink requires std `^11.1.0`. Its `Map` is faster with integer keys, and on macOS a wait for a child process no longer hangs now and then.

## [0.11.1] - 2026-12-22

### Changed

- The released programs are built with mach 8.24.0. The source is that of 0.11.0.

## [0.11.0] - 2026-12-22

mink 0.11.0 comes out of a review of the whole linker and object library. It fixes many links that failed or produced wrong images, mostly in Mach-O, COFF, RISC-V and wasm, and it moves to std 11. The library's API changes in the places listed first, and some links that used to succeed are now refused. `mach` stays `^8`.

### Breaking

- mink requires std `^11.0.0`, with yaml `^0.2.0`, deflate `^0.2.0`, zstd `^0.2.0` and crypto `^0.31.0`. File handles in the API are `std.io.stream.File`.
- A variable is described in the scope that declares it. `debug.Site`, `Debug.sites`, `Debug.inlined`, `object.Inlined` and `Subprogram.inlined` are replaced by `debug.Scope` with `ScopeKind.block` or `.inlined`, `Debug.scopes`, `object.Scoped`, `Debug.scoped` and `Subprogram.scoped`. `debug.Variable` gains `scope` and `origin`, both none for a zeroed one.
- `contract.Codec.write` and `contract.Neutral.from` are `opt`, none for a format mink only reads. Wrap your function in `opt[...].some{}`, call `contract.write` in place of `codec.write`, and use `takes(neutral, kind)` in place of the removed `contract.converts`.
- A conversion states what it carries. `contract.Kinds.rows` is `*contract.Converted{kind, carries: object.Parts}`, and `contract.Carry`, `Neutral.ct` and `Neutral.bridges` are removed, their bits now being `object.CT` and `object.BRIDGES`.
- `object.exported` takes an `Exports` value (`directed`, `renamed` or `named`) in place of `by_name: bool`, where `false` was `directed` and `true` was `named`. A wasm export directive's `text` is the export name and its `symbol` names what is exported.
- `resolve.undefined` and `coff.image.unreferenced` are removed. Compare `f.identity` with `?resolve.UNDEFINED` or `?coff_image.UNREFERENCED`. `fail.Fail` has a new last field `identity`.
- `mink.link.plan` and `plan.Plan` are now `mink.link.placement` and `placement.LayoutFile`.
- `mink.format.spirv.rules.FACTS` is now `mink.link.spirv.FACTS`.
- `base.store.Bytes` is `std.types.view.View`. `store.same_bytes` and `store.compare_text` are removed. Use `view_eq` and `view_compare(str_view(s), b)`.
- `reloc.row.Vendor` and the `vendors` and `vendor_count` fields of `row.Set` are removed. Delete any mention of them.
- `reloc.row.check`, `writes_kind` and `places` are removed. Only the registry generator used them.
- The GNU thin archive writer is removed: `ar.write.GNU_THIN` and `Variant.thin`. Drop `thin:` from a `Variant` literal. Thin archives are still read.
- `synthesize.run` takes `(in, stage)`, and `synthesize.Synthesized`, `State.synthesized`, `Dynamic.hidden`, `synthesizer.position`, `STAGES` and `STAGE_COUNT` are removed.
- The PE image tables each have their own module under `mink.link.coff`. `coff_image.CALLBACK_BOUNDS` is `coff.tls.CALLBACK_BOUNDS` and `coff_image.asked` is `coff.load_config.asked`.
- Functions nothing called are removed: `format.ar.write.lay_out` (`build` and `write` place members themselves), `model.bridge.role_count` and `role_at`, and `model.space.count` and `at`.
- `mink.lib.mink` no longer lists `wasm_model`, `wasm_tables` or `wasm_write`.
- `link.boundary.find` takes the system and kind, `elf.dynamic.interp_of` and `dynamic_of` take the image and return the reservation, and several records of the link phases, relocation rows and archive writer have new fields.

### Added

- Debug information describes a function as its source declares it (`debug.Function`: name, visibility, position and result type), through `Subprogram.source` and the inlined call's `source`, and nests lexical blocks and inlined subroutines.
- ARM64EC archives: the `/<ECSYMBOLS>/` symbol map is read and written, an ARM64EC link uses it, and import libraries name the definitions where other linkers look.
- ELF indirect functions (`symbol.INDIRECT`) and `SHT_GNU_SFRAME` sections (`section.STACK_TRACE`) are read and written. A link whose own code reaches an indirect function is refused.
- ELF images define `edata`, `end`, `__bss_start`, `__executable_start`, `_etext`, `_DYNAMIC`, `__ehdr_start`, `__dso_handle`, the bounds of the preinit, init and fini arrays and, on RISC-V, `__global_pointer$`.
- Mach-O images define `___dso_handle`, so C++ images with static or thread-local destructors link.
- Mach-O `$ld$` directive symbols in dylibs and text stubs are obeyed.
- The `.drectve` options `NODEFAULTLIB` and `aligncomm` are applied, `FAILIFMISMATCH` and `DISALLOWLIB` are checked, and `MERGE`, `MANIFESTDEPENDENCY`, `GUARDSYM`, `THROWINGNEW` and `EDITANDCONTINUE` are ignored with a warning. The `EXPORTAS` export directive is read.
- An ELF or flat image that no loader maps accepts `--stack-reserve` and holds the stack as a zero-fill `.stack` section.
- `coff_neutral.disposition_named` and `stands_alone`, `macho_naming.segment_of` and `object.parts`.

### Changed

- A link refuses, where it used to succeed or drop something silently: an include directive that names something nothing defines, an ELF version that no library defines, a passive wasm element segment whose index the image would change, a section or common alignment above 1 GiB, and an unknown `.drectve` option, which is named.
- Writing a neutral object to a format that cannot carry one of its parts is refused. Notes, library dependencies, frames, directives and debug records were silently lost in some wasm and SPIR-V outputs.
- A hidden, internal or protected reference in an ELF output no longer binds to a shared library.
- A wasm export keeps the name its object gives it, not the symbol's name.
- An executable exports what its shared libraries bind to, so callbacks and weak hooks resolve.
- References to an exported weak definition in Mach-O bind to the one the loader takes, so an inline variable or a replaced `operator new` is one object in a process.
- `mink formats` says whether a format is read or written.
- PE import tables, address tables and ARM64EC auxiliary tables, including those from long import libraries, are laid in read-only data. Mach-O `__DATA_CONST` is marked read-only after loading.
- Darwin archive members are 8 byte aligned.
- Links are faster and take less memory, most visibly with many atoms or relocations, ELF dynamic images, inlined debug information and large zero-filled sections. ELF images leave alignment padding as holes in the file.
- Errors that are mink's own fault are reported as internal errors.

### Fixed

COFF and PE

- Objects from `cl.exe` are accepted, and objects with 32768 to 65279 sections are read and written.
- A section no symbol names is written as a plain section, and a `.CRT` table is no longer a COMDAT a linker drops.
- Forwarders are read and written in the `/EXPORT:name=dll.func` form.
- Windows archive long names are NUL terminated.
- An x64 reference to an ARM64EC name reports the referring file instead of an internal error.

ELF

- Groups signed by a section symbol no longer all share one signature.
- Version requirement and definition sections are read in any record order.
- Exported symbols state their name and version apart, so a default version can be bound to.
- A name left to the loader keeps its binding and kind, so a missing function is refused at load instead of being called at zero.
- `--gc-sections` and identical code folding leave `.init`, `.fini` and sections bounded by `__start_` and `__stop_` whole.
- AArch64 TLS descriptor calls and x86 local dynamic sequences are rewritten all together or not at all.
- A data word can hold a thread-local offset, and debug information names a thread-local variable by its offset in the block.
- AArch64 references to an undefined weak name no longer fail a link for being out of range.
- A dynamic executable at a fixed address links a direct reference to an undefined weak name, which is zero where the loader cannot write it.
- An image the loader relocates nothing of names no empty relocation table.
- `.srodata.*` sections are joined into one.

RISC-V

- Code joined by a relocatable link keeps its alignment when a later link relaxes it, and a link of many such objects no longer exceeds the pass limit.

Folding and collection

- Identical code folding keeps functions apart when their unwind records or exception tables differ, or when the loader may replace one they call.
- Folding keeps the definition the image holds.
- Mach-O `-dead_strip` keeps what a compact unwind entry names.
- SPIR-V section collection keeps forward pointers and continued instructions.

Mach-O

- Zero fill stays in its segment when debug information is present.
- Exception handling frames are reachable across alignment padding.
- Exported thread-local variables get their descriptors, and debug information names them.
- A relocatable output keeps unsplit sections whole, writes differences against a section, aligns its tables and no longer flags aligned commons as alternate entries.
- Constants in `__TEXT` are no longer marked as code.
- Shrink-wrapped functions and code with no unwind record unwind correctly.
- A universal static library is dumped as archives.
- Reading a note's relocations no longer writes into the caller's input.
- Valid DWARF line table headers and name indexes without a hash table are no longer refused or misread.
- Objects carrying a mink note and DWARF offset relocations convert.

wasm and SPIR-V

- A program's init functions run when nothing in it calls `__wasm_call_ctors`.
- Relocation sections are written in offset order, recursion groups of 128 or more types are written, and dead function offsets in debug information no longer overlap live code.
- The `wasm-features` trait can be queried.

Other

- A declared global is named with its own source file in debug information.
- AArch64 frames that sign the return address convert to COFF and Mach-O.
- `--interface` is refused before the image is written.
- Archive member names and result lines are cut at Windows path separators.
- `mink dump` labels universal file counts and external relocations correctly, shows the PE32 load configuration in order and closes every COFF record after an out of range reference.
- `mink dump` reads a PE export table only at the length its directory states.
- DWARF line table reading is bounded by the table's header.
- A compressed section's stated size is checked before memory is taken for it.
- Memory used while reading PE data directories is bounded.
- Oversized section alignments and alignment paddings are refused.
- A relocated field in a merged section is bounded by its entry.

## [0.10.11] - 2026-12-22

### Fixed

- `mink dump` of any PE file crashed in the released x86-64 programs of 0.10.9 and 0.10.10. The mach that built them miscompiled a reloaded 32-bit value (briar-systems/mirl#1456). This release is built with mach 8.20.3, and its source is otherwise unchanged. A mink built from source with mach 8.18.0 to 8.20.2 at release has the same fault.

### Changed

- CI builds each target once and runs the unit tests and the built program on every host, and a release publishes the files the hosts tested (#876).

## [0.10.10] - 2026-12-21

### Fixed

- COFF: an arm64 image using an imported function as a value failed to link with "an absolute reference narrower than an address cannot be made position independent". The page offset its `add` takes doesn't move with the image, so it now binds to the import's thunk, as the `adrp` beside it does (briar-systems/mach#5487).

## [0.10.9] - 2026-12-18

### Fixed

- riscv: a call relaxed to `c.jal`, `c.j` or `jal` was kept on every later pass without checking its reach again. Bytes removed elsewhere can grow alignment padding, so a call taken at 2,046 bytes could end up out of range at 2,048 and fail to link. Each relaxed form is now checked again on every pass. One that no longer reaches is refused for that relocation and falls back to the next form that fits (#871).

## [0.10.8] - 2026-12-17

### Fixed

- A Mach-O dylib with no sections, such as a library that exports nothing, is linked. A name the link defines states what its value is relative to: nothing, an output section, or the headers. `__mh_dylib_header` and `__mh_execute_header` are relative to the headers at the start of `__TEXT`. `__mh_dylib_header` is left out of the symbol table, as lld does, since a symbol entry must name a section (#868).

## [0.10.7] - 2026-12-17

### Fixed

- A Mach-O image with no code, such as a dylib holding only debug info, opens with a `__TEXT` segment holding its headers, as code signing requires. The layout rules name the segment a format's headers belong in, and ELF, COFF and wasm lay out as before (#866).

## [0.10.6] - 2026-12-16

### Changed

- A placed section looks up its archive member and file name only when the layout rules order it by file, so a link with no file-sorted output sections does no per-section source lookup. Layout ordering lives in its own module (#863).
- The static library's release archive is named after its artifact key, `libmink-<v>-<target>` beside the executable's `mink-<v>-<target>`. The key `mink-lib` becomes `libmink`, and output paths are unchanged (#860).
- mink takes mach-json 0.2.0 (#862).

## [0.10.5] - 2026-12-11

### Added

- `catalog.target.accepted` lists a target's instruction set: the floor of the host the narrowing selects first, marked default, then the grammar's base and the family's levels for the architecture, the same list a refusal of the instruction set states (#857).

## [0.10.4] - 2026-12-11

### Changed

- mink requires mach 8 (`mach = "^8"`). Dependencies are pinned in `mach.toml` by `pin`, as mach 8 reads them, in place of gitlinks. The root and `gen/` pin std 10.8.3, yaml 0.1.1, deflate 0.1.3, zstd 0.1.1 and crypto 0.30.2, and `gen/` also pins json 0.1.2. mach 7 users keep 0.10.3, since 7.17 skips a release whose range excludes it (mach#5311).

## [0.10.3] - 2026-12-11

### Changed

- Dependencies move to their releases that admit mach 8: std 10.8.3, crypto 0.30.2, deflate 0.1.3, json 0.1.2, yaml 0.1.1 and zstd 0.1.1.

## [0.10.2] - 2026-12-11

### Changed

- The compiler range admits mach 8.

## [0.10.1] - 2026-12-11

### Added

- `literal.spelled` says whether a name is the one a split spells for a literal's bytes, so a disassembler can restate a literal section by its directive (#844).

### Fixed

- The Mach-O reader walks DWARF 2 to 5 and states each cross-section offset as a section-offset relocation, so a link of several darwin debug objects writes valid DWARF. The `__apple_*` accelerator tables are left out of the link. A section whose walk cannot finish is marked unstated and refused only where layout moves what its offsets may name (#838).
- A Mach-O section offset is written anchored at its section's start symbol plus an addend, and read back as a section offset. A relocatable link no longer writes 0 for every unit after the first, and its output links again (#847).
- The constant-time note's ranges, copies and relocations are written in one canonical order on every format, so equal inputs give equal bytes (#843).
- The foreign-architecture refusal names the link's architecture and the offending input, not a second input as witness (#835).

## [0.10.0] - 2026-12-10

### Added

- Relocatable output (`-k object`) on ELF, COFF and Mach-O. The link runs through collection and writes one neutral object through the output format's `from_neutral`, so every format with `from_neutral` builds relocatable output. Sections merge by output section, relocations and symbols carry through, COMDAT groups survive with their losing copies and FDEs dropped, and local facts are remapped. A relocation of a kept section into a discarded one is refused outside debug information, and inside it the field gets its section's tombstone. Options that act on an image, such as gc, are refused for `-k object` (#231).

### Changed

- Breaking: `Linking.writer` is `Linking.writers`, a list of writers each stating the output kinds it builds. `write` picks the one that builds the kind, and gen checks that a format's writers build disjoint kinds (#231).

### Fixed

- A GNU dlltool import library links: a COFF section definition whose length is short of its raw size keeps that length as a fact, `.idata$` sections order by archive member, and the descriptors such members carry join the image's import directory (#834).
- An x86 absolute 8 or 16 bit relocation (R_X86_64_8, R_X86_64_16, R_386_8, R_386_16) wrote its value modulo the field. A value that fits the field neither signed nor unsigned is now refused, naming the relocation and the value, with a note naming the symbol (briar-systems/mach#5277).

## [0.9.0] - 2026-12-10

### Added

- A link delay-loads the DLLs an import library input names, as well as a DLL named by `--delay-load`. Each request states when the image loads what it names (`input.Load`, `eager` or `delayed`), and `--[no-]delay-inputs` switches it for the inputs after it, like `--as-needed`. A library input gives its own loader name, and an archive gives the DLL of each short import member and the DLL its import descriptor names. A delayed input that describes no library, or one on a format with no delay loading, is refused (#830).

## [0.8.1] - 2026-12-10

### Fixed

- COFF naming answered a merged literal key as plain `.rdata`, so the select-any split 0.8.0 added never ran on objects from a producer such as masc. Merged keys now keep their merge disposition, and the writer cuts them into select-any sections (#831).

## [0.8.0] - 2026-12-10

### Added

- PE delay-loaded imports. A link names the DLLs to load on first call through `Options.delayed` (`--delay-load <dll>`) or a `.drectve` `/DELAYLOAD:<dll>`, read and written as the neutral directive kind `delay`. Imports from a marked library carry the `DELAYED` binding capability and go through the delay IAT. The PE image gets the delay import directory, its name and hint tables, a thunk per slot and a tail merge per DLL that saves every argument register, for x64 and ARM64, with function table entries so an exception the binder raises unwinds through the tail merge. The binder, `__delayLoadHelper2`, is pulled from the archives when something is delayed, and the link is refused when nothing defines it. Delaying a data import, a delayed DLL in an ARM64EC image, and a delayed name on a format without delay loading are refused. The per-format rules live in `src/link/coff/convention.mach` (#231).
- PE images define `__ImageBase` at the DOS header when a reference reaches it. An input's own definition displaces it (#231).
- COFF objects write merged strings and constants the way MSVC does: each literal gets its own select-any COMDAT `.rdata` section, named `??_C@_0`/`??_C@_1` for strings and `__real@`, `__xmm@` and `__ymm@` for constants, so equal literals fold across objects, clang-cl's included. Like MSVC's, a long string's name spells its start, length and JamCRC, so two different long strings share a name only on a checksum collision. Two literals with one name and different bytes in one object are refused (#231).

### Changed

- The refusal of references nothing defines carries the first undefined name as its subject, so a caller can point it at a declaration. Every resolve refusal about one link name now carries that name as its subject: two claims on a symbol, the versioned-symbol refusals, a plain name that spells a versioned one, a fallback cycle, a local fallback with no definition, and a common symbol with an alignment that is not a power of two (#826).

## [0.7.1] - 2026-12-10

### Fixed

- Identical code folding kept wasm functions of different types apart only by their bytes, so `safe` merged byte-identical functions of different types and the link refused the calls. A wasm function's type, by class rather than by index, is now part of what two candidates must match, so the same type at different indices still folds across objects and different types never do. `call_indirect` type references compare by class too. `Linking.sharing` now holds the type classes (`share.Sharing`), which no known consumer reads (#231).

## [0.7.0] - 2026-12-10

### Added

- Identical code folding, `--icf none|safe|all`, on ELF, COFF, Mach-O and wasm. `link.options.folding_named` and `folding_at` let a build tool offer and parse the modes. COFF folds `.text` with its `.pdata` and `.xdata`, Mach-O folds per atom, and constant-time ranges are part of what two candidates must match, so constant-time and ordinary code never fold together. Under `safe`, an object that states address significance is read by its flags and one that states none falls back to its relocations, where a reference that is not a pure control transfer keeps its target apart. Folded code's unwind entries, FDEs, data in code and function starts drop with it, and its DWARF is left dead so `llvm-dwarfdump --verify` stays clean (#231).
- Address significance as data of the neutral model: `Symbol.significant` under `Object.significance`. Every reader raises it from the object's table (ELF `SHT_LLVM_ADDRSIG`, COFF `.llvm_addrsig`, Mach-O `__DATA,__llvm_addrsig`) and every writer lowers it back in the same form, so it survives a round trip and a conversion between formats (#231).
- GNU section and image bounds (`__start_`/`__stop_` and the image bounds), a build id (an ELF note and a PE RSDS record, both from sha256), and the neutral linker directives (#231).
- Merged-string temporaries are written as `.L` local symbols (#231).

### Changed

- A Mach-O object gives each atom its own DWARF unit, so collection cuts the units of the atoms it drops instead of keeping them at address 0. The Mach-O reader gives `__DWARF` sections the DWARF disposition by role, and a reference into a contributions section follows the cut (#794).

### Removed

- The address significance section kind and its consume and naming rows. Significance is carried as symbol flags, so nothing produces the section (#231).

## [0.6.1] - 2026-12-10

### Fixed

- A riscv target's `isa` takes a ratified profile its catalog lists, such as `rva22u64` or `rva23u64`, where it was refused as not an ISA string the family's grammar reads. A family may list named levels (name, architecture, member extensions), the riscv family lists the eight ratified profiles, the calling convention derives from a profile's members as from the ISA string that spells them, and a profile of the other width is refused naming the profile's architecture (#816).

## [0.6.0] - 2026-12-09

### Added

- `mink.catalog.output.spelling(i)` and `linkage(i)` list the output kinds `--kind` spells (each a `Spelling{name, spelled}`) and the linkages `--linkage` names, so a caller enumerates them instead of reading a refusal's accepts list. Refusals list through the same functions (#810).
- A host lists the optional facts it offers (`Host.optional`, `os.offered`) and a target declares the ones its device enables by name (`Narrowing.facts`). Resolving refuses an unknown or duplicate name, listing what the host offers, and `target.states` answers whether a target holds a fact, the host's own or a declared one. Every vulkan host offers `scalarBlockLayout` (`os.SCALAR_BLOCK_LAYOUT`) and `maintenance8` and guarantees neither, since Vulkan leaves both optional (#812).

## [0.5.0] - 2026-12-03

### Added

- `mink.link.coff.supplied`, the one account of the structures the PE loader reads through a data directory, the TLS directory and the load configuration. Each row names a structure bare and behind the C prefix. Collection roots every spelling (`supplied.CALLS`, which `mink.link.coff.image.CALLS` is), and the TLS directory, the load configuration and the ARM64X check read the definition an object input holds from the same rows (#795).
- The `thread callbacks` section kind (`mink.model.section.THREAD_CALLBACKS`) and its `THREAD` role, which collection retains as it does the other tables of functions the loader runs. COFF reads a `.CRT$XL` section as the kind and writes it as `.CRT$XLU`, and the link's own `.CRT$XLA` and `.CRT$XLZ` bounds are of the kind. It joins read-only data, so callbacks and bounds lie in one output section (#795).
- The `runtime functions` section kind (`mink.model.section.RUNTIME_FUNCTIONS`) and its `RUNTIME` role, for the tables of functions a language runtime walks between bounds of its own, which collection retains. COFF reads the C runtime's `.CRT$XI` (C initializers), `.CRT$XP` (pre-terminators), `.CRT$XT` (terminators) and `.CRT$XD` (thread-local initializers) sections as the kind, which joins read-only data. No one name writes a nameless section of it (#799).

### Changed

- A PE image lays its C++ initializers (`init_array`, `.CRT$XC`) into read-only data with the C runtime's other tables, so every table lies in one read-only `.CRT` in group order, where the initializers had an output section of their own also named `.CRT` (#799).

### Removed

- **Breaking:** `mink.link.coff.hybrid.LOAD_CONFIG_USED`, for `mink.link.coff.supplied.LOAD_CONFIG` (#795).

### Fixed

- A windows link against a CRT built with `-fdata-sections`, such as MinGW's `tlssup.obj`, links, where it failed with "the TLS directory an input defines lies in no output section (TLS directory, _tls_used)". Collection dropped `_tls_used`, which the loader reads through the TLS data directory and nothing refers to, while the link still took it as the image's directory (#795).
- A TLS callback a COMDAT holds survives collection and runs, where it was dropped as unreferenced read-only data (#795).
- A COFF section whose name has no `$` group lies ahead of one with an empty group, as the PE format sorts contributions by their whole names. A program whose object came ahead of the CRT's laid its `.tls$` data ahead of the CRT's `_tls_start` in `.tls`, outside the template the TLS directory names, so each thread read the CRT's bytes in place of the program's initial values (#796).
- A C initializer, pre-terminator, terminator or thread-local initializer a COMDAT holds survives collection and runs, where it was dropped as unreferenced read-only data (#799).
- A C++ initializer that states a priority runs between the C runtime's bounds in priority order in a PE image, where it lay ahead of `.CRT$XCA` and never ran. COFF reads and writes a priority in the `.CRT$XC` group names clang gives an MSVC target (`.CRT$XCA00150`, `.CRT$XCC`, `.CRT$XCL`, `.CRT$XCT00500` and the like), a layout's rules say how its format orders such tables (`mink.format.layout.Priorities`), and COFF normalizes a given object whose initializers state a priority and no name. A name that disagrees with its section's priority, or a priority past 99999, is refused (#805).

## [0.4.0] - 2026-11-29

### Changed

- A debug link drops the DWARF of code collection drops. Every DWARF section with headers is cut into its contributions (`mink.model.dwarf`, the `units` disposition): a unit lives while any address it holds does, its own or one the tables it names hold for it, a table while a unit naming it does, and an index while a unit it names does, while one tied to nothing is kept. A std hello world's debug image is 54 KiB again where it had grown to 386 KiB since #752, and gdb no longer meets the dead subprograms it asserted on in an image that loads address 0 (#756).
- A section symbol whose bytes collection cut names where its section's surviving bytes start, and lies in the output section its section landed in, so a reference by it lands on the byte it names (#756).

### Removed

- **Breaking:** `mink.lower.DwarfInfo.owned` and the lowering's path that wrote each unit's contributions as sections of their own, which no format took since #752 (#756).

## [0.3.1] - 2026-11-29

### Fixed

- A dead absolute address in debug information takes the tombstone its section and image key, where every bit was set everywhere: 1 in the pre-5 `.debug_ranges` and `.debug_loc` lists, where 0, 0 ends a list, every bit set in the other debug sections of an image that loads address 0, where 0 names live code, and 0 in those of every other image. gdb asserted on a DWARF 5 subprogram whose `DW_AT_low_pc` was all ones and whose `DW_AT_high_pc` length wrapped below it, so it could not set a breakpoint in a debug image the link had dropped code from. `mink.reloc.engine.tombstone` takes the value it writes, signed at the field's width (#785).

## [0.3.0] - 2026-11-28

### Added

- On arm64 a call to `_objc_msgSend$<selector>`, which clang leaves to the linker, gets a synthesized stub in `__objc_stubs`, a selector reference in `__objc_selrefs` and a method name in `__objc_methname`, as ld64 and lld make them, and collection drops the three where no kept code calls the stub. `mink.catalog.os.Host` gains a `runtime` list, read by `mink.catalog.os.runtime_of`, naming `_objc_msgSend` and the stub prefix on darwin. Breaking: a `Host` literal states `runtime` and `runtime_count` (#776).

### Changed

- Breaking: a merged section is cut into entries that lie end to end. `mink.model.section.Entry` and its `padding` are removed, and the `cut` of `mink.model.section.Entries` takes no alignment and returns the entry's size (#775).
- Breaking: a Mach-O naming row (`mink.format.macho.neutral.naming.Row`) states `image`, the section type an image writes where it differs from an object's, and `objects`, the attributes only a relocatable object carries (#780).
- Breaking: a reference past the end of a merged section is refused ("a place lies past the end of a merged section"), as lld refuses it (#775).
- Breaking: a Mach-O difference whose two sides are both named by a section is refused, and so is one whose subtracting side is named by a section the link cuts into entries, as lld refuses both (#774).
- Breaking: on x86_64 a call through an `_objc_msgSend$` stub is refused, saying to rebuild the archive without `-fobjc-msgsend-selector-stubs`, since mink makes selector stubs on arm64 only (#776).

### Fixed

- A Mach-O literal section, such as `__cstring`, that holds a named local symbol, as clang makes for a `static const char x[]`, no longer sends every later reference into the section to the wrong string. Each such reference was resolved from the symbol plus its raw offset, without mapping it through the merged strings. Every earlier release could link wrong string pointers from C or Objective-C archives on macOS, mainly on Intel, with no error. Objects made by mach have no literal sections and were never affected (#777).
- An empty string in a merged string section, a lone terminator after another string's, is an entry of its own, where it was taken as padding and a reference to it was refused with "a place lies in no entry of a merged section". This holds for Mach-O cstring sections and ELF `SHF_MERGE|SHF_STRINGS` alike (#775).
- A Mach-O difference, a `SUBTRACTOR` record then an `UNSIGNED` one, whose adding side names a section, as clang's relative lookup tables emit, links, where it was refused (#774).
- An arm64 archive whose Objective-C calls go through `_objc_msgSend$<selector>` stubs links, where each such call was an undefined symbol (#776).
- A Mach-O image writes each output section's type and attributes as ld64 does: `S_CSTRING_LITERALS`, `S_4BYTE_LITERALS`, `S_8BYTE_LITERALS`, `S_16BYTE_LITERALS` and `S_LITERAL_POINTERS` for merged sections, `S_ATTR_NO_DEAD_STRIP` where an input asked for it, and `__eh_frame` without the attributes only an object carries, where every typed section was written `S_REGULAR` with its inputs' attributes dropped. The fields the loader reads were already right, so no image failed to load (#780).

## [0.2.0] - 2026-11-27

### Added

- `mink.link.write.Written` reports where the image starts in its `Started` tag `entry`: `none` for a kind that starts at no entry, `points` for a format that states its own entry points, `absent` with the spelling of the host's optional entry symbol the link took and nothing defined, and `symbol` with the spelling of the entry symbol it starts at. `mink.link.write.started_dnit` releases the entry alone. Breaking: a `Written` literal states `entry`.

### Changed

- Breaking: `mink.catalog.os.Host` states the system's framework directory as one `frameworks` directory in place of the `sdk_dirs` list and `sdk_dir_count`, and `mink.catalog.os.Search` likewise replaces `frameworks` and `framework_count` with one `frameworks` directory.
- Breaking: `mink.link.input.Claimant.find` returns `res[bool, Fail]`, false for a framework no framework directory the link is given holds, in place of `err[Fail]`.

### Fixed

- A framework a link claim names is linked without an SDK, on a cross build or a current macOS: `mink.link.search` looks for it only in the framework directories the link is given, and otherwise the Mach-O describer makes it from the claim with the install name `/System/Library/Frameworks/<N>.framework/<N>`. A name that is empty or holds a `/` is refused with a note that no given directory holds it.
- mink builds for a host whose `usize` and pointers are 32 bits.

## [0.1.3] - 2026-11-27

### Added

- `mink link` writes its result to stdout as a block in mach's shape, `linked` or `failed` with the target, object count, size, time and output, and leaves out a field with nothing to say.
- `-v` writes a line to stderr as each of the read, resolve, layout and write stages closes, and `-vv` adds a line for each input and the target's facts. `-q` leaves the result out.
- `mink.link.state.observed` runs a link with a `mink.link.readout.Watcher` and tells it as each stage closes, with what the stage made.
- `mink.base.diag.line` reads a sink of notes back one note at a time, and `mink.catalog.target.facts` lists a resolved target's facts.

### Changed

- Diagnostics are blocks with a blank line after each, and a refused link's notes sit inside its block.
- The notes `mink.link.search` writes are headed with `note[mink]`, as every other note is.

## [0.1.2] - 2026-11-26

### Added

- `mink.link.coff.image.unreferenced` tells a front end that a refusal is of a DLL a PE image would load and imports nothing from, as `mink.link.resolve.undefined` does for an undefined reference.

### Fixed

- The refusal of a DLL a PE image would load and imports nothing from names the DLL by its loader name, as the failure's subject, in place of its index among the link's libraries.

## [0.1.1] - 2026-11-25

### Changed

- mink requires mach `^7` in place of `^7.0.0-rc.1`.

### Fixed

- An ELF or COFF object writes all of its DWARF units into one section of each kind, so `objdump -l`, `llvm-objdump -l`, `llvm-dwarfdump --verify` and `readelf` read a relocatable object's line tables and the references between its units. A link that drops an item keeps that item's unit.
- An object has a `.debug_loclists` or `.debug_rnglists` section only where a unit writes a list.
- A DWARF 5 line table lists its first file as both file 0 and file 1, and its rows name file 1, so binutils 2.43 and later read every sequence of a linked `--debug` image without a "bad file number" error.
- Directory 0 of a DWARF 5 line table names the unit's directory, the same string as `DW_AT_comp_dir`, in place of an empty string.

## [0.1.0] - 2026-11-23

Initial release of mink, the linker and object format library for Mach 7 supporting ELF, PE/COFF, Mach-O, archives, WebAssembly, and SPIR-V across Linux, Windows (`x86_64` and `aarch64`), Darwin, WASI, UEFI, and freestanding targets.

### Added

- A PE/COFF link writes a DLL with an export table and base relocations, and its import library. `--interface <path>` saves the library, and an executable links against the DLL through it.
- A Mach-O link writes a dylib with an install name in `LC_ID_DYLIB`, an export trie and `__mh_dylib_header`.
- Export intent lives in the neutral object. A symbol exported by a shared library is stated once, as a format neutral export directive that can also state an ordinal, `NONAME`, `PRIVATE` and a forwarder. ELF and Mach-O export it dynamically, COFF writes it as `.drectve` `/EXPORT` with `,DATA` for data, and wasm exports by the same directive.
- Initial-exec thread-locals link into an ELF shared library.
- COFF carries DWARF line records as `.debug_line` and DWARF frames as `.debug_frame`, beside the Windows function table and unwind data.
- wasm carries DWARF line records, the debugging sections of its inputs, and exports a data symbol as an immutable global holding its address.
- `mink` reads its command line on `std.args`. `link`, `dump`, `sniff` and `formats` are command specs and every help page is generated from them.

### Changed

- **Breaking:** `mink.link.state.link`, `mink.link.search.link` and `mink.link.command.link` return `mink.link.write.Written`, an image with an optional interface file, in place of a `Sink`.
- **Breaking:** `mink.link.command.parse` reads an `args.Invocation`, and `mink.link.command.Command` no longer holds `settings` or `help`.
- **Breaking:** `mink.model.object.Directive` has an `export` field, and the text of an `EXPORT` directive is the name the image exports by, never a format's spec.
- **Breaking:** a shared library refuses every general-dynamic, local-dynamic and descriptor thread-local reference.
- A section stated at an offset is refused on every format but flat.
- Command line refusals and help pages use the layout of `std.args`.
- **Breaking:** `mink link --plan <path>` is `--layout <path>`, and placement is stated only in the layout file. `--tail-merge <on|off>`, `--temporaries <kept|discarded>` and `--require-timing-mode` are the switches `--[no-]tail-merge`, `--[no-]temporaries` and `--[no-]require-timing-mode`.
- A missing input file or library exits 1, and 3 is kept for a file that exists but cannot be read or an output that cannot be written. `mink.base.fail.Cause` gains `missing`.
- Help pages are one line per command and option, with no exit codes.
- The `__mach_dit_required` cell states that marked code needs DIT for its guarantee. The standard library enables the mode where present, continues where absent, and refuses only on `__mach_timing_mode_required`.

### Removed

- **Breaking:** the `--state` flag and the link state file.
- **Breaking:** the flags `--section`, `--region`, `--run-region`, `--load-region`, `--offset`, `--size`, `--fill` and `--base`, which are layout file keys.
- **Breaking:** the output kinds `static-pie` and `bundle`, and `relocatable` outside SPIR-V and `shared` on wasm, which no writer builds. A kind joins the catalog with its writer.
