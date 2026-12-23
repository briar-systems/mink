[mink](../README.md) / [link](README.md) / **pieces**

# mink.link.pieces

the pieces of mergeable sections and the copies a link keeps of them

the merge phase fills this record and layout, relocate and the image writers
read it. a section of mergeable entries that the link merges is a member: it
is cut into pieces, one entry each, and belongs to the group of the output
section, kind, element size and alignment it merges with. every piece names
the piece whose bytes hold it: itself when it is kept, the first equal piece
in input order, or the longer piece it is the tail of. each group's kept
pieces lie end to end in one block, each at its group's alignment, and the
block lands where the group's first member in input order sits, the other
members taking no bytes of their own. a piece's place is where its bytes
start in the block, so every byte of a member reaches the same byte of the
copy kept for it. a kept piece carries its bytes, its kind and its element
size through its member and group, which is what a format that lowers
merged literals to sections of its own, one per literal named from its
contents, reads. a piece of entries equal by their target carries one
relocation, which is applied only where the piece is kept.

Source: [`src/link/pieces.mach`](../../../src/link/pieces.mach)

Uses types from [`mink.model.section`](../model/section.md).

| Type | | |
| :--- | :--- | :--- |
| [`Group`](#group) | `rec` | the members whose pieces merge with each other |
| [`Member`](#member) | `rec` | a section cut into pieces |
| [`Piece`](#piece) | `rec` | an entry of a member |
| [`Pieces`](#pieces) | `rec` | groups:  every group, in the order their first member was met members: every member, in input order pieces:  every piece, member by member slots:   each section of each input's member plus one, zero for a section          the link does not merge firsts:  the index in slots of each input's first section |
| [`Kept`](#kept) | `rec` | where a byte of a member is kept |

| Functions | |
| :--- | :--- |
| [`init`](#init) | an empty record of pieces |
| [`clear`](#clear) | forget every piece, so the phase can run again afresh |
| [`dnit`](#dnit) | give back every table the record holds |
| [`index`](#index) | a slot for each section of each input of `s`, none of them a member yet |
| [`slot_of`](#slot_of) | the slot of the section `at`, none for a section index gave none |
| [`add_member`](#add_member) | the member `m` joins the members, the section it names becoming one |
| [`member_of`](#member_of) | the member the section `at` is, none for a section the link does not merge |
| [`group_of`](#group_of) | the group of the member `m` |
| [`place_of`](#place_of) | where in its group's block the byte `offset` of the member `m` is kept, none when the byte lies in a piece a dropped atom left |
| [`kept_of`](#kept_of) | where the byte `offset` of the member `m` is kept as place_of finds it, and how much of its entry follows |
| [`own_copy`](#own_copy) | whether the bytes at `offset` of the section `at` are a copy the link keeps: every byte of a section the link does not merge, and of a kept piece, so a relocation of a piece another holds is applied by that one's own |
| [`named_byte`](#named_byte) | the byte of its section a reference by the section symbol at `offset` names, `held` the addend as the format holds it, which counts from the symbol |

---

## Types

### Group

```mach
pub rec Group {
    name:    Id[Name];
    kind:    *mink.model.section.Kind;
    entsize: u64;
    align:   u64;
    holder:  Ref;
    size:    u64;
}
```

the members whose pieces merge with each other

| Field | Type | |
| :--- | :--- | :--- |
| `name` | `Id[Name]` | the output section they lie in, in the link's names |
| `kind` | `*mink.model.section.Kind` | their kind, which states how they are cut |
| `entsize` | `u64` | the size of one element of their entries |
| `align` | `u64` | their alignment, which each kept piece starts at |
| `holder` | `Ref` | the first member in input order, where the block lands |
| `size` | `u64` | the size of the block |

### Member

```mach
pub rec Member {
    at:    Ref;
    group: Id[Group];
    first: u32;
    count: u32;
}
```

a section cut into pieces

| Field | Type | |
| :--- | :--- | :--- |
| `at` | `Ref` | the section |
| `group` | `Id[Group]` | the group it merges with |
| `first` | `u32` | its first piece, its pieces in offset order after it |
| `count` | `u32` | how many |

### Piece

```mach
pub rec Piece {
    member: Id[Member];
    offset: u64;
    size:   u64;
    live:   bool;
    kept:   Id[Piece];
    place:  u64;
}
```

an entry of a member

| Field | Type | |
| :--- | :--- | :--- |
| `member` | `Id[Member]` | the section holding it |
| `offset` | `u64` | where in it the piece starts, each piece ending where the next starts |
| `size` | `u64` | its size, its terminator included |
| `live` | `bool` | it lies outside every range a dropped atom left |
| `kept` | `Id[Piece]` | the piece whose bytes hold it, itself when it is kept |
| `place` | `u64` | where its bytes start in its group's block |

### Pieces

```mach
pub rec Pieces {
    groups:  Table[Group];
    members: Table[Member];
    pieces:  Table[Piece];
    slots:   Vector[u32];
    firsts:  Vector[u32];
}
```

groups:  every group, in the order their first member was met
members: every member, in input order
pieces:  every piece, member by member
slots:   each section of each input's member plus one, zero for a section
         the link does not merge
firsts:  the index in slots of each input's first section

### Kept

```mach
pub rec Kept {
    place: u64;
    room:  u64;
}
```

where a byte of a member is kept

| Field | Type | |
| :--- | :--- | :--- |
| `place` | `u64` | where in its group's block |
| `room` | `u64` | the bytes from it to the end of its entry |

## Functions

### init

```mach
pub fun init(a: *std.allocator.Allocator) Pieces
```

an empty record of pieces

| Parameter | |
| :--- | :--- |
| `a` | the allocator its tables live in |
| **returns** | the record, given back with dnit |

### clear

```mach
pub fun clear(p: *Pieces)
```

forget every piece, so the phase can run again afresh

### dnit

```mach
pub fun dnit(p: *Pieces) err[Fail]
```

give back every table the record holds

| Parameter | |
| :--- | :--- |
| `p` | the record |
| **returns** | the first refusal of a release, ok when every table was given back |

### index

```mach
pub fun index(p: *Pieces, s: *Inputs) err[Fail]
```

a slot for each section of each input of `s`, none of them a member yet

### slot_of

```mach
pub fun slot_of(p: *Pieces, at: Ref) opt[usize]
```

the slot of the section `at`, none for a section index gave none

### add_member

```mach
pub fun add_member(p: *Pieces, m: Member) res[Id[Member], Fail]
```

the member `m` joins the members, the section it names becoming one

### member_of

```mach
pub fun member_of(p: *Pieces, at: Ref) opt[Id[Member]]
```

the member the section `at` is, none for a section the link does not merge

### group_of

```mach
pub fun group_of(p: *Pieces, m: Id[Member]) *Group
```

the group of the member `m`

### place_of

```mach
pub fun place_of(p: *Pieces, m: Id[Member], offset: u64) res[opt[u64], Fail]
```

where in its group's block the byte `offset` of the member `m` is kept,
none when the byte lies in a piece a dropped atom left. an offset past the
member's last byte is refused, as no entry holds it to be kept by

### kept_of

```mach
pub fun kept_of(p: *Pieces, m: Id[Member], offset: u64) res[opt[Kept], Fail]
```

where the byte `offset` of the member `m` is kept as place_of finds it, and
how much of its entry follows

### own_copy

```mach
pub fun own_copy(p: *Pieces, at: Ref, offset: u64) res[bool, Fail]
```

whether the bytes at `offset` of the section `at` are a copy the link
keeps: every byte of a section the link does not merge, and of a kept
piece, so a relocation of a piece another holds is applied by that one's
own. an offset in no piece is refused

### named_byte

```mach
pub fun named_byte(offset: u64, held: i128) res[u64, Fail]
```

the byte of its section a reference by the section symbol at `offset`
names, `held` the addend as the format holds it, which counts from the
symbol. a byte before the section or past 64 bits is refused

