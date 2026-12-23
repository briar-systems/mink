[mink](../../../README.md) / [format](../../README.md) / [macho](../README.md) / [neutral](README.md) / **neutral**

# mink.format.macho.neutral.neutral

the Mach-O model to and from the neutral object

to_neutral reads a relocatable Mach-O model into a neutral object through
the naming rows and the relocation set of the file's architecture. what the
neutral model has no field for travels in the object's facts, keyed by
Mach-O, so the conversion back states what the file stated. from_neutral
builds the Mach-O model of a neutral object, one segment of every section,
its symbol and string tables and its load commands, for the writer to lay
out.

a section is named `segment,section`, its kind read from its type, name
and flags, and its segment comes back from its name, or for a section that
states none, from the layout class its flags and roles place it in. under
MH_SUBSECTIONS_VIA_SYMBOLS every symbol starts an atom, a section is split
for garbage collection, a symbol's size runs to the next symbol of its
section, and a relocation that names a section resolves to the atom that
holds its target. without the flag a section is one atom and such a
relocation names a symbol standing for the section, which the conversion
makes and the writer puts back as the section. the neutral symbols are the
symbol table's entries in order, and a symbol the format has no entry for,
a section's stand-in or a label with no name, is written as the section it
lies in, except as a side of a difference, which takes a linker-private
symbol. a SUBTRACTOR record and the UNSIGNED record after it are one
difference relocation, an ADDEND record is the addend of the record after
it, and a SIGNED_n record keeps the bytes after its field in its addend.

a section of thread-local variable descriptors folds into its variables:
each symbol naming a descriptor becomes a thread-local symbol at the place
the descriptor's offset word names, and the descriptors and their
relocations, which bind the loader's accessor, are no part of the object.
the conversion back makes a descriptor for each thread-local symbol the
object places, the symbol naming it and its offset word naming the
variable's place by its section.

Source: [`src/format/macho/neutral/neutral.mach`](../../../../../src/format/macho/neutral/neutral.mach)

Uses types from [`mink.model.symbol`](../../../model/symbol.md), [`mink.model.target`](../../../model/target.md).

| Type | | |
| :--- | :--- | :--- |
| [`Cpu`](#cpu) | `rec` | the cputype and cpusubtype a mach header states |

| Functions | |
| :--- | :--- |
| [`pack_version`](#pack_version) | the version `v` as LC_BUILD_VERSION packs it, xxxx.yy.zz in nibbles |
| [`platform_of`](#platform_of) | the Mach-O platform code of `e`, none when it has none |
| [`to_neutral`](#to_neutral) | add what the model holds to `o`, which holds nothing yet, its relocations read through the rows of `rows` |
| [`name16`](#name16) | copy a name of `n` bytes into a sixteen byte field, refusing a longer one |
| [`shape_of`](#shape_of) | the width and byte order of a file for `ar`, refused for an architecture with no address width |
| [`cpu_of`](#cpu_of) | the cputype and cpusubtype of a file for `ar`: the architecture's Mach-O code, with the capability bits `caps` no trait row maps and those the traits `ts` map |
| [`from_neutral`](#from_neutral) | the model of `o` for the target `t`, laid out by the writer, its relocations written through the rows of `rows` and the records `o` states lowered into it in the encodings `lowering` names |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `WRITTEN_VISIBILITY` | `mink.model.symbol.Visibilities` | `symbol.Visibilities{...}` | what Mach-O makes of a symbol's visibility, which its registration names: an external symbol is exported unless N_PEXT marks it a private external, as a hidden one is, and dyld coalesces a weak definition across images, so nothing withholds preemption and Mach-O carries no protected visibility (Mach-O nlist, n_type) |
| `LOWERING` | `Lowering` | `Lowering{...}` | the encodings Mach-O writes a neutral object's records in, which its registration names |

## Types

### Cpu

```mach
pub rec Cpu {
    cputype:    u32;
    cpusubtype: u32;
}
```

the cputype and cpusubtype a mach header states

## Functions

### pack_version

```mach
pub fun pack_version(v: Version) u32
```

the version `v` as LC_BUILD_VERSION packs it, xxxx.yy.zz in nibbles

### platform_of

```mach
pub fun platform_of(e: *Env) opt[u32]
```

the Mach-O platform code of `e`, none when it has none

### to_neutral

```mach
pub fun to_neutral(m: *MachO, rows: *Registry, o: *Object) err[Fail]
```

add what the model holds to `o`, which holds nothing yet, its relocations
read through the rows of `rows`. the conversion builds a blank object and
commits it to `o` once it succeeds, so a refusal leaves `o` as it was

### name16

```mach
pub fun name16(out: *u8, p: *u8, n: usize) err[Fail]
```

copy a name of `n` bytes into a sixteen byte field, refusing a longer one

### shape_of

```mach
pub fun shape_of(ar: *Arch) res[Shape, Fail]
```

the width and byte order of a file for `ar`, refused for an architecture
with no address width

### cpu_of

```mach
pub fun cpu_of(ar: *Arch, ts: *Vector[Trait], caps: u32) res[Cpu, Fail]
```

the cputype and cpusubtype of a file for `ar`: the architecture's Mach-O
code, with the capability bits `caps` no trait row maps and those the
traits `ts` map

### from_neutral

```mach
pub fun from_neutral(a: *std.allocator.Allocator, rows: *Registry, o: *Object, t: *mink.model.target.Target, lowering: opt[*Lowering]) res[MachO, Fail]
```

the model of `o` for the target `t`, laid out by the writer, its
relocations written through the rows of `rows` and the records `o` states
lowered into it in the encodings `lowering` names. `o` stays as it was

