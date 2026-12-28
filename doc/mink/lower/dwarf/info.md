[mink](../../README.md) / [lower](../README.md) / [dwarf](README.md) / **info**

# mink.lower.dwarf.info

the object's debug records as DWARF 5 debugging information

a compile unit describes each atom the records name: an atom holding a
function's code, a located global or a line sequence. an atom is a whole
section, or in a section whose disposition splits it into atoms, the run
from one sized symbol to the next, as a link's garbage collection cuts it,
so a unit lives and dies with the code it describes. mirl places each
function and each global in a section or atom of its own, so a unit is one
item, and an atom holding several functions is one unit of them all. each
unit's contributions, its .debug_info, a line table of its own in
.debug_line, and .debug_loclists and .debug_rnglists when it has a list, are
appended to the object's section of their kind, and a link that drops the
unit's code drops each of them as a contribution of its own. the object
has a list section only where a unit writes a list. what every unit names
is held once per object: the abbreviations, the line strings, the object's
unit, its own type units, and the object's line table, a header of every
file. nothing they hold names a unit, so a link keeps the object's unit
while a unit naming it lives.

a unit's entry states its language, producer, name and directory, each name
a DW_FORM_line_strp into the line strings, its code by DW_AT_low_pc and
DW_AT_high_pc over one function, or by a range list over several, and its
line table by DW_AT_stmt_list. a unit's line table lists the files the unit
names, the object's first file first, and holds the sequences of its
section. the object's unit names the object's line table, whose file k + 1
is the object's file k. a unit's children are the
abstract entry of every callee inlined in it, then each function, then each
global. a function holds the variables of its own body, then its scopes,
each with the variables declared in it and the scopes within it: a block of
the source is a DW_TAG_lexical_block and an inlining a
DW_TAG_inlined_subroutine, each over the ranges of its code. a block with no
variable in or under it is left out, its inlinings written where it lies, and
a function of no variable and no inlining has no children. a callee's
abstract entry holds its own variables that the unit has a copy of, in its
own blocks. an inlined copy names that variable by DW_AT_abstract_origin and
states its location alone, and so does a copied block with its ranges.

a function the source declares is named as it is
there, as a global is, with whether other units see it, its result type and
its declaration's place, and so is its abstract entry. it states no
DW_AT_linkage_name, which a debugger takes over the source name, and its
symbol is named by the symbol table. a function the source declares nowhere
is named by its symbol. the object's unit holds every type a unit's
entry names, each type those name until every type named is written, and
each global with no place. a variable, parameter or global names its type
by DW_FORM_ref_addr, its entry's offset in .debug_info relocated against the
object's unit, and a type names another by DW_FORM_ref4 within its unit,
filled once every type is written. a structure, union, tagged union or
enumeration with a key is described once in a program: the object it is
the own type of writes it as a type unit after the object's unit, one
another object describes is a declaration naming that unit's signature
(DW_AT_signature), and a shared one, which every object naming it describes
alike, is a type unit of its own in a section of its own, in a group whose
signature is the unit's, where the format's links keep one copy of a group
of sections by its signature, and is written in each unit that names it
elsewhere. every unit that names a type unit other than its own holds a
declaration of it naming its signature, which is the hash of the type's key
alone, so every object names it alike without describing it. a tagged union
is a structure of its discriminant and a variant part of its cases. a scalar
debuggers know by another name than the source's is a typedef of the source's
name over a base type of theirs.

every address is written in place, a datum of the address width relocated
against the mark or symbol it names. a location or range list is named by
DW_FORM_sec_offset, relocated against its unit's list section past the
section's header. over code of fixed size a location list states each range
by its offsets from its function's start, which is the unit's base address
in a unit of one function and a DW_LLE_base_address otherwise, and a range
list an inlined range by its offsets likewise or by its start and length
(DW_RLE_offset_pair, DW_RLE_start_length). over code the linker may resize
each range states its two addresses (DW_LLE_start_end, DW_RLE_start_end). a
variable in one place over all of its function's code is located by an
expression alone. a variable's location list has an entry per range where
DWARF can state where it is, so a debugger reads it as optimised out
elsewhere: a frame slot or a webassembly location with steps over it is one
DWARF's expressions do not state. a global is at its symbol's address, a
thread-local at its symbol's offset in its thread's block before
DW_OP_form_tls_address in the form the format's row states, with no
location where the object's relocations write none of the row's kinds, and
one another unit defines is a declaration. a declaration's file and line,
and the unit's DW_AT_stmt_list, are written where the object has line
records. every reference between the sections is an offset relocated by
the section-relative kind against the start of the section it names. the
encoding is 32-bit DWARF.

Source: [`src/lower/dwarf/info.mach`](../../../../src/lower/dwarf/info.mach)

| Functions | |
| :--- | :--- |
| [`encode`](#encode) | encode the debug records of `o` into `out` as DWARF 5 debugging information in the sections `row` names, for a target of `address`-byte addresses whose relocations `set` writes, with a line table for each unit when `lines` says the object's line records lower to DWARF line tables |

---

## Functions

### encode

```mach
pub fun encode(o: *Object, set: *Lookup, row: *DwarfInfo, lines: bool, address: u8, out: *Lowered) err[Fail]
```

encode the debug records of `o` into `out` as DWARF 5 debugging
information in the sections `row` names, for a target of `address`-byte
addresses whose relocations `set` writes, with a line table for each unit
when `lines` says the object's line records lower to DWARF line tables. an
object with no debug records adds nothing. a refusal adds nothing either:
- malformed for a record naming a type, member, case, enumerator,
  parameter, step, piece, variable, range, scope, mark, symbol or file past
  its table, for a function whose marks lie in two sections or end before
  it starts, for a chain of scopes that loops, and for a variable's origin
  that is itself a copy
- unsupported for a function over code the linker may resize when `set`
  has no 32-bit difference, and for an address size no absolute kind has
- overflow for sections larger than 32-bit DWARF offsets reach

