[mink](../README.md) / [catalog](README.md) / **target**

# mink.catalog.target

targets: one spelling, parsed and resolved against the catalog

a target is spelled `<sys>-<arch>`, a system row's name, a dash and an
architecture row's name, as `mach info targets` prints it. a narrowing
states what those rows leave open: the environment, the calling
convention, the instruction set, the extensions it adds, the facts it
declares, the code model, the linkage of an executable and the object
format. a part it leaves out takes the rows' default.
a declared fact is one the host offers (`os.Host.optional`): a feature the
system leaves optional in every version, which no host can state of every
module, so a target whose consumer enables it says so by the fact's name,
as `scalarBlockLayout` for a vulkan device that enables the feature.
`states` answers whether a resolved target holds a fact, the host's own or
a declared one.
every tool resolves a target here and nowhere else, in this order:

  parse(text)              the spec, or a refusal of the spelling
  spec(sys, arch)          the spec from its parts, as parse gives it
  resolve(spec, narrowing) the whole target, or a refusal naming the bad part
  masc's extension check   the stated extensions read against masc's
                           catalog, which refuses an unknown or conflicting
                           one

the resolved `Target` is the one record of what a target is, and every
default a tool needs of one is a field of it, never computed again.
`accepted` lists the choices of a target's environment, calling convention,
instruction set, code model, executable linkage and object format under a
narrowing, its default first, which a refusal of the part lists too. the
calling convention lists those of the narrowing's environment, the
instruction set the floor of the host its environment and calling
convention select and then what the catalog names for the architecture, the
code model and linkage those of that host, and the format those the system
writes. `facts` lists the parts of a resolved target as a readout shows them
beneath it.
a refusal is a failure in the record `target` refusing the part, the text
given for it, and what the part accepts, which every diagnostic writes the
same way. resolve
checks what the catalog states: the rows, an instruction set that names a
level of another architecture, or that names no level of its family and its
family's grammar does not read or whose base names another architecture, an extension named twice, a fact the host
does not offer or one declared twice, a code model the
host does not offer and a format the system does not write. the names, implications and conflicts of extensions
are masc's. a consumer that needs the instruction set reads it through
`isa`, which refuses a target whose system bounds the machine not at all
and that names none, and one that needs a calling convention row reads it
through `abi`.

Source: [`src/catalog/target.mach`](../../../src/catalog/target.mach)

Uses types from [`mink.catalog.os`](os.md).

| Type | | |
| :--- | :--- | :--- |
| [`Part`](#part) | `tag` | the part of a target a refusal is about |
| [`Spec`](#spec) | `rec` | a system and an architecture, the two rows a spelling names |
| [`Narrowing`](#narrowing) | `rec` | what a target states beside its spelling, each part nil where it is left out and takes the rows' default |
| [`Choice`](#choice) | `rec` | one choice of a part of a target |
| [`Isa`](#isa) | `tag` | where the instruction set of a resolved target comes from |
| [`Target`](#target) | `rec` | a resolved target |
| [`Fact`](#fact) | `rec` | one part of a resolved target as a person reads it |

| Functions | |
| :--- | :--- |
| [`part_name`](#part_name) | the name a refusal calls `p` by |
| [`parse`](#parse) | the system and the architecture `text` spells as `<sys>-<arch>`, split at its first dash |
| [`spec`](#spec-1) | the target of the system named `sys` and the architecture named `arch` |
| [`states`](#states) | whether target `t` holds the fact `f`: its host states it of every module, or the target declares it, a fact the host offers |
| [`resolve`](#resolve) | the target `s` narrowed by `n`, each part `n` leaves out taking the rows' default |
| [`isa`](#isa-1) | the instruction set of `t`, in masc's selection spelling |
| [`abi`](#abi) | the calling convention row of `t`, none where its architecture has none |
| [`needs_isa`](#needs_isa) | whether every host of `s` for its architecture leaves the machine unbounded, so a target spelled `s` names its instruction set |
| [`executable`](#executable) | the output kind of an executable built for `t`, refused listing the linkages the host runs where it runs no executable |
| [`facts`](#facts) | the parts of `t` in the order a readout lists them beneath its target, by the keys mach's readout gives them: the instruction set, the system, the environment (`none` for a host that states none), the calling convention, the code model and the linkage (`-` where the target names none) and the object format |
| [`list`](#list) | every target the catalog spells, appended to `out`: each system in its order, then each architecture it runs in the order of its hosts |
| [`accepted`](#accepted) | the choice at `i` of the environment, calling convention, instruction set, code model, linkage or format of `s`, its default first and marked, then the rest in the catalog's order, none past the last and for any other part |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `UNNARROWED` | `Narrowing` | `Narrowing{...}` | a narrowing that states nothing |
| `FACT_COUNT` | `usize` | `7` | the parts facts lists |

## Types

### Part

```mach
pub tag Part: u8 {
    spelling;
    sys;
    arch;
    env;
    abi;
    isa;
    extension;
    code_model;
    linkage;
    format;
    fact;
}
```

the part of a target a refusal is about

| Case | Payload | |
| :--- | :--- | :--- |
| `spelling` |  | the target as a whole, not spelled `<sys>-<arch>` |
| `sys` |  | the system the spelling names |
| `arch` |  | the architecture the spelling names |
| `env` |  | the environment |
| `abi` |  | the calling convention |
| `isa` |  | the instruction set |
| `extension` |  | an extension the target adds |
| `code_model` |  | the code model |
| `linkage` |  | the linkage of an executable |
| `format` |  | the object format |

### Spec

```mach
pub rec Spec {
    sys:  *System;
    arch: *Arch;
}
```

a system and an architecture, the two rows a spelling names

### Narrowing

```mach
pub rec Narrowing {
    env:        str;
    abi:        str;
    isa:        str;
    ext:        *str;
    ext_count:  usize;
    code_model: str;
    linkage:    str;
    format:     str;
    facts:      *str;
    fact_count: usize;
}
```

what a target states beside its spelling, each part nil where it is left
out and takes the rows' default

| Field | Type | |
| :--- | :--- | :--- |
| `env` | `str` | the environment's name |
| `abi` | `str` | the calling convention's psABI name |
| `isa` | `str` | the instruction set, in masc's selection spelling |
| `ext` | `*str` | the extensions it adds, in masc's names, borrowed for as long as the resolved target is read |
| `ext_count` | `usize` | how many |
| `code_model` | `str` | the code model's name |
| `linkage` | `str` | the linkage of an executable, by its name |
| `format` | `str` | the object format, by its name |
| `facts` | `*str` | the facts it declares its consumer states, each a fact the host offers by its name, borrowed for as long as the resolved target is read |
| `fact_count` | `usize` | how many |

### Choice

```mach
pub rec Choice {
    name:    str;
    default: bool;
    derived: bool;
}
```

one choice of a part of a target

| Field | Type | |
| :--- | :--- | :--- |
| `name` | `str` | its spelling, nil for the hosts that state no environment, which no flag spells and a target takes only by default |
| `default` | `bool` | the target takes it when it names none |
| `derived` | `bool` | the default follows from the instruction set the hosts' floor states, as linux-riscv64's lp64d does |

### Isa

```mach
pub tag Isa: u8 {
    unbounded;
    floor:  str;
    stated: str;
}
```

where the instruction set of a resolved target comes from

| Case | Payload | |
| :--- | :--- | :--- |
| `unbounded` |  | nowhere: the system bounds the machine not at all and the target names none |
| `floor` | `str` | the host's floor, in masc's selection spelling |
| `stated` | `str` | the narrowing, as written |

### Target

```mach
pub rec Target {
    sys:        *System;
    arch:       *Arch;
    env:        opt[*Env];
    host:       *Host;
    abi:        Default;
    isa:        Isa;
    ext:        *str;
    ext_count:  usize;
    code_model: opt[*CodeModel];
    linkage:    opt[*Kind];
    format:     *Format;
    facts:      *str;
    fact_count: usize;
}
```

a resolved target

| Field | Type | |
| :--- | :--- | :--- |
| `sys` | `*System` | the system row |
| `arch` | `*Arch` | the architecture row |
| `env` | `opt[*Env]` | the environment row, none for a host that states none |
| `host` | `*Host` | the host row of the system for the architecture under the environment and the calling convention |
| `abi` | `Default` | the calling convention: the row the narrowing names or the host's default, a row derived from the instruction set where the host derives it and the target states one, the derivation where it states none, none where the family names none |
| `isa` | `Isa` | the instruction set and where it comes from |
| `ext` | `*str` | the extensions the narrowing adds, in the order it names them, borrowed from it |
| `ext_count` | `usize` | how many |
| `code_model` | `opt[*CodeModel]` | the code model the narrowing names or the host's default, none where the host offers none |
| `linkage` | `opt[*Kind]` | the output kind of an executable, by its linkage: the one the narrowing names or the host's default, none where the host runs no executable, read through `executable` |
| `format` | `*Format` | the object format: the one the narrowing names or the system's default |
| `facts` | `*str` | the facts the narrowing declares, in the order it names them, borrowed from it, each one the host offers |
| `fact_count` | `usize` | how many |

### Fact

```mach
pub rec Fact {
    key:   str;
    value: str;
}
```

one part of a resolved target as a person reads it

| Field | Type | |
| :--- | :--- | :--- |
| `key` | `str` | the part's name |
| `value` | `str` | its spelling, borrowed from the catalog or the narrowing |

## Functions

### part_name

```mach
pub fun part_name(p: Part) str
```

the name a refusal calls `p` by

### parse

```mach
pub fun parse(text: str) res[Spec, Fail]
```

the system and the architecture `text` spells as `<sys>-<arch>`, split at
its first dash. a spelling of another form is refused, and the parts are
refused as `spec` refuses them

### spec

```mach
pub fun spec(sys: str, arch: str) res[Spec, Fail]
```

the target of the system named `sys` and the architecture named `arch`. a
system no row names and an architecture the system does not run are
refused naming the part

### states

```mach
pub fun states(t: *Target, f: *mink.catalog.os.Fact) bool
```

whether target `t` holds the fact `f`: its host states it of every module,
or the target declares it, a fact the host offers

### resolve

```mach
pub fun resolve(s: Spec, n: *Narrowing) res[Target, Fail]
```

the target `s` narrowed by `n`, each part `n` leaves out taking the rows'
default. the first part refused is named, in the order env, isa, abi, ext,
fact, code model, linkage, format, and a refusal borrows `n`. the instruction set
is read before the calling convention, which may be derived from it. the
extensions are only checked as named once, the rest of their check being
masc's

### isa

```mach
pub fun isa(t: *Target) res[str, Fail]
```

the instruction set of `t`, in masc's selection spelling. a target whose
system bounds the machine not at all and that names none is refused, as
no default is right for it

### abi

```mach
pub fun abi(t: *Target) res[opt[*Abi], Fail]
```

the calling convention row of `t`, none where its architecture has none. a
host that derives it from an instruction set the target does not state is
refused, so the target names one

### needs_isa

```mach
pub fun needs_isa(s: Spec) bool
```

whether every host of `s` for its architecture leaves the machine
unbounded, so a target spelled `s` names its instruction set

### executable

```mach
pub fun executable(t: *Target) res[*Kind, Fail]
```

the output kind of an executable built for `t`, refused listing the
linkages the host runs where it runs no executable

### facts

```mach
pub fun facts(t: *Target, out: *Fact)
```

the parts of `t` in the order a readout lists them beneath its target, by
the keys mach's readout gives them: the instruction set, the system, the
environment (`none` for a host that states none), the calling convention,
the code model and the linkage (`-` where the target names none) and the
object format

| Parameter | |
| :--- | :--- |
| `t` | the target |
| `out` | FACT_COUNT facts |

### list

```mach
pub fun list(out: *Vector[Spec]) err[Fail]
```

every target the catalog spells, appended to `out`: each system in its
order, then each architecture it runs in the order of its hosts

### accepted

```mach
pub fun accepted(s: Spec, n: *Narrowing, part: Part, i: usize) opt[Choice]
```

the choice at `i` of the environment, calling convention, instruction set,
code model, linkage or format of `s`, its default first and marked, then the
rest in the catalog's order, none past the last and for any other part. a
refusal of the part lists the same choices, so the two never disagree. the
instruction set's default is the host's floor, as the target takes it, and
the rest are what a refusal of it lists: the base the family's grammar
spells for the architecture and each level of the family for it, none
where the family names neither, as x86's levels are masc's

