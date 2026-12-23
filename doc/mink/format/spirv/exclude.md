[mink](../../README.md) / [format](../README.md) / [spirv](README.md) / **exclude**

# mink.format.spirv.exclude

how a SPIR-V module carries the sections a link drops

a module has no section flags, so a section the link drops is named by the
id it defines, decorated `OpDecorateString %id UserSemantic "mink.exclude"`.
the specification gives UserSemantic no semantic impact, a string a tool
attaches to an id, and an annotation may name an id defined after it, so
one form names a type, a constant, a global, a function declaration and a
function definition alike, and needs no fresh id and no type. the
decoration and its opcode are core from version 1.4, and below it
SPV_GOOGLE_hlsl_functionality1 enables both, as the grammar states, so a
module below 1.4 that carries an exclusion declares that extension and the
reader drops it again. an object below 1.4 that states the extension
itself is refused when its module would carry an exclusion, as the reader
could not tell the two declarations apart. a section that defines no id is
about the section it lives through, as a decoration, a name or an execution
mode is about the id its first operand names, so it is excluded exactly
when that section is, and that section's decoration carries both. a
section about nothing, an entry point, a source or a processing record,
has no id to carry its exclusion and is refused excluded.

Source: [`src/format/spirv/exclude.mach`](../../../../src/format/spirv/exclude.mach)

| Functions | |
| :--- | :--- |
| [`extended`](#extended) | whether a module of `version` declares the extension to carry an exclusion |
| [`is_extension`](#is_extension) | whether `name` names the extension |
| [`operand_words`](#operand_words) | how many operand words the decoration takes |
| [`decoration`](#decoration) | whether the instruction of `opcode`, whose `count` operand words lie at `words`, is the decoration |
| [`carries`](#carries) | whether the module `m` holds the decoration |
| [`carrier`](#carrier) | the id whose decoration carries the exclusion of a section of the `n` words at `words`, each id word holding its id: the id an excluded section defines, none for a section not excluded and for one that lives through another |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `SEMANTIC` | `str` | `"mink.exclude"` | the string the decoration states |
| `EXTENSION` | `str` | `"SPV_GOOGLE_hlsl_functionality1"` | the extension that enables the decoration below the version it is core in |
| `CORE_SINCE` | `u32` | `0x0001_0400` | the version OpDecorateString and UserSemantic are core from |

## Functions

### extended

```mach
pub fun extended(version: u32) bool
```

whether a module of `version` declares the extension to carry an exclusion

### is_extension

```mach
pub fun is_extension(name: Bytes) bool
```

whether `name` names the extension

### operand_words

```mach
pub fun operand_words() usize
```

how many operand words the decoration takes

### decoration

```mach
pub fun decoration(opcode: u32, words: *u32, count: usize) bool
```

whether the instruction of `opcode`, whose `count` operand words lie at
`words`, is the decoration

### carries

```mach
pub fun carries(m: *Module) bool
```

whether the module `m` holds the decoration

### carrier

```mach
pub fun carrier(g: *Grammar, words: *u32, n: usize, excluded: bool, owner: opt[bool]) res[opt[u32], Fail]
```

the id whose decoration carries the exclusion of a section of the `n`
words at `words`, each id word holding its id: the id an excluded section
defines, none for a section not excluded and for one that lives through
another. `excluded` is whether the section is excluded and `owner` whether
the section it lives through is, none for a section that lives through
none. refused: a section living through another whose exclusion differs
from that one's, an excluded section that lives through none and defines
no id, and an excluded section of more than one module-scope instruction
or function, as its decoration names one id

