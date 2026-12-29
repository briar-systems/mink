[mink](../README.md) / [format](README.md) / **layout**

# mink.format.layout

how a format lays an image out: the classes its output sections load by,
the segments they load in and how its sections join and name output
sections, a fact of the format the link reads and a conversion that names
a section's segment reads too

Source: [`src/format/layout.mach`](../../../src/format/layout.mach)

Uses types from [`mink.model.section`](../model/section.md).

| Type | | |
| :--- | :--- | :--- |
| [`Load`](#load) | `rec` | a load segment of a format |
| [`Class`](#class) | `rec` | a class of output sections: those whose flags and whose kind's roles its axes hold |
| [`Rules`](#rules) | `rec` | how a format lays an image out |
| [`Priorities`](#priorities) | `tag` | how a format orders the tables of functions the loader runs among those of their output section |
| [`Apart`](#apart) | `rec` | the output section a section of the kind `kind` of an object of the architecture the link's joins lands in, whatever its own name |
| [`Gather`](#gather) | `rec` | sections laid into an output section as its own kind of data whatever their flags say, as an image's import tables lie in its read-only data while an import library's members state theirs written |
| [`Join`](#join) | `rec` | a kind a format lays into the output section of another, after that kind's own sections of an equal order key, as PE lays zero-fill thread-local data into its one template behind the initialized data |
| [`Joined`](#joined) | `rec` | where a section's kind lays out |
| [`Opening`](#opening) | `tag` | how a segment opens in the file where a loader maps the image |

| Functions | |
| :--- | :--- |
| [`own_segment`](#own_segment) | how many bytes at the start of the name `name` spell a segment no class of `r` loads in, which an object gave its section of its own, zero for none |
| [`gather_of`](#gather_of) | the place among the gathers of `r` of the row that takes a section named `name`, plus one, zero where none does |
| [`joined`](#joined-1) | the output section kind a section of kind `k` lays into under `r`, and whether it follows that kind's own sections of an equal order key |
| [`class_taking`](#class_taking) | the class of `r` that takes a section of the flags `flags` laid into an output section of the kind `k` joins, none when no class does |

---

## Types

### Load

```mach
pub rec Load {
    name:  str;
    flags: mink.model.section.Flags;
    fixed: bool;
}
```

a load segment of a format

| Field | Type | |
| :--- | :--- | :--- |
| `name` | `str` | its name there |
| `flags` | `mink.model.section.Flags` | the flags it maps with |
| `fixed` | `bool` | its bytes are written only while the loader binds and relocates them, so the image may ask that it be read only from then on |

### Class

```mach
pub rec Class {
    name:  str;
    rank:  u32;
    flags: Axis;
    roles: Axis;
    load:  opt[*Load];
}
```

a class of output sections: those whose flags and whose kind's roles its
axes hold. a format's classes are disjoint, so at most one takes a section

| Field | Type | |
| :--- | :--- | :--- |
| `name` | `str` | how a refusal of the classes names the class |
| `rank` | `u32` | where its sections lie in the image, a lower rank first |
| `flags` | `Axis` | over the section's flags |
| `roles` | `Axis` | over the roles of the section's kind |
| `load` | `opt[*Load]` | the segment its sections load in, none for sections no segment loads |

### Rules

```mach
pub rec Rules {
    name:          str;
    stems:         *str;
    stem_count:    usize;
    joint:         u8;
    cut:           u8;
    segment_join:  u8;
    gathers:       *Gather;
    gather_count:  usize;
    classes:       *Class;
    class_count:   usize;
    commons:       str;
    opens:         Opening;
    headers:       opt[*Load];
    section_align: u64;
    file_align:    u64;
    sections:      opt[u64];
    naming:        fun(mink.model.section.Key) res[str, Fail];
    joins:         *Join;
    join_count:    usize;
    apart:         *Apart;
    apart_count:   usize;
    priorities:    Priorities;
    by_file:       str;
}
```

how a format lays an image out

| Field | Type | |
| :--- | :--- | :--- |
| `name` | `str` | how a refusal of the rules names them |
| `stems` | `*str` | the names an input section merges into when its own name is the stem, or the stem then joint and more, the longest stem winning |
| `stem_count` | `usize` | how many |
| `joint` | `u8` | the byte that follows a stem in a longer name |
| `cut` | `u8` | the byte that splits a name into its output section's name and the key that orders it there, zero where none does |
| `segment_join` | `u8` | the byte between the segment and the section of a name that spells both, zero where a name spells no segment. a name without it lands under the segment its class loads in, so it joins the output section of a name that states that segment. a name that spells a segment no class loads in gives its section a segment of that name |
| `gathers` | `*Gather` | the sections laid into an output section their own name and kind do not give, behind its own, each row's behind those of the row ahead of it. the row of the longest start takes a section |
| `gather_count` | `usize` | how many |
| `classes` | `*Class` | the classes of output sections, disjoint |
| `class_count` | `usize` | how many |
| `commons` | `str` | the output section common blocks are allocated in, which the common storage synthesizer names its storage by |
| `opens` | `Opening` | how a segment opens in the file where a loader maps it |
| `headers` | `opt[*Load]` | the segment a loader maps the headers in, which opens the image whether or not a section loads in it, none where the headers ride with the first segment, whichever it is |
| `section_align` | `u64` | the alignment of every loaded output section's address |
| `file_align` | `u64` | the alignment of every output section's file offset where a segment's offsets follow no page |
| `sections` | `opt[u64]` | the index of the first output section in the format's section table, absent where no relocation names one |
| `naming` | `fun(mink.model.section.Key) res[str, Fail]` | the name the format gives a section of a key that states none |
| `joins` | `*Join` | the kinds the format lays into the output section of another kind, beyond the joins the kinds state themselves |
| `join_count` | `usize` | how many |
| `apart` | `*Apart` | the output sections the sections of an object of the architecture the link's joins land in, by kind, apart from the link's own, as the x64 code of an ARM64EC image lies in code ranges of its own |
| `apart_count` | `usize` | how many |
| `priorities` | `Priorities` | how the tables of functions the loader runs order by their priorities |
| `by_file` | `str` | what the names start with whose sections of one key order by the file each came from, its archive then its name, nil where none do, as the members of a GNU import library name the order their .idata$ sections join in: head, symbols, tail |

### Priorities

```mach
pub tag Priorities: u8 {
    numbered;
    named;
    none;
}
```

how a format orders the tables of functions the loader runs among those of
their output section

| Case | Payload | |
| :--- | :--- | :--- |
| `numbered` |  | by their priorities' numbers, which their names state in no order the names' bytes keep, as ELF's `.init_array.N` |
| `named` |  | by their names, whose groups state their priorities in the order the names' bytes keep, as PE's `.CRT$XC` groups do, so a priority orders nothing of its own |
| `none` |  | by nothing, the format having no such table, so a section that states a priority is refused |

### Apart

```mach
pub rec Apart {
    kind: *mink.model.section.Kind;
    name: str;
}
```

the output section a section of the kind `kind` of an object of the
architecture the link's joins lands in, whatever its own name

### Gather

```mach
pub rec Gather {
    start: str;
    into:  str;
    kind:  *mink.model.section.Kind;
    flags: mink.model.section.Flags;
    align: u64;
}
```

sections laid into an output section as its own kind of data whatever their
flags say, as an image's import tables lie in its read-only data while an
import library's members state theirs written

| Field | Type | |
| :--- | :--- | :--- |
| `start` | `str` | what the names of the sections start with |
| `into` | `str` | the output section |
| `kind` | `*mink.model.section.Kind` | the kind they lie there as |
| `flags` | `mink.model.section.Flags` | the flags they lie there with |
| `align` | `u64` | what the first of them there aligns to at least |

### Join

```mach
pub rec Join {
    kind: *mink.model.section.Kind;
    into: *mink.model.section.Kind;
}
```

a kind a format lays into the output section of another, after that kind's
own sections of an equal order key, as PE lays zero-fill thread-local data
into its one template behind the initialized data

| Field | Type | |
| :--- | :--- | :--- |
| `kind` | `*mink.model.section.Kind` | the kind joining |
| `into` | `*mink.model.section.Kind` | the kind whose output section it joins |

### Joined

```mach
pub rec Joined {
    kind:  *mink.model.section.Kind;
    after: bool;
}
```

where a section's kind lays out

| Field | Type | |
| :--- | :--- | :--- |
| `kind` | `*mink.model.section.Kind` | the output section kind the section lays into |
| `after` | `bool` | whether it follows that kind's own sections of an equal order key |

### Opening

```mach
pub tag Opening: u8 {
    none;
    congruent;
    paged;
}
```

how a segment opens in the file where a loader maps the image

| Case | Payload | |
| :--- | :--- | :--- |
| `none` |  | at any offset, following no page |
| `congruent` |  | at an offset that agrees with its address modulo the page, as an ELF loader maps a segment |
| `paged` |  | on a page in the file and in memory, as the Mach-O kernel and dyld map a segment |

## Functions

### own_segment

```mach
pub fun own_segment(r: *Rules, name: View) usize
```

how many bytes at the start of the name `name` spell a segment no class of
`r` loads in, which an object gave its section of its own, zero for none

### gather_of

```mach
pub fun gather_of(r: *Rules, name: View) usize
```

the place among the gathers of `r` of the row that takes a section named
`name`, plus one, zero where none does

### joined

```mach
pub fun joined(r: *Rules, k: *mink.model.section.Kind) Joined
```

the output section kind a section of kind `k` lays into under `r`, and
whether it follows that kind's own sections of an equal order key

| Parameter | |
| :--- | :--- |
| `r` | the format's layout rules |
| `k` | the kind of the section |
| **returns** | the format's join for `k` when `r` states one, else the kind's own join |

### class_taking

```mach
pub fun class_taking(r: *Rules, flags: mink.model.section.Flags, k: *mink.model.section.Kind) opt[*Class]
```

the class of `r` that takes a section of the flags `flags` laid into an
output section of the kind `k` joins, none when no class does

