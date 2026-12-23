[mink](../../README.md) / [format](../README.md) / [spirv](README.md) / **walk**

# mink.format.spirv.walk

the walk that finds every id of a SPIR-V instruction

an instruction's words say nothing of which are ids, so the walk reads its
opcode's operand shapes from the grammar and follows them word by word:
through optional and repeated operands, strings, the parameters an enum
value or mask adds, pairs, the operands of an extended instruction and of
the opcode a spec constant op names. two shapes need what the module said
before: a selector literal is as wide as its selector's type, and an
extended instruction's operands are its set's. so a walker is run over a
module's instructions in order and learns, after each, the extended sets it
imports and the scalar types its values take. an instruction whose words
its shapes do not cover is refused. a walk can also give every operand it
reads, with its kind, for a reader that prints the instruction.

Source: [`src/format/spirv/walk.mach`](../../../../src/format/spirv/walk.mach)

Uses types from [`mink.format.spirv.grammar`](grammar.md).

| Type | | |
| :--- | :--- | :--- |
| [`Role`](#role) | `tag` | what an id an operand word holds is to its instruction |
| [`Found`](#found) | `rec` | word: the operand word's index among the instruction's operands role: what the id is to the instruction |
| [`Span`](#span) | `rec` | one operand of an instruction as the grammar reads it, its own words without the operands an enumerant, an extended instruction or an opcode it names adds, which follow it as operands of their own |
| [`Imported`](#imported) | `tag` | what an OpExtInstImport imports |
| [`Walker`](#walker) | `rec` | grammar: the grammar the walk follows sets:    what each OpExtInstImport walked imports, by its result widths:  how many words a literal of each scalar type walked takes, by the          type's id typed:   how many words a literal of each value's scalar type takes, by the          value's id name:    scratch for an imported set's name |

| Functions | |
| :--- | :--- |
| [`init`](#init) | a walker over `g` that has seen nothing yet, given back with `dnit` |
| [`dnit`](#dnit) | give back everything `w` holds |
| [`extended_instruction`](#extended_instruction) | the instruction `number` of the set the OpExtInstImport of the result `set` walked imports, none for a set the grammar carries nothing of or an instruction it does not name |
| [`walk`](#walk) | append to `out` every id the `index`th instruction of `m` holds, in word order, and learn what it tells of the module |
| [`operands`](#operands) | walk the `index`th instruction of `m` as walk does, and append to `spans` every operand it holds, in word order |

---

## Types

### Role

```mach
pub tag Role: u8 {
    result_type;
    result;
    reference;
}
```

what an id an operand word holds is to its instruction

| Case | Payload | |
| :--- | :--- | :--- |
| `result_type` |  | the type of the result |
| `result` |  | the id the instruction defines |
| `reference` |  | an id it uses |

### Found

```mach
pub rec Found {
    word: usize;
    role: Role;
}
```

word: the operand word's index among the instruction's operands
role: what the id is to the instruction

### Span

```mach
pub rec Span {
    word:  usize;
    count: usize;
    kind:  *Kind;
}
```

one operand of an instruction as the grammar reads it, its own words without
the operands an enumerant, an extended instruction or an opcode it names adds,
which follow it as operands of their own

| Field | Type | |
| :--- | :--- | :--- |
| `word` | `usize` | the index of its first word among the instruction's operands |
| `count` | `usize` | how many words it takes |
| `kind` | `*Kind` | its kind |

### Imported

```mach
pub tag Imported: u8 {
    set: *Set;
    ids;
    unknown;
}
```

what an OpExtInstImport imports

| Case | Payload | |
| :--- | :--- | :--- |
| `set` | `*Set` | a set the grammar carries |
| `ids` |  | a non-semantic set, every operand of whose instructions is an id |
| `unknown` |  | a set mink carries nothing of |

### Walker

```mach
pub rec Walker {
    grammar: *Grammar;
    sets:    Map[u32, Imported];
    widths:  Map[u32, u32];
    typed:   Map[u32, u32];
    name:    Vector[u8];
}
```

grammar: the grammar the walk follows
sets:    what each OpExtInstImport walked imports, by its result
widths:  how many words a literal of each scalar type walked takes, by the
         type's id
typed:   how many words a literal of each value's scalar type takes, by the
         value's id
name:    scratch for an imported set's name

## Functions

### init

```mach
pub fun init(a: *std.allocator.Allocator, g: *Grammar) Walker
```

a walker over `g` that has seen nothing yet, given back with `dnit`

### dnit

```mach
pub fun dnit(w: *Walker) err[Fail]
```

give back everything `w` holds

| Parameter | |
| :--- | :--- |
| `w` | the walker |
| **returns** | nothing, or the failure of the first refused release |

### extended_instruction

```mach
pub fun extended_instruction(w: *Walker, set: u32, number: u32) opt[*mink.format.spirv.grammar.Instruction]
```

the instruction `number` of the set the OpExtInstImport of the result
`set` walked imports, none for a set the grammar carries nothing of or an
instruction it does not name

### walk

```mach
pub fun walk(w: *Walker, m: *Module, index: usize, out: *Vector[Found]) err[Fail]
```

append to `out` every id the `index`th instruction of `m` holds, in word
order, and learn what it tells of the module. instructions are walked in
module order. a refusal names the instruction and leaves `out` as it was

### operands

```mach
pub fun operands(w: *Walker, m: *Module, index: usize, out: *Vector[Found], spans: *Vector[Span]) err[Fail]
```

walk the `index`th instruction of `m` as walk does, and append to `spans`
every operand it holds, in word order. a refusal leaves both as they were

