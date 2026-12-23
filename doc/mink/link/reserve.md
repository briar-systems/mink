[mink](../README.md) / [link](README.md) / **reserve**

# mink.link.reserve

the reserve phase: the tables the linker makes, sized before layout

every linker-made table, a GOT, a PLT, stubs, import tables, an unwind index,
a thunk island or the format's headers, declares a shape: its section, how it
is sized, the slot roles of its entries, its flags and a placement. a table
is sized by its declarer or measured from the laid out image, a measured one
being laid out again until its size stops changing. the phase collects every
declared shape before any address is given, so layout sees the tables as
ordinary sections and places them by their placement. each entry a table
makes for a target is a slot of a role, found by the role and the target. a
declarer is a row the output format's linking row names, and nothing asks
which format a link is for.

Source: [`src/link/reserve.mach`](../../../src/link/reserve.mach)

Uses types from [`mink.catalog.slot`](../catalog/slot.md), [`mink.link.dynamic`](dynamic.md), [`mink.link.template`](template.md), [`mink.model.section`](../model/section.md), [`mink.reloc.row`](../reloc/row.md).

| Type | | |
| :--- | :--- | :--- |
| [`Region`](#region) | `rec` | the output sections a table may end: those whose flags and kind's roles hold the row's |
| [`Placement`](#placement) | `tag` | where layout puts a table |
| [`Measure`](#measure) | `rec` | a measure a table's size is read from once the image is laid out, a key the output format's linking row binds to the function that measures it |
| [`Sizing`](#sizing) | `tag` | how a table is sized |
| [`Shape`](#shape) | `rec` | what a table takes |
| [`In`](#in) | `rec` | inputs: the link's inputs names:  the link's names, which every table's name joins facts, store, traits, consumed:            the settled facts, the bytes they own, the settled traits and            what the sections that are not image content state, which tables            such as a property note carry resolved:  what resolution bound, which says whether the GOT base is named live:      what survived garbage collection dynamic:   what each reference needs, whose GOT slots, PLT entries and            copies the declarers reserve kind:      the output kind format:    the output format arch:      the architecture, whose pointer width sizes a slot relocs:    the relocation rows of the output pair, whose forms name the            tables of the loader's relocations templates: the code templates of the output pair, which size the code            entries, none for a pair with none host:      what the system says for the architecture exports:   whether the image exports the definitions its inputs choose, as            the output format's link says an image of its kind does sign:      whether the image carries a code signature, none for the            host's rule got:       where the pair's GOT-relative computations count from, none            where it states no GOT base unwinds:   the image keeps unwind records, so a table built from them is            declared declarers: the output format's rows that declare tables |
| [`Reservation`](#reservation) | `rec` | a table the linker makes, a shape whose name is in the link's names |
| [`Slot`](#slot) | `rec` | one entry the linker made for a target |
| [`Toward`](#toward) | `tag` | what a veneer leads to, named by what stays put as layout moves it |
| [`Defined`](#defined) | `rec` | a symbol by its input and its index there |
| [`Entered`](#entered) | `rec` | the entry of a slot role a target takes, by the role and the target's index among the role's entries |
| [`Island`](#island) | `rec` | an island of the island table, laid in the output section of the input section it lies beside, right before or right after it |
| [`Veneer`](#veneer) | `rec` | a veneer in an island, which a branch whose target lies past its reach goes through, or a landing pad a veneer's indirect branch reaches its destination through |
| [`Reserved`](#reserved) | `rec` | tables:   every table the declarers reserved, in order slots:    every entry made for a target, in the order the declarers laid           them roles:    per slot role, each target's slot index plus one, by target,           zero for a target no slot was laid for stated:   per slot role, the format's row of the table its slots were laid           in, none for a role a declarer laid by itself, whose format fills           its slots held:     per slot role, the table laid by the format's row for it, which           may hold no slot, none where the row laid none got:      the table whose output section starts the GOT, none where the           link reads no GOT base or its pair states none islanded: the table spread into islands, none for a format that spreads           none islands:  its islands, in the order the link made them veneers:  the veneers in its islands, in the order the link made them words:    the words of its tables the loader fixes up |
| [`Word`](#word) | `rec` | a word of a reserved table the loader fixes up, which the format states when it reserves the table |
| [`Contents`](#contents) | `tag` | how the slots of a slot table are written, which sizes them |
| [`Stride`](#stride) | `tag` | the entry size a slot table states, which its section writes |
| [`Order`](#order) | `tag` | the order a slot table lays its slots in |
| [`SlotTable`](#slottable) | `rec` | a format's table of the slots of one role |
| [`SlotTables`](#slottables) | `rec` | a format's slot tables, whose rows of one role are disjoint |
| [`Declarer`](#declarer) | `rec` | the tables of one format, which its linking row names |
| [`Declarers`](#declarers) | `rec` | the declarers of a format, run in order |

| Functions | |
| :--- | :--- |
| [`init`](#init) | an empty reserved record, before any declarer runs |
| [`run`](#run) | run every declarer of the output format, in order |
| [`declare_slots`](#declare_slots) | declare the table of each slot role the dynamic phase reaches that no declarer before laid, by the row of `tables` for the role whose condition holds, and lay a slot in it for each of the role's targets |
| [`add_island`](#add_island) | make an island of `align` right before the input section `beside` when `before`, right after it otherwise, refused where no table is spread into islands |
| [`add_veneer`](#add_veneer) | lay a veneer of `size` bytes aligned to `align`, filled with the template role `role`, toward `t`, `addend` past it, through the landing pad `via` where it has one, at the end of the island `island`, which grows by it and keeps its alignment, refused once the island passes the limit of its table |
| [`declare`](#declare) | reserve the table `s` declares, refused when its shape is unsound or its size passes the format's limit |
| [`fixed_word`](#fixed_word) | state the word `w` of a table the format reserved |
| [`anchored`](#anchored) | the table that names the anchor `key`, none when no table does |
| [`lay_slots`](#lay_slots) | state that the next `count` targets of role `r` take entries of `stride` bytes in the table `t`, the first at offset `first`, a declarer's fixed-size tables |
| [`lay_slot`](#lay_slot) | state that the target `target` of role `r` takes the entry of `size` bytes at `offset` in the table `t`, refused when the target already takes one |
| [`slot_of`](#slot_of) | the slot of role `r` the target `index` takes, none when no table holds one |
| [`in_region`](#in_region) | whether a section of `flags` and `k` lies in the region `r` |
| [`measured`](#measured) | the measured size `size` of the table `t`, true when it changed |
| [`dnit`](#dnit) | release everything the reserved record owns |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `CODE_END` | `Region` | `Region{...}` | the code, so no data lies between the code and a table at its end |
| `CONST_END` | `Region` | `Region{...}` | the loaded data no one writes and no one runs |
| `RELRO_END` | `Region` | `Region{...}` | the read-only data the loader writes once, ahead of the zero-fill |
| `DATA_END` | `Region` | `Region{...}` | the loaded data the image writes as it runs, ahead of the zero-fill |
| `ZERO_END` | `Region` | `Region{...}` | the loaded data the image writes as it runs, held as zero fill or ahead of it |
| `NOTE_END` | `Region` | `Region{...}` | the loaded notes |
| `UNLOADED_END` | `Region` | `Region{...}` | the sections the loader does not map |
| `HEADERS` | `Measure` | `Measure{...}` | the bytes the format's headers take, which grow with the segments and sections they describe |
| `HEADER_TABLE` | `Declarer` | `Declarer{...}` |  |

## Types

### Region

```mach
pub rec Region {
    name:   str;
    flags:  mink.model.section.Flags;
    absent: mink.model.section.Flags;
    roles:  mink.model.section.Roles;
}
```

the output sections a table may end: those whose flags and kind's roles hold
the row's

| Field | Type | |
| :--- | :--- | :--- |
| `name` | `str` | the region's spelling in a diagnostic |
| `flags` | `mink.model.section.Flags` | the flags every section of the region carries |
| `absent` | `mink.model.section.Flags` | the flags no section of the region carries |
| `roles` | `mink.model.section.Roles` | the roles every section of the region plays |

### Placement

```mach
pub tag Placement: u8 {
    region_end: *Region;
    after_header;
    file_end;
    own_segment: str;
    islands:     *Region;
}
```

where layout puts a table

| Case | Payload | |
| :--- | :--- | :--- |
| `region_end` | `*Region` | at the end of its region, extending the region's section of the table's name |
| `after_header` |  | in the headers at the start of the file, after the tables declared there before it |
| `file_end` |  | after every other byte of the file, measured where it starts once the image writer lays every byte before it. its size moves no other byte, so layout gives it no place and lays nothing out again for it |
| `own_segment` | `str` | in a segment of its own after the last one, on a page of its own, named for a diagnostic |
| `islands` | `*Region` | in islands among the sections of a region, each right before or right after the input section whose branches first needed it, so it lies within their reach |

### Measure

```mach
pub rec Measure {
    name: str;
}
```

a measure a table's size is read from once the image is laid out, a key the
output format's linking row binds to the function that measures it

### Sizing

```mach
pub tag Sizing: u8 {
    fixed:    u64;
    measured: *Measure;
}
```

how a table is sized

| Case | Payload | |
| :--- | :--- | :--- |
| `fixed` | `u64` | the size its declarer states |
| `measured` | `*Measure` | read from the laid out image by its measure, the table being laid out again until the size stops changing |

### Shape

```mach
pub rec Shape {
    name:       str;
    kind:       *mink.model.section.Kind;
    flags:      mink.model.section.Flags;
    align:      u64;
    sizing:     Sizing;
    entry_size: u64;
    count:      u64;
    roles:      **SlotRole;
    role_count: usize;
    placement:  Placement;
    limit:      u64;
    reason:     str;
    anchor:     opt[*Anchor];
}
```

what a table takes

| Field | Type | |
| :--- | :--- | :--- |
| `name` | `str` | its section's name |
| `kind` | `*mink.model.section.Kind` | the role its section plays |
| `flags` | `mink.model.section.Flags` | the flags of its section, or of its segment when it takes one |
| `align` | `u64` | its alignment, a power of two |
| `sizing` | `Sizing` | how its size is known |
| `entry_size` | `u64` | the size of one entry, zero for a table of no fixed entries |
| `count` | `u64` | how many entries it holds |
| `roles` | `**SlotRole` | the slot roles of its entries |
| `role_count` | `usize` | how many |
| `placement` | `Placement` | where layout puts it |
| `limit` | `u64` | the largest size the format allows its section |
| `reason` | `str` | why a section past the limit is refused |
| `anchor` | `opt[*Anchor]` | the key a bound symbol lying inside it names, none for a table no bound symbol lies in |

### In

```mach
pub rec In {
    inputs:    *Inputs;
    names:     *Interner;
    facts:     *Table[Fact];
    store:     *Vector[u8];
    traits:    *Vector[Trait];
    consumed:  *Consumed;
    resolved:  *Resolved;
    live:      *Live;
    dynamic:   *Dynamic;
    kind:      *Kind;
    format:    *Format;
    arch:      *Arch;
    relocs:    *mink.reloc.row.Lookup;
    templates: opt[*mink.link.template.Set];
    host:      *Host;
    exports:   bool;
    sign:      opt[bool];
    got:       opt[*GotBase];
    unwinds:   bool;
    declarers: Declarers;
}
```

inputs: the link's inputs
names:  the link's names, which every table's name joins
facts, store, traits, consumed:
           the settled facts, the bytes they own, the settled traits and
           what the sections that are not image content state, which tables
           such as a property note carry
resolved:  what resolution bound, which says whether the GOT base is named
live:      what survived garbage collection
dynamic:   what each reference needs, whose GOT slots, PLT entries and
           copies the declarers reserve
kind:      the output kind
format:    the output format
arch:      the architecture, whose pointer width sizes a slot
relocs:    the relocation rows of the output pair, whose forms name the
           tables of the loader's relocations
templates: the code templates of the output pair, which size the code
           entries, none for a pair with none
host:      what the system says for the architecture
exports:   whether the image exports the definitions its inputs choose, as
           the output format's link says an image of its kind does
sign:      whether the image carries a code signature, none for the
           host's rule
got:       where the pair's GOT-relative computations count from, none
           where it states no GOT base
unwinds:   the image keeps unwind records, so a table built from them is
           declared
declarers: the output format's rows that declare tables

### Reservation

```mach
pub rec Reservation {
    name:       Id[Name];
    kind:       *mink.model.section.Kind;
    flags:      mink.model.section.Flags;
    align:      u64;
    size:       u64;
    measure:    opt[*Measure];
    entry_size: u64;
    count:      u64;
    roles:      **SlotRole;
    role_count: usize;
    placement:  Placement;
    limit:      u64;
    reason:     str;
    anchor:     opt[*Anchor];
}
```

a table the linker makes, a shape whose name is in the link's names

| Field | Type | |
| :--- | :--- | :--- |
| `name` | `Id[Name]` | its section's name, in the link's names |
| `kind` | `*mink.model.section.Kind` | the role its section plays |
| `flags` | `mink.model.section.Flags` | the flags of its section, or of its segment when it takes one |
| `align` | `u64` | its alignment |
| `size` | `u64` | its size in bytes, the last measured for a measured table and zero before its first measure |
| `measure` | `opt[*Measure]` | what its size is read from, none for a fixed table |
| `entry_size` | `u64` | the size of one entry |
| `count` | `u64` | how many entries it holds |
| `roles` | `**SlotRole` | the slot roles of its entries |
| `role_count` | `usize` | how many |
| `placement` | `Placement` | where layout puts it |
| `limit` | `u64` | the largest size the format allows its section |
| `reason` | `str` | why a section past the limit is refused |
| `anchor` | `opt[*Anchor]` | the key a bound symbol lying inside it names, none for a table no bound symbol lies in |

### Slot

```mach
pub rec Slot {
    role:   *SlotRole;
    target: u32;
    table:  Id[Reservation];
    offset: u64;
}
```

one entry the linker made for a target

| Field | Type | |
| :--- | :--- | :--- |
| `role` | `*SlotRole` | what the entry is to its target |
| `target` | `u32` | the target's index among the entries of the role the dynamic phase needs, in its order |
| `table` | `Id[Reservation]` | the reservation holding the entry |
| `offset` | `u64` | where in that table the entry starts |

### Toward

```mach
pub tag Toward: u8 {
    symbol: Defined;
    entry:  Entered;
}
```

what a veneer leads to, named by what stays put as layout moves it

| Case | Payload | |
| :--- | :--- | :--- |
| `symbol` | `Defined` | the definition of a symbol |
| `entry` | `Entered` | an entry the link made for a target |

### Defined

```mach
pub rec Defined {
    input:  Id[Input];
    symbol: Id[Symbol];
}
```

a symbol by its input and its index there

### Entered

```mach
pub rec Entered {
    role:  *SlotRole;
    index: u32;
}
```

the entry of a slot role a target takes, by the role and the target's
index among the role's entries

### Island

```mach
pub rec Island {
    beside: Ref;
    before: bool;
    size:   u64;
    align:  u64;
}
```

an island of the island table, laid in the output section of the input
section it lies beside, right before or right after it

| Field | Type | |
| :--- | :--- | :--- |
| `beside` | `Ref` | the input section it lies beside |
| `before` | `bool` | it lies right before that section rather than right after it |
| `size` | `u64` | its bytes |
| `align` | `u64` | its alignment |

### Veneer

```mach
pub rec Veneer {
    island: u32;
    offset: u64;
    role:   *mink.catalog.slot.Role;
    toward: Toward;
    addend: i64;
    via:    opt[u32];
}
```

a veneer in an island, which a branch whose target lies past its reach
goes through, or a landing pad a veneer's indirect branch reaches its
destination through

| Field | Type | |
| :--- | :--- | :--- |
| `island` | `u32` | the island holding it |
| `offset` | `u64` | where in the island it starts |
| `role` | `*mink.catalog.slot.Role` | the template role it is filled with |
| `toward` | `Toward` | what it leads to |
| `addend` | `i64` | how far past that it leads |
| `via` | `opt[u32]` | the landing pad it reaches its destination through, by its index among the veneers, none where it leads there itself |

### Reserved

```mach
pub rec Reserved {
    tables:   Table[Reservation];
    slots:    Table[Slot];
    roles:    [slot.SLOT_ROLES]Vector[u32];
    stated:   [slot.SLOT_ROLES]opt[*SlotTable];
    held:     [slot.SLOT_ROLES]opt[Id[Reservation]];
    got:      opt[Id[Reservation]];
    islanded: opt[Id[Reservation]];
    islands:  Table[Island];
    veneers:  Table[Veneer];
    words:    Vector[Word];
}
```

tables:   every table the declarers reserved, in order
slots:    every entry made for a target, in the order the declarers laid
          them
roles:    per slot role, each target's slot index plus one, by target,
          zero for a target no slot was laid for
stated:   per slot role, the format's row of the table its slots were laid
          in, none for a role a declarer laid by itself, whose format fills
          its slots
held:     per slot role, the table laid by the format's row for it, which
          may hold no slot, none where the row laid none
got:      the table whose output section starts the GOT, none where the
          link reads no GOT base or its pair states none
islanded: the table spread into islands, none for a format that spreads
          none
islands:  its islands, in the order the link made them
veneers:  the veneers in its islands, in the order the link made them
words:    the words of its tables the loader fixes up

### Word

```mach
pub rec Word {
    table:  Id[Reservation];
    offset: u64;
    bound:  opt[mink.link.dynamic.Aim];
}
```

a word of a reserved table the loader fixes up, which the format states when
it reserves the table

| Field | Type | |
| :--- | :--- | :--- |
| `table` | `Id[Reservation]` | the table |
| `offset` | `u64` | where in the table it lies |
| `bound` | `opt[mink.link.dynamic.Aim]` | what the loader binds it to, none for a word it moves with the image |

### Contents

```mach
pub tag Contents: u8 {
    address;
    written;
    code;
    emitted;
    offset;
    copied;
    module: u64;
    descriptor;
}
```

how the slots of a slot table are written, which sizes them

| Case | Payload | |
| :--- | :--- | :--- |
| `address` |  | each is a pointer of the architecture to its target, or for an entry a reference goes through, to the entry it leads to, which the link writes for an entry whose outcome fills it statically or rebases it, and the image writer encodes for one the loader binds |
| `written` |  | each is the pointers of the architecture its target takes, which the image writer writes whole, as an import address holds its hint and name until bound |
| `code` |  | each is its role's template, code or the first word of a slot |
| `emitted` |  | each is the code of its role's template, which the image writer emits, as it patches what only the writer knows, such as where the binding of the lazy pointer that leads to it lies |
| `offset` |  | each is a pointer of the architecture holding its target's offset from the thread pointer, which the link writes where it is fixed, as for an executable's own thread-local data, and the loader fills otherwise |
| `copied` |  | each is the image's copy of its target, a library's data, as many bytes as the library states the symbol takes, which the loader copies in |
| `module` | `u64` | each is a pointer of the architecture holding the module index of its target's thread-local block, then one holding its target's offset in that block, which the link writes for an image's own data in an executable, the module index this states, and the loader fills where it binds the target or loads the image as a module of its own. the offset of a role whose entry serves the whole image is zero |
| `descriptor` |  | each is a thread-local descriptor of its target, a pointer of the architecture to its resolver and one to its argument, which the loader fills, the link writing the target's offset in the image's own thread-local block as the argument the loader reads for the image's own data |

### Stride

```mach
pub tag Stride: u8 {
    word;
    slot;
    varied;
}
```

the entry size a slot table states, which its section writes

| Case | Payload | |
| :--- | :--- | :--- |
| `word` |  | the architecture's pointer width, whether or not a slot is laid, each slot taking one per entry its target takes |
| `slot` |  | the bytes one slot takes, zero for a table no slot is laid in |
| `varied` |  | none, as copies each take what their target takes |

### Order

```mach
pub tag Order: u8 {
    reached;
    by_library;
    along: *SlotRole;
}
```

the order a slot table lays its slots in

| Case | Payload | |
| :--- | :--- | :--- |
| `reached` |  | its targets in the order the link first reaches them |
| `by_library` |  | in a run per library, in the order of the libraries' ranks, each run its targets in the order the link first reaches them and closed by one empty slot, as an import address table's are |
| `along` | `*SlotRole` | one per entry of another role, in that role's order, as a stub helper entry follows the lazy pointer that leads to it. the role of the table's own slots takes no entry of its own |

### SlotTable

```mach
pub rec SlotTable {
    role:      *SlotRole;
    name:      str;
    kind:      *mink.model.section.Kind;
    flags:     mink.model.section.Flags;
    contents:  Contents;
    entry:     Stride;
    head:      opt[*mink.catalog.slot.Role];
    order:     Order;
    placement: Placement;
    limit:     u64;
    reason:    str;
    when:      mink.reloc.row.Condition;
}
```

a format's table of the slots of one role

| Field | Type | |
| :--- | :--- | :--- |
| `role` | `*SlotRole` | the role of its slots |
| `name` | `str` | its section's name |
| `kind` | `*mink.model.section.Kind` | the role its section plays |
| `flags` | `mink.model.section.Flags` | the flags of its section |
| `contents` | `Contents` | how its slots are written |
| `entry` | `Stride` | the entry size it states |
| `head` | `opt[*mink.catalog.slot.Role]` | the template whose code heads the table ahead of every slot, none for a table with no head |
| `order` | `Order` | the order its slots are laid in |
| `placement` | `Placement` | where layout puts it |
| `limit` | `u64` | the largest size the format allows its section |
| `reason` | `str` | why a section past the limit is refused |
| `when` | `mink.reloc.row.Condition` | what must hold of the output and the traits for the link to lay it, naming no target and no value range, as a code template states it. of a role's rows, at most one holds |

### SlotTables

```mach
pub rec SlotTables {
    rows:  **SlotTable;
    count: usize;
}
```

a format's slot tables, whose rows of one role are disjoint

### Declarer

```mach
pub rec Declarer {
    declare: fun(*In, *Reserved) err[Fail];
}
```

the tables of one format, which its linking row names

| Field | Type | |
| :--- | :--- | :--- |
| `declare` | `fun(*In, *Reserved) err[Fail]` | declares each table through declare |

### Declarers

```mach
pub rec Declarers {
    rows:  **Declarer;
    count: usize;
}
```

the declarers of a format, run in order

| Field | Type | |
| :--- | :--- | :--- |
| `rows` | `**Declarer` | the declarers |
| `count` | `usize` | how many |

## Functions

### init

```mach
pub fun init(a: *std.allocator.Allocator) Reserved
```

an empty reserved record, before any declarer runs

| Parameter | |
| :--- | :--- |
| `a` | the allocator its tables grow in |
| **returns** | the record, owned by the caller and released with dnit |

### run

```mach
pub fun run(in: *In, out: *Reserved) err[Fail]
```

run every declarer of the output format, in order

### declare_slots

```mach
pub fun declare_slots(in: *In, out: *Reserved, tables: *SlotTables) err[Fail]
```

declare the table of each slot role the dynamic phase reaches that no
declarer before laid, by the row of `tables` for the role whose condition
holds, and lay a slot in it for each of the role's targets. a reached role
no row holds for is refused, as are two rows of one role that hold. once the link reads the GOT base, the table of the pair's GOT
base role is laid even with no slot, and starts the GOT. a row spread into
islands is declared empty, its veneers laid by the layout participant that
finds the branches needing them

### add_island

```mach
pub fun add_island(r: *Reserved, beside: Ref, before: bool, align: u64) res[u32, Fail]
```

make an island of `align` right before the input section `beside` when
`before`, right after it otherwise, refused where no table is spread into
islands

### add_veneer

```mach
pub fun add_veneer(r: *Reserved, island: u32, size: u64, align: u64, role: *mink.catalog.slot.Role, t: Toward, addend: i64, via: opt[u32]) res[u32, Fail]
```

lay a veneer of `size` bytes aligned to `align`, filled with the template
role `role`, toward `t`, `addend` past it, through the landing pad `via`
where it has one, at the end of the island `island`, which grows by it and
keeps its alignment, refused once the island passes the limit of its table

### declare

```mach
pub fun declare(in: *In, out: *Reserved, s: Shape) res[Id[Reservation], Fail]
```

reserve the table `s` declares, refused when its shape is unsound or its
size passes the format's limit

### fixed_word

```mach
pub fun fixed_word(r: *Reserved, w: Word) err[Fail]
```

state the word `w` of a table the format reserved

### anchored

```mach
pub fun anchored(r: *Reserved, key: *Anchor) opt[Id[Reservation]]
```

the table that names the anchor `key`, none when no table does

### lay_slots

```mach
pub fun lay_slots(out: *Reserved, r: *SlotRole, t: Id[Reservation], first: u64, stride: u64, count: u64) err[Fail]
```

state that the next `count` targets of role `r` take entries of `stride`
bytes in the table `t`, the first at offset `first`, a declarer's
fixed-size tables. a table of entries of other sizes lays each entry itself

### lay_slot

```mach
pub fun lay_slot(out: *Reserved, r: *SlotRole, t: Id[Reservation], target: u32, offset: u64, size: u64) err[Fail]
```

state that the target `target` of role `r` takes the entry of `size` bytes
at `offset` in the table `t`, refused when the target already takes one

### slot_of

```mach
pub fun slot_of(out: *Reserved, r: *SlotRole, index: u32) opt[*Slot]
```

the slot of role `r` the target `index` takes, none when no table holds one

### in_region

```mach
pub fun in_region(r: *Region, flags: mink.model.section.Flags, k: *mink.model.section.Kind) bool
```

whether a section of `flags` and `k` lies in the region `r`

### measured

```mach
pub fun measured(out: *Reserved, t: Id[Reservation], size: u64) res[bool, Fail]
```

the measured size `size` of the table `t`, true when it changed

### dnit

```mach
pub fun dnit(r: *Reserved) err[Fail]
```

release everything the reserved record owns

| Parameter | |
| :--- | :--- |
| `r` | the record |
| **returns** | the first failure releasing its tables and lists, after all of them are released |

