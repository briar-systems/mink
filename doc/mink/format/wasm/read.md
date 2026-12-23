[mink](../../README.md) / [format](../README.md) / [wasm](README.md) / **read**

# mink.format.wasm.read

the wasm reader, bytes into the wasm model

the header is checked, then the sections are walked in file order, each
bounded by the size it declares. a section id the specification has not
assigned, a section out of the order it fixes, a section running past the
end of the file and a vector count larger than the bytes left in its
section are refused, as each stops the reader from bounding the file or
sizing a table, and so is a function holding more locals than
model.LOCAL_LIMIT, its parameters among them. everything inside a bounded
section that does not parse, a code the tables do not name, a type the
reader does not decode or bytes left over after the last record, holds the
section or the subsection raw as unsupported, with every table as it was
before the decode began. a custom section no convention names is held raw
as opaque.

Source: [`src/format/wasm/read.mach`](../../../../src/format/wasm/read.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Names`](#names) | `tag` | the index an opcode of a constant expression names, as written |
| [`Step`](#step) | `rec` | one opcode of a constant expression with the index it names |
| [`Head`](#head) | `rec` | a recursion group's head as a type fact states it |

| Functions | |
| :--- | :--- |
| [`read`](#read) | read `in` as a wasm module |
| [`drained`](#drained) | the bytes left in `rd` after its last record, which must be none |
| [`uleb`](#uleb) | an unsigned LEB128 number with the width it took |
| [`sleb`](#sleb) | a signed LEB128 number with the width it took |
| [`count`](#count) | a vector count |
| [`name`](#name) | a name: a length and that many bytes, borrowed |
| [`step`](#step-1) | the next opcode of a constant expression with its immediates |
| [`expr`](#expr) | a constant expression, its end opcode included, borrowed |
| [`limits`](#limits) | limits: the flags byte, the minimum, then the maximum and the page size when the flags say they are written |
| [`heap_type`](#heap_type) | a heap type: the byte of an abstract heap type, or a type index written as a signed LEB128 of 33 bits that is not negative |
| [`ref_type`](#ref_type) | a reference type: the byte of an abstract heap type, the nullable reference to it, or the prefix of a nullable or a non-nullable reference and its heap type |
| [`valtype`](#valtype) | a value type: the byte of a number or vector type, or a reference type |
| [`table_type`](#table_type) | a table type: the reference type of its elements, then its limits |
| [`table_def`](#table_def) | a table the module defines: its type, or the bytes that open a table with an initializer, its type and the initializer |
| [`global_type`](#global_type) | a global type: a value type, then a mutability byte, and a mutability other than 0 or 1 does not parse |
| [`tag_type`](#tag_type) | a tag type: its attribute byte, then its type index |
| [`types`](#types-1) | the type section's payload: a vector of its items, appended to the recs table with their types appended to the types table |
| [`group_head`](#group_head) | the head a type fact's bytes open with, consumed, one lone type for none |
| [`peek_byte`](#peek_byte) | the next byte, not consumed |
| [`is_sub`](#is_sub) | whether the byte `b` opens a declared subtype |
| [`is_packed`](#is_packed) | whether the byte `b` is a packed storage type |
| [`past_supers`](#past_supers) | step past a declared subtype's prefix and supertypes, nothing for a type written bare |
| [`sub_type`](#sub_type) | one type: its prefix and supertypes where it declares them, then its composite type |
| [`exports`](#exports) | the export section's payload, appended to the exports table |
| [`element`](#element) | one element segment, its items appended to the indices or the exprs table |
| [`producers`](#producers) | the producers section's payload: its fields appended to the producers table and their values to the versioned table |
| [`features`](#features) | the target_features section's payload: each feature's prefix byte and name, appended to the features table |

---

## Types

### Names

```mach
pub tag Names: u8 {
    nothing;
    function:   Leb;
    global:     Leb;
    type_index: Leb;
    heap:       Sleb;
}
```

the index an opcode of a constant expression names, as written

| Case | Payload | |
| :--- | :--- | :--- |
| `nothing` |  | the opcode names no index |
| `function` | `Leb` | a function, by an unsigned index |
| `global` | `Leb` | a global, by an unsigned index |
| `type_index` | `Leb` | a type, by an unsigned index |
| `heap` | `Sleb` | a type, by the index of a heap type, which is signed |

### Step

```mach
pub rec Step {
    code:  u64;
    sub:   u64;
    names: Names;
    at:    usize;
    end:   usize;
}
```

one opcode of a constant expression with the index it names

| Field | Type | |
| :--- | :--- | :--- |
| `code` | `u64` | the opcode, the prefix of a prefixed one |
| `sub` | `u64` | the opcode after the prefix, of a prefixed one |
| `names` | `Names` | the index its immediates name |
| `at` | `usize` | where in the reader's bytes that index starts |
| `end` | `usize` | where it ends |

### Head

```mach
pub rec Head {
    grouped: bool;
    count:   u64;
}
```

a recursion group's head as a type fact states it

| Field | Type | |
| :--- | :--- | :--- |
| `grouped` | `bool` | the fact opens with a group's head |
| `count` | `u64` | how many types the group holds, one for a single type |

## Functions

### read

```mach
pub fun read(a: *std.allocator.Allocator, in: *Input) res[Module, Fail]
```

read `in` as a wasm module. the model borrows the bytes of `in` and every
table of it lives in `a`, so give it back with model.dnit

### drained

```mach
pub fun drained(rd: *Reader) err[Fail]
```

the bytes left in `rd` after its last record, which must be none

### uleb

```mach
pub fun uleb(rd: *Reader) res[Leb, Fail]
```

an unsigned LEB128 number with the width it took

### sleb

```mach
pub fun sleb(rd: *Reader) res[Sleb, Fail]
```

a signed LEB128 number with the width it took

### count

```mach
pub fun count(rd: *Reader) res[Run, Fail]
```

a vector count. every item takes a byte at least, so a count larger than
the bytes left cannot be met and is refused before any table grows

### name

```mach
pub fun name(rd: *Reader) res[Name, Fail]
```

a name: a length and that many bytes, borrowed

### step

```mach
pub fun step(rd: *Reader) res[Step, Fail]
```

the next opcode of a constant expression with its immediates. the opcodes
are the ones a constant expression may hold, and any other does not parse

### expr

```mach
pub fun expr(rd: *Reader) res[Expr, Fail]
```

a constant expression, its end opcode included, borrowed

### limits

```mach
pub fun limits(rd: *Reader) res[Limits, Fail]
```

limits: the flags byte, the minimum, then the maximum and the page size
when the flags say they are written. flags outside LIMITS_MASK do not parse

### heap_type

```mach
pub fun heap_type(rd: *Reader) res[Heap, Fail]
```

a heap type: the byte of an abstract heap type, or a type index written as
a signed LEB128 of 33 bits that is not negative. any other does not parse

### ref_type

```mach
pub fun ref_type(rd: *Reader) res[RefType, Fail]
```

a reference type: the byte of an abstract heap type, the nullable
reference to it, or the prefix of a nullable or a non-nullable reference
and its heap type. any other does not parse

### valtype

```mach
pub fun valtype(rd: *Reader) res[ValType, Fail]
```

a value type: the byte of a number or vector type, or a reference type

### table_type

```mach
pub fun table_type(rd: *Reader) res[TableType, Fail]
```

a table type: the reference type of its elements, then its limits

### table_def

```mach
pub fun table_def(rd: *Reader) res[TableDef, Fail]
```

a table the module defines: its type, or the bytes that open a table with
an initializer, its type and the initializer

### global_type

```mach
pub fun global_type(rd: *Reader) res[GlobalType, Fail]
```

a global type: a value type, then a mutability byte, and a mutability
other than 0 or 1 does not parse

### tag_type

```mach
pub fun tag_type(rd: *Reader) res[TagType, Fail]
```

a tag type: its attribute byte, then its type index

### types

```mach
pub fun types(m: *Module, rd: *Reader) res[Body, Fail]
```

the type section's payload: a vector of its items, appended to the recs
table with their types appended to the types table

### group_head

```mach
pub fun group_head(rd: *Reader) res[Head, Fail]
```

the head a type fact's bytes open with, consumed, one lone type for none

### peek_byte

```mach
pub fun peek_byte(rd: *Reader) res[u8, Fail]
```

the next byte, not consumed

### is_sub

```mach
pub fun is_sub(b: u8) bool
```

whether the byte `b` opens a declared subtype

### is_packed

```mach
pub fun is_packed(b: u8) bool
```

whether the byte `b` is a packed storage type

### past_supers

```mach
pub fun past_supers(rd: *Reader) err[Fail]
```

step past a declared subtype's prefix and supertypes, nothing for a type
written bare

### sub_type

```mach
pub fun sub_type(m: *Module, rd: *Reader) res[SubType, Fail]
```

one type: its prefix and supertypes where it declares them, then its
composite type

### exports

```mach
pub fun exports(m: *Module, rd: *Reader) res[Body, Fail]
```

the export section's payload, appended to the exports table. an export
of a kind the tables do not name does not parse

### element

```mach
pub fun element(m: *Module, rd: *Reader) res[Element, Fail]
```

one element segment, its items appended to the indices or the exprs
table. flags outside ELEM_MASK do not parse

### producers

```mach
pub fun producers(m: *Module, rd: *Reader) res[Body, Fail]
```

the producers section's payload: its fields appended to the producers
table and their values to the versioned table

### features

```mach
pub fun features(m: *Module, rd: *Reader) res[Body, Fail]
```

the target_features section's payload: each feature's prefix byte and
name, appended to the features table

