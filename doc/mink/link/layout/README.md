[mink](../../README.md) / [link](../README.md) / **layout**

# mink.link.layout

the layout phase: surviving sections merge into output sections and
segments and take their addresses, relaxation and thunks iterating until
nothing moves. it reads no address an earlier run left, so running it again
after a later phase grows a table lays everything out afresh

every input section joins the output section its name and kind merge into,
by the format's rules row, in the order collection kept it, padded to its
alignment, with the atoms collection dropped cut out. the block of a group
of merged pieces takes the place of the group's first member, and every
other member takes no bytes, its bytes reaching the copies kept in the
block. common blocks and the
reserved tables follow as ordinary sections. output sections take the one
class of the format their flags and roles match, the classes' ranks give the
image order, and consecutive sections of one segment row share a segment.
the image is laid out from the base the link states, the host's when it
states none, and the system row says whether a loader maps the headers, the
system's page or else the architecture's the granule segments respect.
placement constraints state an address or an offset, an order, an
alignment, the region a section runs in and the region its bytes load in
for an output section, and the sections a constraint ranks come first among
those loaded alike, in the order it ranks them. a region admits only the
sections its access allows, a section runs and loads within its regions,
no two sections overlap where they run or where they load, and the loaded
bytes stay within the image's stated size. a refusal names both parties in
the conflicts. the output is the one
source of every address after it: each output section's, each input
section's landing and each symbol's final value, the image base, and each
name the link defines itself the address of the place the format's bound
symbols put it at. participants rerun the whole pass
until none reports a change, within a bound on passes.

The directory's root module is [`mink.link.layout`](../layout.md).

| Module | |
| :--- | :--- |
| [`order`](order.md) | contribution and image ordering under the selected format rules |

