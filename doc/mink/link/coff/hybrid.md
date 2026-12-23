[mink](../../README.md) / [link](../README.md) / [coff](README.md) / **hybrid**

# mink.link.coff.hybrid

the tables of an ARM64EC image: its metadata, code map, fast-forward
sequences and helper cells

an image whose architecture joins another holds the code of both: the
ARM64EC code and the x64 code the emulator runs. the load configuration
points at the ARM64EC metadata, which names the code map, a range per run
of code of one kind, the x64 ranges that redirect to native entry points,
the redirections themselves, the auxiliary import address table and its
copy, the native function table and the cells the loader fills with the
emulator's helper routines ("ARM64EC ABI", understanding Arm64EC ABI and
assembly code, and winnt.h, IMAGE_ARM64EC_METADATA).

the link lays all of it itself. the cells lie in written data under the
names a CRT gives them, so the compiler's references to them bind there,
and `__chpe_metadata` names the metadata, so a CRT's load configuration
that points at it reaches the link's. an image whose inputs supply no
load configuration gets one from the link, reaching as far as the
metadata pointer. every exported native function, and a native entry
point, is entered through a fast-forward sequence among the x64 code, which
the export table and the entry point name instead of the function
("fast-forward sequences").

Source: [`src/link/coff/hybrid.mach`](../../../../src/link/coff/hybrid.mach)

Uses types from [`mink.link.reserve`](../reserve.md).

| Type | | |
| :--- | :--- | :--- |
| [`Cell`](#cell) | `rec` | a cell the loader fills: its CRT name and the metadata word naming it |
| [`Range`](#range) | `rec` | one run of code of one kind |
| [`Plan`](#plan) | `rec` | what the link lays for an ARM64EC image |

| Functions | |
| :--- | :--- |
| [`joined`](#joined) | whether an image for `a` holds the code of two conventions |
| [`dnit`](#dnit) | give back the storage of `p` |
| [`declare`](#declare) | reserve the tables of an ARM64EC image: the metadata block in read-only data, the helper cells in written data, the fast-forward sequences among the x64 code and a load configuration where no input supplies one |
| [`measure_tables`](#measure_tables) | the bytes the metadata block of `img` takes |
| [`measure_forwards`](#measure_forwards) | the bytes the fast-forward sequences of `img` take |
| [`init`](#init) | an empty plan whose storage is drawn from the allocator of the inputs of `img` |
| [`plan`](#plan-1) | what the link lays for the laid out ARM64EC image `img`, into `p` |
| [`aux_size`](#aux_size) | the bytes the auxiliary import address table takes, zero for an image that imports nothing |
| [`x64`](#x64) | whether the output section `m` holds the x64 code of the image |
| [`x64_functions`](#x64_functions) | whether the output section `m` holds the x64 function table of the image |
| [`forwards_of`](#forwards_of) | the native functions an emulated caller enters through a fast-forward sequence: a native entry point, then every native function the image exports, each once |
| [`exits_of`](#exits_of) | per import address of `img`, the exit thunk an input's bridge names for the import, zero where none does |
| [`words`](#words) | the metadata's words: the version, the parts of the tables at `base`, the auxiliary table at `aux`, the native function table `rfe` of `rfe_size` bytes and the cells at `cells`, each an offset from the image base `image`, into `out` |
| [`hybrid_sites`](#hybrid_sites) | the base relocation sites of the ARM64EC tables of `img`: each auxiliary import address and its copy that holds an import check's address, and the metadata pointer of the load configuration the link lays |
| [`hybrid_out`](#hybrid_out) | the ARM64EC tables of an image that holds them: the metadata block, the auxiliary import address table, the fast-forward sequences, the import checks and the link's load configuration, and the load configuration directory |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `TABLES` | `mink.link.reserve.Measure` | `reserve.Measure{...}` | the ARM64EC metadata, then the code map, the x64 ranges that redirect to entry points, the redirections and the copy of the auxiliary import address table, measured from the laid out image |
| `METADATA` | `Anchor` | `Anchor{...}` | where the metadata starts, which `__chpe_metadata` names |
| `CELLS` | `Anchor` | `Anchor{...}` | the cells the loader fills with the emulator's helper routines |
| `LOAD_CONFIG` | `Anchor` | `Anchor{...}` | the load configuration the link lays for an image whose inputs supply none |
| `CHPE_METADATA` | `str` | `"__chpe_metadata"` | the name a CRT gives the metadata |
| `CALL_NO_REDIRECT` | `str` | `"__os_arm64x_dispatch_call_no_redirect"` | the names a CRT gives the helper cells |
| `DISPATCH_RET` | `str` | `"__os_arm64x_dispatch_ret"` |  |
| `CHECK_CALL` | `str` | `"__os_arm64x_check_call"` |  |
| `CHECK_ICALL` | `str` | `"__os_arm64x_check_icall"` |  |
| `CHECK_ICALL_CFG` | `str` | `"__os_arm64x_check_icall_cfg"` |  |
| `GET_X64_INFORMATION` | `str` | `"__os_arm64x_get_x64_information"` |  |
| `SET_X64_INFORMATION` | `str` | `"__os_arm64x_set_x64_information"` |  |
| `DISPATCH_FPTR` | `str` | `"__os_arm64x_dispatch_fptr"` |  |
| `HELPER0` | `str` | `"__os_arm64x_helper0"` |  |
| `HELPER1` | `str` | `"__os_arm64x_helper1"` |  |
| `HELPER2` | `str` | `"__os_arm64x_helper2"` |  |
| `HELPER3` | `str` | `"__os_arm64x_helper3"` |  |
| `HELPER4` | `str` | `"__os_arm64x_helper4"` |  |
| `HELPER5` | `str` | `"__os_arm64x_helper5"` |  |
| `HELPER6` | `str` | `"__os_arm64x_helper6"` |  |
| `HELPER7` | `str` | `"__os_arm64x_helper7"` |  |
| `HELPER8` | `str` | `"__os_arm64x_helper8"` |  |
| `CELL_COUNT` | `usize` | `17` |  |
| `CELL_ROWS` | `[CELL_COUNT]Cell` | `[CELL_COUNT]Cell{...}` |  |
| `CHECK_CELL` | `usize` | `3` | the cell the import checks call, the emulator's check of an indirect call |
| `CELL_SIZE` | `u64` | `8` | each cell is a pointer of the image |
| `LOAD_CONFIG_SIZE` | `u64` | `0xd0` | the load configuration the link lays runs through CHPEMetadataPointer, at its offset in IMAGE_LOAD_CONFIG_DIRECTORY64 |
| `CHPE_POINTER` | `u64` | `0xc8` |  |

## Types

### Cell

```mach
pub rec Cell {
    name: str;
    word: usize;
}
```

a cell the loader fills: its CRT name and the metadata word naming it

| Field | Type | |
| :--- | :--- | :--- |
| `name` | `str` | the CRT name |
| `word` | `usize` | the index of the metadata word naming it |

### Range

```mach
pub rec Range {
    start: u64;
    size:  u64;
    kind:  u64;
}
```

one run of code of one kind

| Field | Type | |
| :--- | :--- | :--- |
| `start` | `u64` | its address |
| `size` | `u64` | its bytes |
| `kind` | `u64` | the kind of code, as the code map's low two bits state it |

### Plan

```mach
pub rec Plan {
    ranges:    Vector[Range];
    forwards:  Forwards;
    exits:     Vector[u64];
    code_map:  u64;
    entries:   u64;
    redirects: u64;
    copy:      u64;
    size:      u64;
}
```

what the link lays for an ARM64EC image

| Field | Type | |
| :--- | :--- | :--- |
| `ranges` | `Vector[Range]` | the code map's ranges, in address order |
| `forwards` | `Forwards` | the address of each native function an emulated caller enters through a fast-forward sequence, in the order of the sequences |
| `exits` | `Vector[u64]` | per import address, the exit thunk a native caller leaves for the import through, zero for none |
| `code_map` | `u64` | where the code map starts in the tables |
| `entries` | `u64` | where the entry ranges start |
| `redirects` | `u64` | where the redirections start |
| `copy` | `u64` | where the copy of the auxiliary import address table starts |
| `size` | `u64` | the bytes the tables take |

## Functions

### joined

```mach
pub fun joined(a: *Arch) bool
```

whether an image for `a` holds the code of two conventions

| Parameter | |
| :--- | :--- |
| `a` | the architecture |
| **returns** | whether it does |

### dnit

```mach
pub fun dnit(p: *Plan) err[Fail]
```

give back the storage of `p`

| Parameter | |
| :--- | :--- |
| `p` | the plan to release |
| **returns** | the first failure releasing any of its vectors |

### declare

```mach
pub fun declare(in: *mink.link.reserve.In, out: *Reserved) err[Fail]
```

reserve the tables of an ARM64EC image: the metadata block in read-only
data, the helper cells in written data, the fast-forward sequences among
the x64 code and a load configuration where no input supplies one

| Parameter | |
| :--- | :--- |
| `in` | what a declarer reads of the link |
| `out` | the reservations to add to |
| **returns** | nothing, or why the reservation was refused |

### measure_tables

```mach
pub fun measure_tables(img: *Image) res[u64, Fail]
```

the bytes the metadata block of `img` takes

| Parameter | |
| :--- | :--- |
| `img` | the laid out image |
| **returns** | the bytes, or why the image was refused |

### measure_forwards

```mach
pub fun measure_forwards(img: *Image) res[u64, Fail]
```

the bytes the fast-forward sequences of `img` take

| Parameter | |
| :--- | :--- |
| `img` | the laid out image |
| **returns** | the bytes, or why the image was refused |

### init

```mach
pub fun init(img: *Image) Plan
```

an empty plan whose storage is drawn from the allocator of the inputs of
`img`

| Parameter | |
| :--- | :--- |
| `img` | the image |
| **returns** | the plan, which `dnit` releases |

### plan

```mach
pub fun plan(img: *Image, p: *Plan) err[Fail]
```

what the link lays for the laid out ARM64EC image `img`, into `p`

| Parameter | |
| :--- | :--- |
| `img` | the laid out image |
| `p` | the plan, filled |
| **returns** | nothing, or why the image was refused |

### aux_size

```mach
pub fun aux_size(img: *Image) u64
```

the bytes the auxiliary import address table takes, zero for an image that
imports nothing

| Parameter | |
| :--- | :--- |
| `img` | the image |
| **returns** | the bytes |

### x64

```mach
pub fun x64(img: *Image, m: *Merged) bool
```

whether the output section `m` holds the x64 code of the image

| Parameter | |
| :--- | :--- |
| `img` | the image |
| `m` | the output section |
| **returns** | whether it does |

### x64_functions

```mach
pub fun x64_functions(img: *Image, m: *Merged) bool
```

whether the output section `m` holds the x64 function table of the image

| Parameter | |
| :--- | :--- |
| `img` | the image |
| `m` | the output section |
| **returns** | whether it does |

### forwards_of

```mach
pub fun forwards_of(img: *Image, out: *Forwards) err[Fail]
```

the native functions an emulated caller enters through a fast-forward
sequence: a native entry point, then every native function the image
exports, each once

| Parameter | |
| :--- | :--- |
| `img` | the image |
| `out` | the set, added to |
| **returns** | nothing, or why they were not gathered |

### exits_of

```mach
pub fun exits_of(img: *Image, out: *Vector[u64]) err[Fail]
```

per import address of `img`, the exit thunk an input's bridge names for
the import, zero where none does

| Parameter | |
| :--- | :--- |
| `img` | the image |
| `out` | the exit thunk of each import address, filled |
| **returns** | nothing, or why they were not gathered |

### words

```mach
pub fun words(p: *Plan, image: u64, base: u64, aux: u64, rfe: u64, rfe_size: u64, cells: u64, out: *[model.ARM64EC_WORDS]u32)
```

the metadata's words: the version, the parts of the tables at `base`, the
auxiliary table at `aux`, the native function table `rfe` of `rfe_size`
bytes and the cells at `cells`, each an offset from the image base
`image`, into `out`

| Parameter | |
| :--- | :--- |
| `p` | the plan |
| `image` | the image base |
| `base` | where the tables lie |
| `aux` | where the auxiliary import address table lies, zero for none |
| `rfe` | where the native function table lies |
| `rfe_size` | its bytes, zero for none |
| `cells` | where the helper cells lie |
| `out` | the words, filled |

### hybrid_sites

```mach
pub fun hybrid_sites(img: *Image, out: *Vector[u64]) err[Fail]
```

the base relocation sites of the ARM64EC tables of `img`: each auxiliary
import address and its copy that holds an import check's address, and the
metadata pointer of the load configuration the link lays

| Parameter | |
| :--- | :--- |
| `img` | the laid out image |
| `out` | the addresses, added to |
| **returns** | nothing, or why they were not gathered |

### hybrid_out

```mach
pub fun hybrid_out(b: *Build) err[Fail]
```

the ARM64EC tables of an image that holds them: the metadata block, the
auxiliary import address table, the fast-forward sequences, the import
checks and the link's load configuration, and the load configuration
directory

| Parameter | |
| :--- | :--- |
| `b` | the image being built |
| **returns** | nothing, or why the image was refused |

