[mink](../../README.md) / [link](../README.md) / [macho](README.md) / **convention**

# mink.link.macho.convention

the linking rules of Mach-O: how an image is bound

the page zero below __TEXT is the system's image base.

an import binds through the two-level namespace to the library that defines
it, so no strong definition of one image preempts another's, nothing is
copied and symbols carry no versions. a weak definition an image exports is
one of those of its name the loader takes one of for every image, so a
reference to it binds as one to an import does, the image's own among them.
only a reference with no entry to go through and no pointer for the loader to
write, as an address computed from the place, reaches the image's own
definition. a call to an import goes through a stub to the import's GOT slot
where the loader binds through chained fixups, and to its lazy pointer where
it binds through opcodes, the lazy pointer leading to a stub helper entry
until the loader's lazy binder binds it on the first call. a call to a weak
definition the loader takes one of goes to a GOT slot in both, as the loader
takes it before the image runs. any other reference to an import goes through
its GOT slot or a bound pointer, and an address the image holds is rebased.
where the loader signs the pointers it writes, the slot is a signed GOT slot.
a compact unwind entry's personality routine and the lazy binder are reached
through GOT slots of the linker's own. a reference to a thread-local variable
loads the address of the variable's descriptor from a pointer of its own, and
the descriptor binds the loader's accessor and holds the variable's offset in
the thread-local template. a variable the image exports has a descriptor
whether or not one of its own references reaches it. a variable another image
defines is its exported descriptor, so the pointer binds to it and the image
lays no descriptor of its own. the rows are disjoint. the image carries its
DWARF with every relocation applied for a debugger to read from the file.

Source: [`src/link/macho/convention.mach`](../../../../src/link/macho/convention.mach)

Uses types from [`mink.catalog.merge`](../../catalog/merge.md), [`mink.link.boundary`](../boundary.md), [`mink.link.dynamic`](../dynamic.md).

| Type | | |
| :--- | :--- | :--- |
| [`Pointers`](#pointers) | `rec` | a slot table whose section's type marks it a table of symbol pointers or stubs, each slot taking an entry of the indirect symbol table in order |
| [`Typed`](#typed) | `rec` | a slot table whose section's type marks what its slots are, and whose slots take no entry of the indirect symbol table |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `SECTION_JOIN` | `mink.link.boundary.Respell` | `boundary.Respell{...}` | how the name the link binds to the start of an output section spells its section's name |
| `CACHE_NAME` | `str` | `"__DATA,__data"` | the cell the lazy binder keeps the image's state in, __dyld_private, in the data the image writes as it runs |
| `RUNTIME` | `str` | `"@rpath/"` | the prefix of an install name the loader resolves through the runtime search paths of the image that loads the library |
| `SLOTS` | `Declarer` | `Declarer{...}` | the Mach-O slot tables the dynamic phase's entries reach |
| `POINTER_COUNT` | `usize` | `4` |  |
| `POINTERS` | `[POINTER_COUNT]Pointers` | `[POINTER_COUNT]Pointers{...}` |  |
| `TYPED_COUNT` | `usize` | `2` |  |
| `TYPED` | `[TYPED_COUNT]Typed` | `[TYPED_COUNT]Typed{...}` |  |
| `DYNAMIC` | `mink.link.dynamic.Rules` | `dynamic.Rules{...}` | the dynamic linking rules of Mach-O images |
| `FACTS` | `mink.catalog.merge.Rules` | `merge.Rules{...}` | how the facts Mach-O inputs carry merge |
| `LEAVING` | `Leaving` | `Leaving{...}` | the Apple accelerator tables, hash tables over one object's units that no reader takes concatenated and whose DIE offsets a link would move, are left out of every output, as a reader that finds none scans the units |

## Types

### Pointers

```mach
pub rec Pointers {
    table: *SlotTable;
    type:  *Constant;
    sized: bool;
}
```

a slot table whose section's type marks it a table of symbol pointers or
stubs, each slot taking an entry of the indirect symbol table in order

| Field | Type | |
| :--- | :--- | :--- |
| `table` | `*SlotTable` | the slot table |
| `type` | `*Constant` | its section's type |
| `sized` | `bool` | its section's reserved2 states the bytes of a slot, as a section of stubs does |

### Typed

```mach
pub rec Typed {
    table: *SlotTable;
    type:  *Constant;
}
```

a slot table whose section's type marks what its slots are, and whose
slots take no entry of the indirect symbol table

| Field | Type | |
| :--- | :--- | :--- |
| `table` | `*SlotTable` | the slot table |
| `type` | `*Constant` | its section's type |

