[mink](../../README.md) / [link](../README.md) / [coff](README.md) / **convention**

# mink.link.coff.convention

the linking rules of PE/COFF: how an image is laid out and bound

an input section merges into the output section named by its name up to a
$, ordered there by what follows it, as .CRT$XCA before .CRT$XCU. every
loaded section starts on a section alignment boundary in memory and a file
alignment boundary in the file, so offsets and addresses need not agree.

an import binds through the import address table of the DLL that defines it,
so no definition preempts another image's, nothing is copied and symbols
carry no versions. the import tables a long import library's members hold are
laid into read-only data with the image's own. a reference to an `__imp_`
cell reads the import's address table slot, a call to an imported function
goes through a thunk that jumps through that slot, and imported data is
reached only through its cell. an address the image holds gets a base
relocation, writable or not. an image is large address aware, so an absolute
address narrower than its addresses is refused. the rows are disjoint.

the DWARF debugging sections, which no loader needs, load last in a segment
of their own, each discardable and named through the string table where the
name is longer than eight bytes. the CodeView sections are left out, as a
program database holds them, so none of their relocations is applied.
relocatable output keeps them. any other section no segment loads is left out
of the image.

a call to an import goes through a thunk that jumps through the import's
address slot: on x64 a jump through the slot relative to the instruction,
padded with int3 to the sixteen bytes a branch target aligns to, and on
ARM64 the slot's page, a load from it and a branch to what it held. the x86
thunk jumps through the slot's absolute address, which the loader moves with
the image, so x86 states no thunk.

an ARM64EC image holds x64 and ARM64EC code. its import thunk is the x64
one, which an emulated caller reaches through the import's address, and a
native caller's goes through the import's auxiliary address the way the
ARM64 thunk goes through its slot. the import check an auxiliary address
leads to until the loader binds it asks the emulator's check routine for a
callable form of what the import's address holds, passing the callee's
exit thunk, and branches to it ("auxiliary IAT" and "exit thunks",
understanding Arm64EC ABI and assembly code). the fast-forward sequence an
emulated caller enters an exported native function through is the x64
prologue the emulator recognizes, ending in a jump to the native code
("fast-forward sequences").

a DLL the link names among its delayed libraries loads on the first call
into it ("Linker support for delay-loaded DLLs"). its imports take slots of
the delay import address table, in .data as the binder writes them as the
image runs, and are reached as other imports are: a cell lands in its slot
and a call goes through the import thunk that jumps through it. each slot
holds the address of its delay load thunk until then, which names the slot
and goes to its DLL's tail merge, which keeps the argument registers, the
vector ones and the one an indirect result's address is passed in among
them, calls the binder __delayLoadHelper2 with the DLL's delay import
descriptor and the slot, and goes to the address it bound. an input
defines the binder, as delayimp.lib does, and the link asks the archives
for it once a library is delayed. an ARM64EC image delay loads no DLL. a
delayed import library names its DLLs by its members: the DLL of each short
import object, and the name its import descriptor's name field points at,
which a member holding the descriptor and its name states alone.

Source: [`src/link/coff/convention.mach`](../../../../src/link/coff/convention.mach)

Uses types from [`mink.catalog.merge`](../../catalog/merge.md), [`mink.link.dynamic`](../dynamic.md), [`mink.link.resolve`](../resolve.md).

| Type | | |
| :--- | :--- | :--- |
| [`TailUnwind`](#tailunwind) | `rec` | how a delay tail merge unwinds, so an exception the binder raises reaches a handler in the caller: the unwind information every tail merge's function table entry names, or where `len` is zero, the packed unwind word each entry holds |

| Functions | |
| :--- | :--- |
| [`import_section`](#import_section) | whether `s` holds the part `part` of the import tables of a long import member, a section of the group `.idata$` and the part's digit name |
| [`tail_unwind`](#tail_unwind) | how the delay tail merge of architecture `a` unwinds, none for an architecture with no tail merge |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `X64_CODE` | `str` | `".x64code"` | the output sections the x64 code of an ARM64EC image and its function table lie in, apart from the ARM64EC code and its own, so the code map states each section one range of one kind ("code map", ARM64EC ABI) and the exception directory names the x64 table while the ARM64EC metadata names the native one as its extra table |
| `X64_FUNCTIONS` | `str` | `".x64pdat"` |  |
| `LAYOUT` | `Rules` | `Rules{...}` | the default SectionAlignment and FileAlignment of the PE specification |
| `UNMERGED` | `Unmerged` | `Unmerged{...}` |  |
| `FEATURES` | `Features` | `Features{...}` |  |
| `LEAVING` | `Leaving` | `Leaving{...}` |  |
| `IMPORTS` | `str` | `".rdata"` | the section the import address tables and the import tables lie in: read-only data, as the loader unprotects the address tables itself while it binds, so nothing else in the running image may write one |
| `SLOTS` | `Declarer` | `Declarer{...}` | the COFF slot tables the dynamic phase's entries reach |
| `DYNAMIC` | `mink.link.dynamic.Rules` | `dynamic.Rules{...}` |  |
| `FACTS` | `mink.catalog.merge.Rules` | `merge.Rules{...}` |  |
| `TEMPLATES` | `Sets` | `Sets{...}` |  |
| `DELAYING` | `mink.link.resolve.Delaying` | `resolve.Delaying{...}` | a PE image binds the imports of a delayed DLL through __delayLoadHelper2, and an import library's descriptor member names its DLL |

## Types

### TailUnwind

```mach
pub rec TailUnwind {
    info:   *u8;
    len:    usize;
    packed: u32;
}
```

how a delay tail merge unwinds, so an exception the binder raises reaches a
handler in the caller: the unwind information every tail merge's function
table entry names, or where `len` is zero, the packed unwind word each
entry holds

| Field | Type | |
| :--- | :--- | :--- |
| `info` | `*u8` | the unwind information |
| `len` | `usize` | its bytes |
| `packed` | `u32` | the packed unwind word |

## Functions

### import_section

```mach
pub fun import_section(o: *Object, s: *Section, part: *Constant) bool
```

whether `s` holds the part `part` of the import tables of a long import
member, a section of the group `.idata$` and the part's digit name

### tail_unwind

```mach
pub fun tail_unwind(a: *Arch) opt[*TailUnwind]
```

how the delay tail merge of architecture `a` unwinds, none for an
architecture with no tail merge

