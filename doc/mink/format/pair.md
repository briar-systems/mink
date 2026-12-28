[mink](../README.md) / [format](README.md) / **pair**

# mink.format.pair

a (format, architecture) pair: what one format states for one architecture

a pair names its architecture row and the code the format names it by, how
a relocation record's fields compose the key of its row, the relocation
rows of the pair, the prefix its symbol names carry, the temporary symbols
its assemblers name, the symbol reference a relocation that names no target
is written with, how the thread pointer lies, the mapping symbols it marks
code and data with and where its GOT base lies. a registration lists its pairs, and whoever needs one asks
the registration for the pair of an architecture, so no table outside a
format's module names a pair.

Source: [`src/format/pair.mach`](../../../src/format/pair.mach)

Uses types from [`mink.reloc.row`](../reloc/row.md).

| Type | | |
| :--- | :--- | :--- |
| [`Coded`](#coded) | `rec` | the fields of a relocation record a pair composes the key of its row from |
| [`KeyOf`](#keyof) | `def` | the key of the row a record of these fields maps to |
| [`Dropping`](#dropping) | `tag` | which temporary symbols an image leaves out |
| [`Temporaries`](#temporaries) | `rec` | the temporary symbols of a pair's objects: local labels an assembler names for its own use, which an image need not keep |
| [`Mapping`](#mapping) | `rec` | the mapping symbols of a pair: local symbols of no type that mark where code and where data start in a section, as a disassembler reads them |
| [`Side`](#side) | `tag` | where the thread pointer lies against a thread-local block |
| [`Thread`](#thread) | `rec` | side:     which side of the thread pointer the block lies tcb:      the control block, in bytes, a block above the thread pointer lies           past tp_bias:  how far past the point the block's offsets count from the thread           pointer's offsets count dtp_bias: the same for the dynamic thread vector's offsets source:   the specification section the row follows |
| [`Pair`](#pair) | `rec` | arch:        the architecture code:        the code the format names the architecture by, one of the row's key_of:      the key of the row a relocation record maps to, from its fields relocs:      the relocation rows prefix:      the prefix the format gives a C symbol's name on the              architecture, empty for none temporaries: the temporary symbols, none where the pair names none nameless:    the symbol reference written for a relocation that names no              target, none where the format has no such relocation thread:      how the thread pointer relates to the thread-local block, none              where the pair states no thread-local layout mapping:     the mapping symbols, none where the pair marks code and data              with none got:         where its GOT-relative computations count from, none where              the pair states no GOT base |

| Functions | |
| :--- | :--- |
| [`code_key`](#code_key) | the key of a format whose records state only a code, as ELF's and COFF's do: the code itself, which the format writes back as it is |
| [`of`](#of) | the pair of `a` among the `count` pairs at `pairs`, refused naming the format `f` when it states none |
| [`write_nameless`](#write_nameless) | the symbol reference `p` writes for a relocation that names no target |
| [`reads_nameless`](#reads_nameless) | whether the symbol reference `ref` of a relocation read for `p` names no target |
| [`sound`](#sound) | whether `p` is sound: its code is one of its row's, its relocation rows are for its format and row, a temporary's prefix is not empty, its mapping symbols are named and cited, and its GOT base names a role and is cited |

---

## Types

### Coded

```mach
pub rec Coded {
    code:     u32;
    length:   u8;
    pcrel:    bool;
    external: bool;
}
```

the fields of a relocation record a pair composes the key of its row from

| Field | Type | |
| :--- | :--- | :--- |
| `code` | `u32` | the record's type code |
| `length` | `u8` | the log2 of the bytes it patches, zero where the format states none |
| `pcrel` | `bool` | whether the record states its value relative to the place |
| `external` | `bool` | whether the record names a symbol rather than a section |

### KeyOf

```mach
pub def KeyOf: fun(*Coded) u32
```

the key of the row a record of these fields maps to

### Dropping

```mach
pub tag Dropping: u8 {
    none;
    merged;
    all;
}
```

which temporary symbols an image leaves out

| Case | Payload | |
| :--- | :--- | :--- |
| `none` |  | it keeps every one |
| `merged` |  | it leaves out those in a merged section, whose places merging moves, as GNU ld and lld do by default |
| `all` |  | it leaves out every one |

### Temporaries

```mach
pub rec Temporaries {
    prefix:  str;
    dropped: Dropping;
    source:  str;
}
```

the temporary symbols of a pair's objects: local labels an assembler names
for its own use, which an image need not keep

| Field | Type | |
| :--- | :--- | :--- |
| `prefix` | `str` | the start of a temporary's name |
| `dropped` | `Dropping` | which of them an image leaves out when the link states nothing, as the source linker does |
| `source` | `str` | the linker whose default the row follows |

### Mapping

```mach
pub rec Mapping {
    code:     str;
    data:     str;
    per_view: bool;
    expected: bool;
    source:   str;
}
```

the mapping symbols of a pair: local symbols of no type that mark where
code and where data start in a section, as a disassembler reads them

| Field | Type | |
| :--- | :--- | :--- |
| `code` | `str` | the stem of the symbol that marks code |
| `data` | `str` | the name of the symbol that marks data |
| `per_view` | `bool` | whether a code symbol may name the instruction set it marks after its stem |
| `expected` | `bool` | whether an object of the pair is expected to carry them, so what writes one writes them. where it is not, some producers add them and a reader still tells them from labels, but nothing needs them |
| `source` | `str` | what defines them, the psABI or the assembler that writes them |

### Side

```mach
pub tag Side: u8 {
    above;
    below;
}
```

where the thread pointer lies against a thread-local block

| Case | Payload | |
| :--- | :--- | :--- |
| `above` |  | the block lies above the thread pointer, past a control block of its own, as a variant I layout has it |
| `below` |  | the block ends at the thread pointer, as a variant II layout has it |

### Thread

```mach
pub rec Thread {
    side:     Side;
    tcb:      u64;
    tp_bias:  i64;
    dtp_bias: i64;
    source:   str;
}
```

side:     which side of the thread pointer the block lies
tcb:      the control block, in bytes, a block above the thread pointer lies
          past
tp_bias:  how far past the point the block's offsets count from the thread
          pointer's offsets count
dtp_bias: the same for the dynamic thread vector's offsets
source:   the specification section the row follows

### Pair

```mach
pub rec Pair {
    arch:        *Arch;
    code:        *Code;
    key_of:      KeyOf;
    relocs:      *mink.reloc.row.Set;
    prefix:      str;
    temporaries: opt[*Temporaries];
    nameless:    opt[u64];
    thread:      opt[*Thread];
    mapping:     opt[*Mapping];
    got:         opt[*GotBase];
}
```

arch:        the architecture
code:        the code the format names the architecture by, one of the row's
key_of:      the key of the row a relocation record maps to, from its fields
relocs:      the relocation rows
prefix:      the prefix the format gives a C symbol's name on the
             architecture, empty for none
temporaries: the temporary symbols, none where the pair names none
nameless:    the symbol reference written for a relocation that names no
             target, none where the format has no such relocation
thread:      how the thread pointer relates to the thread-local block, none
             where the pair states no thread-local layout
mapping:     the mapping symbols, none where the pair marks code and data
             with none
got:         where its GOT-relative computations count from, none where
             the pair states no GOT base

## Functions

### code_key

```mach
pub fun code_key(c: *Coded) u32
```

the key of a format whose records state only a code, as ELF's and COFF's
do: the code itself, which the format writes back as it is

### of

```mach
pub fun of(f: *Format, pairs: *Pair, count: usize, a: *Arch) res[*Pair, Fail]
```

the pair of `a` among the `count` pairs at `pairs`, refused naming the
format `f` when it states none

### write_nameless

```mach
pub fun write_nameless(p: *Pair) res[u64, Fail]
```

the symbol reference `p` writes for a relocation that names no target

### reads_nameless

```mach
pub fun reads_nameless(p: *Pair, ref: u64) bool
```

whether the symbol reference `ref` of a relocation read for `p` names no
target

### sound

```mach
pub fun sound(p: *Pair, f: *Format) bool
```

whether `p` is sound: its code is one of its row's, its relocation rows
are for its format and row, a temporary's prefix is not empty, its
mapping symbols are named and cited, and its GOT base names a role and is
cited

