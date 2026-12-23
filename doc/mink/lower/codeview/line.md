[mink](../../README.md) / [lower](../README.md) / [codeview](README.md) / **line**

# mink.lower.codeview.line

the object's line records as CodeView C13 line subsections in .debug$S

the section starts with the C13 signature. each line sequence is one
DEBUG_S_LINES subsection: its header names the sequence's start by a
section-relative offset and a section index, both relocated against a label
there, and states how many bytes of code it covers, and a block follows for
each run of rows in one file. the file table is one DEBUG_S_FILECHKSMS
subsection, an entry per file in file order with its MD5 when it states one,
and the file names are one DEBUG_S_STRINGTABLE subsection whose first entry
is the empty string. a file stating a directory is named by the directory
and the name joined with a backslash, unless the name is absolute. a row's
line goes in the low 24 bits with its statement flag in the top bit, and
when any row of a sequence states a column the sequence writes a start and
an end column for every row. CodeView has no place for a row's basic block,
prologue and epilogue marks, instruction set or discriminator, which are not
written. a line offset is a number, so a sequence over code the linker may
resize is refused.

Source: [`src/lower/codeview/line.mach`](../../../../src/lower/codeview/line.mach)

| Functions | |
| :--- | :--- |
| [`encode`](#encode) | encode the line records of `o` into `out` as the .debug$S section, for a target whose relocations `set` writes |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `SECTION_NAME` | `str` | `".debug$S"` |  |
| `CV_SIGNATURE_C13` | `u32` | `4` |  |
| `DEBUG_S_LINES` | `u32` | `0xf2` |  |
| `DEBUG_S_STRINGTABLE` | `u32` | `0xf3` |  |
| `DEBUG_S_FILECHKSMS` | `u32` | `0xf4` |  |
| `CV_LINES_HAVE_COLUMNS` | `u16` | `0x1` |  |
| `CHKSUM_TYPE_NONE` | `u8` | `0` |  |
| `CHKSUM_TYPE_MD5` | `u8` | `1` |  |
| `LINE_MASK` | `u32` | `0xff_ffff` | the bits of a line entry: the start line, and the statement flag |
| `STATEMENT` | `u32` | `0x8000_0000` |  |
| `ALWAYS_STEP_INTO` | `u32` | `0xf0_0f00` | the line numbers CodeView reserves to mark code to step into and over |
| `NEVER_STEP_INTO` | `u32` | `0xfe_efee` |  |

## Functions

### encode

```mach
pub fun encode(o: *Object, set: *Lookup, out: *Lowered) err[Fail]
```

encode the line records of `o` into `out` as the .debug$S section, for a
target whose relocations `set` writes. an object with no line sequence adds
nothing. a refusal adds nothing either:
- unsupported when `set` has no row of the section-relative or the section
  index kind, for a sequence over code the linker may resize, and for a
  line CodeView reserves to mark stepping
- malformed, naming the sequence and the row, for a row or sequence end past
  its section's size, a row before its sequence's start or naming a file
  the object does not hold, a name holding a NUL byte, and rows out of order
- overflow for a line, column or size wider than its field

