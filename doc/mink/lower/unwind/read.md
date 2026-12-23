[mink](../../README.md) / [lower](../README.md) / [unwind](README.md) / **read**

# mink.lower.unwind.read

a runtime unwinder's DWARF table read into the object's frame records

parse.mach frames the records and reads their pointers through the one
table of DW_EH_PE codes, and this states them as frames: each FDE a frame of
the symbol its start is relocated against, its CIE's rules and its own. a
pointer is the relocation its field holds, DW_EH_PE_indirect naming a slot
the object holds. what the model has no form for leaves the table as bytes,
whole: a return address column other than the architecture's, a B or G
augmentation, a terminator, a pointer no relocation of an absolute or
place-relative kind names, a state remembered and never restored, or a call
frame instruction with no known length. an instruction the model has no
rule for but whose length is known is held as an escape of its bytes.

a table is read twice over one walk: first with no object, which allocates
nothing that lasts and answers whether the table is stated at all, before
the format has decided what its section is, then into the object once its
symbols exist.

Source: [`src/lower/unwind/read.mach`](../../../../src/lower/unwind/read.mach)

| Functions | |
| :--- | :--- |
| [`statable`](#statable) | whether the table `in` is stated by frames whole, `a` holding what the walk needs for as long as it takes |
| [`state`](#state) | add the frames of the table `in`, which `statable` answered for, to `o` |

---

## Functions

### statable

```mach
pub fun statable(a: *std.allocator.Allocator, in: *Read, u: *Unwind) res[bool, Fail]
```

whether the table `in` is stated by frames whole, `a` holding what the walk
needs for as long as it takes. only a refused allocation fails

### state

```mach
pub fun state(a: *std.allocator.Allocator, in: *Read, u: *Unwind, o: *Object) err[Fail]
```

add the frames of the table `in`, which `statable` answered for, to `o`

