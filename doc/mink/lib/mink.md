[mink](../README.md) / [lib](README.md) / **mink**

# mink.lib.mink

the mink library, the modules its prebuilt artifact carries

the list is mink's public surface: each module forwarded here is one a
dependent imports, and a module no dependent imports is internal to mink
and may change without notice. a dependent imports a module by its source
path, never through this list, and the list follows those imports: a module
joins it when a dependent first imports it and leaves it when none does.
nothing in the build enforces it, so review holds the line, and a change to
a module on the list carries a Consumer changes section naming its
downstream port.

Source: [`src/lib/mink.mach`](../../../src/lib/mink.mach)

## Forwards

| Name | Kind | From | |
| :--- | :--- | :--- | :--- |
| `fail` | `module` | [`mink.base.fail`](../base/fail.md) | the one failure of mink |
| `diag` | `module` | [`mink.base.diag`](../base/diag.md) | renders a failure, or a note of what a run did, in the form of mach's command line: a headline of the tool's code and the message, then the place after `@`, then what a refused part accepts as a note |
| `table` | `module` | [`mink.base.table`](../base/table.md) | the table of mink's linked records: a std vector of T indexed by a typed id |
| `vectors` | `module` | [`mink.base.vectors`](../base/vectors.md) | growth over a std vector that fails as a Fail, for lists nothing names by id |
| `intern` | `module` | [`mink.base.intern`](../base/intern.md) | interns byte strings to stable ids, one id per distinct name |
| `store` | `module` | [`mink.base.store`](../base/store.md) | the bytes a model holds |
| `sink` | `module` | [`mink.bytes.sink`](../bytes/sink.md) | a growable output buffer every writer appends to |
| `reader` | `module` | [`mink.bytes.reader`](../bytes/reader.md) | a bounded cursor over a byte span |
| `compress` | `module` | [`mink.bytes.compress`](../bytes/compress.md) | the compression methods a format's compressed bytes are coded with |
| `arch` | `module` | [`mink.catalog.arch`](../catalog/arch.md) | the architecture catalog |
| `arch_list` | `module` | [`mink.catalog.arch.list`](../catalog/arch/list.md) | every architecture of the catalog, and the lookups that read them |
| `arch_x86` | `module` | [`mink.catalog.arch.x86`](../catalog/arch/x86.md) | the x86 architectures, x86_64 and its 32-bit ancestor, and the trait axes their ELF property notes state |
| `arch_aarch64` | `module` | [`mink.catalog.arch.aarch64`](../catalog/arch/aarch64.md) | the 64-bit Arm architecture, its arm64e row and the trait axes its ELF property notes and its Mach-O cpusubtype state |
| `arch_riscv` | `module` | [`mink.catalog.arch.riscv`](../catalog/arch/riscv.md) | the RISC-V architectures and the trait axes their attributes state |
| `wasm` | `module` | [`mink.catalog.arch.wasm`](../catalog/arch/wasm.md) | the WebAssembly architectures, told apart by the index type of their memories |
| `arch_spirv` | `module` | [`mink.catalog.arch.spirv`](../catalog/arch/spirv.md) | the SPIR-V architecture, whose modules hold no addresses, and the trait axes a module states: the version of the specification it is written to, its addressing model, its memory model and the byte order of its words |
| `os` | `module` | [`mink.catalog.os`](../catalog/os.md) | the system catalog |
| `os_list` | `module` | [`mink.catalog.os.list`](../catalog/os/list.md) | every operating system of the catalog, and the lookups that read them |
| `linux` | `module` | [`mink.catalog.os.linux`](../catalog/os/linux.md) | linux, the ELF system of the glibc psABIs |
| `darwin` | `module` | [`mink.catalog.os.darwin`](../catalog/os/darwin.md) | darwin, the Mach-O system of macOS |
| `windows` | `module` | [`mink.catalog.os.windows`](../catalog/os/windows.md) | windows, the PE/COFF system |
| `freestanding` | `module` | [`mink.catalog.os.freestanding`](../catalog/os/freestanding.md) | freestanding, an image no loader maps |
| `wasi` | `module` | [`mink.catalog.os.wasi`](../catalog/os/wasi.md) | wasi, the WebAssembly system interface |
| `os_spirv` | `module` | [`mink.catalog.os.spirv`](../catalog/os/spirv.md) | vulkan and opencl, the systems of SPIR-V modules |
| `uefi` | `module` | [`mink.catalog.os.uefi`](../catalog/os/uefi.md) | uefi, the PE/COFF applications a UEFI firmware loads |
| `format` | `module` | [`mink.catalog.format`](../catalog/format.md) | the identity of every format mink knows |
| `trait` | `module` | [`mink.catalog.trait`](../catalog/trait.md) | the trait catalog |
| `merge` | `module` | [`mink.catalog.merge`](../catalog/merge.md) | the one merge vocabulary of trait axes and format facts |
| `isa` | `module` | [`mink.catalog.isa`](../catalog/isa.md) | ISA strings of named extensions, at versions where they are written |
| `kind` | `module` | [`mink.catalog.kind`](../catalog/kind.md) | the kinds of file an input can be |
| `output` | `module` | [`mink.catalog.output`](../catalog/output.md) | the kinds of output a link makes |
| `subsystem` | `module` | [`mink.catalog.subsystem`](../catalog/subsystem.md) | the PE image subsystems |
| `code` | `module` | [`mink.catalog.code`](../catalog/code.md) | the code models |
| `catalog_target` | `module` | [`mink.catalog.target`](../catalog/target.md) | targets: one spelling, parsed and resolved against the catalog |
| `object` | `module` | [`mink.model.object`](../model/object.md) | the neutral object, the form the linker works in |
| `section` | `module` | [`mink.model.section`](../model/section.md) | the section kinds of the neutral model and the flags a section carries |
| `symbol` | `module` | [`mink.model.symbol`](../model/symbol.md) | the bindings, visibilities and kinds of a neutral symbol, and the searches of a weak external's fallback |
| `reloc` | `module` | [`mink.model.reloc`](../model/reloc.md) | the relocation kinds of the neutral model |
| `group` | `module` | [`mink.model.group`](../model/group.md) | the rules a group of sections is resolved by |
| `space` | `module` | [`mink.model.space`](../model/space.md) | the index spaces of the neutral model |
| `line` | `module` | [`mink.model.line`](../model/line.md) | the source line facts of the neutral model |
| `frame` | `module` | [`mink.model.frame`](../model/frame.md) | call frame records: how to unwind each function, as rules over its offsets |
| `directive` | `module` | [`mink.model.directive`](../model/directive.md) | the kinds of directive an object hands the link |
| `bridge` | `module` | [`mink.model.bridge`](../model/bridge.md) | the bridges between code of two conventions that share one image |
| `claim` | `module` | [`mink.model.claim`](../model/claim.md) | the link claims an object carries for whoever links it |
| `debug` | `module` | [`mink.model.debug`](../model/debug.md) | the pieces of the debug records a neutral object states |
| `merged` | `module` | [`mink.model.merged`](../model/merged.md) | the copies of a merged definition |
| `target` | `module` | [`mink.model.target`](../model/target.md) | what an object or an image is for: an architecture, the system and environment it runs under, and the versions it states |
| `contract` | `module` | [`mink.format.contract`](../format/contract.md) | the low contract every format module fills |
| `registry` | `module` | [`mink.format.registry`](../format/registry.md) | the registry of formats |
| `registration` | `module` | [`mink.format.registration`](../format/registration.md) | one registration per format, its only footprint outside its own module |
| `pair` | `module` | [`mink.format.pair`](../format/pair.md) | a (format, architecture) pair: what one format states for one architecture |
| `format_layout` | `module` | [`mink.format.layout`](../format/layout.md) | how a format lays an image out: the classes its output sections load by, the segments they load in and how its sections join and name output sections, a fact of the format the link reads and a conversion that names a section's segment reads too |
| `file` | `module` | [`mink.format.file`](../format/file.md) | files as inputs and outputs |
| `ar_write` | `module` | [`mink.format.ar.write`](../format/ar/write.md) | the archive writer |
| `model_tables` | `module` | [`mink.format.coff.model.tables`](../format/coff/model/tables.md) | the PE/COFF constant tables, generated by tools/coff/gen-tables.py from tools/coff/tables.txt, which cites the PE Format specification and Wine's winnt.h and winuser.h at commit d38598c894f6 |
| `coff_bridging` | `module` | [`mink.format.coff.model.bridging`](../format/coff/model/bridging.md) | the pairing of an ARM64EC thunk map type word with the bridge role it states |
| `coff_literal` | `module` | [`mink.format.coff.neutral.literal`](../format/coff/neutral/literal.md) | the merged strings and constants of an object, written as MSVC writes them |
| `coff_naming` | `module` | [`mink.format.coff.neutral.naming`](../format/coff/neutral/naming.md) | the COFF section each neutral section kind is written as, and the kind the reader gives each section it reads |
| `coff_neutral` | `module` | [`mink.format.coff.neutral.neutral`](../format/coff/neutral/neutral.md) | the COFF object model to and from the neutral object |
| `coff_kinds` | `module` | [`mink.format.coff.reloc.kinds`](../format/coff/reloc/kinds.md) | the relocation kinds of COFF |
| `elf_kinds` | `module` | [`mink.format.elf.reloc.kinds`](../format/elf/reloc/kinds.md) | the relocation kinds every ELF pair shares |
| `x86_kinds` | `module` | [`mink.format.elf.reloc.x86.kinds`](../format/elf/reloc/x86/kinds.md) | the relocation kinds only the x86-64 and i386 ELF pairs state |
| `aarch64_kinds` | `module` | [`mink.format.elf.reloc.aarch64.kinds`](../format/elf/reloc/aarch64/kinds.md) | the relocation kinds only the AArch64 ELF pair states |
| `riscv_kinds` | `module` | [`mink.format.elf.reloc.riscv.kinds`](../format/elf/reloc/riscv/kinds.md) | the relocation kinds only the RISC-V ELF pair states |
| `macho_kinds` | `module` | [`mink.format.macho.reloc.kinds`](../format/macho/reloc/kinds.md) | the relocation kinds only the Mach-O pairs state |
| `macho_naming` | `module` | [`mink.format.macho.neutral.naming`](../format/macho/neutral/naming.md) | the Mach-O section each neutral section kind is written as, and the kind a Mach-O section header takes |
| `spirv_model` | `module` | [`mink.format.spirv.model`](../format/spirv/model.md) | the SPIR-V module model |
| `spirv_rules` | `module` | [`mink.format.spirv.rules`](../format/spirv/rules.md) | the facts a SPIR-V module states of itself |
| `spirv_tables` | `module` | [`mink.format.spirv.tables`](../format/spirv/tables.md) | the SPIR-V grammar rows mink carries, generated by gen from the grammar of SPIR-V 1.6 revision 7 vendored in gen/vendor/spirv-headers |
| `spirv_grammar` | `module` | [`mink.format.spirv.grammar`](../format/spirv/grammar.md) | the SPIR-V grammar mink carries |
| `wasm_fact` | `module` | [`mink.format.wasm.fact`](../format/wasm/fact.md) | the facts only wasm states, keyed by wasm's own keys, and how a producer states them |
| `wasm_neutral` | `module` | [`mink.format.wasm.neutral`](../format/wasm/neutral.md) | the wasm object as a neutral object and back |
| `wasm_reloc` | `module` | [`mink.format.wasm.reloc`](../format/wasm/reloc.md) | the wasm relocation kinds, rows and pairs |
| `row` | `module` | [`mink.reloc.row`](../reloc/row.md) | the one row shape of every relocation table |
| `engine` | `module` | [`mink.reloc.engine`](../reloc/engine.md) | the relocation engine: rows applied to bytes |
| `lower` | `module` | [`mink.lower`](../lower.md) | the encodings a format lowers a neutral object's records in |
| `pointer` | `module` | [`mink.lower.unwind.pointer`](../lower/unwind/pointer.md) | DWARF pointer encodings, the DW_EH_PE byte an .eh_frame CIE states its pointers in, and how a destination relocates a pointer field |
| `options` | `module` | [`mink.link.options`](../link/options.md) | what the caller states about a link |
| `input` | `module` | [`mink.link.input`](../link/input.md) | the inputs of a link: the one form a caller names them in, and the set the link reads them into |
| `search` | `module` | [`mink.link.search`](../link/search.md) | a link's inputs as its caller names them |
| `link_image` | `module` | [`mink.link.image`](../link/image.md) | the image record and the image writer table |
| `resolve` | `module` | [`mink.link.resolve`](../link/resolve.md) | the resolve phase: every reference binds to exactly one definition, and archives contribute the members the link needs |
| `coff_image` | `module` | [`mink.link.coff.image`](../link/coff/image.md) | the PE image writer: an executable or DLL from the image record of a link |
| `state` | `module` | [`mink.link.state`](../link/state.md) | the link state and the phases that fill it, behind the one entry of a link |
| `formats` | `module` | [`mink.link.formats`](../link/formats.md) | the link's table of formats: how the link builds the images of every format it links, keyed by format |
| `linking` | `module` | [`mink.link.linking`](../link/linking.md) | how a format links: the one row the link's table of formats holds for each format it builds images of |
| `layout` | `module` | [`mink.link.layout`](../link/layout.md) | the layout phase: surviving sections merge into output sections and segments and take their addresses, relaxation and thunks iterating until nothing moves |
| `link_write` | `module` | [`mink.link.write`](../link/write.md) | the write phase: the image record through its format's image writer |

