[mink](../../README.md) / [lower](../README.md) / [dwarf](README.md) / **read**

# mink.lower.dwarf.read

a DWARF line table read into the object's file table and line sequences

every unit of the table is read: versions 2 through 5, 32 and 64-bit DWARF,
the file and directory tables of each and every opcode of its program. an
opcode a version adds and this does not know is skipped by the operand count
the header states, and an extended one by its length, as DWARF requires. a
unit's own numbering stops at the table: each file a row names is the
object's file of its directory and name, and directory 0 of a DWARF 5 table
is named as the directory it states, since the object's table leaves no
place for the producer's own directory. a row's address is a place in a
section, the place the relocation of its sequence's DW_LNE_set_address
names, less any distance a difference states over code the linker may
resize, and a sequence ends with its DW_LNE_end_sequence, which is no row.

what stops a program from being decoded is malformed and refused, naming the
offset. what is decoded and has no form in the model is unsupported, which
leaves the table as bytes, whole: a file table with an MD5 for only some
files, a string in a section not held plain, a form that names one by an
index, a sequence no relocation places in code of the object, rows out of
order, or a VLIW table's operation index.

a table is read twice over one walk, as frames are: with no object, to answer
whether it is decoded and stated, then into the object once its sections
exist.

Source: [`src/lower/dwarf/read.mach`](../../../../src/lower/dwarf/read.mach)

| Functions | |
| :--- | :--- |
| [`statable`](#statable) | whether the table `in` is decoded and stated by line records whole |
| [`state`](#state) | add the records of the table `in`, which `statable` answered for, to `o` |

---

## Functions

### statable

```mach
pub fun statable(a: *std.allocator.Allocator, in: *Read) res[bool, Fail]
```

whether the table `in` is decoded and stated by line records whole. a
program that stops the walk is refused naming its offset, as is a refused
allocation, and what the model cannot state answers false

### state

```mach
pub fun state(a: *std.allocator.Allocator, in: *Read, o: *Object) err[Fail]
```

add the records of the table `in`, which `statable` answered for, to `o`

