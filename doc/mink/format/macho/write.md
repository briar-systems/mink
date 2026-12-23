[mink](../../README.md) / [format](../README.md) / [macho](README.md) / **write**

# mink.format.macho.write

the Mach-O writer, the Mach-O model into bytes

the file is the header and load commands region followed by one region for
each extent, all placed in order through the layout plan. the commands are
measured first, the extents are sized, the plan is sealed, the sealed total
is allocated once and every region is written at the offset the plan
recorded. every offset and size a load command or section header holds for
an extent, and every count of a table, is written from the sealed plan, so
the model never states a number its tables decide. a field with no extent
keeps the value the model holds. raw pieces are written back byte for byte,
decoded blobs through the link-edit codecs, and the code signature last:
its code slots hash the file up to its own offset, after LC_UUID is
stamped where the model asks for a hash of the file. an extent the model does
not hold, a number past the width of its field and a region outside the
segment that owns it are refused, and nothing is clamped. a load command is
padded to the width of a pointer. a fat file places each slice at the
alignment its entry states, with the bytes between slices written as held.

Source: [`src/format/macho/write.mach`](../../../../src/format/macho/write.mach)

Uses types from [`mink.format.macho.model.model`](model/model.md).

| Functions | |
| :--- | :--- |
| [`write`](#write) | write `m` as a thin Mach-O file in its class and byte order |
| [`zerofill`](#zerofill) | whether the section `s` has no bytes in the file |
| [`data_bytes`](#data_bytes) | the bytes the data of blob `b` of `m` takes as written, its gaps left out, as the writer sizes it |
| [`commands_size`](#commands_size) | the bytes the load commands of `m` take as written, each padded to the width of a pointer, which no offset or count a command holds changes |
| [`tlv_bytes`](#tlv_bytes) | the bytes of the thread local variable descriptors `t`, appended to `out` in its byte order, as a section of class `c` holds them |
| [`write_fat`](#write_fat) | write `f` as a fat file |

---

## Functions

### write

```mach
pub fun write(a: *std.allocator.Allocator, m: *MachO) res[Sink, Fail]
```

write `m` as a thin Mach-O file in its class and byte order

### zerofill

```mach
pub fun zerofill(s: *Section) bool
```

whether the section `s` has no bytes in the file

### data_bytes

```mach
pub fun data_bytes(a: *std.allocator.Allocator, m: *MachO, b: *Blob) res[u64, Fail]
```

the bytes the data of blob `b` of `m` takes as written, its gaps left out,
as the writer sizes it

### commands_size

```mach
pub fun commands_size(a: *std.allocator.Allocator, m: *MachO) res[u64, Fail]
```

the bytes the load commands of `m` take as written, each padded to the
width of a pointer, which no offset or count a command holds changes

### tlv_bytes

```mach
pub fun tlv_bytes(c: *Class, t: *Vector[mink.format.macho.model.model.Tlv], out: *Sink) err[Fail]
```

the bytes of the thread local variable descriptors `t`, appended to `out`
in its byte order, as a section of class `c` holds them

### write_fat

```mach
pub fun write_fat(a: *std.allocator.Allocator, f: *Fat) res[Sink, Fail]
```

write `f` as a fat file. each slice is placed at the alignment its entry
states and every offset and size in the architecture table is the plan's

