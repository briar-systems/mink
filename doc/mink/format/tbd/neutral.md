[mink](../../README.md) / [format](../README.md) / [tbd](README.md) / **neutral**

# mink.format.tbd.neutral

a text stub to the neutral object of the library it describes

the stub's first document is the library, and the conversion takes the
lists of its sections whose targets name the architecture: the link's,
where the object states one, else the one the document's targets name, and
the platform of the link's environment, where the object states one. a
stub whose targets of the architecture name no such platform is refused,
naming the ones they do. a target names an architecture by its Mach-O name,
which the rows below code as Mach-O codes it, so the architecture catalog
finds the row, and a platform by its spelling, which the rows below code as
LC_BUILD_VERSION does. the symbols
of the exports and re-exports are the library's, each once, and each
library it re-exports is a dependency that re-exports. a re-exported
library another document of the stub describes is followed, its symbols
offered as the first library's own, as an image binds them through the
library it loads, and a re-export that leads back to a document on its way
is refused. a re-exported library no document describes is recorded for
the link to follow to the input that describes it. a library's undefined
symbols are what it needs, not what it offers, and are passed over. the
listed `$ld$` names restate what the library exports to the link's platform
and oldest version, which the object's target states.

Source: [`src/format/tbd/neutral.mach`](../../../../src/format/tbd/neutral.mach)

| Functions | |
| :--- | :--- |
| [`to_neutral`](#to_neutral) | add the library the stub `t` describes to `o`, which holds nothing yet |
| [`stated`](#stated) | what the stub states in the fields Mach-O codes an architecture by: the one architecture the first document's targets name, none for a stub of several or of none a row spells |

---

## Functions

### to_neutral

```mach
pub fun to_neutral(t: *Tbd, o: *Object) err[Fail]
```

add the library the stub `t` describes to `o`, which holds nothing yet. a
refusal leaves `o` as it was

### stated

```mach
pub fun stated(t: *Tbd) opt[Stated]
```

what the stub states in the fields Mach-O codes an architecture by: the
one architecture the first document's targets name, none for a stub of
several or of none a row spells

