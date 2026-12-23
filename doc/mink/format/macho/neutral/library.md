[mink](../../../README.md) / [format](../../README.md) / [macho](../README.md) / [neutral](README.md) / **library**

# mink.format.macho.neutral.library

a Mach-O library to the neutral object that describes it

a dylib, and a text stub of one, is to a link the library its install name
names, at its current and compatibility versions, and the symbols it
exports, each found by its name: a weak definition is weak and a
thread-local variable names thread-local data. a symbol the library
re-exports from another is its own to an image that binds to it, as the
two-level namespace binds through the library the image loads. the
libraries it links against are its dependencies, those it re-exports
marked so. a dylib binary states its install name in LC_ID_DYLIB and its
symbols in its export trie, which is read even where it does not encode
back to its bytes, or with no trie, in the external definitions LC_DYSYMTAB
names in its symbol table. a dylib_use_command states a dependency's kind
in its flags where a load command's cmd does otherwise. the exports' `$ld$`
names (ld) are no symbols: they restate what the library exports to the
link the conversion is for, whose platform and oldest version the object's
target states.

a claim that names a shared library describes the same object with no
file: the library its name names as the install name, which is an absolute
path or one under a loader prefix, at the versions the claim states, or at
zero for both where it states none, which every version of the library
satisfies as the loader compares them, and each symbol the claim provides,
found by its name. the library the system links every program against, as
the host names it, provides the names the system's loader binds through as
well, as dyld's lazy binder and its accessor of thread-local variables. a
claim that names a framework describes the framework's binary in its bundle
in the directory the host installs the system's frameworks in,
`/System/Library/Frameworks/<name>.framework/<name>` on macOS, which the
loader finds there or in its shared cache.

Source: [`src/format/macho/neutral/library.mach`](../../../../../src/format/macho/neutral/library.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Linked`](#linked) | `rec` | how a library is linked against |
| [`Listed`](#listed) | `rec` | a name a library's exports list, held by the object's names |

| Functions | |
| :--- | :--- |
| [`describe`](#describe) | state that `o` describes the library of install name `install` at the versions `v`, before any symbol it defines |
| [`install_named`](#install_named) | refuse a name that is no install name, which a claim must name a library by |
| [`claimed`](#claimed) | fill `o`, an empty object, with the library or the framework the claim `cl` names, for an image the host `h` runs, as describing a claim states |
| [`depends`](#depends) | a library `o` links against, by its install name and its versions, none where the input states none |
| [`stock`](#stock) | offer by `o`, a described library, the symbols `listed` names, as the `$ld$` names among them direct for the link of `t`: the library's own identity restated, symbols withheld, added, marked weak or found in another library |
| [`offer`](#offer) | a symbol the library `o` describes offers by the name `name`, weak where it is a weak definition and thread-local data where `thread` says |
| [`arch_of`](#arch_of) | the architecture a mach header of `cputype` and `cpusubtype` names |
| [`to_neutral`](#to_neutral) | add the library the dylib `m` describes to `o`, which holds nothing yet |

---

## Types

### Linked

```mach
pub rec Linked {
    reexports: bool;
    weak:      bool;
    upward:    bool;
    delayed:   bool;
}
```

how a library is linked against

| Field | Type | |
| :--- | :--- | :--- |
| `reexports` | `bool` | it is re-exported |
| `weak` | `bool` | it may be missing at load |
| `upward` | `bool` | it depends on the object in turn |
| `delayed` | `bool` | its initializers run at the first call into it |

### Listed

```mach
pub rec Listed {
    name:   Id[Name];
    weak:   bool;
    thread: bool;
    own:    bool;
}
```

a name a library's exports list, held by the object's names

| Field | Type | |
| :--- | :--- | :--- |
| `name` | `Id[Name]` | the name |
| `weak` | `bool` | it is a weak definition |
| `thread` | `bool` | it is a thread-local variable |
| `own` | `bool` | the library itself lists it, rather than one it re-exports whole |

## Functions

### describe

```mach
pub fun describe(o: *Object, install: Bytes, v: Versions) err[Fail]
```

state that `o` describes the library of install name `install` at the
versions `v`, before any symbol it defines

### install_named

```mach
pub fun install_named(name: View) err[Fail]
```

refuse a name that is no install name, which a claim must name a library by

### claimed

```mach
pub fun claimed(o: *Object, cl: *Claim, h: *Host) err[Fail]
```

fill `o`, an empty object, with the library or the framework the claim `cl`
names, for an image the host `h` runs, as describing a claim states. a
library's name that is no install name is refused, as is a framework's that
is no bundle's

### depends

```mach
pub fun depends(o: *Object, install: Bytes, v: opt[Versions], how: Linked) err[Fail]
```

a library `o` links against, by its install name and its versions, none
where the input states none

### stock

```mach
pub fun stock(o: *Object, listed: *Vector[Listed], t: *Target) err[Fail]
```

offer by `o`, a described library, the symbols `listed` names, as the
`$ld$` names among them direct for the link of `t`: the library's own
identity restated, symbols withheld, added, marked weak or found in another
library. each symbol is offered once

| Parameter | |
| :--- | :--- |
| `o` | a described library object with no symbols |
| `listed` | the names its exports list |
| `t` | the target of the link the conversion is for |
| **returns** | ok, or the refusal of a directive or of the object |

### offer

```mach
pub fun offer(o: *Object, name: Id[Name], weak: bool, thread: bool) err[Fail]
```

a symbol the library `o` describes offers by the name `name`, weak where
it is a weak definition and thread-local data where `thread` says

### arch_of

```mach
pub fun arch_of(cputype: u32, cpusubtype: u32) res[*Arch, Fail]
```

the architecture a mach header of `cputype` and `cpusubtype` names

### to_neutral

```mach
pub fun to_neutral(m: *MachO, o: *Object) err[Fail]
```

add the library the dylib `m` describes to `o`, which holds nothing yet. a
refusal leaves `o` as it was

