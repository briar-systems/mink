[mink](../README.md) / [format](README.md) / **significance**

# mink.format.significance

the address significance table an object holds

the table lists every symbol whose address the object takes as a value, not
only as the destination of a call or branch, as LLVM writes it and lld reads
it. ELF and COFF list each symbol by its symbol table index, an unsigned
LEB128 number, in a section of its own: SHT_LLVM_ADDRSIG linked to the
symbol table in ELF, `.llvm_addrsig` in COFF. Mach-O lists each by a
relocation naming it, in `__DATA,__llvm_addrsig`, which its reader reads.
it is no neutral section: to_neutral raises each symbol's `significant`
from it and states the object's `significance`, and from_neutral lowers an
object's significance into it, in every format alike. an object that states
none is read by a link from its relocations.

Source: [`src/format/significance.mach`](../../../src/format/significance.mach)

Uses types from [`mink.base.table`](../base/table.md).

| Functions | |
| :--- | :--- |
| [`decode`](#decode) | append to `out` each symbol table index the table `data` lists, in order, refusing one past 32 bits or a number the bytes cut short |
| [`encode`](#encode) | write to `out` the table of `o`, the index `perm` gives each of its significant symbols, in symbol order |
| [`raise`](#raise) | state on `o` that the symbols `listed` names are significant and every other is not, each index taken to its neutral symbol by `symbol` |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `SECTION` | `str` | `".llvm_addrsig"` | the name both formats give the section |

## Functions

### decode

```mach
pub fun decode(data: Bytes, out: *Vector[u32]) err[Fail]
```

append to `out` each symbol table index the table `data` lists, in order,
refusing one past 32 bits or a number the bytes cut short

### encode

```mach
pub fun encode(o: *Object, perm: *u32, out: *Sink) err[Fail]
```

write to `out` the table of `o`, the index `perm` gives each of its
significant symbols, in symbol order

### raise

```mach
pub fun raise(o: *Object, listed: *Vector[u32], symbol: fun(ptr, u32) opt[mink.base.table.Id[Symbol]], p: ptr)
```

state on `o` that the symbols `listed` names are significant and every
other is not, each index taken to its neutral symbol by `symbol`. a table
that names an index with no neutral symbol leaves `o` stating nothing, as
a link then decides from the relocations, which never folds less safely

| Parameter | |
| :--- | :--- |
| `listed` | the symbol table indices the object's tables list |
| `symbol` | the neutral symbol of a symbol table index, none for none |
| `p` | what `symbol` reads |

