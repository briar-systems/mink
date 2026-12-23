[mink](../README.md) / **link**

# mink.link

| Module | |
| :--- | :--- |
| [`adjust`](adjust.md) | what layout participants change of the inputs' bytes and relocations |
| [`archive`](archive.md) | a static library: the object files a link names, archived as they are |
| [`assign`](assign.md) | the assign phase: every entry the output keeps given its index in its space |
| [`boundary`](boundary.md) | the symbols a link defines at a place of its own layout |
| [`collect`](collect.md) | the garbage collection phase: only what is reachable from the roots survives |
| [`common`](common.md) | common storage, the synthesizer that gives common symbols their bytes |
| [`consume`](consume.md) | what a link does with the sections that are not image content |
| [`crew`](crew.md) | the threads a link spreads its divisible steps over |
| [`dynamic`](dynamic.md) | the dynamic linking model: what crosses the image's boundary and what each reference needs to cross it |
| [`exporting`](exporting.md) | what an image exports of its own definitions |
| [`flat`](flat.md) | the flat image writer: the loaded bytes of an image |
| [`fold`](fold.md) | the fold phase: equal input atoms folded into one |
| [`form`](form.md) | the forms a relocation may take by the facts known before layout |
| [`formats`](formats.md) | the link's table of formats: how the link builds the images of every format it links, keyed by format |
| [`gather`](gather.md) | the gather phase: the caller's sources become the link's inputs |
| [`image`](image.md) | the image record and the image writer table |
| [`input`](input.md) | the inputs of a link: the one form a caller names them in, and the set the link reads them into |
| [`layout`](layout.md) | the layout phase: surviving sections merge into output sections and segments and take their addresses, relaxation and thunks iterating until nothing moves |
| [`linking`](linking.md) | how a format links: the one row the link's table of formats holds for each format it builds images of |
| [`marks`](marks.md) | the mapping symbols that mark the islands a link lays |
| [`merge`](merge.md) | the merge phase: the pieces of mergeable sections merged into one copy each |
| [`options`](options.md) | what the caller states about a link |
| [`pieces`](pieces.md) | the pieces of mergeable sections and the copies a link keeps of them |
| [`placement`](placement.md) | the text of a layout file, which `mink link --layout` names |
| [`readout`](readout.md) | what a link tells the caller who watches it: each stage of its work as it closes, and each item a stage processed as it finishes |
| [`relax`](relax.md) | relaxation, the layout participant that rewrites relocations to the forms their rows allow |
| [`relocatable`](relocatable.md) | the relocatable object writer: the link's objects as one object a later link takes |
| [`relocate`](relocate.md) | the relocate phase: every relocation of a surviving section is applied to the bytes of the output section it landed in |
| [`reserve`](reserve.md) | the reserve phase: the tables the linker makes, sized before layout |
| [`resolve`](resolve.md) | the resolve phase: every reference binds to exactly one definition, and archives contribute the members the link needs |
| [`rows`](rows.md) | the relocation rows a link reads each object's relocations through |
| [`search`](search.md) | a link's inputs as its caller names them |
| [`settle`](settle.md) | the settle phase: the inputs' machine flags and attributes become the one set the output carries, and inputs that cannot combine are refused |
| [`share`](share.md) | the classes of a shared space: the entries that say the same thing |
| [`sites`](sites.md) | the loader relocation sites of a link: every place the loader rebases or binds, listed once from the dynamic phase's decisions |
| [`spirv`](spirv.md) | the SPIR-V image writer |
| [`stack`](stack.md) | the stack an image holds as a section of its own |
| [`state`](state.md) | the link state and the phases that fill it, behind the one entry of a link |
| [`synthesize`](synthesize.md) | the synthesize phase: linker-made inputs, appended to the input set as ordinary inputs at each moment the link makes them |
| [`synthesizer`](synthesizer.md) | the contract of a synthesizer, the one way the link makes an input itself |
| [`template`](template.md) | code templates: the linker-made code and slots as rows |
| [`thunk`](thunk.md) | thunks, the layout participant that sends a branch whose target lies past its reach through a veneer it lays in an island within that reach |
| [`tombstone`](tombstone.md) | the tombstone a dead absolute address in debug information takes |
| [`value`](value.md) | the inputs a relocation's value is computed from |
| [`warning`](warning.md) | the warnings the linked objects carry, reported as notes |
| [`wasm`](wasm.md) | how wasm links: the rules the wasm linking row names |
| [`write`](write.md) | the write phase: the image record through its format's image writer |

| Directory | |
| :--- | :--- |
| [`check/`](check/README.md) |  |
| [`coff/`](coff/README.md) |  |
| [`elf/`](elf/README.md) |  |
| [`layout/`](layout/README.md) | the layout phase: surviving sections merge into output sections and segments and take their addresses, relaxation and thunks iterating until nothing moves |
| [`macho/`](macho/README.md) |  |
| [`wasm/`](wasm/README.md) | how wasm links: the rules the wasm linking row names |

