[mink](../README.md) / [catalog](README.md) / **output**

# mink.catalog.output

the kinds of output a link makes

one row per kind, the one list of them. a row is named as a diagnostic
spells it and keyed by how `--kind` spells it, which for an executable the
linkage completes: the executables are the rows `--linkage` names, by their
names. each row names the formats whose outputs can be of its kind, and a
link asks the row's capabilities and never compares a kind against a
constant. a kind joins this table with the writer that builds it, which the
registry's generator checks each row's formats against, and each
system names the file of every spelling in its row of mink.catalog.os.
`spelling` lists what `--kind` reads and `linkage` the executables
`--linkage` names, and a refusal of either lists the same.

these are what a link makes. the kinds of file an input can be are the
rows of mink.catalog.kind.

Source: [`src/catalog/output.mach`](../../../src/catalog/output.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Caps`](#caps) | `def` | a set of the capabilities of an output kind |
| [`Kind`](#kind) | `rec` | name:         the kind's spelling in a diagnostic, and an executable's on               `--linkage` spelled:      how `--kind` spells it formats:      the formats whose outputs can be of this kind format_count: how many caps:         the capabilities the kind declares |
| [`Spelled`](#spelled) | `tag` | what `--kind` spells |
| [`Spelling`](#spelling) | `rec` | one spelling `--kind` reads |

| Functions | |
| :--- | :--- |
| [`has`](#has) | whether `k` declares every capability of `c` |
| [`fixed`](#fixed) | whether an output of kind `k` is an image fixed at its linked address: one no loader may place elsewhere and no later link takes |
| [`builds`](#builds) | whether an output of format `f` can be of kind `k` |
| [`spelling`](#spelling-1) | the spelling at `i` of what `--kind` reads: the executables' one spelling, then the rows no linkage completes ascending, none past the last |
| [`linkage`](#linkage) | the executable at `i` of those `--linkage` names, ascending by name, none past the last |
| [`spelled`](#spelled-1) | what `--kind` spells as `text`, refused where it spells no row |
| [`executable`](#executable) | the executable `--linkage` names `name`, refused listing the executables where none has the name |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `UNRESOLVED` | `Caps` | `0x1` | the output may keep strong undefined references, for a later link or the loader to bind |
| `ENTERED` | `Caps` | `0x2` | the output starts at one entry symbol, and is an executable `--linkage` names |
| `EXPORTS` | `Caps` | `0x4` | every definition the output exports is reachable from outside it |
| `KEEPS` | `Caps` | `0x8` | the output keeps every input section, for the link that takes it |
| `IMPORTS` | `Caps` | `0x10` | a loader binds shared libraries into the output, so it may import |
| `PIC` | `Caps` | `0x20` | the loader may place the output at any address, so an address it holds is one the loader relocates |
| `INTERPOSED` | `Caps` | `0x40` | a definition the output exports may be preempted by another image's definition of the same name, as a shared library's may |
| `ENTRY_POINTS` | `Caps` | `0x80` | the output names its own entry points, as a SPIR-V module or a wasm reactor does, rather than starting at one entry symbol |
| `LOADED` | `Caps` | `0x100` | a loader maps the output into another image at run time |
| `ARCHIVED` | `Caps` | `0x200` | the output is an archive of the input objects, which no link resolves |
| `RELOCATABLE` | `Kind` | `Kind{...}` | an object a later link takes as input |
| `STATIC` | `Kind` | `Kind{...}` | an executable at a fixed address that loads no library |
| `DYNAMIC` | `Kind` | `Kind{...}` | an executable at a fixed address whose loader binds libraries into it |
| `PIE` | `Kind` | `Kind{...}` | an executable its loader may place at any address |
| `SHARED` | `Kind` | `Kind{...}` | a library loaded into another image at run time |
| `MODULE` | `Kind` | `Kind{...}` | a module a runtime instantiates rather than a loader maps, as a wasm or a SPIR-V module is, naming its own entry points |
| `ARCHIVE` | `Kind` | `Kind{...}` | a static library, an archive of the input objects in the variant the format's registration archives its objects in |

## Types

### Caps

```mach
pub def Caps: u64
```

a set of the capabilities of an output kind

### Kind

```mach
pub rec Kind {
    name:         str;
    spelled:      str;
    formats:      **Format;
    format_count: usize;
    caps:         Caps;
}
```

name:         the kind's spelling in a diagnostic, and an executable's on
              `--linkage`
spelled:      how `--kind` spells it
formats:      the formats whose outputs can be of this kind
format_count: how many
caps:         the capabilities the kind declares

### Spelled

```mach
pub tag Spelled: u8 {
    executable;
    row: *Kind;
}
```

what `--kind` spells

| Case | Payload | |
| :--- | :--- | :--- |
| `executable` |  | the executables, whose row the target's linkage picks |
| `row` | `*Kind` | this one row |

### Spelling

```mach
pub rec Spelling {
    name:    str;
    spelled: Spelled;
}
```

one spelling `--kind` reads

| Field | Type | |
| :--- | :--- | :--- |
| `name` | `str` | the spelling |
| `spelled` | `Spelled` | what it spells |

## Functions

### has

```mach
pub fun has(k: *Kind, c: Caps) bool
```

whether `k` declares every capability of `c`

| Parameter | |
| :--- | :--- |
| `k` | the output kind |
| `c` | the capabilities asked for |
| **returns** | true when every bit of `c` is among `k`'s capabilities |

### fixed

```mach
pub fun fixed(k: *Kind) bool
```

whether an output of kind `k` is an image fixed at its linked address: one
no loader may place elsewhere and no later link takes

### builds

```mach
pub fun builds(k: *Kind, f: *Format) bool
```

whether an output of format `f` can be of kind `k`

### spelling

```mach
pub fun spelling(i: usize) opt[Spelling]
```

the spelling at `i` of what `--kind` reads: the executables' one spelling,
then the rows no linkage completes ascending, none past the last. a
refusal of the kind lists the same spellings

| Parameter | |
| :--- | :--- |
| `i` | the spelling's place |
| **returns** | the spelling and what it spells, none at or past the count |

### linkage

```mach
pub fun linkage(i: usize) opt[*Kind]
```

the executable at `i` of those `--linkage` names, ascending by name, none
past the last. a refusal of the linkage lists the same names

| Parameter | |
| :--- | :--- |
| `i` | the executable's place |
| **returns** | its row, whose name is the linkage, none at or past the count |

### spelled

```mach
pub fun spelled(text: str) res[Spelled, Fail]
```

what `--kind` spells as `text`, refused where it spells no row

### executable

```mach
pub fun executable(name: str) res[*Kind, Fail]
```

the executable `--linkage` names `name`, refused listing the executables
where none has the name

