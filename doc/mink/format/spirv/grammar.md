[mink](../../README.md) / [format](../README.md) / [spirv](README.md) / **grammar**

# mink.format.spirv.grammar

the SPIR-V grammar mink carries

a linker finds every id of every instruction to renumber it, and the
words of an instruction say nothing of which they are, so mink carries the
operand shapes of the grammar: for each opcode the kinds of its operands in
order, for each enumerant the operands it adds, and for each extended
instruction set its instructions' operands. beside the shapes it carries
the rest of what the grammar states: every enumerant's name and value, the
availability and aliases of every instruction and enumerant, each
instruction's class, operand names and the grammar's version, so an
encoder or an assembler of SPIR-V reads the grammar from mink alone. the
rows are generated into mink.format.spirv.tables from the vendored
grammar, and these are their records and lookups. both modules are public.

Source: [`src/format/spirv/grammar.mach`](../../../../src/format/spirv/grammar.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Quantifier`](#quantifier) | `tag` | how many times an operand occurs |
| [`Shape`](#shape) | `tag` | what the words of an operand of a kind are |
| [`Kind`](#kind) | `rec` | name:  the kind's name in the grammar shape: what its words are |
| [`Pair`](#pair) | `rec` | the two kinds a pair is |
| [`Operand`](#operand) | `rec` | kind:       its kind quantifier: how many times it occurs name:       its name in the grammar, nil where the grammar names none |
| [`Availability`](#availability) | `rec` | what makes an instruction or an enumerant available, as the grammar states it |
| [`Enumerant`](#enumerant) | `rec` | an enumerant of an enum |
| [`Enum`](#enum) | `rec` | every enumerant of an enum, ascending by value |
| [`Op`](#op) | `rec` | code:         the opcode name:         its name in the grammar class:        the class the grammar files it under, as Memory or Atomic operands:     its operands in order count:        how many availability: what makes it available aliases:      its further names alias_count:  how many |
| [`Instruction`](#instruction) | `rec` | an instruction of an extended instruction set |
| [`Set`](#set) | `rec` | an extended instruction set |
| [`Grammar`](#grammar) | `rec` | major:      the major number of the SPIR-V version the grammar states minor:      its minor number revision:   the grammar's revision kinds:      every operand kind, ascending by name kind_count: how many ops:        every opcode, ascending by code count:      how many sets:       the extended instruction sets, ascending by name set_count:  how many |

| Functions | |
| :--- | :--- |
| [`version_major`](#version_major) | the major number of the version word `version` |
| [`version_minor`](#version_minor) | the minor number of the version word `version` |
| [`kind`](#kind-1) | the operand kind named `name`, refused when the grammar declares none |
| [`op`](#op-1) | the opcode `code`, refused naming it when the grammar has none |
| [`set`](#set-1) | the extended instruction set imported by `name`, refused when the grammar carries none of that name |
| [`instruction`](#instruction-1) | the instruction `number` of `s`, refused naming it when the set has none |
| [`enumerant`](#enumerant-1) | the enumerant `value` of `e`, nil for a value the enum names none for |

---

## Types

### Quantifier

```mach
pub tag Quantifier: u8 {
    one;
    optional;
    many;
}
```

how many times an operand occurs

| Case | Payload | |
| :--- | :--- | :--- |
| `one` |  | exactly once |
| `optional` |  | once or not at all, and only trailing operands follow it |
| `many` |  | any number of times, the last operand of its list |

### Shape

```mach
pub tag Shape: u8 {
    result_type;
    result;
    id;
    word;
    string;
    number;
    selector;
    instruction;
    opcode;
    value: *Enum;
    bits:  *Enum;
    pair:  *Pair;
}
```

what the words of an operand of a kind are

| Case | Payload | |
| :--- | :--- | :--- |
| `result_type` |  | one word, the id of the result's type |
| `result` |  | one word, the id the instruction defines |
| `id` |  | one word, an id the instruction uses |
| `word` |  | one literal word |
| `string` |  | a nul-terminated string padded with zeros to a whole word |
| `number` |  | a literal as many words wide as the instruction's result type |
| `selector` |  | a literal as many words wide as the type of the instruction's first operand, as OpSwitch's are |
| `instruction` |  | one word naming an instruction of the extended set the preceding id imports, whose operands follow |
| `opcode` |  | one word naming an opcode, whose operands past its result type and result follow |
| `value` | `*Enum` | one word, a value of the enum, followed by the operands of the enumerant it names |
| `bits` | `*Enum` | one word, a mask of the enum, followed by the operands of each enumerant whose bit it sets, lowest bit first |
| `pair` | `*Pair` | two operands, of the pair's kinds in order |

### Kind

```mach
pub rec Kind {
    name:  str;
    shape: Shape;
}
```

name:  the kind's name in the grammar
shape: what its words are

### Pair

```mach
pub rec Pair {
    first:  *Kind;
    second: *Kind;
}
```

the two kinds a pair is

### Operand

```mach
pub rec Operand {
    kind:       *Kind;
    quantifier: Quantifier;
    name:       str;
}
```

kind:       its kind
quantifier: how many times it occurs
name:       its name in the grammar, nil where the grammar names none

### Availability

```mach
pub rec Availability {
    version:          u32;
    last:             u32;
    extensions:       *str;
    extension_count:  usize;
    capabilities:     *str;
    capability_count: usize;
}
```

what makes an instruction or an enumerant available, as the grammar states
it. a version is written as the version word of a module's header encodes
one (SPIR-V 2.3, Physical Layout): the major number in bits 16 to 23 and
the minor in bits 8 to 15

| Field | Type | |
| :--- | :--- | :--- |
| `version` | `u32` | the first core version that holds it, 0 for none, as the grammar states for what only an extension brings |
| `last` | `u32` | the last core version that holds it, 0 for every one since |
| `extensions` | `*str` | the extensions that bring it |
| `extension_count` | `usize` | how many |
| `capabilities` | `*str` | the capabilities, any one of which enables it |
| `capability_count` | `usize` | how many |

### Enumerant

```mach
pub rec Enumerant {
    value:        u32;
    name:         str;
    operands:     *Operand;
    count:        usize;
    availability: Availability;
    aliases:      *str;
    alias_count:  usize;
}
```

an enumerant of an enum

| Field | Type | |
| :--- | :--- | :--- |
| `value` | `u32` | its value, or its bit for a mask |
| `name` | `str` | its name in the grammar |
| `operands` | `*Operand` | the operands it adds, none for most |
| `count` | `usize` | how many |
| `availability` | `Availability` | what makes it available |
| `aliases` | `*str` | its further names |
| `alias_count` | `usize` | how many |

### Enum

```mach
pub rec Enum {
    enumerants: *Enumerant;
    count:      usize;
}
```

every enumerant of an enum, ascending by value

### Op

```mach
pub rec Op {
    code:         u32;
    name:         str;
    class:        str;
    operands:     *Operand;
    count:        usize;
    availability: Availability;
    aliases:      *str;
    alias_count:  usize;
}
```

code:         the opcode
name:         its name in the grammar
class:        the class the grammar files it under, as Memory or Atomic
operands:     its operands in order
count:        how many
availability: what makes it available
aliases:      its further names
alias_count:  how many

### Instruction

```mach
pub rec Instruction {
    number:       u32;
    name:         str;
    operands:     *Operand;
    count:        usize;
    availability: Availability;
}
```

an instruction of an extended instruction set

| Field | Type | |
| :--- | :--- | :--- |
| `number` | `u32` | its number in the set |
| `name` | `str` | its name in the set's grammar |
| `operands` | `*Operand` | the operands that follow its number |
| `count` | `usize` | how many |
| `availability` | `Availability` | what makes it available |

### Set

```mach
pub rec Set {
    name:         str;
    version:      u32;
    revision:     u32;
    instructions: *Instruction;
    count:        usize;
}
```

an extended instruction set

| Field | Type | |
| :--- | :--- | :--- |
| `name` | `str` | the name an OpExtInstImport imports it by |
| `version` | `u32` | the version its grammar states |
| `revision` | `u32` | the revision its grammar states |
| `instructions` | `*Instruction` | its instructions, ascending by number |
| `count` | `usize` | how many |

### Grammar

```mach
pub rec Grammar {
    major:      u32;
    minor:      u32;
    revision:   u32;
    kinds:      **Kind;
    kind_count: usize;
    ops:        *Op;
    count:      usize;
    sets:       *Set;
    set_count:  usize;
}
```

major:      the major number of the SPIR-V version the grammar states
minor:      its minor number
revision:   the grammar's revision
kinds:      every operand kind, ascending by name
kind_count: how many
ops:        every opcode, ascending by code
count:      how many
sets:       the extended instruction sets, ascending by name
set_count:  how many

## Functions

### version_major

```mach
pub fun version_major(version: u32) u32
```

the major number of the version word `version`

### version_minor

```mach
pub fun version_minor(version: u32) u32
```

the minor number of the version word `version`

### kind

```mach
pub fun kind(g: *Grammar, name: str) res[*Kind, Fail]
```

the operand kind named `name`, refused when the grammar declares none

### op

```mach
pub fun op(g: *Grammar, code: u32) res[*Op, Fail]
```

the opcode `code`, refused naming it when the grammar has none

### set

```mach
pub fun set(g: *Grammar, name: Bytes) res[*Set, Fail]
```

the extended instruction set imported by `name`, refused when the grammar
carries none of that name

### instruction

```mach
pub fun instruction(s: *Set, number: u32) res[*Instruction, Fail]
```

the instruction `number` of `s`, refused naming it when the set has none

### enumerant

```mach
pub fun enumerant(e: *Enum, value: u32) *Enumerant
```

the enumerant `value` of `e`, nil for a value the enum names none for

