[mink](../README.md) / [model](README.md) / **target**

# mink.model.target

what an object or an image is for: an architecture, the system and
environment it runs under, and the versions it states

a link's options, every object, the synthesizers' context and the image
carry one target. an object read from a file states the architecture its
format codes, and a system or a version only where the file states one, so
a fact the file does not state is absent, never a default.

Source: [`src/model/target.mach`](../../../src/model/target.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Target`](#target) | `rec` | arch:      the architecture sys:       the system it runs on, none for an object that states none env:       the environment of the system, none for a system that has none version:   the oldest system version it runs on, none where none is stated sdk:       the SDK version it was built against, none where none is stated subsystem: the PE subsystem it states, none where it states none |

| Functions | |
| :--- | :--- |
| [`of`](#of) | the target of an architecture alone, as an object a producer builds for it before it states anything else |
| [`subsystem_on`](#subsystem_on) | the PE subsystem an image of `t` on host `h` states: the target's, else the host's default, none where neither states one |

---

## Types

### Target

```mach
pub rec Target {
    arch:      *Arch;
    sys:       opt[*System];
    env:       opt[*Env];
    version:   opt[Version];
    sdk:       opt[Version];
    subsystem: opt[*Subsystem];
}
```

arch:      the architecture
sys:       the system it runs on, none for an object that states none
env:       the environment of the system, none for a system that has none
version:   the oldest system version it runs on, none where none is stated
sdk:       the SDK version it was built against, none where none is stated
subsystem: the PE subsystem it states, none where it states none

## Functions

### of

```mach
pub fun of(a: *Arch) Target
```

the target of an architecture alone, as an object a producer builds for it
before it states anything else

### subsystem_on

```mach
pub fun subsystem_on(t: *Target, h: *Host) opt[*Subsystem]
```

the PE subsystem an image of `t` on host `h` states: the target's, else the
host's default, none where neither states one

