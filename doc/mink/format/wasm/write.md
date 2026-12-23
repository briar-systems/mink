[mink](../../README.md) / [format](../README.md) / [wasm](README.md) / **write**

# mink.format.wasm.write

the wasm writer, the wasm model into bytes

the header, then each section in model order: its id, its payload size and
its payload. a payload is laid out into a scratch sink first, so its size
is the bytes it took, written at the width the model records. every LEB128
number is written at its recorded width, padded with continuation bytes as
the specification allows, so a model read from a file gives back the file.
a number a producer marks model.SHORTEST takes its shortest form. a width
too narrow for its value is a defect of the model.

Source: [`src/format/wasm/write.mach`](../../../../src/format/wasm/write.mach)

| Functions | |
| :--- | :--- |
| [`write`](#write) | write `m` as a wasm module |
| [`leb`](#leb) | an unsigned LEB128 number at `width` bytes: its shortest form, then continuation bytes up to the width |
| [`sleb`](#sleb) | a signed LEB128 number at `width` bytes, padded with its sign |
| [`stated_type_bytes`](#stated_type_bytes) | the type `index` of the item `t` of the type section as a type fact holds it |
| [`desc_bytes`](#desc_bytes) | the description of an import that is no function: a table type, memory limits, a global type or a tag type |
| [`table_bytes`](#table_bytes) | a defined table: its type, and its initializer when it has one |
| [`limits_bytes`](#limits_bytes) | a table's or a memory's limits: the flags byte, the minimum, then the maximum and the page size when the flags say they are written |
| [`global_bytes`](#global_bytes) | a defined global: its type and its initializer |
| [`tag_bytes`](#tag_bytes) | a defined tag: its attribute byte and its type index |
| [`segment_head_bytes`](#segment_head_bytes) | a data segment's head: its flags, its memory index and its offset expression, what precedes its bytes |
| [`element_bytes`](#element_bytes) | a whole element segment as the element section holds it |
| [`body_bytes`](#body_bytes) | a whole payload after a custom section's name |

---

## Functions

### write

```mach
pub fun write(a: *std.allocator.Allocator, m: *Module) res[Sink, Fail]
```

write `m` as a wasm module

### leb

```mach
pub fun leb(out: *Sink, v: u64, width: u8) err[Fail]
```

an unsigned LEB128 number at `width` bytes: its shortest form, then
continuation bytes up to the width

### sleb

```mach
pub fun sleb(out: *Sink, v: i64, width: u8) err[Fail]
```

a signed LEB128 number at `width` bytes, padded with its sign

### stated_type_bytes

```mach
pub fun stated_type_bytes(a: *std.allocator.Allocator, m: *Module, t: *RecType, index: usize) res[Sink, Fail]
```

the type `index` of the item `t` of the type section as a type fact holds it

### desc_bytes

```mach
pub fun desc_bytes(a: *std.allocator.Allocator, m: *Module, imp: *Import) res[Sink, Fail]
```

the description of an import that is no function: a table type, memory
limits, a global type or a tag type

### table_bytes

```mach
pub fun table_bytes(a: *std.allocator.Allocator, m: *Module, t: *TableDef) res[Sink, Fail]
```

a defined table: its type, and its initializer when it has one

### limits_bytes

```mach
pub fun limits_bytes(a: *std.allocator.Allocator, m: *Module, l: *Limits) res[Sink, Fail]
```

a table's or a memory's limits: the flags byte, the minimum, then the
maximum and the page size when the flags say they are written

### global_bytes

```mach
pub fun global_bytes(a: *std.allocator.Allocator, m: *Module, g: *Global) res[Sink, Fail]
```

a defined global: its type and its initializer

### tag_bytes

```mach
pub fun tag_bytes(a: *std.allocator.Allocator, m: *Module, t: *Tag) res[Sink, Fail]
```

a defined tag: its attribute byte and its type index

### segment_head_bytes

```mach
pub fun segment_head_bytes(a: *std.allocator.Allocator, m: *Module, s: *Segment) res[Sink, Fail]
```

a data segment's head: its flags, its memory index and its offset
expression, what precedes its bytes

### element_bytes

```mach
pub fun element_bytes(a: *std.allocator.Allocator, m: *Module, e: *Element) res[Sink, Fail]
```

a whole element segment as the element section holds it

### body_bytes

```mach
pub fun body_bytes(a: *std.allocator.Allocator, m: *Module, b: *Body) res[Sink, Fail]
```

a whole payload after a custom section's name

