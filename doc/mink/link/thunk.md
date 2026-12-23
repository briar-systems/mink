[mink](../README.md) / [link](README.md) / **thunk**

# mink.link.thunk

thunks, the layout participant that sends a branch whose target lies past
its reach through a veneer it lays in an island within that reach

after each layout pass the participant walks every relocation of every
section that landed, in input and record order, whose kind is a branch the
link may detour. the branch leads to the entry standing for its target
where its decision routes it through one, as a PLT entry, a stub or an
import thunk, and to its target's definition otherwise. a branch whose
value from its place fits its row goes there itself. one that does not
goes through a veneer toward the same place, with the same addend: one
already laid that lies within its reach, or a new one at the end of the
island right after its own input section, or of the one right before it
where only that lies within reach, as the early branches of a section
larger than their reach find, which the first branch there that needs one
makes. a veneer serves every branch in its reach. a veneer whose
template's indirect branch must land on a pad its destination does not
start with leads there through a landing pad, laid in the island right
before or right after the destination's section within the pad's reach and
shared by every veneer toward that place. islands and veneers only ever
grow, so the walk settles once a pass lays none and sends every branch as
the last pass did.

Source: [`src/link/thunk.mach`](../../../src/link/thunk.mach)

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `THUNKS` | `Participant` | `Participant{...}` | the layout participant that sends branches out of range through veneers |

