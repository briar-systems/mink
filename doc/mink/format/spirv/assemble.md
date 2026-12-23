[mink](../../README.md) / [format](../README.md) / [spirv](README.md) / **assemble**

# mink.format.spirv.assemble

a SPIR-V module assembled from runs of instruction words

what a module states outside its sections comes first, as its logical
layout puts it: the capabilities and extensions the caller states, then
each run of instructions in the order given, and the memory model
instruction, written from the addressing and memory models the caller
states, before the first instruction of a block after its own. the
decoration of each id that carries a section's exclusion is written last in
the annotations block, before the first instruction of a block after it,
and the extension that enables it below the version it is core in after
the caller's extensions. the caller states all of those, so a run holding a
capability, an extension, a memory model instruction or an exclusion
decoration of its own is refused. a module built from one
neutral object and a module a link writes are both assembled here, each
arranging its runs by the block that `rank_of` says they open.

Source: [`src/format/spirv/assemble.mach`](../../../../src/format/spirv/assemble.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Assembler`](#assembler) | `rec` | m:          the module the instructions are appended to, borrowed addressing: the addressing model word the memory model instruction holds memory:     the memory model word it holds begun:      whether a run has been appended modelled:   whether the memory model instruction is written yet entries:    how many entry points the runs hold carriers:   the ids whose decorations carry the exclusions, borrowed decorated:  whether those decorations are written yet |

| Functions | |
| :--- | :--- |
| [`make`](#make) | an assembler that appends to `m`, nothing appended yet |
| [`capability`](#capability) | append the capability `value`, refused once a run is appended |
| [`extension`](#extension) | append the extension named `name`, refused once a run is appended |
| [`excluding`](#excluding) | append the extension the exclusion decorations need in a module of `version`, when it carries any and the decoration is not core in it, refused once a run is appended |
| [`run`](#run) | append the instructions of the run of `n` words at `words`, each led by its word count and opcode, the memory model instruction before the first of a block after its own |
| [`finish`](#finish) | append the memory model instruction and the exclusion decorations when no run held a later block |
| [`word_at`](#word_at) | the `i`th word of the little endian words `c` |
| [`rank_of`](#rank_of) | the rank of the block the little endian words `c` open, by their first instruction that is no line instruction, zero for words of none |

---

## Types

### Assembler

```mach
pub rec Assembler {
    m:          *Module;
    addressing: u32;
    memory:     u32;
    begun:      bool;
    modelled:   bool;
    entries:    usize;
    carriers:   *Vector[u32];
    decorated:  bool;
}
```

m:          the module the instructions are appended to, borrowed
addressing: the addressing model word the memory model instruction holds
memory:     the memory model word it holds
begun:      whether a run has been appended
modelled:   whether the memory model instruction is written yet
entries:    how many entry points the runs hold
carriers:   the ids whose decorations carry the exclusions, borrowed
decorated:  whether those decorations are written yet

## Functions

### make

```mach
pub fun make(m: *Module, addressing: u32, memory: u32, carriers: *Vector[u32]) Assembler
```

an assembler that appends to `m`, nothing appended yet

| Parameter | |
| :--- | :--- |
| `m` | the module the instructions are appended to, borrowed |
| `addressing` | the addressing model word the memory model instruction holds |
| `memory` | the memory model word it holds |
| `carriers` | the ids whose decorations carry the exclusions, borrowed |
| **returns** | the assembler |

### capability

```mach
pub fun capability(s: *Assembler, value: u32) err[Fail]
```

append the capability `value`, refused once a run is appended

### extension

```mach
pub fun extension(s: *Assembler, name: Bytes) err[Fail]
```

append the extension named `name`, refused once a run is appended

### excluding

```mach
pub fun excluding(s: *Assembler, version: u32) err[Fail]
```

append the extension the exclusion decorations need in a module of
`version`, when it carries any and the decoration is not core in it,
refused once a run is appended

### run

```mach
pub fun run(s: *Assembler, words: *u32, n: usize) err[Fail]
```

append the instructions of the run of `n` words at `words`, each led by its
word count and opcode, the memory model instruction before the first of a
block after its own. a refusal names the offset in the run

### finish

```mach
pub fun finish(s: *Assembler) err[Fail]
```

append the memory model instruction and the exclusion decorations when no
run held a later block

### word_at

```mach
pub fun word_at(c: Bytes, i: usize) u32
```

the `i`th word of the little endian words `c`

### rank_of

```mach
pub fun rank_of(c: Bytes) u8
```

the rank of the block the little endian words `c` open, by their first
instruction that is no line instruction, zero for words of none

