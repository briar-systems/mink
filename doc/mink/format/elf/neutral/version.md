[mink](../../../README.md) / [format](../../README.md) / [elf](../README.md) / [neutral](README.md) / **version**

# mink.format.elf.neutral.version

a symbol's version as a relocatable ELF object states it

an assembler writes a symbol version into the symbol's name, as `.symver`
gives it: `name@@VER` defines the default version, `name@VER` defines another
or refers to one. the name ends at its first `@`, so a name that holds one
states a version and a neutral name that holds one has no form here. a
version that is empty or holds an `@`, and a default version on an undefined
symbol, have no form either and are refused. images state versions in their
own sections instead.

Source: [`src/format/elf/neutral/version.mach`](../../../../../src/format/elf/neutral/version.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Named`](#named) | `rec` | name:    the symbol's name without its version version: the version the name states, none for a name that states none |

| Functions | |
| :--- | :--- |
| [`named_in`](#named_in) | the name and version of the ELF symbol name of `len` bytes at `data`, interned in `o` |
| [`name_out`](#name_out) | add the ELF symbol name of `s` of `o` to `t`, its version written into it, refusing a name or version that has no form in a relocatable object |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `SEPARATOR` | `u8` | `'@'` | the byte that starts a version in a symbol's name |

## Types

### Named

```mach
pub rec Named {
    name:    Id[Name];
    version: opt[Version];
}
```

name:    the symbol's name without its version
version: the version the name states, none for a name that states none

## Functions

### named_in

```mach
pub fun named_in(o: *Object, data: *u8, len: usize, defined: bool) res[Named, Fail]
```

the name and version of the ELF symbol name of `len` bytes at `data`,
interned in `o`. `defined` is whether the symbol has a definition

### name_out

```mach
pub fun name_out(a: *std.allocator.Allocator, o: *Object, s: *Symbol, t: *Strtab) res[Id[Name], Fail]
```

add the ELF symbol name of `s` of `o` to `t`, its version written into it,
refusing a name or version that has no form in a relocatable object

