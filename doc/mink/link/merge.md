[mink](../README.md) / [link](README.md) / **merge**

# mink.link.merge

the merge phase: the pieces of mergeable sections merged into one copy each

a live section whose kind states an entry rule is cut into pieces by that
rule, as strings of its element size, constants or pointers of it, the pieces
lying end to end so every byte is in one, so a section is merged by what its
kind states and never by which format it came from. its group is the output
section it is laid into, its kind, its element size and its alignment. pieces
equal by the kind's rule in one group are found through a hashed index and
kept once, the first in input order, so a link is deterministic. pieces of
strings and constants are equal by their bytes, so a section of them that
carries relocations is not cut, as its bytes alone do not say when two entries
are equal. where the link's tail rule holds and the kind's entries may share
tails, a string ending another kept one is kept as that one's tail: the
distinct strings in the order of their reversed bytes, each that ends the
nearest longer one before it at an offset its alignment allows sharing that
one's bytes. a piece of pointers carries one relocation at its start and is
equal to another of the same relocation kind, target and addend, so one
literal pointer is kept per target. the target is the byte the reference
reaches when it names a section's byte: of the block a merged string or
constant was kept in, so pointers to equal strings of two inputs are equal,
and otherwise of the section by its input. a reference to a name the link
defines nowhere in a section is to the definition it binds to. so pointers are
merged once the pieces of bytes are placed. the kept pieces lie in input order
in their group's block, each at the group's alignment, and a piece a dropped
atom left is no piece of the block. the phase runs before tables are reserved,
so layout sees the merged sizes. a format that lays out no image has no output
section to merge into, and layout refuses it.

Source: [`src/link/merge.mach`](../../../src/link/merge.mach)

| Type | | |
| :--- | :--- | :--- |
| [`In`](#in) | `rec` | names:    the link's names, which the output sections' names join resolved: the definition each name binds to, which a pointer's target is rows:     the rows each object's relocations are read through, which say           where a pointer's addend is held arch:     the link's architecture, which says which objects' code lands           apart rules:    how the output format lays an image out, which names the output           section a section is laid into, none for a format that lays out           none tails:    a string may be kept as the tail of a longer one, the link's tail           rule |

| Functions | |
| :--- | :--- |
| [`run`](#run) | cut the live mergeable sections into pieces and keep one copy of each, in `out`, which holds only this run's pieces |

---

## Types

### In

```mach
pub rec In {
    inputs:   *Inputs;
    names:    *Interner;
    live:     *Live;
    resolved: *Resolved;
    rows:     *Rows;
    arch:     *Arch;
    rules:    opt[*Rules];
    tails:    bool;
}
```

names:    the link's names, which the output sections' names join
resolved: the definition each name binds to, which a pointer's target is
rows:     the rows each object's relocations are read through, which say
          where a pointer's addend is held
arch:     the link's architecture, which says which objects' code lands
          apart
rules:    how the output format lays an image out, which names the output
          section a section is laid into, none for a format that lays out
          none
tails:    a string may be kept as the tail of a longer one, the link's tail
          rule

## Functions

### run

```mach
pub fun run(in: *In, out: *Pieces) err[Fail]
```

cut the live mergeable sections into pieces and keep one copy of each, in
`out`, which holds only this run's pieces

