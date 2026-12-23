[mink](../README.md) / [model](README.md) / **line**

# mink.model.line

the source line facts of the neutral model

a producer states which source line each stretch of code comes from, as a
file table and line sequences on the object, and never as DWARF or CodeView
bytes. each format lowers the same records when it writes an object: DWARF 5
.debug_line takes the file table as its directory and file tables and each
sequence as a line program, and CodeView takes each sequence as one
DEBUG_S_LINES subsection with a block per run of rows in one file and the
files as DEBUG_S_FILECHKSMS entries. a row is anchored to a place in a
section, so what moves or drops that code moves or drops the row with it.

Source: [`src/model/line.mach`](../../../src/model/line.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Flags`](#flags) | `def` |  |
| [`Md5`](#md5) | `rec` | an MD5 digest of a source file |
| [`File`](#file) | `rec` | a source file |
| [`Row`](#row) | `rec` | a source line fact at a place in a sequence's section |
| [`FileKey`](#filekey) | `rec` | where a file sits in the index of the object's file table |

| Functions | |
| :--- | :--- |
| [`order_files`](#order_files) | the order the file index is kept in: by directory, then by name |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `STATEMENT` | `Flags` | `0x1` | the row is a recommended place for a breakpoint, a statement boundary |
| `BLOCK` | `Flags` | `0x2` | the row starts a basic block |
| `PROLOGUE_END` | `Flags` | `0x4` | the row is where a function's prologue ends |
| `EPILOGUE_BEGIN` | `Flags` | `0x8` | the row is where a function's epilogue begins |

## Types

### Flags

```mach
pub def Flags: u32
```

### Md5

```mach
pub rec Md5 {
    bytes: [16]u8;
}
```

an MD5 digest of a source file

### File

```mach
pub rec File {
    directory: opt[Id[Name]];
    name:      Id[Name];
    md5:       opt[Md5];
}
```

a source file

| Field | Type | |
| :--- | :--- | :--- |
| `directory` | `opt[Id[Name]]` | the directory name, absent when the file is named relative to the producer's own directory. a lowering joins it to the name |
| `name` | `Id[Name]` | the file's name |
| `md5` | `opt[Md5]` | the digest of the file's contents, absent when the producer states none |

### Row

```mach
pub rec Row {
    at:            u64;
    file:          Id[File];
    line:          u32;
    column:        u32;
    end_column:    opt[u32];
    flags:         Flags;
    isa:           u32;
    discriminator: u32;
}
```

a source line fact at a place in a sequence's section

| Field | Type | |
| :--- | :--- | :--- |
| `at` | `u64` | the offset within the section of the first byte the row describes, which stays until the next row |
| `file` | `Id[File]` | the file the line is in |
| `line` | `u32` | the line, zero when the code has no source line |
| `column` | `u32` | the column, zero when the producer states none |
| `end_column` | `opt[u32]` | the column the row's code ends at on its line, absent when the producer states none. CodeView writes it, and DWARF has no place for it |
| `flags` | `Flags` | the row's flags |
| `isa` | `u32` | the instruction set variant the code is in, zero for the default one |
| `discriminator` | `u32` | tells apart the blocks of one line, zero when the line has one block |

### FileKey

```mach
pub rec FileKey {
    directory: opt[Id[Name]];
    name:      Id[Name];
    file:      Id[File];
}
```

where a file sits in the index of the object's file table

## Functions

### order_files

```mach
pub fun order_files(a: *FileKey, b: *FileKey) i64
```

the order the file index is kept in: by directory, then by name

