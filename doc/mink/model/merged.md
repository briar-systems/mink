[mink](../README.md) / [model](README.md) / **merged**

# mink.model.merged

the copies of a merged definition

a merged definition is one every object needing it holds a copy of, a link
keeping one. a copy is a group whose signature is the definition's name, the
separator and the copy's identity in sixteen lowercase hex digits, and that
defines the name. the identity names what the definition was made from and
the settings that change what it computes, so copies of one name and one
identity share a signature, and a link keeps the first in link order and
drops the others. copies of one name and different identities are different
groups that both define the name, a duplicate definition every format
refuses. on Mach-O, which has no groups, a copy is
a weak definition starting an atom, and the mink note carries its identity.

an identity has three parts, so a refusal can say which differed: its high
32 bits name the source the copy was made from, the next 16 the float
relaxations it was compiled under and the low 16 the instruction set it may
use. copies that differ in source were made from different sources. copies
of one source that differ in the other two were compiled with different
settings, which change what the code computes or where it runs, so they
are no more one definition than copies of two sources, and rebuilding both
with the same settings is the remedy. a producer whose copies hold no such
setting states zero in its part. a linker of the format reads the signature
whole and refuses either difference as a duplicate definition.

the identity is not an authentication: an object made by hand that copies a
real identity onto other code is merged as one of the copies.

Source: [`src/model/merged.mach`](../../../src/model/merged.mach)

| Functions | |
| :--- | :--- |
| [`identity_of`](#identity_of) | the identity a group signed `signature` gives the copy of `name` it holds, none when the signature is not a copy signature of `name` |
| [`name_of`](#name_of) | the name a copy signature `signature` signs for, none for a signature of another form |
| [`compose`](#compose) | the identity of a copy made from source `source`, compiled under the float relaxations `floats` for the instruction set `isa` |
| [`source_of`](#source_of) | the source part of an identity |
| [`floats_of`](#floats_of) | the float relaxations part of an identity |
| [`isa_of`](#isa_of) | the instruction set part of an identity |
| [`mismatch`](#mismatch) | why copies of one name with the identities `a` and `b`, which differ, are not one definition, and what to do about it, `{}` standing for the name |
| [`signature`](#signature) | write the copy signature of `name` for `identity` to `out`, which holds `name.len + EXTRA` bytes |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `SEPARATOR` | `u8` | `'%'` | the byte between a copy's name and its identity, in no name the mach compiler mangles |
| `DIGITS` | `usize` | `16` | the hex digits of an identity |
| `EXTRA` | `usize` | `17` | the bytes a copy signature holds past its name |

## Functions

### identity_of

```mach
pub fun identity_of(signature: View, name: View) opt[u64]
```

the identity a group signed `signature` gives the copy of `name` it holds,
none when the signature is not a copy signature of `name`

### name_of

```mach
pub fun name_of(signature: View) opt[View]
```

the name a copy signature `signature` signs for, none for a signature of
another form

### compose

```mach
pub fun compose(source: u32, floats: u16, isa: u16) u64
```

the identity of a copy made from source `source`, compiled under the float
relaxations `floats` for the instruction set `isa`

### source_of

```mach
pub fun source_of(identity: u64) u32
```

the source part of an identity

### floats_of

```mach
pub fun floats_of(identity: u64) u16
```

the float relaxations part of an identity

### isa_of

```mach
pub fun isa_of(identity: u64) u16
```

the instruction set part of an identity

### mismatch

```mach
pub fun mismatch(a: u64, b: u64) str
```

why copies of one name with the identities `a` and `b`, which differ, are
not one definition, and what to do about it, `{}` standing for the name

### signature

```mach
pub fun signature(name: View, identity: u64, out: *u8)
```

write the copy signature of `name` for `identity` to `out`, which holds
`name.len + EXTRA` bytes

