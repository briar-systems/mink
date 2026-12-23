[mink](../../README.md) / [format](../README.md) / [elf](README.md) / **read**

# mink.format.elf.read

the ELF reader, bytes into the ELF model

both classes and both byte orders read through the shared parse shell. the
reader decides which body each section gets: a section a typed body tiles
exactly, record by record, is typed, every other section is held raw, and a
section that overlaps bytes another extent holds is overlaid. the extents it
produces tile the whole file, padding and gaps included, so a writer gives
back every input byte. every declared count, offset and size is untrusted.
a symbol table whose names do not resolve, or whose entry size is not the
record size, is held raw, and section links, infos and names are kept as
written for the model's users to resolve.

Source: [`src/format/elf/read.mach`](../../../../src/format/elf/read.mach)

| Functions | |
| :--- | :--- |
| [`read`](#read) | read `in` as an ELF file |
| [`binds`](#binds) | whether `in` is a shared object, told from its e_type alone |
| [`notes_of`](#notes_of) | the notes that tile the `length` bytes of `rd` in a file of `shape`, each descriptor padded to `align`, none when the alignment is neither four nor eight or the notes do not tile the bytes |

---

## Functions

### read

```mach
pub fun read(a: *std.allocator.Allocator, in: *Input) res[Elf, Fail]
```

read `in` as an ELF file. the model borrows the bytes of `in` and every
table of it lives in `a`, so give it back with model.dnit

### binds

```mach
pub fun binds(in: *Input) res[bool, Fail]
```

whether `in` is a shared object, told from its e_type alone

### notes_of

```mach
pub fun notes_of(a: *std.allocator.Allocator, shape: Shape, rd: *Reader, length: u64, align: u64) res[opt[Vector[Note]], Fail]
```

the notes that tile the `length` bytes of `rd` in a file of `shape`, each
descriptor padded to `align`, none when the alignment is neither four nor
eight or the notes do not tile the bytes. a GNU property note holds its
properties when they tile its descriptor. the notes borrow the bytes of
`rd` and their tables live in `a`

