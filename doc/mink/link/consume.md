[mink](../README.md) / [link](README.md) / **consume**

# mink.link.consume

what a link does with the sections that are not image content

a section's kind names its use. a use that is placed is laid out as image
content, and every other use the output format takes has one row in its
linking row, keyed by the use, stating how the link takes a section of it
and the stage of the link that takes it: kept as what the section states
for a reader of the record, as its strings or its flags, or left to
the image writer, which reads it from its input. the
rows are declared here and the formats name the ones they take. a section of
a use no row names is refused, naming the section and the use, so no section
reaches an image for want of a rule. a link takes the directives of the
kinds its format's row lists, which its image writer reads from the inputs,
and an input carrying a directive of another kind is refused naming its
kind. a link takes an input's resources only when its row says its image
writer builds a resource tree from them, and refuses them otherwise. settle
takes every object
input's sections through the rows of its stage, all of an input or none, and
collect never places them. what the rows keep is one table of what each
section stated, in the order the link took it, so taking an input is undone
by cutting the table back.

Source: [`src/link/consume.mach`](../../../src/link/consume.mach)

Uses types from [`mink.model.directive`](../model/directive.md), [`mink.model.section`](../model/section.md).

| Type | | |
| :--- | :--- | :--- |
| [`Stage`](#stage) | `rec` | a moment of the link at which consume rows take their sections |
| [`Taken`](#taken) | `rec` | what one section that is not image content stated, as its row kept it |
| [`Consumed`](#consumed) | `rec` | what the inputs' sections that are not image content state for the output |
| [`Mark`](#mark) | `rec` | what a consumed record held at a point, so taking an input can be undone |
| [`Row`](#row) | `rec` | use:   the use the row takes stage: the stage of the link that takes a section of the use take:  takes the section `s` of `o` into the record |
| [`Uses`](#uses) | `rec` | the rows of a format, at most one per use, the directive kinds its link takes, whether its image writer builds a resource tree from the inputs' resources, and whether it states an export's attributes past its symbol and name, as a PE export table does |

| Functions | |
| :--- | :--- |
| [`init`](#init) | an empty consumed record whose storage is drawn from `a` |
| [`dnit`](#dnit) | give back the storage of `c` |
| [`mark`](#mark-1) | what `c` holds now, for truncate to cut it back to |
| [`truncate`](#truncate) | give back everything taken since `mark` read `m`, so the record holds what it held then |
| [`take`](#take) | take every section of `o` whose use is not placed and whose row among `u` is of the stage `at`, all or none: a refusal names the section by its index and leaves the record as it was a directive of a kind `u` does not take, an export attribute the format has no form for, or a resource where the format builds no resource tree is refused first, naming the directive by its index or the first resource |
| [`strings`](#strings) | write each distinct identification string to `out`, NUL-terminated, in the order an input first states it, then the link's own unless an input stated it, interned in `a` |
| [`flags_of`](#flags_of) | the flags every section of the use `u` stated, together |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `SETTLE` | `Stage` | `Stage{...}` | as settle takes each object input |
| `IMAGE` | `Stage` | `Stage{...}` | as the image writer reads the sections from the inputs, so no phase takes them into the record |
| `STRINGS` | `Row` | `Row{...}` |  |
| `STACK` | `Row` | `Row{...}` |  |
| `UNWIND_RECORDS` | `Row` | `Row{...}` | the image writer reads the inputs' unwind records to build the image's own unwind table |
| `RESOURCE_TREES` | `Row` | `Row{...}` | the image writer reads the inputs' resource trees to build the image's one resource tree |

## Types

### Stage

```mach
pub rec Stage {
    name: str;
}
```

a moment of the link at which consume rows take their sections

### Taken

```mach
pub rec Taken {
    use:   *Use;
    start: usize;
    len:   usize;
    flags: mink.model.section.Flags;
}
```

what one section that is not image content stated, as its row kept it

| Field | Type | |
| :--- | :--- | :--- |
| `use` | `*Use` | the section's use |
| `start` | `usize` | where its bytes start in the record's store |
| `len` | `usize` | how many bytes it kept |
| `flags` | `mink.model.section.Flags` | the flags it carried |

### Consumed

```mach
pub rec Consumed {
    taken: Vector[Taken];
    store: Vector[u8];
}
```

what the inputs' sections that are not image content state for the output

| Field | Type | |
| :--- | :--- | :--- |
| `taken` | `Vector[Taken]` | each section a row kept, in the order the link took it |
| `store` | `Vector[u8]` | the bytes the taken sections kept |

### Mark

```mach
pub rec Mark {
    taken: usize;
    store: usize;
}
```

what a consumed record held at a point, so taking an input can be undone

### Row

```mach
pub rec Row {
    use:   *Use;
    stage: *Stage;
    take:  fun(*Consumed, *Object, *Section) err[Fail];
}
```

use:   the use the row takes
stage: the stage of the link that takes a section of the use
take:  takes the section `s` of `o` into the record

### Uses

```mach
pub rec Uses {
    rows:              **Row;
    count:             usize;
    directives:        **mink.model.directive.Kind;
    directive_count:   usize;
    resources:         bool;
    export_attributes: bool;
}
```

the rows of a format, at most one per use, the directive kinds its link
takes, whether its image writer builds a resource tree from the inputs'
resources, and whether it states an export's attributes past its symbol
and name, as a PE export table does. a link whose format states none
refuses an export directive stating one, naming the attribute

## Functions

### init

```mach
pub fun init(a: *std.allocator.Allocator) Consumed
```

an empty consumed record whose storage is drawn from `a`

### dnit

```mach
pub fun dnit(c: *Consumed) err[Fail]
```

give back the storage of `c`

| Parameter | |
| :--- | :--- |
| `c` | the record to release |
| **returns** | the first failure releasing the taken table or the store |

### mark

```mach
pub fun mark(c: *Consumed) Mark
```

what `c` holds now, for truncate to cut it back to

### truncate

```mach
pub fun truncate(c: *Consumed, m: Mark)
```

give back everything taken since `mark` read `m`, so the record holds what
it held then

### take

```mach
pub fun take(c: *Consumed, u: *Uses, o: *Object, at: *Stage) err[Fail]
```

take every section of `o` whose use is not placed and whose row among `u`
is of the stage `at`, all or none: a refusal names the section by its index
and leaves the record as it was
a directive of a kind `u` does not take, an export attribute the format has
no form for, or a resource where the format builds no resource tree is
refused first, naming the directive by its index or the first resource

### strings

```mach
pub fun strings(a: *std.allocator.Allocator, c: *Consumed, out: *Sink) err[Fail]
```

write each distinct identification string to `out`, NUL-terminated, in the
order an input first states it, then the link's own unless an input stated
it, interned in `a`

### flags_of

```mach
pub fun flags_of(c: *Consumed, u: *Use) mink.model.section.Flags
```

the flags every section of the use `u` stated, together

