[mink](../README.md) / [reloc](README.md) / **row**

# mink.reloc.row

the one row shape of every relocation table

a row joins two halves. the format half is a format's relocation key, the
code or the code with the record's other fields as the pair composes it, its
name and the neutral kind it maps to. the architecture half is how that kind
is applied to bytes: the field shapes, chosen by the instruction at the
place, the value computation, the range, the bias the format adds, the
partner it needs, where its addend lives and the rewrites that may replace
it. the shape names no format and no architecture, and nothing branches on
which a row belongs to. a row maps its key and its kind in a direction: each
key of the pair reads as exactly one kind for each instruction at its place,
and each kind is written by exactly one row, so a kind several keys read is
written by one of them and a key several kinds are written as reads back as
one of them, each written kind keeping its own range. a key several rows
read is told apart by the instruction alone, as a format whose one code
takes its access size from the instruction reads the kind of that size, so
the rows of a key choose their fields by disjoint instruction bits. a set is
the rows of one (format, architecture) pair, naming the pair by its catalog
rows as data, the kinds its rows map to and the difference rows saying which
two of its records write the difference of two symbols. the registry's
generator checks every row, kind, difference and rewrite of a set in one
walk and writes its lookup, and a registry holds the lookups.

Source: [`src/reloc/row.mach`](../../../src/reloc/row.mach)

Uses types from [`mink.catalog.os`](../catalog/os.md).

| Type | | |
| :--- | :--- | :--- |
| [`Keys`](#keys) | `rec` | keys a row names, as a partner's or an addend record's |
| [`Addend`](#addend) | `tag` | where the addend lives |
| [`Link`](#link) | `tag` | where a row's partner is found |
| [`Role`](#role) | `tag` | what a partner is to the row that needs it |
| [`PairRule`](#pairrule) | `rec` | a partner the row needs |
| [`FieldChoice`](#fieldchoice) | `rec` | one field a row writes, chosen when the instruction at the place holds `insn_value` in the bits of `insn_mask` |
| [`Condition`](#condition) | `rec` | what must hold for a rewrite to apply |
| [`Partner`](#partner) | `rec` | a record a rewrite consumes past the row's own |
| [`Equal`](#equal) | `rec` | two runs of `width` instruction bits that must be equal: from bit `shift` of the `len` byte word `at` past the place, and from bit `other_shift` of the `len` byte word `other` past it, before it when negative |
| [`InsnPattern`](#insnpattern) | `rec` | instruction bytes a rewrite matches, the `len` byte word from `at` past the place, before it when negative, holding `value` in the bits of `mask` |
| [`Bytes`](#bytes) | `rec` | bytes a rewrite writes, `len` bytes of `data` from `at` past the place, before it when negative, none when `len` is zero |
| [`Copy`](#copy) | `rec` | instruction bits a rewrite carries from the bytes at the place into the bytes it writes, as a register field the rewritten form keeps |
| [`Delete`](#delete) | `rec` | bytes a rewrite deletes, `len` from `at` past the place, before it when negative |
| [`Pad`](#pad) | `rec` | padding a record states by its addend, the bytes of filler from the place that bring what follows to an alignment: the least power of two at or above the addend plus `unit` |
| [`Removal`](#removal) | `tag` | what a rewrite removes from the bytes at the place |
| [`Emit`](#emit) | `rec` | what a rewrite does to the bytes at the place: writes its template, the copied bits carried in, and removes what it removes, and its record now patches `moves` bytes past where it did, before it when negative, as a rewritten form whose field starts earlier, and computes with `addend` more than the addend it states, as an absolute form takes the target alone where the place-relative form it rewrites counted from the end of its field |
| [`Rewrite`](#rewrite) | `rec` | a form a relocation may be rewritten to, as relaxation, a thread-local model transition or a form choice rewrites it |
| [`Write`](#write) | `tag` | how the writer takes a row for its kind |
| [`Names`](#names) | `tag` | how a record of a row names its target |
| [`Row`](#row) | `rec` | key:           the format's relocation key, as the pair composes it from the                record name:          the format's name for the key, or its kind's name for a row no                record states, whose key no file holds kind:          the neutral kind the row maps the key to fields:        the fields the value may be written to, static field_count:   how many value:         the computation giving the value range:         the values the field accepts addend:        where the addend lives bias:          how far the format's count of the addend lies from the                place, as a code that counts from past its field holds the                neutral addend less this |
| [`Difference`](#difference) | `rec` | how a set writes a difference, the target's value less a second symbol's, as two records at one place, as a linker that moves code recomputes it |
| [`Refusal`](#refusal) | `rec` | a neutral kind a pair has no form for, and why |
| [`Set`](#set) | `rec` | the rows of one (format, architecture) pair |
| [`Pairing`](#pairing) | `rec` | a difference row with the two rows it writes |
| [`Paired`](#paired) | `rec` | a difference row and the two rows it writes, by their positions in its set |
| [`Lookup`](#lookup) | `rec` | a set with its rows indexed by key and by kind, as the registry's generator writes it once its check of the set holds, so a lookup is static and nothing is indexed or checked when mink runs |
| [`Padding`](#padding) | `rec` | the padding of `l`'s set, whose row states by its addend the bytes of filler before an alignment |
| [`Registry`](#registry) | `rec` | the lookups of every (format, architecture) pair, ascending by format name, then architecture name, as the registry's generator writes them, static |

| Functions | |
| :--- | :--- |
| [`indexed`](#indexed) | a copy of `l` on the heap of `a` that finds a kind's row without comparing names, for a caller that asks once a relocation |
| [`index_dnit`](#index_dnit) | release a lookup indexed made |
| [`row_at`](#row_at) | the row at the position `p` of `l`'s set |
| [`instruction_chooses`](#instruction_chooses) | whether several rows read `key`, so the instruction at the place chooses |
| [`by_key`](#by_key) | the row that reads `key`, refused when the instruction at the place chooses among several |
| [`reading`](#reading) | the row that reads `key` for the instruction bits `insn` at its place: the key's one row, or of its several the one with a field choice that holds |
| [`any_of`](#any_of) | a row that reads `key`, whose name and container every row of the key shares, as a dump names the key by |
| [`by_kind`](#by_kind) | the row that writes `k`, found by the kind's address in an indexed lookup and by its name in a static one |
| [`padding`](#padding-1) | the padding a linker that resizes the code before an alignment makes again, none for a set whose code no linker resizes |
| [`absent`](#absent) | the failure of a converter that finds no row for `k`: the refusal of the pair when it states one, a defect of mink when `k` is a neutral kind the set neither maps nor refuses, and `found` otherwise |
| [`writing`](#writing) | the row of the record of `k` a converter writes, as `targeting` with no difference |
| [`reach`](#reach) | how far from the place a field of `r` counts the target of a record that names its target's section: the row's bias less the instruction bytes that trail the point it counts its addend from |
| [`placing`](#placing) | the row the writer takes for a record of the kind `r` writes that names its target's section and holds the neutral addend `a`: of `r` and the rows that place its kind, the one that counts the target from nearest its symbol, the greatest reach not above `a` when one is, which counts it from at or after the symbol, and the least reach when every one lies above `a` |
| [`container`](#container) | the container bytes every field of `r` shares |
| [`chosen`](#chosen) | whether the choice `c` holds for the instruction bits `insn` |
| [`difference_of`](#difference_of) | the pairing of the difference kind `k` |
| [`difference_in`](#difference_in) | the pairing written in exactly `bits` bits, none when the set has none |
| [`subtracts`](#subtracts) | whether `r` is the row a difference of `l` subtracts with |
| [`targeting`](#targeting) | the row of the record of a relocation of kind `k` that names its target: the kind's own, or when the relocation names a second symbol the adding row of the kind's difference |
| [`reading_order`](#reading_order) | the order of the rows that read: ascending by key, then by the instruction bits of their first field choice |
| [`kind_order`](#kind_order) | the order of the rows that write: ascending by the name of their kind |
| [`placed_order`](#placed_order) | the order of the rows that place a target: ascending by the name of their kind, then by reach |
| [`held_range`](#held_range) | the range of an addend held in the field `f`: a signed byte count as wide as the field holds with its sign, in steps of the bits it shifts out |
| [`moved`](#moved) | the offset a record of `w` patches once rewritten: its own place `offset` moved by the form's `moves`, refused when that lies before its section |
| [`removed`](#removed) | the bytes the form `w` removes, padding it keeps the length of apart |
| [`beats`](#beats) | whether the form `a` is taken over `b` where both hold: it removes more bytes, or as many at a higher rank |
| [`ties`](#ties) | whether neither of the forms `a` and `b` is taken over the other |
| [`find`](#find) | the lookup of the pair (`f`, `a`) |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `INERT` | `Condition` | `Condition{...}` | the condition of a form whose condition is not stated yet, which no record meets, so the form is never taken |

## Types

### Keys

```mach
pub rec Keys {
    keys:  *u32;
    count: usize;
}
```

keys a row names, as a partner's or an addend record's

| Field | Type | |
| :--- | :--- | :--- |
| `keys` | `*u32` | the keys, static |
| `count` | `usize` | how many |

### Addend

```mach
pub tag Addend: u8 {
    field;
    record;
    partner: Keys;
    held:    *Field;
    none;
}
```

where the addend lives

| Case | Payload | |
| :--- | :--- | :--- |
| `field` |  | in the bytes the relocation patches, in the field the value is written to, as REL records keep it |
| `record` |  | in the relocation record, as RELA records keep it |
| `partner` | `Keys` | in the record of a partner of one of these keys, as a Mach-O ARM64_RELOC_ADDEND record holds the addend of the record it heads |
| `held` | `*Field` | in the bytes the relocation patches, in a field of its own shape read as a signed byte count, as a COFF ARM64 PAGEBASE_REL21 keeps its addend unscaled where the value written is a page delta |
| `none` |  | nowhere, the relocation has no addend |

### Link

```mach
pub tag Link: u8 {
    label;
    next;
    previous;
}
```

where a row's partner is found

| Case | Payload | |
| :--- | :--- | :--- |
| `label` |  | at the place the row's target labels, as a split low half finds the upper half it completes |
| `next` |  | the record after, at the same place |
| `previous` |  | the record before, at the same place |

### Role

```mach
pub tag Role: u8 {
    addend;
    minus;
    plus;
    hi_part;
}
```

what a partner is to the row that needs it

| Case | Payload | |
| :--- | :--- | :--- |
| `addend` |  | it carries the row's addend |
| `minus` |  | it is subtracted, and the row writes its own value less the partner's, the one difference the two records state |
| `plus` |  | it writes the difference the row's value is subtracted from, so the row writes nothing of its own |
| `hi_part` |  | it is the upper half whose value the row's low half completes |

### PairRule

```mach
pub rec PairRule {
    link:  Link;
    keys:  *u32;
    count: usize;
    role:  Role;
}
```

a partner the row needs

| Field | Type | |
| :--- | :--- | :--- |
| `link` | `Link` | where the partner is found |
| `keys` | `*u32` | the keys a partner may have |
| `count` | `usize` | how many keys |
| `role` | `Role` | what the partner is to the row |

### FieldChoice

```mach
pub rec FieldChoice {
    insn_mask:  u64;
    insn_value: u64;
    field:      *Field;
}
```

one field a row writes, chosen when the instruction at the place holds
`insn_value` in the bits of `insn_mask`. a row's choices are disjoint and
share their container, so at most one holds for any instruction, and a lone
choice of mask zero holds for every one

| Field | Type | |
| :--- | :--- | :--- |
| `insn_mask` | `u64` | the instruction bits the choice reads, in the container's order |
| `insn_value` | `u64` | the value they hold |
| `field` | `*Field` | the field written |

### Condition

```mach
pub rec Condition {
    target:      Axis;
    output:      Axis;
    arch:        Axis;
    range:       opt[Range];
    traits:      *mink.catalog.os.When;
    trait_count: usize;
    own:         *mink.catalog.os.When;
    own_count:   usize;
    shape:       *InsnPattern;
    shape_count: usize;
    equal:       *Equal;
    equal_count: usize;
    partners:    *Partner;
    addend:      opt[i64];
    uniform:     bool;
    object_wide: bool;
}
```

what must hold for a rewrite to apply. a candidate that states a range is
chosen by the value its rewritten form computes, the rest by facts known
before layout and by the bytes at the place

| Field | Type | |
| :--- | :--- | :--- |
| `target` | `Axis` | over the target's binding, the capabilities the dynamic linking model states of it |
| `output` | `Axis` | over the output kind's capabilities |
| `arch` | `Axis` | over the architecture's capabilities, as an encoding one width of an instruction set gives another instruction |
| `range` | `opt[Range]` | the values the rewritten form computes from the last layout pass, a multiple of its alignment held as it is or, for an address computation, modulo the address width, none for any |
| `traits` | `*mink.catalog.os.When` | the trait settings the link's merged traits must hold, static |
| `trait_count` | `usize` | how many |
| `own` | `*mink.catalog.os.When` | the trait settings the input holding the relocation must hold, an axis it leaves unstated holding its absent value, as its own code is what the form rewrites, static |
| `own_count` | `usize` | how many |
| `shape` | `*InsnPattern` | the instruction bytes at the place, every pattern holding, static, nil for a form any instruction takes |
| `shape_count` | `usize` | how many patterns |
| `equal` | `*Equal` | the runs of instruction bits that must hold the same bits, as two instructions naming one register, static, nil for none |
| `equal_count` | `usize` | how many |
| `partners` | `*Partner` | the records the rewrite consumes, the records after the row's own, one per record of the rewrite's span, static, nil when it consumes none |
| `addend` | `opt[i64]` | the addend the row's record must state, none for any |
| `uniform` | `bool` | the form is taken for no record of a target in a section where some record of a row stating uniform forms names that target and may take none of them by every fact but the target's binding, its records, bytes and constant-time ranges included, or a record of a kind such a form consumes names it unconsumed, so a symbol's GOT loads in a section relax all or none. the binding is the symbol's in every record, so rows coupled through their uniform forms state them over the same target axes, as a descriptor call becomes a nop only where its lea takes a transition. a uniform form that must apply where such a record bars it is refused |
| `object_wide` | `bool` | the form is taken for no record of an object where some record of a row stating object-wide forms may take none of them by every fact but the target's binding, so the base a module's thread-local offsets count from and every offset counted from it are rewritten together or not at all. a form that rewrites none of them, its output never holding, bars the others |

### Partner

```mach
pub rec Partner {
    kind: *Kind;
    at:   i8;
    same: bool;
}
```

a record a rewrite consumes past the row's own

| Field | Type | |
| :--- | :--- | :--- |
| `kind` | `*Kind` | the kind it must have |
| `at` | `i8` | how far past the row's place its place lies, before it when negative |
| `same` | `bool` | it names the row's target and states the row's addend, as the two halves of one address do |

### Equal

```mach
pub rec Equal {
    at:          i8;
    shift:       u8;
    other:       i8;
    other_shift: u8;
    len:         u8;
    width:       u8;
}
```

two runs of `width` instruction bits that must be equal: from bit `shift`
of the `len` byte word `at` past the place, and from bit `other_shift` of
the `len` byte word `other` past it, before it when negative

### InsnPattern

```mach
pub rec InsnPattern {
    at:    i8;
    mask:  u64;
    value: u64;
    len:   u8;
}
```

instruction bytes a rewrite matches, the `len` byte word from `at` past the
place, before it when negative, holding `value` in the bits of `mask`

### Bytes

```mach
pub rec Bytes {
    at:   i8;
    data: *u8;
    len:  u8;
}
```

bytes a rewrite writes, `len` bytes of `data` from `at` past the place,
before it when negative, none when `len` is zero

### Copy

```mach
pub rec Copy {
    from:  i8;
    into:  u8;
    len:   u8;
    shift: u8;
    to:    u8;
    width: u8;
}
```

instruction bits a rewrite carries from the bytes at the place into the
bytes it writes, as a register field the rewritten form keeps

| Field | Type | |
| :--- | :--- | :--- |
| `from` | `i8` | where the source word starts past the place, before it when negative |
| `into` | `u8` | where the destination word starts in the written bytes |
| `len` | `u8` | the bytes of both words, read in the architecture's order |
| `shift` | `u8` | the first source bit |
| `to` | `u8` | the first destination bit |
| `width` | `u8` | how many bits |

### Delete

```mach
pub rec Delete {
    at:  i8;
    len: u8;
}
```

bytes a rewrite deletes, `len` from `at` past the place, before it when
negative

### Pad

```mach
pub rec Pad {
    unit:       u8;
    fills:      *Bytes;
    fill_count: usize;
}
```

padding a record states by its addend, the bytes of filler from the place
that bring what follows to an alignment: the least power of two at or above
the addend plus `unit`. the rewrite keeps the filler the place's address needs,
writing it with `fills`, the widest that fits first, and deletes the rest,
so every byte after it is aligned again

| Field | Type | |
| :--- | :--- | :--- |
| `unit` | `u8` | the least instruction size, which the alignment exceeds the addend by at least |
| `fills` | `*Bytes` | the filler instructions, widest first, static |
| `fill_count` | `usize` | how many |

### Removal

```mach
pub tag Removal: u8 {
    none;
    bytes: Delete;
    pad:   Pad;
}
```

what a rewrite removes from the bytes at the place

| Case | Payload | |
| :--- | :--- | :--- |
| `none` |  | nothing, its form is as long as the one it rewrites |
| `bytes` | `Delete` | a fixed run, so the code after moves back by its length |
| `pad` | `Pad` | the part of a padding the place's address does not need |

### Emit

```mach
pub rec Emit {
    bytes:      Bytes;
    copies:     *Copy;
    copy_count: usize;
    removal:    Removal;
    moves:      i8;
    addend:     i64;
}
```

what a rewrite does to the bytes at the place: writes its template, the
copied bits carried in, and removes what it removes, and its record now
patches `moves` bytes past where it did, before it when negative, as a
rewritten form whose field starts earlier, and computes with `addend` more
than the addend it states, as an absolute form takes the target alone where
the place-relative form it rewrites counted from the end of its field

| Field | Type | |
| :--- | :--- | :--- |
| `bytes` | `Bytes` | the template written, none when its length is zero |
| `copies` | `*Copy` | the bits carried into the template, static |
| `copy_count` | `usize` | how many |
| `removal` | `Removal` | what it removes |
| `moves` | `i8` | how far its record's place moves |
| `addend` | `i64` | how much its record's addend grows |

### Rewrite

```mach
pub rec Rewrite {
    name:       str;
    when:       Condition;
    span:       u8;
    emit:       Emit;
    kinds:      **Kind;
    kind_count: usize;
    keeps_ct:   bool;
    must:       bool;
    rank:       u8;
    required:   bool;
}
```

a form a relocation may be rewritten to, as relaxation, a thread-local
model transition or a form choice rewrites it. of a row's forms whose
conditions hold, the one that removes the most bytes is taken, of those
that remove as many the one of the highest rank, and no two forms of a row
that can both hold remove the same bytes at the same rank

| Field | Type | |
| :--- | :--- | :--- |
| `name` | `str` | its spelling in a diagnostic |
| `when` | `Condition` | what must hold for it to apply |
| `span` | `u8` | how many partner records after the row's own it consumes |
| `emit` | `Emit` | what it does to the bytes |
| `kinds` | `**Kind` | the kinds the records it consumes become, the row's first |
| `kind_count` | `usize` | how many, one more than the span |
| `keeps_ct` | `bool` | whether the rewritten form keeps the constant-time class of the code it rewrites. one that does not is never applied inside a constant-time range |
| `must` | `bool` | whether the form is part of the computation rather than an optimization, as an operand with no base register takes a computation of its own. a form that must apply and may not inside a constant-time range is refused |
| `rank` | `u8` | orders the forms that remove as many bytes, as one that turns two dependent instructions into one is taken over one that keeps both |
| `required` | `bool` | whether its target, output and traits alone select the form, as a thread-local transition is selected by the binding, which then expects the instruction it rewrites. a record they select it for whose records and bytes meet no form of the row so selected is refused |

### Write

```mach
pub tag Write: u8 {
    always;
    never;
    placed;
    resolved;
    started;
}
```

how the writer takes a row for its kind

| Case | Payload | |
| :--- | :--- | :--- |
| `always` |  | the row writes its kind, the one row of the kind the writer takes |
| `never` |  | the row only reads, as another row writes its kind |
| `placed` |  | the row only reads, and the writer takes it in place of the row that writes its kind for a record that names its target's section when its reach counts the target from nearer the target's symbol, as a field that counts from the end of a longer instruction does |
| `resolved` |  | the row writes its kind and reads no key: the writer computes its value from the file's own layout into the field and writes no record, as a Mach-O object holds the place-relative pointers of its __eh_frame, which the linker finds by parsing the table. it is one of its set's writing rows |
| `started` |  | the row writes its kind, the offset of the target within its output section, and reads no key: the writer writes the set's difference of the row's width, the target added and the symbol the format's link binds to the start of the output section that holds the target subtracted, so the link takes that offset from the two records, as a Mach-O object states a section offset. a difference adds a symbol, never a section, so its record names its target by a symbol. it is one of its set's writing rows |

### Names

```mach
pub tag Names: u8 {
    either;
    atom;
    symbol;
    exact;
}
```

how a record of a row names its target

| Case | Payload | |
| :--- | :--- | :--- |
| `either` |  | by a symbol, or by the section the target lies in with the target's place carried in the field, as the writer finds |
| `atom` |  | by the symbol of the atom that holds the target, with the distance from that symbol as the addend, where one precedes the target, by the target's section otherwise, as llvm writes an x86_64 Mach-O branch |
| `symbol` |  | by a symbol only. a target the format writes as its section is named by the symbol of the atom that holds it, with the distance from that symbol as the addend, as a Mach-O linker resolves an arm64 page reference only through the atom it names |
| `exact` |  | by a symbol at exactly the target, as a slot load names the slot of that symbol and carries no distance past it |

### Row

```mach
pub rec Row {
    key:           u32;
    name:          str;
    kind:          *Kind;
    fields:        *FieldChoice;
    field_count:   usize;
    value:         *Computation;
    range:         Range;
    addend:        Addend;
    bias:          i64;
    trail:         u8;
    pair:          opt[PairRule];
    rewrites:      **Rewrite;
    rewrite_count: usize;
    write:         Write;
    names:         Names;
    tombstone:     opt[i64];
    unmet:         opt[i64];
}
```

key:           the format's relocation key, as the pair composes it from the
               record
name:          the format's name for the key, or its kind's name for a row no
               record states, whose key no file holds
kind:          the neutral kind the row maps the key to
fields:        the fields the value may be written to, static
field_count:   how many
value:         the computation giving the value
range:         the values the field accepts
addend:        where the addend lives
bias:          how far the format's count of the addend lies from the
               place, as a code that counts from past its field holds the
               neutral addend less this. the engine adds it to the addend it
               reads and takes it from the addend it writes
trail:         how many bytes of the instruction follow the point the
               addend counts from, past which the format counts the target
               of a record that names its target's section. zero for a
               format that counts both from one point
pair:          the partner the row needs, none when it stands alone
rewrites:      the forms it may be rewritten to, static
rewrite_count: how many
write:         whether and when the writer takes the row for its kind
names:         how its record names its target
tombstone:     what a field of debug information takes when the target the
               row computes was dropped, signed at the field's width, for a
               row whose value 0 may name live code. none leaves it to the
               image
unmet:         how far past its place the row finds a weak name nothing
               defines, where the architecture's ABI places one a
               PC-relative reference names. none leaves it to the format's
               rule

### Difference

```mach
pub rec Difference {
    kind:        *Kind;
    plus:        u32;
    minus:       u32;
    minus_first: bool;
}
```

how a set writes a difference, the target's value less a second symbol's,
as two records at one place, as a linker that moves code recomputes it

| Field | Type | |
| :--- | :--- | :--- |
| `kind` | `*Kind` | the neutral difference kind |
| `plus` | `u32` | the key of the record that adds the target and the addend |
| `minus` | `u32` | the key of the record that subtracts the second symbol |
| `minus_first` | `bool` | whether the subtracting record is written first |

### Refusal

```mach
pub rec Refusal {
    kind:   *Kind;
    why:    str;
    source: str;
}
```

a neutral kind a pair has no form for, and why

| Field | Type | |
| :--- | :--- | :--- |
| `kind` | `*Kind` | the neutral kind |
| `why` | `str` | what the pair lacks |
| `source` | `str` | the document that defines the pair's relocations without it |

### Set

```mach
pub rec Set {
    format:           *Format;
    arch:             *Arch;
    rows:             *Row;
    count:            usize;
    kinds:            **Kind;
    kind_count:       usize;
    differences:      *Difference;
    difference_count: usize;
    refusals:         *Refusal;
    refusal_count:    usize;
    writes:           *Row;
    write_count:      usize;
}
```

the rows of one (format, architecture) pair

| Field | Type | |
| :--- | :--- | :--- |
| `format` | `*Format` | the format whose keys the rows carry |
| `arch` | `*Arch` | the architecture whose bytes the rows patch |
| `rows` | `*Row` | the rows that read, each reading its key as its kind, a key read by one row or by rows its instruction tells apart, static |
| `count` | `usize` | how many rows |
| `kinds` | `**Kind` | the kinds the rows map to, static |
| `kind_count` | `usize` | how many kinds |
| `differences` | `*Difference` | the difference rows, static, nil when the set has none |
| `difference_count` | `usize` | how many difference rows |
| `refusals` | `*Refusal` | the neutral kinds the pair has no form for, static, nil when it maps every one |
| `refusal_count` | `usize` | how many refusals |
| `writes` | `*Row` | the rows that write a kind under a key a row of `rows` reads as another kind, and the rows that resolve a kind in place, static, nil when the set has none |
| `write_count` | `usize` | how many |

### Pairing

```mach
pub rec Pairing {
    difference: *Difference;
    plus:       *Row;
    minus:      *Row;
    bits:       u32;
}
```

a difference row with the two rows it writes

| Field | Type | |
| :--- | :--- | :--- |
| `difference` | `*Difference` | the row |
| `plus` | `*Row` | the row of the record that adds the target |
| `minus` | `*Row` | the row of the record that subtracts the second symbol |
| `bits` | `u32` | how many bits the difference is written in, both rows' width |

### Paired

```mach
pub rec Paired {
    difference: u32;
    plus:       u32;
    minus:      u32;
    bits:       u32;
}
```

a difference row and the two rows it writes, by their positions in its set

| Field | Type | |
| :--- | :--- | :--- |
| `difference` | `u32` | the difference row's position among the set's differences |
| `plus` | `u32` | the position among the set's rows of the row that adds |
| `minus` | `u32` | the position among the set's rows of the row that subtracts |
| `bits` | `u32` | how many bits the difference is written in |

### Lookup

```mach
pub rec Lookup {
    set:          *Set;
    keys:         *u32;
    key_count:    usize;
    kinds:        *u32;
    kind_count:   usize;
    placed:       *u32;
    placed_count: usize;
    paired:       *Paired;
    paired_kinds: *u32;
    paired_count: usize;
    slots:        *u32;
    slot_count:   usize;
}
```

a set with its rows indexed by key and by kind, as the registry's
generator writes it once its check of the set holds, so a lookup is static
and nothing is indexed or checked when mink runs. a position names a row of
the set: one below the set's count a row of its rows, and one at or past it
the writing row that far past the count

| Field | Type | |
| :--- | :--- | :--- |
| `set` | `*Set` | the set |
| `keys` | `*u32` | the positions of the rows that read, ascending by key, then by the instruction bits of their first field choice |
| `key_count` | `usize` | how many, the set's count |
| `kinds` | `*u32` | the positions of the rows that write, ascending by the name of their kind |
| `kind_count` | `usize` | how many |
| `placed` | `*u32` | the positions of the rows the writer takes to place a target, ascending by the name of their kind, then by reach |
| `placed_count` | `usize` | how many |
| `paired` | `*Paired` | its difference rows with the rows they write, ascending by width |
| `paired_kinds` | `*u32` | positions in paired, ascending by the name of the kind |
| `paired_count` | `usize` | how many, the set's difference count |
| `slots` | `*u32` | a hash of the writing rows by their kind's address, each the position in `kinds` plus one or zero, made by indexed and nil in the static lookups |
| `slot_count` | `usize` | how many, a power of two, zero for none |

### Padding

```mach
pub rec Padding {
    kind: *Kind;
    pad:  Pad;
}
```

the padding of `l`'s set, whose row states by its addend the bytes of filler
before an alignment

| Field | Type | |
| :--- | :--- | :--- |
| `kind` | `*Kind` | the kind of the record that states it |
| `pad` | `Pad` | its filler |

### Registry

```mach
pub rec Registry {
    lookups: *Lookup;
    count:   usize;
}
```

the lookups of every (format, architecture) pair, ascending by format name,
then architecture name, as the registry's generator writes them, static

| Field | Type | |
| :--- | :--- | :--- |
| `lookups` | `*Lookup` | the lookups |
| `count` | `usize` | how many |

## Functions

### indexed

```mach
pub fun indexed(a: *std.allocator.Allocator, l: *Lookup) res[*Lookup, Fail]
```

a copy of `l` on the heap of `a` that finds a kind's row without comparing
names, for a caller that asks once a relocation

| Parameter | |
| :--- | :--- |
| `a` | the allocator |
| `l` | a lookup, which the copy borrows the tables of |
| **returns** | the copy, which index_dnit releases |

### index_dnit

```mach
pub fun index_dnit(a: *std.allocator.Allocator, l: *Lookup) err[Fail]
```

release a lookup indexed made

| Parameter | |
| :--- | :--- |
| `a` | the allocator indexed took |
| `l` | the copy |
| **returns** | the first failure releasing it |

### row_at

```mach
pub fun row_at(l: *Lookup, p: u32) *Row
```

the row at the position `p` of `l`'s set

### instruction_chooses

```mach
pub fun instruction_chooses(l: *Lookup, key: u32) bool
```

whether several rows read `key`, so the instruction at the place chooses

### by_key

```mach
pub fun by_key(l: *Lookup, key: u32) res[*Row, Fail]
```

the row that reads `key`, refused when the instruction at the place
chooses among several

### reading

```mach
pub fun reading(l: *Lookup, key: u32, insn: u64) res[*Row, Fail]
```

the row that reads `key` for the instruction bits `insn` at its place: the
key's one row, or of its several the one with a field choice that holds

### any_of

```mach
pub fun any_of(l: *Lookup, key: u32) res[*Row, Fail]
```

a row that reads `key`, whose name and container every row of the key
shares, as a dump names the key by

### by_kind

```mach
pub fun by_kind(l: *Lookup, k: *Kind) res[*Row, Fail]
```

the row that writes `k`, found by the kind's address in an indexed lookup
and by its name in a static one

### padding

```mach
pub fun padding(l: *Lookup) opt[Padding]
```

the padding a linker that resizes the code before an alignment makes again,
none for a set whose code no linker resizes

### absent

```mach
pub fun absent(l: *Lookup, k: *Kind, found: Fail) Fail
```

the failure of a converter that finds no row for `k`: the refusal of the
pair when it states one, a defect of mink when `k` is a neutral kind the set
neither maps nor refuses, and `found` otherwise

### writing

```mach
pub fun writing(l: *Lookup, k: *Kind) res[*Row, Fail]
```

the row of the record of `k` a converter writes, as `targeting` with no
difference

### reach

```mach
pub fun reach(r: *Row) i64
```

how far from the place a field of `r` counts the target of a record that
names its target's section: the row's bias less the instruction bytes that
trail the point it counts its addend from

### placing

```mach
pub fun placing(l: *Lookup, r: *Row, a: i64) *Row
```

the row the writer takes for a record of the kind `r` writes that names its
target's section and holds the neutral addend `a`: of `r` and the rows that
place its kind, the one that counts the target from nearest its symbol,
the greatest reach not above `a` when one is, which counts it from at or
after the symbol, and the least reach when every one lies above `a`

### container

```mach
pub fun container(r: *Row) u8
```

the container bytes every field of `r` shares

### chosen

```mach
pub fun chosen(c: *FieldChoice, insn: u64) bool
```

whether the choice `c` holds for the instruction bits `insn`

### difference_of

```mach
pub fun difference_of(l: *Lookup, k: *Kind) res[Pairing, Fail]
```

the pairing of the difference kind `k`

### difference_in

```mach
pub fun difference_in(l: *Lookup, bits: u32) opt[Pairing]
```

the pairing written in exactly `bits` bits, none when the set has none

### subtracts

```mach
pub fun subtracts(l: *Lookup, r: *Row) bool
```

whether `r` is the row a difference of `l` subtracts with

### targeting

```mach
pub fun targeting(l: *Lookup, k: *Kind, difference: bool) res[*Row, Fail]
```

the row of the record of a relocation of kind `k` that names its target:
the kind's own, or when the relocation names a second symbol the adding row
of the kind's difference

### reading_order

```mach
pub fun reading_order(a: *Row, b: *Row) i64
```

the order of the rows that read: ascending by key, then by the
instruction bits of their first field choice

### kind_order

```mach
pub fun kind_order(a: *Row, b: *Row) i64
```

the order of the rows that write: ascending by the name of their kind

### placed_order

```mach
pub fun placed_order(a: *Row, b: *Row) i64
```

the order of the rows that place a target: ascending by the name of their
kind, then by reach

### held_range

```mach
pub fun held_range(f: *Field) Range
```

the range of an addend held in the field `f`: a signed byte count as wide
as the field holds with its sign, in steps of the bits it shifts out

### moved

```mach
pub fun moved(w: *Rewrite, offset: u64) res[u64, Fail]
```

the offset a record of `w` patches once rewritten: its own place `offset`
moved by the form's `moves`, refused when that lies before its section

### removed

```mach
pub fun removed(w: *Rewrite) u64
```

the bytes the form `w` removes, padding it keeps the length of apart

### beats

```mach
pub fun beats(a: *Rewrite, b: *Rewrite) bool
```

whether the form `a` is taken over `b` where both hold: it removes more
bytes, or as many at a higher rank

### ties

```mach
pub fun ties(a: *Rewrite, b: *Rewrite) bool
```

whether neither of the forms `a` and `b` is taken over the other

### find

```mach
pub fun find(g: *Registry, f: *Format, a: *Arch) res[*Lookup, Fail]
```

the lookup of the pair (`f`, `a`)

