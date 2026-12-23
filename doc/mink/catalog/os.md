[mink](../README.md) / [catalog](README.md) / **os**

# mink.catalog.os

the system catalog

a system is a row of loader facts, an environment one of its ABIs or
runtimes, such as linux's gnu or darwin's macos, and a host what a system,
under an environment, says for one architecture it runs. code reads what a
row declares, never which system it is. a host names its default calling
convention by its psABI row of the architecture catalog, and how a
convention passes values and lays out data is mirl's. each system's rows are
in their own file under os, and os/list enumerates them.

Source: [`src/catalog/os.mach`](../../../src/catalog/os.mach)

Uses types from [`mink.catalog.code`](code.md), [`mink.catalog.output`](output.md).

| Type | | |
| :--- | :--- | :--- |
| [`Caps`](#caps) | `def` |  |
| [`Version`](#version) | `rec` | a version as a format writes it, such as LC_BUILD_VERSION's minos |
| [`Code`](#code) | `rec` | how a format names a system or an environment, such as ELF's EI_OSABI or a Mach-O platform |
| [`Role`](#role) | `rec` | what a named fact of a host or an environment is to the link |
| [`Named`](#named) | `rec` | a fact of a host or an environment known by its role |
| [`When`](#when) | `rec` | a host row holds only when the link's merged traits state `setting` on `axis`, as a loader path depends on the float ABI |
| [`Entry`](#entry) | `rec` | the entry symbol of the output kinds that declare every capability of `caps`, named as C names it: the link spells it with the prefix the output format gives a C symbol on the architecture |
| [`Ceiling`](#ceiling) | `rec` | the widest choice of an ordered trait axis a host accepts, as the highest SPIR-V version an environment takes |
| [`Fact`](#fact) | `rec` | a fact a host states of every module it runs that no instruction set atom names, as vulkan 1.3's zero-initialized workgroup memory, which enables no spir-v capability |
| [`Since`](#since) | `rec` | a capability the system offers from version `from` on |
| [`Filename`](#filename) | `rec` | the name a system gives a file a link builds: the prefix, the stem, then the extension, which is empty where the file takes none |
| [`Built`](#built) | `tag` | whether a system builds a file of one kind |
| [`Output`](#output) | `rec` | what a system says of the file of one output kind |
| [`Environment`](#environment) | `tag` | the environment a target for a system takes when it names none |
| [`System`](#system) | `rec` | name:        the system's spelling environment: the environment a target takes when it names none mapped:      whether a loader maps the image at all codes:       how each format names the system code_count:  how many hosts:       what the system says for each architecture and environment host_count:  how many |
| [`Env`](#env) | `rec` | an ABI or a runtime of a system |
| [`Default`](#default) | `tag` | the psABI row a host calls by default |
| [`Conventions`](#conventions) | `tag` | the calling conventions a host runs a target under |
| [`Placement`](#placement) | `tag` | whether a host's loader runs an image at the address it was linked at, each stated with the loader behaviour it rests on |
| [`Linking`](#linking) | `rec` | the linkages of an executable a host's loader runs, and the one a link takes when it names none |
| [`Signed`](#signed) | `rec` | the code signature a host's loader checks an image's pages against |
| [`Pattern`](#pattern) | `rec` | a file a library's name is looked for as: the prefix, the name, then the suffix |
| [`Major`](#major) | `rec` | the files of a library's name that carry a single-number major version: the prefix, the name, the infix, the major in decimal, then the suffix, as `lib<name>.so.N` or `lib<name>.N.dylib` |
| [`Files`](#files) | `rec` | the files a library's name is looked for as in one step of a search, in the order tried |
| [`Step`](#step) | `tag` | one step of a search, which tries every directory in order before the next step begins |
| [`Order`](#order) | `rec` | the steps a library's name is searched by, in order |
| [`Naming`](#naming) | `rec` | how the system's linker finds a library or a framework a link names |
| [`Search`](#search) | `rec` | where and how a link finds a library or a framework by name, as a host states it |
| [`Signing`](#signing) | `tag` | whether a host's loader takes an image with a code signature |
| [`Subsystems`](#subsystems) | `rec` | the PE subsystems a system's images state |
| [`Host`](#host) | `rec` | what a system says for one architecture it runs |

| Functions | |
| :--- | :--- |
| [`runs_linkage`](#runs_linkage) | whether `l` lists the executable `k` |
| [`admits_subsystem`](#admits_subsystem) | whether an image of `h` may state `s` |
| [`code`](#code-1) | how `f` names `s`, none when it does not |
| [`filename`](#filename-1) | the name `h` gives the file of an output of kind `k`, from which a consumer spells the file as the prefix, the stem and the extension |
| [`format_named`](#format_named) | the output format of `h` named `name`, none where the host writes no format of the name |
| [`import_module`](#import_module) | the import module the environment of `h` names, from which every import no claim attributes comes, none where it names none |
| [`admits`](#admits) | whether host `h` accepts choice `c` of the ordered axis `x`: it states no ceiling for `x`, or `c` lies within it |
| [`states`](#states) | whether host `h` states the fact `f` |
| [`offered`](#offered) | the fact host `h` offers by the name `name` (`Host.optional`), none where it offers none of that name |
| [`serves`](#serves) | whether host `h` is for `a` under the environment `e` |
| [`search`](#search-1) | where a link for host `h` finds a library or a framework by name |
| [`runs`](#runs) | whether `s` runs `a` under the environment `e`, whatever traits a link states |
| [`conventional`](#conventional) | whether `h` runs a target under the calling convention `b`: one of the conventions it runs, whose traits meet the row's condition where it states one |
| [`oldest`](#oldest) | the oldest system version an image for `h` runs on: the one the target states, else the system's, refused where neither states one |
| [`caps_of`](#caps_of) | the capabilities `h` offers an image whose oldest version the target states as `stated`: each it offers from a version no newer than the image's oldest |
| [`places`](#places) | whether host `h` runs an output of kind `k` |
| [`entry`](#entry-1) | the C name of the entry symbol of an output of kind `k` on `h`, nil where the host names none for the kind |
| [`entry_optional`](#entry_optional) | whether an output of kind `k` on `h` may define no entry symbol, and so have none |
| [`signature_form`](#signature_form) | the form of code signature the loader of `h` checks, none where it takes none |
| [`signs`](#signs) | the code signature an image for `h` carries, as `asked` states or else as the host requires, none for an image that carries none |
| [`floor`](#floor) | the instruction set floor of `h`, in masc's selection spelling |
| [`symbol_of`](#symbol_of) | the symbol the loader of `h` provides in the role `r`, refused naming the role and the system when it states none |
| [`runtime_of`](#runtime_of) | the symbol of a language runtime of host `h` in the role `r`, none where the host states none |
| [`system_symbol`](#system_symbol) | the symbol the loaders of `s` provide in the role `r`, as an object names it before a host is chosen |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `CHAINED_FIXUPS` | `Caps` | `1` | the loader binds an image through chained fixups |
| `TLV_BOOTSTRAP` | `Role` | `Role{...}` | the symbol the loader's thread-local variable accessor is bound to |
| `STUB_BINDER` | `Role` | `Role{...}` | the routine the loader binds a lazy pointer through |
| `SELECTOR_STUB` | `Role` | `Role{...}` | the prefix of the name a compiler calls an Objective-C method through, a stub the link makes, the selector following it |
| `SELECTOR_DISPATCHER` | `Role` | `Role{...}` | the routine a selector stub sends its message through |
| `IMPORT_MODULE` | `Role` | `Role{...}` | the import module a runtime resolves the system's interface from |

## Types

### Caps

```mach
pub def Caps: u64
```

### Version

```mach
pub rec Version {
    major: u16;
    minor: u8;
    patch: u8;
}
```

a version as a format writes it, such as LC_BUILD_VERSION's minos

### Code

```mach
pub rec Code {
    format: *Format;
    value:  u64;
}
```

how a format names a system or an environment, such as ELF's EI_OSABI or a
Mach-O platform

### Role

```mach
pub rec Role {
    name: str;
}
```

what a named fact of a host or an environment is to the link

### Named

```mach
pub rec Named {
    role: *Role;
    name: str;
}
```

a fact of a host or an environment known by its role

### When

```mach
pub rec When {
    axis:    *Axis;
    setting: Setting;
}
```

a host row holds only when the link's merged traits state `setting` on
`axis`, as a loader path depends on the float ABI

### Entry

```mach
pub rec Entry {
    caps:     mink.catalog.output.Caps;
    symbol:   str;
    optional: bool;
}
```

the entry symbol of the output kinds that declare every capability of
`caps`, named as C names it: the link spells it with the prefix the
output format gives a C symbol on the architecture. `optional`: an image
that defines no such symbol has no entry, as a wasm module of exports its
host instantiates and calls

### Ceiling

```mach
pub rec Ceiling {
    axis:    *Axis;
    highest: *Choice;
}
```

the widest choice of an ordered trait axis a host accepts, as the highest
SPIR-V version an environment takes

### Fact

```mach
pub rec Fact {
    name:   str;
    source: str;
}
```

a fact a host states of every module it runs that no instruction set atom
names, as vulkan 1.3's zero-initialized workgroup memory, which enables no
spir-v capability. a reader asks a host whether it states the fact by the
row's address

| Field | Type | |
| :--- | :--- | :--- |
| `name` | `str` | the fact, as the system's specification names it |
| `source` | `str` | where that specification states it |

### Since

```mach
pub rec Since {
    cap:  Caps;
    from: Version;
}
```

a capability the system offers from version `from` on

### Filename

```mach
pub rec Filename {
    prefix:    str;
    extension: str;
}
```

the name a system gives a file a link builds: the prefix, the stem, then
the extension, which is empty where the file takes none

### Built

```mach
pub tag Built: u8 {
    unbuilt: str;
    named:   *Filename;
}
```

whether a system builds a file of one kind

| Case | Payload | |
| :--- | :--- | :--- |
| `unbuilt` | `str` | it builds none, stated with why |
| `named` | `*Filename` | it builds one, under this name |

### Output

```mach
pub rec Output {
    kind:  *Kind;
    built: Built;
}
```

what a system says of the file of one output kind

| Field | Type | |
| :--- | :--- | :--- |
| `kind` | `*Kind` | the output kind |
| `built` | `Built` | whether the system builds it, and its name |

### Environment

```mach
pub tag Environment: u8 {
    unstated;
    bare;
    named:    *Env;
    required: str;
}
```

the environment a target for a system takes when it names none

| Case | Payload | |
| :--- | :--- | :--- |
| `unstated` |  | the row states nothing, a defect of the catalog |
| `bare` |  | the system's hosts that state no environment |
| `named` | `*Env` | this environment of the system |
| `required` | `str` | none, so a target names one, stated with why |

### System

```mach
pub rec System {
    name:        str;
    environment: Environment;
    mapped:      bool;
    codes:       *Code;
    code_count:  usize;
    hosts:       *Host;
    host_count:  usize;
}
```

name:        the system's spelling
environment: the environment a target takes when it names none
mapped:      whether a loader maps the image at all
codes:       how each format names the system
code_count:  how many
hosts:       what the system says for each architecture and environment
host_count:  how many

### Env

```mach
pub rec Env {
    sys:        *System;
    name:       str;
    codes:      *Code;
    code_count: usize;
    facts:      *Named;
    fact_count: usize;
}
```

an ABI or a runtime of a system

| Field | Type | |
| :--- | :--- | :--- |
| `sys` | `*System` | the system it is of |
| `name` | `str` | its spelling |
| `codes` | `*Code` | how each format names it, such as a Mach-O platform |
| `code_count` | `usize` | how many |
| `facts` | `*Named` | the named facts it states |
| `fact_count` | `usize` | how many |

### Default

```mach
pub tag Default: u8 {
    none;
    row:     *Abi;
    derived: *Derivation;
}
```

the psABI row a host calls by default

| Case | Payload | |
| :--- | :--- | :--- |
| `none` |  | the architecture has no psABI row, as its family names none for it |
| `row` | `*Abi` | the row, whatever the link states |
| `derived` | `*Derivation` | the row follows from the ISA string the target states |

### Conventions

```mach
pub tag Conventions: u8 {
    stated;
    every;
}
```

the calling conventions a host runs a target under

| Case | Payload | |
| :--- | :--- | :--- |
| `stated` |  | the one its default states, or each its derivation gives, as an operating system's own interface and loader are called under it |
| `every` |  | every convention of the architecture, as nothing but the image's own code calls into a freestanding one |

### Placement

```mach
pub tag Placement: u8 {
    unstated;
    linked:    str;
    relocated: str;
}
```

whether a host's loader runs an image at the address it was linked at,
each stated with the loader behaviour it rests on

| Case | Payload | |
| :--- | :--- | :--- |
| `unstated` |  | the row states nothing, a defect of the catalog |
| `linked` | `str` | the loader runs an image at its linked address |
| `relocated` | `str` | the loader places every image where it chooses |

### Linking

```mach
pub rec Linking {
    rows:    **Kind;
    count:   usize;
    default: opt[*Kind];
    source:  str;
}
```

the linkages of an executable a host's loader runs, and the one a link
takes when it names none

| Field | Type | |
| :--- | :--- | :--- |
| `rows` | `**Kind` | the executables, by the output kind each is, borrowed static data |
| `count` | `usize` | how many |
| `default` | `opt[*Kind]` | the executable a link takes when it names none, none where the host runs no executable |
| `source` | `str` | the document that states the default, or why the host runs none |

### Signed

```mach
pub rec Signed {
    page: u64;
}
```

the code signature a host's loader checks an image's pages against

| Field | Type | |
| :--- | :--- | :--- |
| `page` | `u64` | the bytes each code hash covers |

### Pattern

```mach
pub rec Pattern {
    prefix: str;
    suffix: str;
    loaded: bool;
}
```

a file a library's name is looked for as: the prefix, the name, then the
suffix

| Field | Type | |
| :--- | :--- | :--- |
| `loaded` | `bool` | the file is a library the loader loads, tried only for an output kind that imports |

### Major

```mach
pub rec Major {
    prefix: str;
    infix:  str;
    suffix: str;
}
```

the files of a library's name that carry a single-number major version:
the prefix, the name, the infix, the major in decimal, then the suffix, as
`lib<name>.so.N` or `lib<name>.N.dylib`. each names a library the loader
loads

### Files

```mach
pub rec Files {
    rows:  **Pattern;
    count: usize;
}
```

the files a library's name is looked for as in one step of a search, in
the order tried

### Step

```mach
pub tag Step: u8 {
    files:  Files;
    majors: *Major;
}
```

one step of a search, which tries every directory in order before the next
step begins

| Case | Payload | |
| :--- | :--- | :--- |
| `files` | `Files` | each directory for each of the files in order |
| `majors` | `*Major` | each directory for the files of the major versions present, the highest first, a major written in decimal with no leading zero |

### Order

```mach
pub rec Order {
    steps: *Step;
    count: usize;
}
```

the steps a library's name is searched by, in order

### Naming

```mach
pub rec Naming {
    shared_first: Order;
    static_first: Order;
    bundle:       str;
    bundles:      *Pattern;
    bundle_count: usize;
    stem:         str;
    scripts:      bool;
}
```

how the system's linker finds a library or a framework a link names

| Field | Type | |
| :--- | :--- | :--- |
| `shared_first` | `Order` | the steps for a name searched shared first, as the system's linker searches one, and the candidates of a shared library |
| `static_first` | `Order` | the steps for a name searched static first, falling back to shared, and the candidates of a static library. a kind's candidates hold the other kind's spellings too, as contents decide what a file is, so a search for one kind tells a file of the other from a miss |
| `bundle` | `str` | the suffix of a framework's bundle directory, nil where the system has no frameworks |
| `bundles` | `*Pattern` | the files a framework's name is looked for as inside its bundle, in the order tried |
| `bundle_count` | `usize` | how many |
| `stem` | `str` | a suffix a library's name may end in naming the file the loader loads, removed before the files are tried, nil for none |
| `scripts` | `bool` | a library file no format reads is read as a GNU linker script |

### Search

```mach
pub rec Search {
    libdirs:      *str;
    libdir_count: usize;
    frameworks:   str;
    naming:       opt[*Naming];
}
```

where and how a link finds a library or a framework by name, as a host
states it

| Field | Type | |
| :--- | :--- | :--- |
| `libdirs` | `*str` | the directories searched for libraries, in order |
| `libdir_count` | `usize` | how many |
| `frameworks` | `str` | the directory the system's frameworks are searched in, nil for none |
| `naming` | `opt[*Naming]` | the files a name is looked for as, none where the system's linker finds no library by name |

### Signing

```mach
pub tag Signing: u8 {
    none;
    optional: Signed;
    required: Signed;
}
```

whether a host's loader takes an image with a code signature

| Case | Payload | |
| :--- | :--- | :--- |
| `none` |  | it takes none |
| `optional` | `Signed` | it runs an image with or without one |
| `required` | `Signed` | it runs no image without one |

### Subsystems

```mach
pub rec Subsystems {
    default:  *Subsystem;
    admitted: **Subsystem;
    count:    usize;
}
```

the PE subsystems a system's images state

| Field | Type | |
| :--- | :--- | :--- |
| `default` | `*Subsystem` | the one an image states when its target states none |
| `admitted` | `**Subsystem` | every one an image may state, the default among them |
| `count` | `usize` | how many |

### Host

```mach
pub rec Host {
    sys:            *System;
    env:            opt[*Env];
    arch:           *Arch;
    formats:        **Format;
    format_count:   usize;
    outputs:        *Output;
    output_count:   usize;
    when:           opt[When];
    interpreter:    str;
    libdirs:        *str;
    libdir_count:   usize;
    frameworks:     str;
    naming:         opt[*Naming];
    image_base:     u64;
    page:           u64;
    entries:        *Entry;
    entry_count:    usize;
    libraries:      *str;
    library_count:  usize;
    subsystems:     opt[Subsystems];
    minos:          opt[Version];
    since:          *Since;
    since_count:    usize;
    symbols:        *Named;
    symbol_count:   usize;
    runtime:        *Named;
    runtime_count:  usize;
    abi:            Default;
    conventions:    Conventions;
    linking:        *Linking;
    placement:      Placement;
    ceilings:       *Ceiling;
    ceiling_count:  usize;
    signing:        Signing;
    floor:          opt[str];
    bound:          opt[str];
    facts:          **Fact;
    fact_count:     usize;
    optional:       **Fact;
    optional_count: usize;
    code_models:    mink.catalog.code.Offered;
    entered:        *str;
    entered_count:  usize;
}
```

what a system says for one architecture it runs

| Field | Type | |
| :--- | :--- | :--- |
| `sys` | `*System` | the system |
| `env` | `opt[*Env]` | the environment, none for a system that has none |
| `arch` | `*Arch` | the architecture |
| `formats` | `**Format` | the output formats the host writes an image in, the default first. every host of one system and architecture states the same |
| `format_count` | `usize` | how many |
| `outputs` | `*Output` | what the host says of the file of each output kind, one row each |
| `output_count` | `usize` | how many |
| `when` | `opt[When]` | the merged trait setting the row holds under, none for a row that holds whatever the traits state |
| `interpreter` | `str` | the program loader's path, nil where there is none |
| `libdirs` | `*str` | the directories searched for libraries, in order |
| `libdir_count` | `usize` | how many |
| `frameworks` | `str` | the directory the system's frameworks are installed in, nil for a system with none. a framework a claim names is loaded from its bundle there, and a framework a link names is searched for there under the sysroot |
| `naming` | `opt[*Naming]` | the files the system's linker looks for a library or a framework as, none where it finds none by name |
| `image_base` | `u64` | the address an image is linked at by default |
| `page` | `u64` | the page size images are aligned to |
| `entries` | `*Entry` | the entry symbols of the output kinds that have one |
| `entry_count` | `usize` | how many |
| `libraries` | `*str` | the libraries a program links by default |
| `library_count` | `usize` | how many |
| `subsystems` | `opt[Subsystems]` | the PE subsystems an image may state, none where the system writes no PE image |
| `minos` | `opt[Version]` | the oldest system version an image declares it runs on, none where the system states none |
| `since` | `*Since` | the capabilities the system offers from a version on |
| `since_count` | `usize` | how many |
| `symbols` | `*Named` | the named symbols the loader provides, which the system library a program links against exports |
| `symbol_count` | `usize` | how many |
| `runtime` | `*Named` | the named symbols of the system's language runtimes the link makes code for, as the Objective-C dispatcher a selector stub calls, which a library the program links exports and not the loader's |
| `runtime_count` | `usize` | how many |
| `abi` | `Default` | the psABI row of the architecture's family the system calls by default |
| `conventions` | `Conventions` | the calling conventions the host runs a target under |
| `linking` | `*Linking` | the linkages of an executable the loader runs, and the one a link takes when it names none. a link needs it before any input states a trait, so every row of one system, environment and architecture states the same |
| `placement` | `Placement` | whether the loader runs an image at its linked address |
| `ceilings` | `*Ceiling` | the widest choice the host accepts of an ordered axis, none for an axis it bounds not at all |
| `ceiling_count` | `usize` | how many |
| `signing` | `Signing` | whether the loader takes an image with a code signature, and of what form |
| `floor` | `opt[str]` | the instruction set every machine the system runs this architecture on has, from the oldest version it declares, in masc's selection spelling of the architecture. none where the system bounds the machine not at all |
| `bound` | `opt[str]` | the instruction set atoms the host can hold at most, in masc's selection spelling, which a selection past them is refused for. none where the host bounds the selection not at all |
| `facts` | `**Fact` | the facts the host states of every module it runs |
| `fact_count` | `usize` | how many |
| `optional` | `**Fact` | the facts a target on the host may declare its consumer states (`mink.catalog.target.Narrowing.facts`), each a feature the system leaves optional in every version, so that none of its hosts states it of every module |
| `optional_count` | `usize` | how many |
| `code_models` | `mink.catalog.code.Offered` | the code models a target on the host may name, and the one it takes when it names none |
| `entered` | `*str` | the processor state the system establishes where every thread of a program starts, each a value of an axis of masc's instruction set of the architecture as `<axis>=<value>`, as aarch64's `nep=off` for FPCR.NEP clear, each stated only where a source establishes it, which the row cites. none where the system establishes nothing past the architecture |
| `entered_count` | `usize` | how many |

## Functions

### runs_linkage

```mach
pub fun runs_linkage(l: *Linking, k: *Kind) bool
```

whether `l` lists the executable `k`

### admits_subsystem

```mach
pub fun admits_subsystem(h: *Host, s: *Subsystem) bool
```

whether an image of `h` may state `s`

### code

```mach
pub fun code(s: *System, f: *Format) opt[*Code]
```

how `f` names `s`, none when it does not

### filename

```mach
pub fun filename(h: *Host, k: *Kind) res[*Filename, Fail]
```

the name `h` gives the file of an output of kind `k`, from which a
consumer spells the file as the prefix, the stem and the extension. a
kind the host builds no file of is refused citing why, and one it states
nothing of is refused, each naming the system and the kind's spelling. two
rows for a kind are a defect of the catalog

### format_named

```mach
pub fun format_named(h: *Host, name: str) opt[*Format]
```

the output format of `h` named `name`, none where the host writes no
format of the name

### import_module

```mach
pub fun import_module(h: *Host) opt[str]
```

the import module the environment of `h` names, from which every import no
claim attributes comes, none where it names none

### admits

```mach
pub fun admits(h: *Host, x: *Axis, c: *Choice) bool
```

whether host `h` accepts choice `c` of the ordered axis `x`: it states no
ceiling for `x`, or `c` lies within it

### states

```mach
pub fun states(h: *Host, f: *Fact) bool
```

whether host `h` states the fact `f`

### offered

```mach
pub fun offered(h: *Host, name: str) opt[*Fact]
```

the fact host `h` offers by the name `name` (`Host.optional`), none where it
offers none of that name

### serves

```mach
pub fun serves(h: *Host, e: opt[*Env], a: *Arch) bool
```

whether host `h` is for `a` under the environment `e`

### search

```mach
pub fun search(h: *Host) Search
```

where a link for host `h` finds a library or a framework by name

### runs

```mach
pub fun runs(s: *System, e: opt[*Env], a: *Arch) bool
```

whether `s` runs `a` under the environment `e`, whatever traits a link
states

### conventional

```mach
pub fun conventional(h: *Host, b: *Abi) bool
```

whether `h` runs a target under the calling convention `b`: one of the
conventions it runs, whose traits meet the row's condition where it states one

### oldest

```mach
pub fun oldest(h: *Host, stated: opt[Version]) res[Version, Fail]
```

the oldest system version an image for `h` runs on: the one the target
states, else the system's, refused where neither states one

### caps_of

```mach
pub fun caps_of(h: *Host, stated: opt[Version]) res[Caps, Fail]
```

the capabilities `h` offers an image whose oldest version the target
states as `stated`: each it offers from a version no newer than the
image's oldest. a host that offers a capability from a
version needs the image's oldest, refused as `oldest` refuses it

### places

```mach
pub fun places(h: *Host, k: *Kind) err[Fail]
```

whether host `h` runs an output of kind `k`. an image fixed at its linked
address is refused on a host whose loader places every image where it
chooses, naming the system, the kind and the loader behaviour, with the
architecture in that citation

### entry

```mach
pub fun entry(h: *Host, k: *Kind) str
```

the C name of the entry symbol of an output of kind `k` on `h`, nil where
the host names none for the kind

### entry_optional

```mach
pub fun entry_optional(h: *Host, k: *Kind) bool
```

whether an output of kind `k` on `h` may define no entry symbol, and so
have none

### signature_form

```mach
pub fun signature_form(h: *Host) opt[Signed]
```

the form of code signature the loader of `h` checks, none where it takes
none

### signs

```mach
pub fun signs(h: *Host, asked: opt[bool]) res[opt[Signed], Fail]
```

the code signature an image for `h` carries, as `asked` states or else
as the host requires, none for an image that carries none. asking for one
the host takes none of, or for none where it requires one, is refused

### floor

```mach
pub fun floor(h: *Host) res[str, Fail]
```

the instruction set floor of `h`, in masc's selection spelling. a host
that states none, as every freestanding one, is refused naming the system,
and the target must state one itself

### symbol_of

```mach
pub fun symbol_of(h: *Host, r: *Role) res[str, Fail]
```

the symbol the loader of `h` provides in the role `r`, refused naming the
role and the system when it states none

### runtime_of

```mach
pub fun runtime_of(h: *Host, r: *Role) opt[str]
```

the symbol of a language runtime of host `h` in the role `r`, none where the
host states none

### system_symbol

```mach
pub fun system_symbol(s: *System, r: *Role) res[str, Fail]
```

the symbol the loaders of `s` provide in the role `r`, as an object names
it before a host is chosen. refused when no host of the system states one
or two state it differently

