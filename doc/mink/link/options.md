[mink](../README.md) / [link](README.md) / **options**

# mink.link.options

what the caller states about a link

the options are the facts a link is asked for, plain data the link holds for
as long as it lives. the formats the link reads are a dependency, handed to
the link beside the options and never one of them.

Source: [`src/link/options.mach`](../../../src/link/options.mach)

Uses types from [`mink.model.target`](../model/target.md).

| Type | | |
| :--- | :--- | :--- |
| [`Area`](#area) | `rec` | a memory region the link states |
| [`Within`](#within) | `rec` | an output section the link states lies in a region |
| [`Offset`](#offset) | `rec` | an output section the link states starts at an offset from the start of the region it runs in, from the image base where it runs in none |
| [`Folding`](#folding) | `rec` | how far a link folds identical code: the fold rows of its format a link asks for fold only under a mode that folds, and one that keeps significance never folds a section whose address a reference takes, so two different functions never compare equal |
| [`Options`](#options) | `rec` | kind:             the output kind target:           the caller's resolved target, which names the system,                   the environment, the host and the output format the image                   is for |

| Functions | |
| :--- | :--- |
| [`folding_at`](#folding_at) | the folding mode at `i`, for a walk over every mode, none past the last |
| [`folding_named`](#folding_named) | the folding mode spelled `name`, refused naming it for none |
| [`described`](#described) | what the image of a link with options `o` is for, as an object model states it: the resolved target's architecture, system and environment, and the versions and subsystem the caller states |
| [`oldest`](#oldest) | the oldest system version the image of `o` runs on: the one stated, else the system's, none where neither states one |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `FOLD_NONE` | `Folding` | `Folding{...}` | no identical code folds |
| `FOLD_SAFE` | `Folding` | `Folding{...}` | identical code folds unless its address is significant |
| `FOLD_ALL` | `Folding` | `Folding{...}` | identical code folds whether or not its address is significant |
| `KIND` | `Option` | `1` | the row a refusal of each option names, one for each field of Options a caller states, so the caller can point the refusal at where it stated the option |
| `TARGET` | `Option` | `2` |  |
| `VERSION` | `Option` | `3` |  |
| `SDK` | `Option` | `4` |  |
| `SUBSYSTEM` | `Option` | `5` |  |
| `ENTRY` | `Option` | `6` |  |
| `KEEP` | `Option` | `7` |  |
| `SECTIONS` | `Option` | `8` |  |
| `BASE` | `Option` | `9` |  |
| `REGIONS` | `Option` | `10` |  |
| `RUNS` | `Option` | `11` |  |
| `LOADS` | `Option` | `12` |  |
| `OFFSETS` | `Option` | `13` |  |
| `SIZE` | `Option` | `14` |  |
| `FILL` | `Option` | `15` |  |
| `STACK_RESERVE` | `Option` | `16` |  |
| `STACK_COMMIT` | `Option` | `17` |  |
| `GC_SECTIONS` | `Option` | `18` |  |
| `KEEP_TEMPORARIES` | `Option` | `19` |  |
| `TAIL_MERGE` | `Option` | `20` |  |
| `OUTPUT` | `Option` | `21` |  |
| `SIGN` | `Option` | `22` |  |
| `COMPRESS` | `Option` | `23` |  |
| `SYSROOT` | `Option` | `24` |  |
| `LIBDIRS` | `Option` | `25` |  |
| `FWDIRS` | `Option` | `26` |  |
| `THREADS` | `Option` | `27` |  |
| `PAD` | `Option` | `28` |  |
| `SYMBOLS` | `Option` | `29` |  |
| `HEADERS` | `Option` | `30` |  |
| `UNWIND` | `Option` | `31` |  |
| `FOLD` | `Option` | `32` |  |
| `DELAYED` | `Option` | `33` |  |

## Types

### Area

```mach
pub rec Area {
    name:   str;
    origin: u64;
    length: u64;
    access: u8;
}
```

a memory region the link states

| Field | Type | |
| :--- | :--- | :--- |
| `name` | `str` | how the link's other statements name it |
| `origin` | `u64` | the address it starts at |
| `length` | `u64` | how many bytes it spans |
| `access` | `u8` | what it allows, of layout's READABLE, WRITABLE and EXECUTABLE |

### Within

```mach
pub rec Within {
    section: str;
    region:  usize;
}
```

an output section the link states lies in a region

| Field | Type | |
| :--- | :--- | :--- |
| `section` | `str` | the output section's name |
| `region` | `usize` | the region, by its index in the options' regions |

### Offset

```mach
pub rec Offset {
    section: str;
    offset:  u64;
}
```

an output section the link states starts at an offset from the start of
the region it runs in, from the image base where it runs in none

### Folding

```mach
pub rec Folding {
    name:        str;
    folds:       bool;
    significant: bool;
}
```

how far a link folds identical code: the fold rows of its format a link
asks for fold only under a mode that folds, and one that keeps
significance never folds a section whose address a reference takes, so
two different functions never compare equal

| Field | Type | |
| :--- | :--- | :--- |
| `name` | `str` | how the mode is spelled, as a build's `fold` key and `--icf` spell it |
| `folds` | `bool` | the asked fold rows fold |
| `significant` | `bool` | a section whose address is significant folds with no other |

### Options

```mach
pub rec Options {
    kind:             *Kind;
    target:           Target;
    version:          opt[Version];
    sdk:              opt[Version];
    subsystem:        opt[*Subsystem];
    entry:            str;
    keep:             *str;
    keep_count:       usize;
    sections:         *str;
    section_count:    usize;
    base:             opt[u64];
    regions:          *Area;
    region_count:     usize;
    runs:             *Within;
    run_count:        usize;
    loads:            *Within;
    load_count:       usize;
    offsets:          *Offset;
    offset_count:     usize;
    size:             opt[u64];
    pad:              bool;
    fill:             opt[u8];
    stack_reserve:    opt[u64];
    stack_commit:     opt[u64];
    gc_sections:      opt[bool];
    keep_temporaries: opt[bool];
    tail_merge:       opt[bool];
    fold:             opt[*Folding];
    output:           str;
    sign:             opt[bool];
    compress:         opt[*Method];
    symbols:          opt[bool];
    headers:          opt[bool];
    unwind:           opt[bool];
    sysroot:          str;
    libdirs:          *str;
    libdir_count:     usize;
    fwdirs:           *str;
    fwdir_count:      usize;
    delayed:          *str;
    delayed_count:    usize;
    threads:          u32;
}
```

kind:             the output kind
target:           the caller's resolved target, which names the system,
                  the environment, the host and the output format the image
                  is for. the link
                  never chooses a host from its inputs, and refuses an input
                  whose traits disagree with it
version:          the oldest system version the image runs on, none where
                  the caller states none
sdk:              the SDK version the image was built against, none where
                  the caller states none
subsystem:        the PE subsystem the image states, none for the host's
entry:            the entry symbol, nil for the system's
keep:             the names kept whether referenced or not
keep_count:       how many
sections:         the output sections placed ahead of the rest, in the
                  order named
section_count:    how many
base:             the address the image is laid out from, none for the
                  host's
regions:          the memory regions the link states
region_count:     how many
runs:             the output sections stated to run in a region
run_count:        how many
loads:            the output sections whose bytes are stated to load in a
                  region other than the one they run in
load_count:       how many
offsets:          the output sections stated at an offset
offset_count:     how many
size:             the most bytes the image loads from its base, a ceiling
                  on every format, none where the link states none
pad:              the image is padded with the fill to exactly its size,
                  which only a flat image's writer does and which needs a
                  size
fill:             the byte every byte of the image no section loads holds,
                  none where the link states none
stack_reserve:    the bytes the image reserves for its stack, none for the
                  format's default. an ELF or flat image no loader maps
                  holds them as its `.stack` section, and holds no stack
                  where none is stated
stack_commit:     the bytes of the reserved stack the image commits at
                  start, none for the format's default
gc_sections:      whether sections nothing reaches from the roots are left
                  out of the image, none for the output format's default
keep_temporaries: whether the image keeps the inputs' temporary symbols,
                  none for the default of the format's pair for the
                  architecture
tail_merge:       whether merged strings share the tail of a longer string
                  ending in the same elements, none for the output format's
                  rule
fold:             how far identical code folds, none for FOLD_NONE
output:           the path the caller writes the image to, which names
                  the image where its format records a name, nil where the
                  caller states none
sign:             whether the image carries a code signature, none for the
                  host's rule
compress:         the method the image's non-alloc debug sections are
                  compressed with, none to keep them as they are
symbols:          whether the image carries its symbol table, none for
                  true. false keeps only the symbols a loader binds by
headers:          whether an executable carries its section header table,
                  none for true. false leaves out the table and every
                  section only it locates: the symbol table and each
                  section no segment loads
unwind:           whether the image carries the inputs' unwind records and
                  the tables built from them, none for true
sysroot:          the root the system's library and framework directories
                  are searched under, nil for the host's own
libdirs:          the directories a library named is searched in ahead of
                  the system's, in order
libdir_count:     how many
fwdirs:           the directories a framework named is searched in ahead
                  of the system's, in order, and the only ones a framework
                  a claim names is searched in before the link makes it
                  from the claim
fwdir_count:      how many
delayed:          the names the loader knows the libraries by that the
                  image loads on the first call into one rather than at
                  start, as a DLL name, matched as the format matches its
                  loader names. a format with no such loading refuses any
delayed_count:    how many
threads:          how many threads the link's divisible steps run on, the
                  caller's among them. none or one starts no thread. more
                  than one needs an allocator safe to share between
                  threads, and gives the same image and the same refusal
                  as one

## Functions

### folding_at

```mach
pub fun folding_at(i: usize) opt[*Folding]
```

the folding mode at `i`, for a walk over every mode, none past the last

### folding_named

```mach
pub fun folding_named(name: str) res[*Folding, Fail]
```

the folding mode spelled `name`, refused naming it for none

### described

```mach
pub fun described(o: *Options) mink.model.target.Target
```

what the image of a link with options `o` is for, as an object model
states it: the resolved target's architecture, system and environment, and
the versions and subsystem the caller states

### oldest

```mach
pub fun oldest(o: *Options) opt[Version]
```

the oldest system version the image of `o` runs on: the one stated, else
the system's, none where neither states one

| Parameter | |
| :--- | :--- |
| `o` | the link's options |
| **returns** | the version |

