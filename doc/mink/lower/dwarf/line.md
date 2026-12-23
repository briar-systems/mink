[mink](../../README.md) / [lower](../README.md) / [dwarf](README.md) / **line**

# mink.lower.dwarf.line

line records as DWARF 5 line tables

a table lists some of the object's files as its header's directory and file
tables, the first both its file 0 and its file 1, and holds some of its line
sequences, each one sequence of the line program, which starts with
DW_LNE_set_address relocated against a label at its start. every sequence
starts in file 1 (DWARF 5, table 6.4), and readers such as binutils name
file 1 at every sequence's start whatever the program sets after, so a table
of one file still lists it twice, as every DWARF 5 producer does. a unit of
debugging information writes a table of its own, listing the files it names
and holding the sequences of its section, and an object whose records state
no unit one table of every file and sequence. every name a table states is a
DW_FORM_line_strp into the object's line strings, each name held once.
directory 0 is the producer's own directory, which DW_AT_comp_dir names too:
the unit's directory where the object states a unit, and empty otherwise,
since the records then name none. a file stating no directory names it.
an advance in a section the linker may resize is DW_LNS_fixed_advance_pc
with a difference relocation between labels at its two places, through
lower.difference. any other advance takes the shortest encoding: a special
opcode when the address and line advances fit one, otherwise the standard
opcodes. a row at its sequence's end is written there, and
DW_LNE_end_sequence follows it with no advance. the table is 32-bit DWARF
with a minimum instruction length of 1 and, since no row states an
operation index, one operation per instruction. a row's end column has no
place in DWARF and is not written.

Source: [`src/lower/dwarf/line.mach`](../../../../src/lower/dwarf/line.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Strings`](#strings) | `rec` | the strings the line tables and the units of an object name, each once in its line string section, which offset 0 holds the empty string at |
| [`Files`](#files) | `rec` | the files one line table lists |
| [`Writer`](#writer) | `rec` | what every line table of one object shares |

| Functions | |
| :--- | :--- |
| [`strings_init`](#strings_init) | the strings of `o`, whose section takes the id `added` |
| [`strings_dnit`](#strings_dnit) | give back what the strings hold |
| [`string_at`](#string_at) | the offset of the name `n` in the strings, added the first time it is named, refused for a name that holds a NUL byte |
| [`files_init`](#files_init) | no files, for a table of `o` |
| [`files_dnit`](#files_dnit) | give back what the files hold |
| [`files_clear`](#files_clear) | list no file again |
| [`files_add`](#files_add) | list the object's file `file` when the table lists it not yet, refused for a file past the object's table |
| [`files_all`](#files_all) | list every file of the object, each its own index |
| [`file_index`](#file_index) | the file the table of `f` names the object's file `file` as, file 1 rather than file 0 for its first, the file every sequence starts in |
| [`whole_index`](#whole_index) | the file the table of every file, as files_all lists them, names the object's file `file` as |
| [`encode`](#encode) | encode the line records of `o` into `out` as one DWARF 5 line table in the section `form` names, its names in the section of line strings `form` names, both kept whatever a link drops, for a target of `address`-byte addresses whose relocations `set` writes: the table of an object whose records state no units, a relocation naming the line table being pointed at it |
| [`writer`](#writer-1) | what the tables of `o` share, their names held in `strings` |
| [`table_of`](#table_of) | the table listing the files `f` lists and holding the sequences `seqs`, in that order, appended to `s`, whose section takes the id `section` and whose table starts there |
| [`advance`](#advance) | append a row `lines` lines and `bytes` bytes past the last one, in the shortest encoding: a special opcode when both advances fit one, the line advance by DW_LNS_advance_line when it does not, and the address advance by DW_LNS_const_add_pc and a special opcode or else by DW_LNS_advance_pc |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `DW_LNS_COPY` | `u8` | `0x01` | the standard opcodes of a line number program |
| `DW_LNS_ADVANCE_PC` | `u8` | `0x02` |  |
| `DW_LNS_ADVANCE_LINE` | `u8` | `0x03` |  |
| `DW_LNS_SET_FILE` | `u8` | `0x04` |  |
| `DW_LNS_SET_COLUMN` | `u8` | `0x05` |  |
| `DW_LNS_NEGATE_STMT` | `u8` | `0x06` |  |
| `DW_LNS_SET_BASIC_BLOCK` | `u8` | `0x07` |  |
| `DW_LNS_CONST_ADD_PC` | `u8` | `0x08` |  |
| `DW_LNS_FIXED_ADVANCE_PC` | `u8` | `0x09` |  |
| `DW_LNS_SET_PROLOGUE_END` | `u8` | `0x0a` |  |
| `DW_LNS_SET_EPILOGUE_BEGIN` | `u8` | `0x0b` |  |
| `DW_LNS_SET_ISA` | `u8` | `0x0c` |  |
| `DW_LNE_END_SEQUENCE` | `u8` | `0x01` | the extended opcodes written and read |
| `DW_LNE_SET_ADDRESS` | `u8` | `0x02` |  |
| `DW_LNE_SET_DISCRIMINATOR` | `u8` | `0x04` |  |
| `DW_LNCT_PATH` | `u64` | `0x1` | what an entry of a file or directory entry format holds |
| `DW_LNCT_DIRECTORY_INDEX` | `u64` | `0x2` |  |
| `DW_LNCT_MD5` | `u64` | `0x5` |  |
| `DW_FORM_STRING` | `u64` | `0x08` | the forms an entry format writes a value in |
| `DW_FORM_UDATA` | `u64` | `0x0f` |  |
| `DW_FORM_DATA16` | `u64` | `0x1e` |  |
| `DW_FORM_LINE_STRP` | `u64` | `0x1f` |  |
| `FIXED_ADVANCE_MAX` | `u64` | `0xffff` | DW_LNS_fixed_advance_pc takes a 16-bit operand, so a longer advance is written as several |

## Types

### Strings

```mach
pub rec Strings {
    s:     Sink;
    at:    Vector[u32];
    added: Id[Added];
}
```

the strings the line tables and the units of an object name, each once in
its line string section, which offset 0 holds the empty string at

| Field | Type | |
| :--- | :--- | :--- |
| `s` | `Sink` | the section's bytes |
| `at` | `Vector[u32]` | per name, its offset plus one, zero for one not held yet |
| `added` | `Id[Added]` | the id the section takes in the lowered record |

### Files

```mach
pub rec Files {
    list:  Vector[u32];
    index: Vector[u32];
}
```

the files one line table lists

| Field | Type | |
| :--- | :--- | :--- |
| `list` | `Vector[u32]` | the object's files it lists, in its order, the one at place i its file i + 1 and the first its file 0 as well |
| `index` | `Vector[u32]` | per object file, the file the table names it as, its place in the list plus one, zero for one it does not list |

### Writer

```mach
pub rec Writer {
    o:        *Object;
    set:      *Lookup;
    address:  u8;
    out:      *Lowered;
    resizing: *Resizing;
    absolute: *Kind;
    strings:  *Strings;
}
```

what every line table of one object shares

| Field | Type | |
| :--- | :--- | :--- |
| `o` | `*Object` | the object |
| `set` | `*Lookup` | the relocation set the target writes |
| `address` | `u8` | the target address size in bytes |
| `out` | `*Lowered` | the record the tables are added to |
| `resizing` | `*Resizing` | which sections the linker may resize |
| `absolute` | `*Kind` | the kind DW_LNE_set_address is relocated with |
| `strings` | `*Strings` | where the tables' names are held |

## Functions

### strings_init

```mach
pub fun strings_init(o: *Object, added: Id[Added]) res[Strings, Fail]
```

the strings of `o`, whose section takes the id `added`

### strings_dnit

```mach
pub fun strings_dnit(st: *Strings) err[Fail]
```

give back what the strings hold

### string_at

```mach
pub fun string_at(st: *Strings, o: *Object, n: Id[Name]) res[u32, Fail]
```

the offset of the name `n` in the strings, added the first time it is
named, refused for a name that holds a NUL byte

### files_init

```mach
pub fun files_init(o: *Object) res[Files, Fail]
```

no files, for a table of `o`

### files_dnit

```mach
pub fun files_dnit(f: *Files) err[Fail]
```

give back what the files hold

### files_clear

```mach
pub fun files_clear(f: *Files)
```

list no file again

### files_add

```mach
pub fun files_add(f: *Files, file: Id[File]) err[Fail]
```

list the object's file `file` when the table lists it not yet, refused
for a file past the object's table

### files_all

```mach
pub fun files_all(f: *Files, o: *Object) err[Fail]
```

list every file of the object, each its own index

### file_index

```mach
pub fun file_index(f: *Files, file: Id[File]) res[u64, Fail]
```

the file the table of `f` names the object's file `file` as, file 1 rather
than file 0 for its first, the file every sequence starts in

### whole_index

```mach
pub fun whole_index(file: Id[File]) u64
```

the file the table of every file, as files_all lists them, names the
object's file `file` as

### encode

```mach
pub fun encode(o: *Object, set: *Lookup, address: u8, form: *DwarfLine, out: *Lowered) err[Fail]
```

encode the line records of `o` into `out` as one DWARF 5 line table in the
section `form` names, its names in the section of line strings `form`
names, both kept whatever a link drops, for a target of `address`-byte
addresses whose relocations `set` writes: the table of an object whose
records state no units, a relocation naming the line table being pointed at
it. an object with no line sequence adds nothing. a refusal adds nothing
either:
- malformed, naming the sequence and the row, for a row or sequence end past
  its section's size, now that the size is final
- unsupported for files of which only some state an MD5, which one file
  table cannot hold, for an address size no absolute kind has, and for an
  advance over code the linker may resize when `set` has no 16-bit
  difference
- malformed for a name holding a NUL byte
- overflow for a table larger than a 32-bit unit length counts

### writer

```mach
pub fun writer(o: *Object, set: *Lookup, address: u8, out: *Lowered, resizing: *Resizing, strings: *Strings) res[Writer, Fail]
```

what the tables of `o` share, their names held in `strings`

### table_of

```mach
pub fun table_of(w: *Writer, f: *Files, seqs: *Vector[u32], s: *Sink, section: Id[Added]) err[Fail]
```

the table listing the files `f` lists and holding the sequences `seqs`, in
that order, appended to `s`, whose section takes the id `section` and whose
table starts there. a table of no sequence is a header alone

### advance

```mach
pub fun advance(s: *Sink, lines: i64, bytes: u64) err[Fail]
```

append a row `lines` lines and `bytes` bytes past the last one, in the
shortest encoding: a special opcode when both advances fit one, the line
advance by DW_LNS_advance_line when it does not, and the address advance by
DW_LNS_const_add_pc and a special opcode or else by DW_LNS_advance_pc

