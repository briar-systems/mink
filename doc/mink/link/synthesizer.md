[mink](../README.md) / [link](README.md) / **synthesizer**

# mink.link.synthesizer

the contract of a synthesizer, the one way the link makes an input itself

a synthesizer is a row in a table. it reads the link so far through a
context and either makes one more neutral object or declines. what it makes
is appended to the input set as an ordinary input, owned by the set from
then on, so resolution and garbage collection treat its definitions like any
other object's. declining appends nothing. a refusal or a malformed result
is a failure, never a declined synthesizer. a synthesizer applies from the
capabilities of the architecture and the output kind, never from which
format or architecture it is.

a row declares the stage it runs at, one of the stages below, so one table
covers every moment the link makes inputs. the synthesize phase runs
the rows of a stage at that stage's moment, in table order, and an input a
stage makes after resolution is resolved without resolving again the inputs
already bound.

Source: [`src/link/synthesizer.mach`](../../../src/link/synthesizer.mach)

Uses types from [`mink.catalog.arch`](../catalog/arch.md).

| Type | | |
| :--- | :--- | :--- |
| [`Stage`](#stage) | `rec` | a moment of the link at which synthesizers run |
| [`Context`](#context) | `rec` | what a synthesizer reads of the link so far, which it does not change |
| [`Row`](#row) | `rec` | one synthesizer |

| Functions | |
| :--- | :--- |
| [`applies`](#applies) | whether a synthesizer applies to a link |
| [`apply`](#apply) | run each of the `count` rows at `rows` that declares `stage` and applies, in order, appending what it makes to the context's inputs |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `BEFORE_RESOLVE` | `Stage` | `Stage{...}` | before resolve, whose inputs resolve with the rest |
| `AFTER_RESOLVE` | `Stage` | `Stage{...}` | once resolve has bound the names, whose inputs collection still weighs |
| `AFTER_COLLECT` | `Stage` | `Stage{...}` | once collection has settled what the image keeps, whose inputs it keeps |

## Types

### Stage

```mach
pub rec Stage {
    name:     str;
    resolves: bool;
    keeps:    bool;
}
```

a moment of the link at which synthesizers run

| Field | Type | |
| :--- | :--- | :--- |
| `name` | `str` | the moment, for a diagnostic |
| `resolves` | `bool` | what the stage makes is resolved once the stage ends, since resolution has already run. a stage before resolution leaves it to the resolve phase |
| `keeps` | `bool` | what the stage makes survives garbage collection whole, since collection has already run |

### Context

```mach
pub rec Context {
    inputs:   *Inputs;
    names:    *Interner;
    settled:  *Settled;
    resolved: *Resolved;
    live:     *Live;
    kind:     *Kind;
    target:   *Target;
    host:     *Host;
    base:     u64;
    pair:     *Pair;
    options:  *Options;
    commons:  str;
    stack:    opt[u64];
}
```

what a synthesizer reads of the link so far, which it does not change

| Field | Type | |
| :--- | :--- | :--- |
| `inputs` | `*Inputs` | the inputs so far, those earlier synthesizers made included |
| `names` | `*Interner` | the link's names, shared by every input |
| `settled` | `*Settled` | the settled facts |
| `resolved` | `*Resolved` | what resolution answered, nil at the stages before it |
| `live` | `*Live` | what survived garbage collection, nil at the stages before it |
| `kind` | `*Kind` | the output kind |
| `target` | `*Target` | what the image is for |
| `host` | `*Host` | what the system says for the architecture |
| `base` | `u64` | the address the image is laid out from |
| `pair` | `*Pair` | what the output format states for the architecture |
| `options` | `*Options` | what the caller stated of the link |
| `commons` | `str` | the output section the format allocates common blocks in, its layout's, empty for a format that lays no image out |
| `stack` | `opt[u64]` | the size of the stack the image holds as a section of its own, none where it holds none or the link states no size |

### Row

```mach
pub rec Row {
    name:       str;
    stage:      *Stage;
    needs:      mink.catalog.arch.Caps;
    kinds:      **Kind;
    kind_count: usize;
    make:       fun(*Context, *Object) res[bool, Fail];
}
```

one synthesizer

| Field | Type | |
| :--- | :--- | :--- |
| `name` | `str` | what it makes, which names the input and any failure |
| `stage` | `*Stage` | the moment it runs at |
| `needs` | `mink.catalog.arch.Caps` | the architecture capabilities it needs to apply |
| `kinds` | `**Kind` | the output kinds it applies to |
| `kind_count` | `usize` | how many |
| `make` | `fun(*Context, *Object) res[bool, Fail]` | fill the empty object with what the link needs, true when it made something and false when it declines |

## Functions

### applies

```mach
pub fun applies(r: *Row, c: *Context) bool
```

whether a synthesizer applies to a link

| Parameter | |
| :--- | :--- |
| `r` | the synthesizer |
| `c` | the link so far |
| **returns** | true when the architecture has what it needs and the output kind is one it applies to |

### apply

```mach
pub fun apply(c: *Context, rows: **Row, count: usize, stage: *Stage) res[Appended, Fail]
```

run each of the `count` rows at `rows` that declares `stage` and applies, in
order, appending what it makes to the context's inputs

| Parameter | |
| :--- | :--- |
| `c` | the link so far |
| `rows` | the synthesizers |
| `count` | how many |
| `stage` | the moment the link has reached |
| **returns** | the inputs appended |

