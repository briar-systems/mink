[mink](../README.md) / [link](README.md) / **dynamic**

# mink.link.dynamic

the dynamic linking model: what crosses the image's boundary and what each
reference needs to cross it

a shared library enters the link as an input that defines symbols for the
loader to bind and contributes no sections, and several inputs may describe
one library, as each member of an import library describes its DLL. the
phase records each library the link takes once, by the name its loader
knows it by, and what each library input offers, binds every reference a
library answers to an import of the version the reference names, ranks the
libraries by the first reference bound to each, decides which the image
loads, exports every definition the output exports, and decides for
every live relocation what it needs:
its static value alone, a relocation the loader or the start code applies at
its site, a GOT slot, a PLT entry or stub, a copy of a library's data, a
function table slot, or a refusal. the decision is the one row of the output
format's rules whose every axis holds: the relocation kind's capabilities,
the field it patches, the target's binding, the output kind's capabilities
and the format's. the rows are disjoint, so their order means nothing. a
relocation in a section the image does not load is decided instead by rows
every format shares, since nothing patches it at load time. an
entry a reference reaches is of the slot role the format's route of the
reach states for the architecture, and a call may go through a code entry
on its way, so the phase names no slot role. no writer decides any of this
again, and nothing asks which format it is. a relocation to an index space
entry rather than a symbol binds nothing across the boundary, so it needs
its static value alone when its row computes only the entry's index, and is
refused otherwise.

Source: [`src/link/dynamic.mach`](../../../src/link/dynamic.mach)

Uses types from [`mink.base.rule`](../base/rule.md), [`mink.catalog.os`](../catalog/os.md), [`mink.link.form`](form.md), [`mink.model.object`](../model/object.md), [`mink.model.reloc`](../model/reloc.md), [`mink.model.symbol`](../model/symbol.md), [`mink.reloc.row`](../reloc/row.md).

| Type | | |
| :--- | :--- | :--- |
| [`Caps`](#caps) | `def` | what holds of a reference's site, of a format or of an outcome, each a set of bits of its own |
| [`Outcome`](#outcome) | `rec` | what a reference needs, a row the decision table names |
| [`Route`](#route) | `rec` | where a reach lands in a format's images on the architectures and hosts the route holds for: the slot role of the entry the reference's target takes, and the entry a reference goes through to that entry, a call's code entry or a pointer a load reads the entry's address from |
| [`Row`](#row) | `rec` | one row of a format's decision table |
| [`Rules`](#rules) | `rec` | a format's dynamic linking rules: its capabilities, its decision table, whose rows are disjoint, and its routes, no two of one reach holding on one architecture and host |
| [`Made`](#made) | `tag` | a reference the format's linker makes itself rather than one an input's relocation states, which loads its target through a GOT slot |
| [`Placed`](#placed) | `rec` | a relocation of an input |
| [`Maker`](#maker) | `rec` | the references a format's linker makes, listed once every relocation is decided, in `out` |
| [`Wanted`](#wanted) | `rec` | a name the loader binds that the format's linker reaches itself, how it reaches it, and what the reference to it needs |
| [`Reference`](#reference) | `rec` | what the table decides a reference by |
| [`Checked`](#checked) | `rec` | a format's dynamic linking rules, checked, with the index decide looks their rows up through |
| [`Library`](#library) | `rec` | a shared library the link takes, one per name its loader knows it by |
| [`Offer`](#offer) | `rec` | a symbol a library input offers other images |
| [`Import`](#import) | `rec` | a name the loader binds to a library's symbol, one per name and offer, in the order the link first refers to each |
| [`Export`](#export) | `rec` | a definition the image exports, once however many link names it answers |
| [`Absent`](#absent) | `rec` | a name nothing defines that a reference of the image leaves to the loader |
| [`Local`](#local) | `rec` | a symbol of an input that no other input names |
| [`Aim`](#aim) | `tag` | what a reference aims at |
| [`Entry`](#entry) | `rec` | an entry of one slot role the image holds for one target |
| [`Decision`](#decision) | `rec` | what one relocation needs |
| [`Contender`](#contender) | `rec` | a form chosen by the range of its value that may displace the form a relocation is decided as once layout gives addresses, with the decision of the kind it makes the relocation |
| [`Dynamic`](#dynamic) | `rec` | the dynamic phase's output |
| [`In`](#in) | `rec` | what the dynamic phase works from |
| [`Context`](#context) | `rec` | the phase's own state |

| Functions | |
| :--- | :--- |
| [`route_of`](#route_of) | the route of `r` the reach `reach` to a target of the capabilities `target` takes on `a` for a host that offers the image `host`, refused naming the reach and the format when the format states none |
| [`standing`](#standing) | the slot role whose entries a reference decided `d` sees as its target: the entry it goes through, or the entry it lands in when its route stands it for the target or it is not one it loads from |
| [`entries_of`](#entries_of) | the entries the dynamic phase needs of the slot role `r`, in the order the reserve phase lays them |
| [`decision_of`](#decision_of) | what the relocation `ri` of the input `id` needs |
| [`has`](#has) | whether the outcome `o` has every capability of `c` |
| [`decide`](#decide) | the row of `x` deciding the reference `f` in an output of kind `k`: the one whose every axis holds, among the rows of unloaded sections for a site the image does not load and the format's otherwise |
| [`preemptible`](#preemptible) | whether a definition of visibility `v` in an output of kind `k` may be preempted at load time: its visibility allows it, the output's definitions may be interposed, and the format lets one image's definition preempt another's |
| [`coalesced`](#coalesced) | whether the loader may take another image's definition for one of the output, as it takes one of the weak definitions its images export under a name |
| [`contested`](#contested) | whether the loader may bind a reference to a definition of the output to another image's, preempting it or taking another weak one of its name |
| [`check`](#check) | refuse rules with a row that cannot stand, a defect of mink: an axis that needs what it denies, an outcome of no single reach, a refusal without a reason or a reason without one, a binding for a target the loader does not bind, a rebase in an output the loader does not move, an entry the loader fills from the image's thread-local block anywhere but a thread-local slot of an output it loads, a descriptor no loader fills, a copy anywhere but an executable's direct reference to a library's data, a row over sites the image does not load, which the rows of unloaded sections decide, two rows that can both hold, a route that cannot stand or two routes of one reach that can both hold |
| [`checked_dnit`](#checked_dnit) | release the indexes of checked rules, the rules themselves untouched |
| [`init`](#init) | an empty dynamic phase result whose tables allocate in `a` |
| [`dnit`](#dnit) | release every table and vector of the dynamic phase result |
| [`run`](#run) | record the libraries and exports of the link and decide every live relocation |
| [`bind_version`](#bind_version) | the offer of the library `l` a reference to `name` binds: the one at the version `wants` names, or for an unversioned reference the default version, or the library's first unversioned offer |
| [`decided_as`](#decided_as) | the decision of the relocation `ri` of the input `id` as the form `taken` layout rewrote it to, none when layout rewrote it to none: its own when that is the form it was decided as, else its contender's |
| [`contender_of`](#contender_of) | the `i`th contender of the decision `dec` |
| [`absent_of`](#absent_of) | what the references to `name` say of it, none for a name something defines or no reference aims at |
| [`coalesces`](#coalesces) | whether a library of the link offers a weak definition of a name the loader takes one definition for, whose place a strong one of the image then takes in every image |
| [`entry_for`](#entry_for) | the entry of role `r` of `d` made for what `aim` names, none where the link made none |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `WORD` | `Caps` | `0x1` | site: the field holds a whole address in plain data |
| `WRITABLE` | `Caps` | `0x2` | site: the section it patches is written at run time, so the loader may patch it |
| `LOW` | `Caps` | `0x4` | site: the field takes only the bits of the value below the page size, which do not move with the image |
| `UNLOADED` | `Caps` | `0x8` | site: the section it patches is one the image does not load, so no loader patches it and its fields hold link-time values |
| `INTERPOSES` | `Caps` | `0x1` | format: a definition in one image may preempt another image's of the same name, as a flat symbol lookup lets it |
| `COPIES` | `Caps` | `0x2` | format: the loader copies a library's data into the executable that refers to it directly |
| `VERSIONED` | `Caps` | `0x4` | format: a symbol carries a version a reference binds |
| `DESCRIBES` | `Caps` | `0x8` | format: what an image exports of a thread-local variable is its descriptor |
| `COALESCES` | `Caps` | `0x10` | format: the loader binds every image's references to a weak definition to the one it takes of the name, though its images bind their other references to the library each names |
| `WEAK_ZEROES` | `Caps` | `0x20` | format: an executable at a fixed address takes a weak name nothing defines as undefined where it reaches it directly in code or read-only data |
| `AT_TARGET` | `Caps` | `0x1` | outcome: the reference reaches its target itself |
| `AT_GOT` | `Caps` | `0x2` | outcome: the reference reaches the target's GOT slot |
| `AT_PLT` | `Caps` | `0x4` | outcome: the reference reaches the target's PLT entry or stub |
| `AT_COPY` | `Caps` | `0x8` | outcome: the reference reaches the image's copy of the target |
| `AT_TABLE` | `Caps` | `0x1000` | outcome: the reference reaches the target's function table slot, the index an indirect call reaches it by |
| `AT_TLV` | `Caps` | `0x2000` | outcome: the reference reaches the target's thread-local variable descriptor, through the pointer it loads the descriptor's address from |
| `AT_TLV_PTR` | `Caps` | `0x100000` | outcome: the reference loads the address of its target's thread-local variable descriptor from a pointer, the target standing for the descriptor itself, as a variable another image defines does |
| `AT_TLS_IE` | `Caps` | `0x4000` | outcome: the reference loads its target's thread pointer offset from the target's initial exec slot |
| `AT_TLS_GD` | `Caps` | `0x10000` | outcome: the reference passes the address of its target's module and offset slots to the resolver of a general dynamic access |
| `AT_TLS_LD` | `Caps` | `0x20000` | outcome: the reference passes the address of the image's module slot to the resolver of a local dynamic access |
| `AT_TLSDESC` | `Caps` | `0x40000` | outcome: the reference loads its target's thread-local descriptor, whose resolver gives the target's thread pointer offset |
| `BIND_ENTRY` | `Caps` | `0x10` | outcome: the loader binds the entry reached to the target's name |
| `REBASE_ENTRY` | `Caps` | `0x20` | outcome: the entry reached holds the target's address, moved with the image |
| `BLOCK_ENTRY` | `Caps` | `0x8000` | outcome: the loader fills the entry reached from the image's own thread-local block, at its target's offset in the block, which the link writes: a thread pointer offset, a module and offset pair, or a descriptor |
| `BIND_SITE` | `Caps` | `0x80` | outcome: the loader binds the site to the target's name |
| `REBASE_SITE` | `Caps` | `0x100` | outcome: the site holds an address the loader moves with the image |
| `ADDRESS_ENTRY` | `Caps` | `0x80000` | outcome: the reference takes the address of the entry it sees as its target's, so every image names the target at that entry, as an executable's direct reference to a library's function names its PLT entry |
| `REFUSE` | `Caps` | `0x400` | outcome: the reference is refused, for the reason its row gives |
| `UNBUILT` | `Caps` | `0x800` | outcome: the refusal is of a form mink does not build yet |
| `STATIC` | `Outcome` | `Outcome{...}` | the outcomes the decision table names |
| `REBASE` | `Outcome` | `Outcome{...}` |  |
| `BIND` | `Outcome` | `Outcome{...}` |  |
| `GOT_STATIC` | `Outcome` | `Outcome{...}` |  |
| `GOT_REBASE` | `Outcome` | `Outcome{...}` |  |
| `GOT_BIND` | `Outcome` | `Outcome{...}` |  |
| `PLT_BIND` | `Outcome` | `Outcome{...}` |  |
| `PLT_CANONICAL` | `Outcome` | `Outcome{...}` |  |
| `PLT_BIND_REBASE` | `Outcome` | `Outcome{...}` |  |
| `COPY` | `Outcome` | `Outcome{...}` |  |
| `TABLE_SLOT` | `Outcome` | `Outcome{...}` |  |
| `TLV` | `Outcome` | `Outcome{...}` |  |
| `TLV_REBASE` | `Outcome` | `Outcome{...}` |  |
| `TLV_BIND` | `Outcome` | `Outcome{...}` |  |
| `TLS_IE_STATIC` | `Outcome` | `Outcome{...}` |  |
| `TLS_IE_TPOFF` | `Outcome` | `Outcome{...}` |  |
| `TLS_IE_BIND` | `Outcome` | `Outcome{...}` |  |
| `TLS_GD_STATIC` | `Outcome` | `Outcome{...}` |  |
| `TLS_GD_BLOCK` | `Outcome` | `Outcome{...}` |  |
| `TLS_GD_BIND` | `Outcome` | `Outcome{...}` |  |
| `TLS_LD_STATIC` | `Outcome` | `Outcome{...}` |  |
| `TLS_LD_BLOCK` | `Outcome` | `Outcome{...}` |  |
| `TLSDESC_BLOCK` | `Outcome` | `Outcome{...}` |  |
| `TLSDESC_BIND` | `Outcome` | `Outcome{...}` |  |
| `REFUSED` | `Outcome` | `Outcome{...}` |  |
| `UNSUPPORTED` | `Outcome` | `Outcome{...}` |  |
| `UNBOUND` | `Rules` | `Rules{...}` | the rules of a format whose images no loader binds symbols into |

## Types

### Caps

```mach
pub def Caps: u64
```

what holds of a reference's site, of a format or of an outcome, each a set of
bits of its own

### Outcome

```mach
pub rec Outcome {
    name: str;
    caps: Caps;
}
```

what a reference needs, a row the decision table names

| Field | Type | |
| :--- | :--- | :--- |
| `name` | `str` | its name in reports |
| `caps` | `Caps` | where the reference reaches and which loader records it asks for |

### Route

```mach
pub rec Route {
    name:    str;
    reach:   Caps;
    arch:    Axis;
    host:    Axis;
    target:  Axis;
    role:    *SlotRole;
    through: opt[*SlotRole];
    stands:  bool;
}
```

where a reach lands in a format's images on the architectures and hosts
the route holds for: the slot role of the entry the reference's target
takes, and the entry a reference goes through to that entry, a call's code
entry or a pointer a load reads the entry's address from

| Field | Type | |
| :--- | :--- | :--- |
| `name` | `str` | how a refusal names the route |
| `reach` | `Caps` | the reach, one to an entry the link makes |
| `arch` | `Axis` | over the architecture's capabilities |
| `host` | `Axis` | over the capabilities the host offers the image, as a loader that binds through chained fixups binds a call's slot at load |
| `target` | `Axis` | over the capabilities of the reference's target, as a native caller reaches an ARM64EC import through its auxiliary cell |
| `role` | `*SlotRole` | the slot role of the entry the reach lands in |
| `through` | `opt[*SlotRole]` | the slot role of the entry a reference goes through on its way to that entry, none for a reach that lands in its entry directly: a code entry a call goes through, whose template fills it with the address of a slot it loads from, or a pointer a load reads, which holds the address of an entry that holds what stands for the target |
| `stands` | `bool` | the entry a reach lands in directly is the reference's target, as a reference to an import's cell names its address slot |

### Row

```mach
pub rec Row {
    name:    str;
    kind:    Axis;
    site:    Axis;
    target:  Axis;
    output:  Axis;
    format:  Axis;
    outcome: *Outcome;
    reason:  str;
}
```

one row of a format's decision table

| Field | Type | |
| :--- | :--- | :--- |
| `name` | `str` | how a refusal of the table names the row |
| `kind` | `Axis` | over the relocation kind's capabilities |
| `site` | `Axis` | over the field and section the relocation patches |
| `target` | `Axis` | over the target's binding |
| `output` | `Axis` | over the output kind's capabilities |
| `format` | `Axis` | over the format's capabilities |
| `outcome` | `*Outcome` | what a reference the row holds for needs |
| `reason` | `str` | why a refusing row refuses, nil for any other |

### Rules

```mach
pub rec Rules {
    name:        str;
    caps:        Caps;
    rows:        *Row;
    count:       usize;
    routes:      *Route;
    route_count: usize;
}
```

a format's dynamic linking rules: its capabilities, its decision table,
whose rows are disjoint, and its routes, no two of one reach holding on one
architecture and host

### Made

```mach
pub tag Made: u8 {
    reloc: Placed;
    named: Id[Name];
    bound: Id[Name];
}
```

a reference the format's linker makes itself rather than one an input's
relocation states, which loads its target through a GOT slot

| Case | Payload | |
| :--- | :--- | :--- |
| `reloc` | `Placed` | the relocation `reloc` of the input `input` names the target, in a section the link leaves to a table of the format's, as a compact unwind entry names its personality routine. the decision is the relocation's own |
| `named` | `Id[Name]` | a name the loader binds, which a library the link takes offers, as the routine a lazy pointer binds through. the decision is the name's among the named ones |
| `bound` | `Id[Name]` | a name the loader binds at a word in written data the format's image writer lays, as a thread-local variable descriptor binds the loader's accessor. the decision is the name's among the named ones |

### Placed

```mach
pub rec Placed {
    input: Id[Input];
    reloc: u32;
}
```

a relocation of an input

### Maker

```mach
pub rec Maker {
    make: fun(*In, *Dynamic, *Vector[Made]) err[Fail];
}
```

the references a format's linker makes, listed once every relocation is
decided, in `out`

| Field | Type | |
| :--- | :--- | :--- |
| `make` | `fun(*In, *Dynamic, *Vector[Made]) err[Fail]` | lists them |

### Wanted

```mach
pub rec Wanted {
    name:     Id[Name];
    kind:     *mink.model.reloc.Kind;
    decision: Decision;
}
```

a name the loader binds that the format's linker reaches itself, how it
reaches it, and what the reference to it needs

### Reference

```mach
pub rec Reference {
    kind:   *mink.model.reloc.Kind;
    site:   Caps;
    target: Caps;
}
```

what the table decides a reference by

| Field | Type | |
| :--- | :--- | :--- |
| `kind` | `*mink.model.reloc.Kind` | the relocation kind |
| `site` | `Caps` | the field and section it patches |
| `target` | `Caps` | the target's binding |

### Checked

```mach
pub rec Checked {
    rules:    *Rules;
    index:    mink.base.rule.Index;
    unloaded: mink.base.rule.Index;
}
```

a format's dynamic linking rules, checked, with the index decide looks
their rows up through

| Field | Type | |
| :--- | :--- | :--- |
| `unloaded` | `mink.base.rule.Index` | the index of the rows every format decides a reference in a section the image does not load by |

### Library

```mach
pub rec Library {
    loader:    Id[Name];
    input:     Id[Input];
    searched:  bool;
    always:    bool;
    rank:      opt[u32];
    loaded:    bool;
    rpath:     opt[Id[Name]];
    delayed:   bool;
    versions:  opt[Versions];
    described: bool;
}
```

a shared library the link takes, one per name its loader knows it by

| Field | Type | |
| :--- | :--- | :--- |
| `loader` | `Id[Name]` | the name the loader knows it by, in the link's names |
| `input` | `Id[Input]` | the first library input that describes it, whose object states the library's facts |
| `searched` | `bool` | that input was found by a search rather than named |
| `always` | `bool` | some input describing it asks the image to load it whether or not a reference binds to it, stated by the input or else by the format's linking row |
| `rank` | `opt[u32]` | where the first reference bound to it falls among the libraries' first references, from zero, none when no reference binds to it |
| `loaded` | `bool` | the image loads it: a reference binds to it, or it is always loaded |
| `rpath` | `opt[Id[Name]]` | the directory a runtime search path names for the loader to find it in, in the link's names: where its first input's file lies, less its loader name past the format's runtime prefix, none when its loader name has no such prefix or that input was read from no file |
| `delayed` | `bool` | the image loads it on the first call into it rather than at start, as the link names it among its delayed libraries |
| `versions` | `opt[Versions]` | the versions its load command states, none where the format has none |
| `described` | `bool` | an input describes it, rather than only a symbol another library's input says is found in it |

### Offer

```mach
pub rec Offer {
    library: Id[Library];
    input:   Id[Input];
    name:    Id[Name];
    symbol:  Id[Symbol];
    version: opt[Id[Name]];
    default: bool;
    home:    Id[Library];
}
```

a symbol a library input offers other images

| Field | Type | |
| :--- | :--- | :--- |
| `library` | `Id[Library]` | the library the input describes |
| `input` | `Id[Input]` | the library input offering it |
| `name` | `Id[Name]` | its link name |
| `symbol` | `Id[Symbol]` | its symbol in the input's object |
| `version` | `opt[Id[Name]]` | the version it is defined at, in the link's names, absent when it has none |
| `default` | `bool` | it is the version an unversioned reference binds |
| `home` | `Id[Library]` | the library the loader binds it to: `library`, or the one the symbol's description says it is found in |

### Import

```mach
pub rec Import {
    name:      Id[Name];
    library:   Id[Library];
    offer:     Id[Offer];
    weak:      bool;
    coalesced: bool;
    binds:     Id[Import];
    copy:      u32;
}
```

a name the loader binds to a library's symbol, one per name and offer, in
the order the link first refers to each

| Field | Type | |
| :--- | :--- | :--- |
| `name` | `Id[Name]` | the link name |
| `library` | `Id[Library]` | the library that defines it |
| `offer` | `Id[Offer]` | the symbol it binds |
| `weak` | `bool` | every reference to it is weak, so the loader may leave it unbound |
| `coalesced` | `bool` | the library's definition is a weak one the loader takes one of for every image |
| `binds` | `Id[Import]` | the first import the loader binds the same way, itself when it is the first: of the same library, found by the same name or ordinal at the same version, as an import's cell and the thunk through it are found. the entries of the imports it binds are one |
| `copy` | `u32` | the copy that holds its storage, plus one, among the entries of the copy role, zero for none. every name of one storage shares its copy, or the library's writes through one name would miss the image that reads through another |

### Export

```mach
pub rec Export {
    binding:     Id[Binding];
    name:        Id[Name];
    preemptible: bool;
    version:     opt[Id[Name]];
    default:     bool;
}
```

a definition the image exports, once however many link names it answers

| Field | Type | |
| :--- | :--- | :--- |
| `binding` | `Id[Binding]` | its binding, of its own link name where that one is exported |
| `name` | `Id[Name]` | the name another image finds it by, without its version |
| `preemptible` | `bool` | another image's definition may preempt it |
| `version` | `opt[Id[Name]]` | the version it is defined at, in the link's names, absent when it has none |
| `default` | `bool` | it is the version an unversioned reference binds |

### Absent

```mach
pub rec Absent {
    name: Id[Name];
    weak: bool;
    kind: *mink.model.symbol.Kind;
}
```

a name nothing defines that a reference of the image leaves to the loader

| Field | Type | |
| :--- | :--- | :--- |
| `name` | `Id[Name]` | the link name |
| `weak` | `bool` | every reference to it is weak, so the loader may leave it unbound |
| `kind` | `*mink.model.symbol.Kind` | what its references say it names, of no type where none says |

### Local

```mach
pub rec Local {
    input:  Id[Input];
    symbol: Id[Symbol];
}
```

a symbol of an input that no other input names

### Aim

```mach
pub tag Aim: u8 {
    bound:    Id[Binding];
    imported: Id[Import];
    local:    Local;
    absent:   Id[Name];
    entry:    Id[mink.model.object.Entry];
    linked:   Id[Name];
    absolute;
}
```

what a reference aims at

| Case | Payload | |
| :--- | :--- | :--- |
| `bound` | `Id[Binding]` | a definition of the image |
| `imported` | `Id[Import]` | an import |
| `local` | `Local` | a symbol no other input names |
| `absent` | `Id[Name]` | a name nothing defines |
| `entry` | `Id[mink.model.object.Entry]` | an index space entry of the relocating input |
| `linked` | `Id[Name]` | a name the link defines itself at a place of its layout |
| `absolute` |  | the absolute address zero |

### Entry

```mach
pub rec Entry {
    aim:     Aim;
    outcome: *Outcome;
    lands:   u32;
    route:   *Route;
    address: bool;
}
```

an entry of one slot role the image holds for one target

| Field | Type | |
| :--- | :--- | :--- |
| `aim` | `Aim` | the target |
| `outcome` | `*Outcome` | the outcome that first asked for it, which says how it is filled |
| `lands` | `u32` | for a code entry a call goes through, the index of the entry it goes to among the entries of its route's role |
| `route` | `*Route` | the route of the reference that first asked for it |
| `address` | `bool` | a reference takes its address as its target's, so the image names its target at it |

### Decision

```mach
pub rec Decision {
    row:     *Row;
    aim:     Aim;
    route:   *Route;
    entry:   u32;
    through: u32;
    target:  Caps;
    form:    *Rewrite;
    nth:     u8;
    first:   u32;
    count:   u32;
}
```

what one relocation needs

| Field | Type | |
| :--- | :--- | :--- |
| `row` | `*Row` | the row deciding it, nil for a relocation of what did not survive |
| `aim` | `Aim` | what it aims at |
| `route` | `*Route` | where its reach lands, nil where it reaches its target itself |
| `entry` | `u32` | the index of the entry it lands in among those of its route's role |
| `through` | `u32` | the index of the code entry it goes through among those of its route's code role, where its route goes through one |
| `target` | `Caps` | the capabilities of its target's binding the decision read |
| `form` | `*Rewrite` | the form taken before layout that consumes the relocation, whose kind for it the decision is of, nil when none is |
| `nth` | `u8` | which record of that form's it is, its own first |
| `first` | `u32` | the first of its contenders, in the contenders of the phase |
| `count` | `u32` | how many contenders it has |

### Contender

```mach
pub rec Contender {
    form:     *Rewrite;
    decision: Decision;
}
```

a form chosen by the range of its value that may displace the form a
relocation is decided as once layout gives addresses, with the decision
of the kind it makes the relocation. it consumes the records the displaced
form does, and needs no entry and no loader relocation at the site that
the displaced decision does not make, so what reserve lays holds whichever
layout takes

### Dynamic

```mach
pub rec Dynamic {
    libraries:   Table[Library];
    offers:      Table[Offer];
    named:       Vector[u32];
    onward:      Vector[u32];
    imports:     Table[Import];
    exports:     Table[Export];
    exporting:   Vector[u32];
    absent:      Table[Absent];
    missing:     Vector[u32];
    entries:     [catalog_slot.SLOT_ROLES]Table[Entry];
    decisions:   Vector[Decision];
    starts:      Vector[u32];
    wanted:      Vector[Wanted];
    contenders:  Vector[Contender];
    descriptors: bool;
    reads_got:   bool;
}
```

the dynamic phase's output

| Field | Type | |
| :--- | :--- | :--- |
| `libraries` | `Table[Library]` | every shared library the link takes, once, in input order |
| `offers` | `Table[Offer]` | what each library input offers, input by input |
| `named` | `Vector[u32]` | each name's first offer plus one, by name, zero for none |
| `onward` | `Vector[u32]` | the next offer of the same name plus one, by offer, zero for none |
| `imports` | `Table[Import]` | every name the loader binds to a library's symbol |
| `exports` | `Table[Export]` | every definition the image exports, in binding order |
| `exporting` | `Vector[u32]` | per binding, the export of its definition plus one, zero for a binding the image does not export |
| `absent` | `Table[Absent]` | every name nothing defines that a reference aims at, in the order the link first reaches them |
| `missing` | `Vector[u32]` | per name, its place among those plus one, zero for none |
| `entries` | `[catalog_slot.SLOT_ROLES]Table[Entry]` | the entries the image needs, by slot role, each role's in the order the link first reaches them |
| `decisions` | `Vector[Decision]` | what each relocation of each object input needs, input by input |
| `starts` | `Vector[u32]` | the index in decisions of each input's first relocation |
| `wanted` | `Vector[Wanted]` | every name the format's linker reaches itself, in the order it lists them |
| `contenders` | `Vector[Contender]` | the contenders of every relocation, each relocation's together |
| `descriptors` | `bool` | the format reaches thread-local data through variable descriptors, so debug information naming a variable names its descriptor |
| `reads_got` | `bool` | some relocation computes from the GOT base |

### In

```mach
pub rec In {
    inputs:    *Inputs;
    names:     *Interner;
    resolved:  *Resolved;
    live:      *Live;
    kind:      *Kind;
    arch:      *Arch;
    rules:     *Rules;
    rows:      *Rows;
    loads_all: bool;
    runtime:   str;
    host:      mink.catalog.os.Caps;
    sys:       *mink.catalog.os.Host;
    maker:     opt[*Maker];
    traits:    *Vector[Trait];
    exports:   bool;
    directed:  bool;
    unwinds:   bool;
    notes:     *Sink;
}
```

what the dynamic phase works from

| Field | Type | |
| :--- | :--- | :--- |
| `inputs` | `*Inputs` | the link's inputs |
| `names` | `*Interner` | the link's names |
| `resolved` | `*Resolved` | the resolve phase's output |
| `live` | `*Live` | what collection kept |
| `kind` | `*Kind` | the output kind |
| `arch` | `*Arch` | the target architecture |
| `rules` | `*Rules` | the output format's rules |
| `rows` | `*Rows` | the rows each object's relocations are read through, the fields of relocations are read from |
| `loads_all` | `bool` | the image loads every library the link takes whose inputs state no include, rather than only those a reference binds to |
| `runtime` | `str` | the prefix of a loader name the loader resolves through the image's runtime search paths, nil for none |
| `host` | `mink.catalog.os.Caps` | the capabilities the host offers the image, which a route may hold over |
| `sys` | `*mink.catalog.os.Host` | what the system says for the architecture, whose named symbols a format's linker reaches |
| `maker` | `opt[*Maker]` | what lists the references the output format's linker makes itself, none for a format whose linker makes none |
| `traits` | `*Vector[Trait]` | the link's merged traits, which a form's condition may read |
| `exports` | `bool` | the image exports the definitions its format's link chooses |
| `directed` | `bool` | the format's link exports the definitions export directives name rather than those their visibility shows |
| `unwinds` | `bool` | the image keeps unwind records, so what only they reach is made |

### Context

```mach
pub rec Context {
    in:       *In;
    out:      *Dynamic;
    loaders:  Vector[u32];
    chain:    Vector[u32];
    heads:    Vector[u32];
    bases:    Vector[u32];
    kept:     Vector[bool];
    dropped:  Vector[Drops];
    index:    [catalog_slot.SLOT_ROLES]Index;
    checked:  Checked;
    exported: Vector[u32];
    ordinals: Vector[u32];
    alike:    Vector[u32];
    ranked:   u32;
    local:    mink.link.form.Local;
    partners: Vector[*mink.model.reloc.Kind];
    rows:     *mink.reloc.row.Lookup;
    storage:  Vector[Storage];
    stored:   bool;
}
```

the phase's own state

| Field | Type | |
| :--- | :--- | :--- |
| `loaders` | `Vector[u32]` | each library's index plus one, by the name its loader knows it by |
| `chain` | `Vector[u32]` | the next import of the same name, plus one, by import |
| `heads` | `Vector[u32]` | the first import of each name, plus one, by name |
| `bases` | `Vector[u32]` | the index in kept of each input's first section |
| `kept` | `Vector[bool]` | whether each section of each input survived |
| `dropped` | `Vector[Drops]` | the ranges each section dropped |
| `index` | `[catalog_slot.SLOT_ROLES]Index` | where each slot role's entries are found by what they aim at |
| `exported` | `Vector[u32]` | by the name a library exports it by, in the link's names, the first import found by that name plus one |
| `ordinals` | `Vector[u32]` | by the ordinal it is found by, the first import found by it plus one |
| `alike` | `Vector[u32]` | by import, the next import found by the same name or ordinal plus one |
| `ranked` | `u32` | how many libraries a reference binds to so far |
| `local` | `mink.link.form.Local` | what the forms of the object being decided are weighed against |
| `partners` | `Vector[*mink.model.reloc.Kind]` | the kinds the uniform forms of the output pair consume as partners |
| `storage` | `Vector[Storage]` | every library data symbol, by input and place, the largest of a place first, built on the first copy |
| `stored` | `bool` | storage is built |

## Functions

### route_of

```mach
pub fun route_of(r: *Rules, reach: Caps, a: *Arch, host: mink.catalog.os.Caps, target: Caps) res[*Route, Fail]
```

the route of `r` the reach `reach` to a target of the capabilities
`target` takes on `a` for a host that offers the image `host`, refused
naming the reach and the format when the format states none

### standing

```mach
pub fun standing(d: *Decision) opt[*SlotRole]
```

the slot role whose entries a reference decided `d` sees as its target:
the entry it goes through, or the entry it lands in when its route
stands it for the target or it is not one it loads from. none for a
reference that sees its target itself

### entries_of

```mach
pub fun entries_of(d: *Dynamic, r: *SlotRole) *Table[Entry]
```

the entries the dynamic phase needs of the slot role `r`, in the order the
reserve phase lays them

### decision_of

```mach
pub fun decision_of(d: *Dynamic, id: Id[Input], ri: u32) res[*Decision, Fail]
```

what the relocation `ri` of the input `id` needs

### has

```mach
pub fun has(o: *Outcome, c: Caps) bool
```

whether the outcome `o` has every capability of `c`

| Parameter | |
| :--- | :--- |
| `o` | the outcome |
| `c` | the capabilities asked for |
| **returns** | true when all of `c` are set in the outcome |

### decide

```mach
pub fun decide(x: *Checked, f: *Reference, k: *Kind) res[*Row, Fail]
```

the row of `x` deciding the reference `f` in an output of kind `k`: the one
whose every axis holds, among the rows of unloaded sections for a site the
image does not load and the format's otherwise

### preemptible

```mach
pub fun preemptible(r: *Rules, k: *Kind, v: *Visibility) bool
```

whether a definition of visibility `v` in an output of kind `k` may be
preempted at load time: its visibility allows it, the output's definitions
may be interposed, and the format lets one image's definition preempt
another's

### coalesced

```mach
pub fun coalesced(r: *Rules, k: *Kind, v: *Visibility, s: *Symbol) bool
```

whether the loader may take another image's definition for one of the output,
as it takes one of the weak definitions its images export under a name

| Parameter | |
| :--- | :--- |
| `r` | the output format's rules |
| `k` | the output kind |
| `v` | the visibility the link binds the definition at |
| `s` | the definition |
| **returns** | true for a weak definition the output exports to such a loader |

### contested

```mach
pub fun contested(r: *Rules, k: *Kind, v: *Visibility, s: *Symbol) bool
```

whether the loader may bind a reference to a definition of the output to
another image's, preempting it or taking another weak one of its name

| Parameter | |
| :--- | :--- |
| `r` | the output format's rules |
| `k` | the output kind |
| `v` | the visibility the link binds the definition at |
| `s` | the definition |
| **returns** | true when the image's own definition is not certain to be the one bound |

### check

```mach
pub fun check(r: *Rules, a: *std.allocator.Allocator) res[Checked, Fail]
```

refuse rules with a row that cannot stand, a defect of mink: an axis that
needs what it denies, an outcome of no single reach, a refusal without a
reason or a reason without one, a binding for a target the loader does not
bind, a rebase in an output the loader does not move, an entry the loader
fills from the image's thread-local block anywhere but a thread-local slot of
an output it loads, a descriptor no loader fills, a copy anywhere but an
executable's direct reference to a library's data, a row over sites the image
does not load, which the rows of unloaded sections decide, two rows that can
both hold, a route that cannot stand or two routes of one reach that can both
hold. the index of the rows and of the rows of unloaded sections is built in
`a` as they are checked

### checked_dnit

```mach
pub fun checked_dnit(x: *Checked) err[Fail]
```

release the indexes of checked rules, the rules themselves untouched

| Parameter | |
| :--- | :--- |
| `x` | the checked rules |
| **returns** | the first failure releasing either index |

### init

```mach
pub fun init(a: *std.allocator.Allocator) Dynamic
```

an empty dynamic phase result whose tables allocate in `a`

| Parameter | |
| :--- | :--- |
| `a` | the allocator every table and vector takes |
| **returns** | the empty result, which the caller releases with dnit |

### dnit

```mach
pub fun dnit(d: *Dynamic) err[Fail]
```

release every table and vector of the dynamic phase result

| Parameter | |
| :--- | :--- |
| `d` | the result, made by init |
| **returns** | the first failure releasing any of them |

### run

```mach
pub fun run(in: *In, out: *Dynamic) err[Fail]
```

record the libraries and exports of the link and decide every live
relocation

### bind_version

```mach
pub fun bind_version(d: *Dynamic, l: Id[Library], name: Id[Name], wants: opt[Id[Name]]) opt[Id[Offer]]
```

the offer of the library `l` a reference to `name` binds: the one at the
version `wants` names, or for an unversioned reference the default version,
or the library's first unversioned offer. none when the library offers no
such version

### decided_as

```mach
pub fun decided_as(d: *Dynamic, id: Id[Input], ri: u32, taken: opt[*Rewrite]) res[*Decision, Fail]
```

the decision of the relocation `ri` of the input `id` as the form `taken`
layout rewrote it to, none when layout rewrote it to none: its own when
that is the form it was decided as, else its contender's. a relocation
rewritten other than its decisions allow is refused

### contender_of

```mach
pub fun contender_of(d: *Dynamic, dec: *Decision, i: u32) *Contender
```

the `i`th contender of the decision `dec`

### absent_of

```mach
pub fun absent_of(d: *Dynamic, name: Id[Name]) opt[*Absent]
```

what the references to `name` say of it, none for a name something defines
or no reference aims at

### coalesces

```mach
pub fun coalesces(d: *Dynamic, r: *Rules, inputs: *Inputs, name: Id[Name]) bool
```

whether a library of the link offers a weak definition of a name the loader
takes one definition for, whose place a strong one of the image then takes in
every image

| Parameter | |
| :--- | :--- |
| `d` | the dynamic tables, their offers listed |
| `r` | the output format's rules |
| `inputs` | the inputs the offers name |
| `name` | the link name |
| **returns** | true when any offer of the name is such a definition |

### entry_for

```mach
pub fun entry_for(d: *Dynamic, r: *SlotRole, aim: Aim) opt[u32]
```

the entry of role `r` of `d` made for what `aim` names, none where the link
made none

