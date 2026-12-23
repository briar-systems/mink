[mink](../../../README.md) / [format](../../README.md) / [coff](../README.md) / [import](README.md) / **import**

# mink.format.coff.import.import

the import members of a Windows import library

a library that lets a program link against a DLL holds two member forms.
a short import object is an anonymous object of version zero: a header, the
symbol name and the DLL name, and for one name type a third name. it is not
a COFF object, so it has a model of its own. a long member is an ordinary
COFF object whose `.idata$` sections hold the import tables of one symbol or
of the DLL, and is told by those sections.

the model keeps every header field as written, a reserved bit or an unnamed
code included, and the bytes after the strings, so writing a model gives back
the bytes it was read from. what a name type means is a row of the rules
below, read by its code.

Source: [`src/format/coff/import/import.mach`](../../../../../src/format/coff/import/import.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Import`](#import) | `rec` | a short import object |
| [`TypeRule`](#typerule) | `rec` | what a short import object of an import type defines besides its pointer, the symbol that names its import address table slot under the pointer prefix |
| [`NameRule`](#namerule) | `rec` | how a name type derives the name the DLL exports from the symbol name |
| [`Spelled`](#spelled) | `rec` | a name an ARM64EC import spells as two parts, the second empty unless a tag was dropped between them |
| [`Export`](#export) | `rec` | an export of a DLL, as an import library lists it |

| Functions | |
| :--- | :--- |
| [`dnit`](#dnit) | give back the bytes the model owns, reporting a refusal |
| [`bytes`](#bytes) | the bytes of `h` |
| [`kind`](#kind) | the import type code, a row of IMPORT_TYPE when it is a known one |
| [`name_type`](#name_type) | the name type code, a row of IMPORT_NAME when it is a known one |
| [`is_short`](#is_short) | whether an anonymous object header of `version` is a short import object and not a bigobj |
| [`type_of`](#type_of) | the rule of import type `code`, none for a code the specification does not name |
| [`rule_of`](#rule_of) | the rule of name type `code`, none for a code the specification does not name |
| [`imported_name`](#imported_name) | the name the DLL exports `i` by, none for an import by ordinal |
| [`mangles`](#mangles) | whether the import objects of `machine` mangle their names for ARM64EC, as ARM64EC and the ARM64X hybrid do |
| [`ec_demangled`](#ec_demangled) | the name an ARM64EC symbol `name` stands for: without its leading code mark, or a C++ name without the tag that marks its ARM64EC code |
| [`defines`](#defines) | whether an import of `machine` and the import type `rule` defines its symbol name the way `way` |
| [`spell`](#spell) | append to `out` the symbol that defines `name`, the symbol name of an import of `machine`, the way `way` |
| [`read`](#read) | the short import object `in` holds |
| [`write`](#write) | the model written as it was read |
| [`init`](#init) | the short import object of `e` for `dll`, whose names it borrows |
| [`hollow`](#hollow) | whether `b` holds a NUL byte |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `TYPE_COUNT` | `usize` | `3` | how many import types there are |
| `TYPES` | `[TYPE_COUNT]TypeRule` | `[TYPE_COUNT]TypeRule{...}` | indexed by code |
| `RULE_COUNT` | `usize` | `5` | how many import name types there are |
| `RULES` | `[RULE_COUNT]NameRule` | `[RULE_COUNT]NameRule{...}` | indexed by code |
| `POINTER` | `u8` | `0` | the ways an import defines a symbol name: the pointer to its slot, the name, and on ARM64EC the auxiliary pointer and the name in its ARM64EC form |
| `NAME` | `u8` | `1` | the symbol name itself |
| `AUXILIARY` | `u8` | `2` | the auxiliary pointer of an ARM64EC code import |
| `NATIVE` | `u8` | `3` | the name of an ARM64EC code import in its ARM64EC form |
| `WAY_COUNT` | `u8` | `4` | how many ways there are |

## Types

### Import

```mach
pub rec Import {
    version:   u16;
    machine:   u16;
    timestamp: u32;
    size:      u32;
    hint:      u16;
    bits:      u16;
    symbol:    Held;
    dll:       Held;
    export_as: opt[Held];
    rest:      Held;
    store:     Store;
}
```

a short import object

| Field | Type | |
| :--- | :--- | :--- |
| `version` | `u16` | the header version, below the first bigobj version |
| `machine` | `u16` | the machine type as written |
| `timestamp` | `u32` | the time stamp as written |
| `size` | `u32` | SizeOfData as written, the bytes the strings lie in |
| `hint` | `u16` | the ordinal for an import by ordinal, the hint otherwise |
| `bits` | `u16` | the type and name type fields with the reserved bits between |
| `symbol` | `Held` | the symbol name, without its NUL |
| `dll` | `Held` | the name of the DLL, without its NUL |
| `export_as` | `opt[Held]` | the third name, for the name type that takes one |
| `rest` | `Held` | every byte after the strings, the rest of SizeOfData and anything beyond it |
| `store` | `Store` | the bytes the model owns |

### TypeRule

```mach
pub rec TypeRule {
    code:  *Constant;
    named: bool;
    thunk: bool;
}
```

what a short import object of an import type defines besides its pointer,
the symbol that names its import address table slot under the pointer
prefix

| Field | Type | |
| :--- | :--- | :--- |
| `code` | `*Constant` | the import type |
| `named` | `bool` | the symbol name itself is defined too |
| `thunk` | `bool` | the symbol name names code that jumps through the slot, rather than the slot a second time |

### NameRule

```mach
pub rec NameRule {
    code:       *Constant;
    named:      bool;
    prefixed:   bool;
    undecorate: bool;
    extra:      bool;
}
```

how a name type derives the name the DLL exports from the symbol name

| Field | Type | |
| :--- | :--- | :--- |
| `code` | `*Constant` | the name type |
| `named` | `bool` | whether the DLL exports the symbol by a name at all |
| `prefixed` | `bool` | whether a leading prefix character is dropped |
| `undecorate` | `bool` | whether the name is cut at the first decoration character |
| `extra` | `bool` | whether the name is a third string of the object |

### Spelled

```mach
pub rec Spelled {
    first:  Bytes;
    second: Bytes;
}
```

a name an ARM64EC import spells as two parts, the second empty unless a
tag was dropped between them

### Export

```mach
pub rec Export {
    name:      Bytes;
    ordinal:   u16;
    kind:      u16;
    name_type: u16;
    export_as: opt[Bytes];
}
```

an export of a DLL, as an import library lists it

| Field | Type | |
| :--- | :--- | :--- |
| `name` | `Bytes` | the symbol name an importer spells |
| `ordinal` | `u16` | the export ordinal, which is the hint of an import by name |
| `kind` | `u16` | the import type code |
| `name_type` | `u16` | the name type code |
| `export_as` | `opt[Bytes]` | the name the DLL exports, for the name type that takes one |

## Functions

### dnit

```mach
pub fun dnit(i: *Import) err[Fail]
```

give back the bytes the model owns, reporting a refusal

### bytes

```mach
pub fun bytes(i: *Import, h: *Held) Bytes
```

the bytes of `h`

### kind

```mach
pub fun kind(i: *Import) u64
```

the import type code, a row of IMPORT_TYPE when it is a known one

### name_type

```mach
pub fun name_type(i: *Import) u64
```

the name type code, a row of IMPORT_NAME when it is a known one

### is_short

```mach
pub fun is_short(version: u64) bool
```

whether an anonymous object header of `version` is a short import object
and not a bigobj

### type_of

```mach
pub fun type_of(code: u64) opt[*TypeRule]
```

the rule of import type `code`, none for a code the specification does not
name

### rule_of

```mach
pub fun rule_of(code: u64) opt[*NameRule]
```

the rule of name type `code`, none for a code the specification does not name

### imported_name

```mach
pub fun imported_name(i: *Import) res[opt[Bytes], Fail]
```

the name the DLL exports `i` by, none for an import by ordinal. the name is
a part of the symbol name or the third name, so nothing is copied

### mangles

```mach
pub fun mangles(machine: u64) bool
```

whether the import objects of `machine` mangle their names for ARM64EC,
as ARM64EC and the ARM64X hybrid do

### ec_demangled

```mach
pub fun ec_demangled(name: Bytes) Spelled
```

the name an ARM64EC symbol `name` stands for: without its leading code mark,
or a C++ name without the tag that marks its ARM64EC code. any other name,
and a C++ name with no tag, stands for itself

### defines

```mach
pub fun defines(machine: u64, rule: *TypeRule, way: u8) bool
```

whether an import of `machine` and the import type `rule` defines its symbol
name the way `way`

### spell

```mach
pub fun spell(machine: u64, name: Bytes, way: u8, out: *Sink) err[Fail]
```

append to `out` the symbol that defines `name`, the symbol name of an import
of `machine`, the way `way`. an ARM64EC import's pointer, name and auxiliary
pointer are of the name without its ARM64EC mark, which an x64 caller reaches
the import through, and its native name is the marked one, which a native
caller reaches it through ("ARM64EC function name decoration", overview of
ARM64EC ABI conventions)

### read

```mach
pub fun read(a: *std.allocator.Allocator, in: *Input) res[Import, Fail]
```

the short import object `in` holds. the model borrows its names from `in`

### write

```mach
pub fun write(a: *std.allocator.Allocator, i: *Import) res[Sink, Fail]
```

the model written as it was read

### init

```mach
pub fun init(a: *std.allocator.Allocator, machine: u16, dll: Bytes, e: *Export) res[Import, Fail]
```

the short import object of `e` for `dll`, whose names it borrows

### hollow

```mach
pub fun hollow(b: Bytes) bool
```

whether `b` holds a NUL byte

