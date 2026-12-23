[mink](../../README.md) / [format](../README.md) / [elf](README.md) / **write**

# mink.format.elf.write

the ELF writer, the ELF model into bytes

every part of the file is a region of the layout plan, placed in extent
order: the file header, the program header table, each section's bytes, the
section header table and the raw bytes between them. the plan is sealed, the
sealed total is allocated once, and each region is written at its recorded
offset in the model's class and byte order. a model that holds extents, as a
read one does, gives back its own layout, so every recorded offset must be
where its extent lies and a region that overlaps another is refused. a model
with no extents is laid out here: each region is placed at the alignment it
asks for, the offsets and lengths follow from the plan, and the header
counts are written with extended numbering when they need it. a section
that takes no room in the file, such as SHT_NOBITS, keeps the offset its
model holds. every value is checked against the width of its field before a
byte is written.

Source: [`src/format/elf/write.mach`](../../../../src/format/elf/write.mach)

| Functions | |
| :--- | :--- |
| [`write`](#write) | write `m` as an ELF file in its class and byte order |
| [`section_bytes`](#section_bytes) | append to `out` the bytes section `index` of `m` holds, its body written as `write` writes it |

---

## Functions

### write

```mach
pub fun write(a: *std.allocator.Allocator, m: *Elf) res[Sink, Fail]
```

write `m` as an ELF file in its class and byte order. a model with no
extents is laid out and completed: its offsets, lengths and header counts
are set to what was written

### section_bytes

```mach
pub fun section_bytes(a: *std.allocator.Allocator, m: *Elf, index: u32, out: *Sink) err[Fail]
```

append to `out` the bytes section `index` of `m` holds, its body written as
`write` writes it. a section with no bytes, empty or overlaid, is refused

