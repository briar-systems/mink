[mink](../../../README.md) / [format](../../README.md) / [elf](../README.md) / [neutral](README.md) / **library**

# mink.format.elf.neutral.library

an ELF shared library to the neutral object that describes it

a shared object is to a link the library its DT_SONAME names, none when it
states none, the symbols its dynamic symbol table defines that another image
may bind, and those it leaves undefined for another image to define: each
external, of a visibility the image exports and of a version index other than
VER_NDX_LOCAL, found by its name. a defined symbol's version is the version
definition its .gnu.version entry names, the default unless the entry hides
it, and none for the base version or VER_NDX_GLOBAL. an undefined symbol's is
the needed version whose index the entry holds, and none for VER_NDX_LOCAL or
VER_NDX_GLOBAL. the libraries its DT_NEEDED entries name are its
dependencies. a shared object holds one dynamic section and at most one
dynamic symbol table, version table, version definition section and version
requirement section, and two of one are refused, as is a defined symbol's
version index that names no definition. its symbols and versions are read
through its section headers. the object holds the image the file is as well,
as image.mach states it, and a link takes only the library.

Source: [`src/format/elf/neutral/library.mach`](../../../../../src/format/elf/neutral/library.mach)

Uses types from [`mink.catalog.kind`](../../../catalog/kind.md).

| Functions | |
| :--- | :--- |
| [`to_neutral`](#to_neutral) | add the library the shared object `m` of kind `k` describes to `o`, which holds nothing yet |

---

## Functions

### to_neutral

```mach
pub fun to_neutral(m: *Elf, k: *mink.catalog.kind.Kind, o: *Object) err[Fail]
```

add the library the shared object `m` of kind `k` describes to `o`, which
holds nothing yet. a refusal leaves `o` as it was

