[mink](../../../README.md) / [format](../../README.md) / [coff](../README.md) / [neutral](README.md) / **library**

# mink.format.coff.neutral.library

a short import object to and from the neutral object

a short import object is the interface of one export of a DLL, so its
neutral form is an object describing a library: the DLL by its name, and the
symbols the import type defines, as import.TYPES rows them. the pointer, the
symbol name under the pointer prefix, names the import address table slot,
and a type that defines the symbol name too names by it code jumping through
the slot or the slot again. every symbol states how the loader finds the
export: by its ordinal for an import by ordinal, and otherwise by the name
its name type derives and its hint. an ARM64EC import defines its pointer
and name without the ARM64EC mark, which x64 code reaches it through, and
for code also the auxiliary pointer and the name in its ARM64EC form, which
native code reaches it through. an ARM64X import, of a hybrid of two
architectures, is refused, as is writing an ARM64EC import back.

describe makes the same object of a claim that names a DLL, with no file:
the DLL by the claim's name as written, and for each symbol the claim
provides the symbols an import of it by name with a hint of zero defines,
which sends the loader to the DLL's export name table. a function, and a
symbol of no stated sort, take the code import type, which defines the
symbol name and its pointer, so a call and a load through the pointer reach
it alike, and a variable the data type, which defines the pointer alone, as
imported data is reached only through it. a DLL import states no version,
so the versions a claim may state are not read.

from_neutral writes such an object back: the import type the symbols state,
the plain name type when the export name is the symbol name and the export
as name type when it is any other, and the ordinal or the hint in the one
field the header has for them.

Source: [`src/format/coff/neutral/library.mach`](../../../../../src/format/coff/neutral/library.mach)

| Functions | |
| :--- | :--- |
| [`to_neutral`](#to_neutral) | add the library the short import object `i` describes to `o`, which holds nothing yet |
| [`named`](#named) | accept the name a claim names a DLL by, which the loader searches for as written |
| [`describe`](#describe) | fill `o`, an empty object of the stub kind, with the DLL the claim `cl` names and each symbol it provides, as describe states |
| [`from_neutral`](#from_neutral) | the short import object of the library object `o` for the target `t` |

---

## Functions

### to_neutral

```mach
pub fun to_neutral(i: *Import, o: *Object) err[Fail]
```

add the library the short import object `i` describes to `o`, which holds
nothing yet. a refusal leaves `o` as it was

### named

```mach
pub fun named(name: View) err[Fail]
```

accept the name a claim names a DLL by, which the loader searches for as
written

### describe

```mach
pub fun describe(o: *Object, cl: *Claim, h: *Host) err[Fail]
```

fill `o`, an empty object of the stub kind, with the DLL the claim `cl`
names and each symbol it provides, as describe states. a framework, which
PE has none of, is refused. a refusal leaves `o` to its caller to release

### from_neutral

```mach
pub fun from_neutral(a: *std.allocator.Allocator, o: *Object, lib: Library, t: *Target) res[Import, Fail]
```

the short import object of the library object `o` for the target `t`. its
names are its own, and `o` stays as it was

