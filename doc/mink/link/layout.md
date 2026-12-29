[mink](../README.md) / [link](README.md) / **layout**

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

Source: [`src/link/layout.mach`](../../../src/link/layout.mach)

Uses types from [`mink.base.fail`](../base/fail.md), [`mink.base.rule`](../base/rule.md), [`mink.link.reserve`](reserve.md), [`mink.link.template`](template.md), [`mink.model.section`](../model/section.md).

| Type | | |
| :--- | :--- | :--- |
| [`Region`](#region) | `rec` | a memory region output sections may be confined to |
| [`Constraint`](#constraint) | `rec` | what the link states of the output sections of one name, each fact absent unless stated |
| [`Constraints`](#constraints) | `rec` | the placement constraints of a link |
| [`Conflict`](#conflict) | `rec` | two parties a placement was refused over, an output section and another output section or a region, each by name |
| [`Participant`](#participant) | `rec` | what reruns layout until nothing moves, as relaxation, thunk insertion or a table that grows |
| [`Participants`](#participants) | `rec` | the participants of a format's layout, run in order after each pass |
| [`In`](#in) | `rec` | pieces:       the pieces of the merged sections and the copies kept target:       what the image is for host:         what the system says for the architecture, which says whether               a loader maps the image base:         the address the image is laid out from base_option:  the option that states the base, which a failure the base               causes refuses rules:        how the output format lays an image out thread:       how the thread pointer relates to the thread-local block for               the output pair, none where the pair states none constraints:  what the link states of where sections go participants: what reruns layout until nothing moves adjusted:     what the participants changed of the inputs' bytes, which               they write and each pass reads relocs:       the relocation rows of the output pair, which shape the               veneers a participant lays rows:         the rows each object's relocations are read through, whose               forms a participant chooses among dynamic:      what each relocation needs and the forms it may take traits:       the link's merged traits, which choose a veneer's template templates:    the code templates of the output pair, which shape the               veneers a participant lays, none for a pair with none assigned:     the index every entry and symbol reaches, which a form's               value may read folded:       the atoms folded into others, each landing where the atom               kept for it does weak:         how the format resolves an undefined weak reference, which a               form's value may read offsets:      whether the image places a section at a stated offset limit:        the passes layout may take |
| [`Merged`](#merged) | `rec` | an output section |
| [`Landing`](#landing) | `rec` | where an input section landed |
| [`Cut`](#cut) | `rec` | a range cut from an input section, start up to end, of which removed bytes are cut from the output |
| [`Segment`](#segment) | `rec` | a load segment |
| [`Placed`](#placed) | `rec` | where a reserved table or a common block landed: the output section holding it and its offset there |
| [`Spot`](#spot) | `tag` | where layout put a reserved table |
| [`Span`](#span) | `rec` | the bytes a table spans in the image |
| [`Anchors`](#anchors) | `rec` | the anchors thread-local offsets count from |
| [`Tls`](#tls) | `rec` | the thread-local block: the output sections that carry thread-local data, which a loader copies for each thread |
| [`Position`](#position) | `rec` | where a byte of an input section landed |
| [`Layout`](#layout) | `rec` | the one source of every address after layout |
| [`Tail`](#tail) | `rec` | the output sections no segment loads, which follow every loaded byte in image order |
| [`Tailed`](#tailed) | `rec` | a section of the tail as the file holds it: its size there, zero for one with no bytes in the file, and the alignment of its offset |
| [`Base`](#base) | `tag` | what the value of a name the link defines itself lies relative to |
| [`Bounded`](#bounded) | `rec` | the value of a name the link defines itself |
| [`Named`](#named) | `rec` | the output section a section is laid into |
| [`Isles`](#isles) | `rec` | the islands that lie beside one landing, each plus one, zero for none |

| Functions | |
| :--- | :--- |
| [`place_tail`](#place_tail) | place the sections of the tail, the k-th in image order as `sizes` k says, writing each one's offset to `offsets`, and the end of the last |
| [`init`](#init) | an empty layout, which run fills |
| [`constraints`](#constraints-1) | an empty set of placement constraints, stating no size |
| [`constraints_dnit`](#constraints_dnit) | give back the tables of the placement constraints `c` |
| [`run`](#run) | lay the link out, pass after pass while a participant reports a change, refused once the passes reach the limit without settling |
| [`locate`](#locate) | where the byte `offset` of the input section `at` lands, none when the section did not survive or the byte lies in a dropped atom |
| [`folded_at`](#folded_at) | whether the byte `offset` of the input section `at` lies in an atom folded into another |
| [`locate_own`](#locate_own) | where the byte `offset` of the input section `at` itself lands, as locate finds it but for a byte of a folded atom, which lands nowhere, as what describes that atom's own code describes code the image does not hold |
| [`landing_of`](#landing_of) | where the input section `at` landed, none when it did not survive |
| [`landing_at`](#landing_at) | where the input section holding the byte `offset` of the input section `at` landed: the section of the atom kept for it where a folded atom holds the byte, none when that section did not survive |
| [`landed_in`](#landed_in) | the output section the input section `at` landed in, none when it did not survive |
| [`value_of`](#value_of) | the final value of the symbol `s` of the input `in`, none when it has no address |
| [`named`](#named-1) | the output section the section `s` of `o` is laid into under the rules `r` in a link for `link`, its name interned in `names` |
| [`landed`](#landed) | mark in `out`, by name id, each output section a section of `refs` is laid into under the rules `r` in a link for `link` |
| [`sides`](#sides) | per landing of `l`, the islands of `r` that lie beside it into `out`, each island's input section having landed and no two islands lying on one side of one section |
| [`check`](#check) | refuse classes two of which can take one section, a defect of mink, and index the classes in `a` as they are checked |
| [`place`](#place) | place every reserved table where its placement puts it: at the end of the output section of its region that has the table's name, or in an output section of its own, or in the headers at the start of the file, or after every other byte of the file, left to the image writer, or in islands the merge of the input sections already laid |
| [`slot_address`](#slot_address) | the address of the slot of role `role` the target `index` takes, read back from where layout put its table |
| [`slot_position`](#slot_position) | where the slot of role `role` the target `index` takes lies: the output section holding its table, its offset there, its address and its file offset, read back from where layout put its table |
| [`table_position`](#table_position) | where the reserved table `id` starts: the output section holding it, its offset there, its address and its file offset |
| [`at_offset`](#at_offset) | where the place `within` bytes into the reserved table `id` lies |
| [`veneer_position`](#veneer_position) | where the veneer `v` lies, read back from where layout put its island |
| [`veneer_address`](#veneer_address) | the address of the veneer `v` |
| [`lead`](#lead) | the address the veneer `v` leads to: the landing pad it reaches its destination through, or its destination past its addend |
| [`destination`](#destination) | the address of what a veneer leads to: a symbol's final value or an entry the link made |
| [`linked_value`](#linked_value) | the value layout gave the name `name` the link defines itself, none for a name it does not define |
| [`got_address`](#got_address) | the address of the GOT base, the start of the output section holding the table that starts the GOT |
| [`section_index`](#section_index) | the index of the output section `m` in the format's section table, absent where the format's relocations name none |
| [`thread_block`](#thread_block) | the thread-local block, refused when no section carries thread-local data |
| [`block_offset`](#block_offset) | the offset of the address `at` in the thread-local block, refused when no section carries thread-local data or the address lies outside the block |
| [`thread_anchors`](#thread_anchors) | where the thread-local block's offsets count from, refused when no section carries thread-local data or the format states no thread pointer layout for the architecture |
| [`span_of`](#span_of) | the bytes the reserved table `id` spans, read back from where layout put it |
| [`clear`](#clear) | forget everything a run laid out, so layout can run again afresh |
| [`dnit`](#dnit) | give back every table the layout holds |
| [`unstated`](#unstated) | refuse a link that moves what an unstated section's offsets name: an input with a section holding offsets no relocation states (object.Section's unstated) whose describing sections do not each land where the object put them, from the start of their output section |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `READABLE` | `u8` | `1` | the access a memory region allows, each a bit of a region's access |
| `WRITABLE` | `u8` | `2` |  |
| `EXECUTABLE` | `u8` | `4` |  |
| `PASSES` | `u32` | `32` | the passes a layout may take before it is refused as not converging |

## Types

### Region

```mach
pub rec Region {
    name:   Id[Name];
    start:  u64;
    size:   u64;
    access: u8;
}
```

a memory region output sections may be confined to

| Field | Type | |
| :--- | :--- | :--- |
| `access` | `u8` | what it allows, of READABLE, WRITABLE and EXECUTABLE |

### Constraint

```mach
pub rec Constraint {
    section:   Id[Name];
    spelling:  str;
    address:   opt[u64];
    offset:    opt[u64];
    order:     opt[u32];
    align:     opt[u64];
    region:    opt[Id[Region]];
    load:      opt[Id[Region]];
    named:     Asked;
    offset_at: u64;
}
```

what the link states of the output sections of one name, each fact absent
unless stated

| Field | Type | |
| :--- | :--- | :--- |
| `section` | `Id[Name]` | the output sections' name, in the link's names |
| `spelling` | `str` | that name as the caller stated it, borrowed from the caller, which a refusal names |
| `address` | `opt[u64]` | the address the section starts at |
| `offset` | `opt[u64]` | where the section starts from the start of its region, from the image base where it lies in none |
| `order` | `opt[u32]` | its rank, the ranked sections first in rank order |
| `align` | `opt[u64]` | an alignment it takes beyond its inputs' |
| `region` | `opt[Id[Region]]` | the memory region it runs in |
| `load` | `opt[Id[Region]]` | the memory region its bytes load in, the one it runs in when absent |
| `named` | `Asked` | the element of the link's options that first names the section, which a refusal of the constraint names |
| `offset_at` | `u64` | the element of the options' offsets that states `offset` |

### Constraints

```mach
pub rec Constraints {
    sections: Table[Constraint];
    regions:  Table[Region];
    size:     opt[u64];
}
```

the placement constraints of a link

| Field | Type | |
| :--- | :--- | :--- |
| `size` | `opt[u64]` | the bytes the image takes from its base, which its loaded bytes stay within, none where the link states none |

### Conflict

```mach
pub rec Conflict {
    first:  Id[Name];
    second: Id[Name];
    why:    str;
}
```

two parties a placement was refused over, an output section and another
output section or a region, each by name. a refusal about one section alone
names it as both

| Field | Type | |
| :--- | :--- | :--- |
| `why` | `str` | the refusal, static |

### Participant

```mach
pub rec Participant {
    name: str;
    step: fun(*In, *Layout) res[bool, Fail];
}
```

what reruns layout until nothing moves, as relaxation, thunk insertion or a
table that grows. a participant that edits the inputs' bytes or chooses the
forms of relocations restates its own records of the adjusted record each
step, under its name, and leaves every other participant's

| Field | Type | |
| :--- | :--- | :--- |
| `name` | `str` | its spelling in a diagnostic, and the name its records carry |
| `step` | `fun(*In, *Layout) res[bool, Fail]` | reads the layout a pass made and changes what the next pass reads, true when it changed anything |

### Participants

```mach
pub rec Participants {
    rows:  **Participant;
    count: usize;
}
```

the participants of a format's layout, run in order after each pass

| Field | Type | |
| :--- | :--- | :--- |
| `rows` | `**Participant` | the participants |
| `count` | `usize` | how many |

### In

```mach
pub rec In {
    inputs:       *Inputs;
    names:        *Interner;
    resolved:     *Resolved;
    live:         *Live;
    pieces:       *Pieces;
    reserved:     *Reserved;
    kind:         *Kind;
    target:       *Target;
    host:         *Host;
    base:         u64;
    base_option:  mink.base.fail.Option;
    rules:        *Rules;
    thread:       opt[*Thread];
    constraints:  *Constraints;
    participants: Participants;
    adjusted:     *Adjusted;
    relocs:       *Lookup;
    rows:         *Rows;
    dynamic:      *Dynamic;
    traits:       *Vector[Trait];
    templates:    opt[*mink.link.template.Set];
    assigned:     *Assigned;
    folded:       *Folded;
    weak:         Weak;
    offsets:      bool;
    limit:        u32;
}
```

pieces:       the pieces of the merged sections and the copies kept
target:       what the image is for
host:         what the system says for the architecture, which says whether
              a loader maps the image
base:         the address the image is laid out from
base_option:  the option that states the base, which a failure the base
              causes refuses
rules:        how the output format lays an image out
thread:       how the thread pointer relates to the thread-local block for
              the output pair, none where the pair states none
constraints:  what the link states of where sections go
participants: what reruns layout until nothing moves
adjusted:     what the participants changed of the inputs' bytes, which
              they write and each pass reads
relocs:       the relocation rows of the output pair, which shape the
              veneers a participant lays
rows:         the rows each object's relocations are read through, whose
              forms a participant chooses among
dynamic:      what each relocation needs and the forms it may take
traits:       the link's merged traits, which choose a veneer's template
templates:    the code templates of the output pair, which shape the
              veneers a participant lays, none for a pair with none
assigned:     the index every entry and symbol reaches, which a form's
              value may read
folded:       the atoms folded into others, each landing where the atom
              kept for it does
weak:         how the format resolves an undefined weak reference, which a
              form's value may read
offsets:      whether the image places a section at a stated offset
limit:        the passes layout may take

### Merged

```mach
pub rec Merged {
    name:     Id[Name];
    kind:     *mink.model.section.Kind;
    flags:    mink.model.section.Flags;
    align:    u64;
    entsize:  u64;
    size:     u64;
    address:  u64;
    loads:    u64;
    offset:   u64;
    segment:  opt[Id[Segment]];
    position: u32;
}
```

an output section

| Field | Type | |
| :--- | :--- | :--- |
| `name` | `Id[Name]` | its name, in the link's names |
| `kind` | `*mink.model.section.Kind` | the role it plays |
| `flags` | `mink.model.section.Flags` | the flags it carries |
| `align` | `u64` | its alignment |
| `entsize` | `u64` | the size of one of its entries, zero where its inputs state none or state different sizes |
| `size` | `u64` | its size in memory |
| `address` | `u64` | where it runs, zero for a section no segment loads |
| `loads` | `u64` | where its bytes are loaded, its address unless it loads in another region |
| `offset` | `u64` | where its bytes sit in the file |
| `segment` | `opt[Id[Segment]]` | the load segment holding it |
| `position` | `u32` | its place in image order |

### Landing

```mach
pub rec Landing {
    at:        Ref;
    merged:    Id[Merged];
    offset:    u64;
    size:      u64;
    source:    u64;
    cut_first: u32;
    cut_count: u32;
    lead:      u64;
}
```

where an input section landed

| Field | Type | |
| :--- | :--- | :--- |
| `merged` | `Id[Merged]` | the output section |
| `offset` | `u64` | where in it the section starts |
| `size` | `u64` | its size there, once the atoms collection dropped are cut out |
| `source` | `u64` | its size in the input |
| `cut_first` | `u32` | its first cut |
| `cut_count` | `u32` | how many |
| `lead` | `u64` | the bytes laid right before it that a bridge of a function at its start fills, zero for none |

### Cut

```mach
pub rec Cut {
    start:   u64;
    end:     u64;
    removed: u64;
    drops:   bool;
    before:  u64;
}
```

a range cut from an input section, start up to end, of which removed bytes
are cut from the output. a range a dropped atom left drops its bytes, and
removes the whole range where an edit restores the alignment of the bytes
after it, and otherwise a multiple of the section's alignment so every byte
after it keeps its alignment. a range an edit deletes removes the whole
range, and a byte in it lands where the range was

| Field | Type | |
| :--- | :--- | :--- |
| `drops` | `bool` | the bytes in the range have no place in the output |
| `before` | `u64` | the bytes the section's earlier cuts removed |

### Segment

```mach
pub rec Segment {
    load:        opt[*Load];
    own:         opt[Id[Name]];
    flags:       mink.model.section.Flags;
    address:     u64;
    loads:       u64;
    offset:      u64;
    file_size:   u64;
    memory_size: u64;
    align:       u64;
}
```

a load segment

| Field | Type | |
| :--- | :--- | :--- |
| `load` | `opt[*Load]` | the format's segment it is, none for a segment a table takes for itself and for one an object names of its own |
| `own` | `opt[Id[Name]]` | the name of a segment an object names of its own, none for any other |
| `flags` | `mink.model.section.Flags` | the flags it maps with |
| `address` | `u64` | where it runs |
| `loads` | `u64` | where its bytes are loaded, its address unless its sections load in another region |
| `offset` | `u64` | where its bytes sit in the file |
| `file_size` | `u64` | how many of its bytes the file holds |
| `memory_size` | `u64` | its size in memory |
| `align` | `u64` | the alignment its address and offset agree modulo, one where they need not agree |

### Placed

```mach
pub rec Placed {
    merged: Id[Merged];
    offset: u64;
}
```

where a reserved table or a common block landed: the output section holding
it and its offset there

### Spot

```mach
pub tag Spot: u8 {
    section: Placed;
    header:  u64;
    file_end;
    islands;
}
```

where layout put a reserved table

| Case | Payload | |
| :--- | :--- | :--- |
| `section` | `Placed` | in an output section |
| `header` | `u64` | at this offset into the headers at the start of the file |
| `file_end` |  | after every other byte of the file, where the image writer puts it |
| `islands` |  | in its islands, each where the layout's islands say |

### Span

```mach
pub rec Span {
    address: u64;
    size:    u64;
}
```

the bytes a table spans in the image

### Anchors

```mach
pub rec Anchors {
    tp:  u64;
    dtp: u64;
}
```

the anchors thread-local offsets count from

| Field | Type | |
| :--- | :--- | :--- |
| `tp` | `u64` | the address thread pointer offsets count from |
| `dtp` | `u64` | the address dynamic thread vector offsets count from |

### Tls

```mach
pub rec Tls {
    address: u64;
    size:    u64;
    align:   u64;
    anchors: opt[Anchors];
}
```

the thread-local block: the output sections that carry thread-local data,
which a loader copies for each thread

| Field | Type | |
| :--- | :--- | :--- |
| `address` | `u64` | where the block starts |
| `size` | `u64` | its size in memory |
| `align` | `u64` | its alignment |
| `anchors` | `opt[Anchors]` | where its offsets count from, absent where the format states no thread pointer layout for the architecture |

### Position

```mach
pub rec Position {
    merged:  Id[Merged];
    offset:  u64;
    address: u64;
    file:    u64;
    room:    u64;
}
```

where a byte of an input section landed

| Field | Type | |
| :--- | :--- | :--- |
| `merged` | `Id[Merged]` | the output section |
| `offset` | `u64` | where in it |
| `address` | `u64` | its address |
| `file` | `u64` | its offset in the file |
| `room` | `u64` | the bytes from it to the end of what landed there: the input section or the kept entry of a merged one that holds it, or the output section for a table or a veneer |

### Layout

```mach
pub rec Layout {
    merged:    Table[Merged];
    index:     MapBy[MergedKey, u32];
    named:     MapBy[u32, u32];
    prior:     Vector[u32];
    order:     Vector[Id[Merged]];
    landings:  Table[Landing];
    cuts:      Vector[Cut];
    segments:  Table[Segment];
    tables:    Vector[Spot];
    islands:   Vector[Placed];
    slots:     Vector[u32];
    firsts:    Vector[u32];
    values:    Vector[opt[u64]];
    starts:    Vector[u32];
    conflicts: Vector[Conflict];
    sections:  opt[u64];
    tls:       opt[Tls];
    header:    u64;
    end:       u64;
    tail:      Tail;
    rounds:    u32;
    base:      u64;
    loaded:    Span;
    bounds:    Vector[Bounded];
    folded:    *Folded;
}
```

the one source of every address after layout

| Field | Type | |
| :--- | :--- | :--- |
| `merged` | `Table[Merged]` | the output sections, in the order they were made |
| `index` | `MapBy[MergedKey, u32]` | the output sections by name and kind |
| `named` | `MapBy[u32, u32]` | the last output section of each name, by name |
| `prior` | `Vector[u32]` | each output section's previous one of the same name plus one, zero for the first |
| `order` | `Vector[Id[Merged]]` | the output sections in image order |
| `landings` | `Table[Landing]` | where every input section landed, in the order collection kept them |
| `cuts` | `Vector[Cut]` | the ranges cut from the landed sections, landing by landing, each landing's ascending |
| `segments` | `Table[Segment]` | the load segments, in address order |
| `tables` | `Vector[Spot]` | where every reserved table landed, one row per reservation in reservation order |
| `islands` | `Vector[Placed]` | where every island landed, one row per island in the order the link made them |
| `slots` | `Vector[u32]` | each section of each input's landing plus one, zero for a section that did not survive |
| `firsts` | `Vector[u32]` | the index in slots of each input's first section |
| `values` | `Vector[opt[u64]]` | the final value of each symbol of each input, none for one that has no address, as an import or a symbol of a dropped atom |
| `starts` | `Vector[u32]` | the index in values of each input's first symbol |
| `conflicts` | `Vector[Conflict]` | the placements a run was refused over, naming both parties |
| `sections` | `opt[u64]` | the index of the first output section in the format's section table, absent where no relocation names one |
| `tls` | `opt[Tls]` | the thread-local block, none when no section carries thread-local data |
| `header` | `u64` | the bytes the format's headers take at the start of the file, the tables placed after the header together |
| `end` | `u64` | the end of the last output section's bytes in the file |
| `tail` | `Tail` | where the output sections no segment loads lie |
| `rounds` | `u32` | how many passes layout took to reach its fixed point |
| `base` | `u64` | the address the image was laid out from |
| `loaded` | `Span` | the loaded data as a whole, from the lowest loaded address to the end of the highest, empty at the image base when nothing is loaded |
| `bounds` | `Vector[Bounded]` | the value of each name the link defines itself, in the order of the resolve phase's linked names |
| `folded` | `*Folded` | the atoms folded into others, whose bytes land on those of the atom kept for each, nil before a run |

### Tail

```mach
pub rec Tail {
    first: u32;
    start: u64;
    align: u64;
}
```

the output sections no segment loads, which follow every loaded byte in
image order

| Field | Type | |
| :--- | :--- | :--- |
| `first` | `u32` | the place in image order of the first of them, the count of output sections where there are none |
| `start` | `u64` | the file offset after the last loaded byte, where they start |
| `align` | `u64` | the least alignment of each one's file offset |

### Tailed

```mach
pub rec Tailed {
    size:  u64;
    align: u64;
}
```

a section of the tail as the file holds it: its size there, zero for one
with no bytes in the file, and the alignment of its offset

### Base

```mach
pub tag Base: u8 {
    absolute;
    section: Id[Merged];
    headers;
}
```

what the value of a name the link defines itself lies relative to

| Case | Payload | |
| :--- | :--- | :--- |
| `absolute` |  | nothing, an address that stays put where the image moves |
| `section` | `Id[Merged]` | the output section it lies relative to |
| `headers` |  | the headers a loader maps at the start of the image, which lie in no output section |

### Bounded

```mach
pub rec Bounded {
    value: u64;
    base:  Base;
}
```

the value of a name the link defines itself

| Field | Type | |
| :--- | :--- | :--- |
| `value` | `u64` | its address |
| `base` | `Base` | what it lies relative to |

### Named

```mach
pub rec Named {
    name:    Id[Name];
    key:     *u8;
    key_len: usize;
    gather:  usize;
}
```

the output section a section is laid into

| Field | Type | |
| :--- | :--- | :--- |
| `name` | `Id[Name]` | its name, in the link's names |
| `key` | `*u8` | the key that orders the section there, nil where none does |
| `key_len` | `usize` | its bytes |
| `gather` | `usize` | the place of the row of the rules' gathers that lays it there, plus one, zero where its own name does |

### Isles

```mach
pub rec Isles {
    before: u32;
    after:  u32;
}
```

the islands that lie beside one landing, each plus one, zero for none

| Field | Type | |
| :--- | :--- | :--- |
| `before` | `u32` | the island right before its input section |
| `after` | `u32` | the island right after it |

## Functions

### place_tail

```mach
pub fun place_tail(l: *Layout, sizes: *Vector[Tailed], offsets: *Vector[u64]) res[u64, Fail]
```

place the sections of the tail, the k-th in image order as `sizes` k says,
writing each one's offset to `offsets`, and the end of the last

### init

```mach
pub fun init(a: *std.allocator.Allocator) Layout
```

an empty layout, which run fills

| Parameter | |
| :--- | :--- |
| `a` | the allocator its tables live in |
| **returns** | the layout, given back with dnit |

### constraints

```mach
pub fun constraints(a: *std.allocator.Allocator) Constraints
```

an empty set of placement constraints, stating no size

| Parameter | |
| :--- | :--- |
| `a` | the allocator its tables live in |
| **returns** | the constraints, given back with constraints_dnit |

### constraints_dnit

```mach
pub fun constraints_dnit(c: *Constraints) err[Fail]
```

give back the tables of the placement constraints `c`

| Parameter | |
| :--- | :--- |
| `c` | the constraints |
| **returns** | the first refusal of a release, ok when both tables were given back |

### run

```mach
pub fun run(in: *In, out: *Layout) err[Fail]
```

lay the link out, pass after pass while a participant reports a change,
refused once the passes reach the limit without settling. every pass starts
afresh from the inputs and what the participants changed

### locate

```mach
pub fun locate(l: *Layout, p: *Pieces, at: Ref, offset: u64) res[opt[Position], Fail]
```

where the byte `offset` of the input section `at` lands, none when the
section did not survive or the byte lies in a dropped atom. a byte of a
folded atom lands on the same byte of the atom kept for it, and a byte of a
merged section on the same byte of the copy kept for it in its group's
block, which `p` records. an offset past the section's end is refused

### folded_at

```mach
pub fun folded_at(l: *Layout, at: Ref, offset: u64) bool
```

whether the byte `offset` of the input section `at` lies in an atom folded
into another

### locate_own

```mach
pub fun locate_own(l: *Layout, p: *Pieces, at: Ref, offset: u64) res[opt[Position], Fail]
```

where the byte `offset` of the input section `at` itself lands, as locate
finds it but for a byte of a folded atom, which lands nowhere, as what
describes that atom's own code describes code the image does not hold

### landing_of

```mach
pub fun landing_of(l: *Layout, at: Ref) opt[Id[Landing]]
```

where the input section `at` landed, none when it did not survive

### landing_at

```mach
pub fun landing_at(l: *Layout, at: Ref, offset: u64) opt[Id[Landing]]
```

where the input section holding the byte `offset` of the input section `at`
landed: the section of the atom kept for it where a folded atom holds the
byte, none when that section did not survive

### landed_in

```mach
pub fun landed_in(l: *Layout, at: Ref) opt[Id[Merged]]
```

the output section the input section `at` landed in, none when it did not
survive

### value_of

```mach
pub fun value_of(l: *Layout, in: Id[Input], s: Id[Symbol]) opt[u64]
```

the final value of the symbol `s` of the input `in`, none when it has no
address

### named

```mach
pub fun named(names: *Interner, r: *Rules, link: *Arch, o: *Object, s: *Section) res[Named, Fail]
```

the output section the section `s` of `o` is laid into under the rules `r`
in a link for `link`, its name interned in `names`

### landed

```mach
pub fun landed(names: *Interner, r: *Rules, link: *Arch, inputs: *Inputs, refs: *Vector[Ref], out: *Vector[bool]) err[Fail]
```

mark in `out`, by name id, each output section a section of `refs` is
laid into under the rules `r` in a link for `link`

### sides

```mach
pub fun sides(l: *Layout, r: *Reserved, out: *Vector[Isles]) err[Fail]
```

per landing of `l`, the islands of `r` that lie beside it into `out`, each
island's input section having landed and no two islands lying on one side
of one section

### check

```mach
pub fun check(r: *Rules, a: *std.allocator.Allocator) res[mink.base.rule.Index, Fail]
```

refuse classes two of which can take one section, a defect of mink, and
index the classes in `a` as they are checked

### place

```mach
pub fun place(l: *Layout, r: *Reserved) err[Fail]
```

place every reserved table where its placement puts it: at the end of the
output section of its region that has the table's name, or in an output
section of its own, or in the headers at the start of the file, or after
every other byte of the file, left to the image writer, or in islands the
merge of the input sections already laid. a table that takes
its section past the format's limit is refused with the reason

### slot_address

```mach
pub fun slot_address(l: *Layout, r: *Reserved, role: *SlotRole, index: u32) res[u64, Fail]
```

the address of the slot of role `role` the target `index` takes, read back
from where layout put its table

### slot_position

```mach
pub fun slot_position(l: *Layout, r: *Reserved, role: *SlotRole, index: u32) res[Position, Fail]
```

where the slot of role `role` the target `index` takes lies: the output
section holding its table, its offset there, its address and its file
offset, read back from where layout put its table

### table_position

```mach
pub fun table_position(l: *Layout, id: Id[Reservation]) res[Position, Fail]
```

where the reserved table `id` starts: the output section holding it, its
offset there, its address and its file offset

### at_offset

```mach
pub fun at_offset(l: *Layout, id: Id[Reservation], within: u64) res[Position, Fail]
```

where the place `within` bytes into the reserved table `id` lies

### veneer_position

```mach
pub fun veneer_position(l: *Layout, r: *Reserved, v: u32) res[Position, Fail]
```

where the veneer `v` lies, read back from where layout put its island

### veneer_address

```mach
pub fun veneer_address(l: *Layout, r: *Reserved, v: u32) res[u64, Fail]
```

the address of the veneer `v`

### lead

```mach
pub fun lead(l: *Layout, r: *Reserved, v: u32) res[u64, Fail]
```

the address the veneer `v` leads to: the landing pad it reaches its
destination through, or its destination past its addend

### destination

```mach
pub fun destination(l: *Layout, r: *Reserved, t: mink.link.reserve.Toward) res[u64, Fail]
```

the address of what a veneer leads to: a symbol's final value or an entry
the link made

### linked_value

```mach
pub fun linked_value(l: *Layout, r: *Resolved, name: Id[Name]) opt[u64]
```

the value layout gave the name `name` the link defines itself, none for a
name it does not define

### got_address

```mach
pub fun got_address(l: *Layout, r: *Reserved) res[u64, Fail]
```

the address of the GOT base, the start of the output section holding the
table that starts the GOT

### section_index

```mach
pub fun section_index(l: *Layout, m: Id[Merged]) opt[u64]
```

the index of the output section `m` in the format's section table, absent
where the format's relocations name none

### thread_block

```mach
pub fun thread_block(l: *Layout) res[Tls, Fail]
```

the thread-local block, refused when no section carries thread-local data

### block_offset

```mach
pub fun block_offset(l: *Layout, at: u64) res[u64, Fail]
```

the offset of the address `at` in the thread-local block, refused when no
section carries thread-local data or the address lies outside the block

### thread_anchors

```mach
pub fun thread_anchors(l: *Layout) res[Anchors, Fail]
```

where the thread-local block's offsets count from, refused when no section
carries thread-local data or the format states no thread pointer layout for
the architecture

### span_of

```mach
pub fun span_of(l: *Layout, r: *Reserved, id: Id[Reservation]) res[Span, Fail]
```

the bytes the reserved table `id` spans, read back from where layout put it

### clear

```mach
pub fun clear(l: *Layout)
```

forget everything a run laid out, so layout can run again afresh

### dnit

```mach
pub fun dnit(l: *Layout) err[Fail]
```

give back every table the layout holds

| Parameter | |
| :--- | :--- |
| `l` | the layout |
| **returns** | the first refusal of a release, ok when every table was given back |

### unstated

```mach
pub fun unstated(l: *Layout, p: *Pieces, inputs: *Inputs) err[Fail]
```

refuse a link that moves what an unstated section's offsets name: an input
with a section holding offsets no relocation states (object.Section's
unstated) whose describing sections do not each land where the object put
them, from the start of their output section. a sole contributor of each
such section, as every one-object link is, passes as it is

