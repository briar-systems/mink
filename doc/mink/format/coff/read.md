[mink](../../README.md) / [format](../README.md) / [coff](README.md) / **read**

# mink.format.coff.read

the PE/COFF reader, bytes into the PE/COFF model

a regular object, a bigobj and a PE32 or PE32+ image all read through the
shared parse shell. the reader decides which body each section gets: the
sections of an image that data directories name are tiled by typed pieces,
one per structure, with raw pieces between, and every other section is held
raw. a section whose bytes overlap another extent is overlaid. the extents it
produces tile the whole file, the DOS stub, gaps, padding and data outside
every section included, so a writer gives back every input byte. every
declared count, offset, size and address is untrusted: sums and products go
through checked arithmetic, every string offset is checked against the string
table and every address a structure follows is mapped to a section.

Source: [`src/format/coff/read.mach`](../../../../src/format/coff/read.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Parsed`](#parsed) | `tag` | what a file holds |

| Functions | |
| :--- | :--- |
| [`read`](#read) | read `in` as a COFF object, a PE image or a short import object |
| [`section_name`](#section_name) | the name of a section: its eight bytes up to a NUL, or for a long name the string it points at in the string table, the bytes after the table's size word |
| [`symbol_name`](#symbol_name) | the name of a symbol: its eight bytes up to a NUL, or when its first four are zero, the string table entry its last four name, up to a NUL or the table's end |
| [`string_table`](#string_table) | the bytes of the string table after its size word, none when the file has no string table |
| [`binds`](#binds) | whether `in` is a file of an import library, told from its headers alone: a short import object, a DLL, or a long import object, an object holding an `.idata$` section, which PE Format, The .idata Section, states as the import tables of a linked image |

---

## Types

### Parsed

```mach
pub tag Parsed: u8 {
    object: Coff;
    short:  Import;
}
```

what a file holds

| Case | Payload | |
| :--- | :--- | :--- |
| `object` | `Coff` | a COFF object or a PE image |
| `short` | `Import` | a short import object |

## Functions

### read

```mach
pub fun read(a: *std.allocator.Allocator, in: *Input) res[Parsed, Fail]
```

read `in` as a COFF object, a PE image or a short import object. the model
borrows the bytes of `in` and every table of it lives in `a`, so give it back
with model.dnit or import.dnit

### section_name

```mach
pub fun section_name(strings: opt[Bytes], s: *Section) res[Bytes, Fail]
```

the name of a section: its eight bytes up to a NUL, or for a long name the
string it points at in the string table, the bytes after the table's size word

### symbol_name

```mach
pub fun symbol_name(strings: opt[Bytes], s: *Symbol) res[Bytes, Fail]
```

the name of a symbol: its eight bytes up to a NUL, or when its first four are
zero, the string table entry its last four name, up to a NUL or the table's end

### string_table

```mach
pub fun string_table(m: *Coff) opt[Bytes]
```

the bytes of the string table after its size word, none when the file has no
string table

### binds

```mach
pub fun binds(in: *Input) res[bool, Fail]
```

whether `in` is a file of an import library, told from its headers alone: a
short import object, a DLL, or a long import object, an object holding an
`.idata$` section, which PE Format, The .idata Section, states as the
import tables of a linked image

