[mink](../README.md) / [link](README.md) / **relocatable**

# mink.link.relocatable

the relocatable object writer: the link's objects as one object a later
link takes

the output is one neutral object, written through the output format's
conversion from the neutral model, so every format that converts objects
builds it the one way. each kept section of each object input joins the
output section of its name, kind, flags, element size, priority, disposition
and the local facts that name it, in input order, padded to its alignment.
where the later link may delete bytes of what joined before it, as a RISC-V
linker relaxes code, the padding is the most that alignment can take, filler
the record before it states, which that link cuts down to what the moved
place needs. a member of a group and a section that depends on another stay
sections of their own, as the later link still chooses among group copies and
drops a dependent with its section. a group is kept only where resolution
kept its copy. a section the link reads rather than places, as a stack note
or a comment, is carried like any other.

a local symbol keeps its place, moved by where its section landed, and a
section symbol stands for its output section, the landing moving the addend
of each relocation that names it. each link name is one symbol: the
definition resolution chose, with the visibility every input's agree on,
or an undefined reference, weak only when every reference is, so a name
the link would define itself stays undefined for the later link. common
storage stays common, at the size and alignment resolution merged. a local
symbol whose value the format has state the features of its whole object is
one symbol of the output too, holding what the inputs' values merge into.

each relocation of a kept section is kept as a record against the output
section and symbols. one whose target lies in a section the link left out
is refused, unless it is in debug information, which describes the code
and is left as a final link leaves it: an absolute address written alone
is dropped with the tombstone of its section written into its field, and
any other relocation is dropped with its partners, the field holding what
the input wrote.

the facts of the output format settle merged travel as the object's own,
and a local fact travels with the section or symbol it names, as the
format's fact rules say where it names it. a local fact that names neither
describes its input's own header and is left behind. the settled traits,
every input's directives, notes, libraries, constant-time ranges and
bridges carry through, and the object marks address significance only when
every input does, so a later fold never folds what an unmarked input takes
the address of.

Source: [`src/link/relocatable.mach`](../../../src/link/relocatable.mach)

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `WRITER` | `Writer` | `Writer{...}` | the writer of the objects a link keeps for a later one |

