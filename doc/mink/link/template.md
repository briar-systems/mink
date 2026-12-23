[mink](../README.md) / [link](README.md) / **template**

# mink.link.template

code templates: the linker-made code and slots as rows

a PLT entry, a stub, a veneer, a landing pad or a thunk is a template row:
fixed bytes, their length and alignment, and the points patched in them. a
patch point is a field offset, a neutral relocation kind and the target it
reaches, applied through the relocation row of the pair, so no template
encodes an instruction by hand. a set is the templates of one (format,
architecture) pair, which the pair's row names, and the format registry
checks every row of each against the pair's relocation rows as it builds.
a template that ends in an indirect branch whose destination must mark
itself its target names the instructions that do, and the template laid in
front of a destination that does not.

Source: [`src/link/template.mach`](../../../src/link/template.mach)

Uses types from [`mink.catalog.arch`](../catalog/arch.md), [`mink.catalog.output`](../catalog/output.md), [`mink.reloc.row`](../reloc/row.md).

| Type | | |
| :--- | :--- | :--- |
| [`Variant`](#variant) | `rec` | what a template is shaped for beyond its role, as the code a feature of the target asks for |
| [`Target`](#target) | `rec` | what a patch point reaches, bound to a value when a template is emitted |
| [`Patch`](#patch) | `rec` | a point patched in a template |
| [`Landing`](#landing) | `rec` | what the indirect branch a template ends in needs where it lands, as AArch64 BTI asks of a `br` to a guarded page |
| [`Template`](#template) | `rec` | linker-made code or a slot, as fixed bytes and the points patched in them |
| [`Set`](#set) | `rec` | the templates of one (format, architecture) pair |
| [`Arched`](#arched) | `rec` | the templates a format's link writes for one architecture |
| [`Sets`](#sets) | `rec` | the templates of a format's link, one set per architecture |
| [`Bound`](#bound) | `rec` | the value a target takes in one emitted copy |

| Functions | |
| :--- | :--- |
| [`set_of`](#set_of) | the set of `s` for the architecture `a`, none where the format's link writes no templates for it |
| [`chosen`](#chosen) | the template that fills an entry of the template role `r` in an output of kind `k` whose merged traits are `ts`, of the pair whose templates are `s`: the one row of the role whose condition holds |
| [`holds`](#holds) | whether the condition `w` holds of an output of kind `k` whose merged traits are `ts`, an axis no input states holding its absent value |
| [`conditions_meet`](#conditions_meet) | whether the conditions `a` and `b` can both hold: their outputs meet and no axis both state takes two settings |
| [`check`](#check) | refuse a set with a malformed row, a defect of mink: an empty template, a condition over a target, a value range, the architecture or an input's own traits, an alignment that is not a power of two, a role index that is not sound, two rows of one role whose conditions can both hold, or a patch point with no target, no relocation row of the pair, or a field past the template's end |
| [`lands_on`](#lands_on) | whether the `len` bytes at `data`, read in the byte order `order`, start with a pad the landing `l` names |
| [`emit`](#emit) | copy `t` into `out`, which holds its length, as the copy loaded at `address`, and patch every point through the relocation rows `relocs` of its pair with the value its target takes among the `count` at `bound`, leaving an optional point whose target is not bound as the template's bytes have it |
| [`reaches`](#reaches) | whether every patch point of `t`, as the copy loaded at `address` with its targets taking their values among the `count` at `bound`, computes a value its relocation row's range holds, as a branch of the template reaches its target |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `PLAIN` | `Variant` | `Variant{...}` | the form no feature asks for |
| `IBT` | `Variant` | `Variant{...}` | the form that marks indirect branch targets, as x86 IBT asks |
| `BTI` | `Variant` | `Variant{...}` | the form that marks branch targets, as AArch64 BTI asks |
| `PAC` | `Variant` | `Variant{...}` | the form that authenticates the pointer it loads, as AArch64 PAC asks |
| `PIC` | `Variant` | `Variant{...}` | the form that reaches its slot relative to itself, as an image the loader may place anywhere asks |
| `GOT_PLT` | `Target` | `Target{...}` | the start of the GOT of the PLT |
| `SLOT` | `Target` | `Target{...}` | the GOT slot of this entry |
| `HEADER` | `Target` | `Target{...}` | the PLT header |
| `ENTRY` | `Target` | `Target{...}` | this entry's own PLT entry |
| `INDEX` | `Target` | `Target{...}` | this entry's index among the relocations the loader binds lazily |
| `RECORD` | `Target` | `Target{...}` | the offset of this entry's record among the relocations the loader binds lazily, in their table, as an i386 PLT entry pushes it |
| `LAZY` | `Target` | `Target{...}` | the entry laid along this slot apart from the code a call goes through, where the slot leads until the loader binds it, as an x86-64 PLT whose entries mark indirect branch targets lays its lazy paths |
| `DYNAMIC` | `Target` | `Target{...}` | the dynamic section |
| `DESTINATION` | `Target` | `Target{...}` | where the code the template stands for goes |
| `BINDER` | `Target` | `Target{...}` | the slot the loader's routine that binds a lazy pointer is reached through |
| `CACHE` | `Target` | `Target{...}` | the cell the loader's routine that binds a lazy pointer keeps the image's state in |
| `SELECTOR` | `Target` | `Target{...}` | the selector reference a selector stub loads |
| `DISPATCHER` | `Target` | `Target{...}` | the routine a selector stub sends its message through, reached through its GOT slot |
| `DYNAMIC_SECTION` | `Anchor` | `Anchor{...}` | the dynamic section, which a table names so a template can reach it |
| `LAZY_RELOCATIONS` | `Anchor` | `Anchor{...}` | the table of the relocations the loader binds lazily, whose records a template counts the offset of its own by |

## Types

### Variant

```mach
pub rec Variant {
    name: str;
}
```

what a template is shaped for beyond its role, as the code a feature of
the target asks for

### Target

```mach
pub rec Target {
    name: str;
}
```

what a patch point reaches, bound to a value when a template is emitted

### Patch

```mach
pub rec Patch {
    offset:   u64;
    kind:     *Kind;
    target:   *Target;
    addend:   i64;
    base:     opt[*Target];
    optional: bool;
}
```

a point patched in a template

| Field | Type | |
| :--- | :--- | :--- |
| `offset` | `u64` | where its field starts in the template |
| `kind` | `*Kind` | the neutral relocation kind patching it |
| `target` | `*Target` | what it reaches |
| `addend` | `i64` | the addend |
| `base` | `opt[*Target]` | what its target is reached from, its value taken from the target's, none to reach the target itself |
| `optional` | `bool` | its target may be absent from the link, as the dynamic section is from a static image, and the template's bytes then stand |

### Landing

```mach
pub rec Landing {
    pads:      *InsnPattern;
    pad_count: usize;
    role:      *Role;
}
```

what the indirect branch a template ends in needs where it lands, as
AArch64 BTI asks of a `br` to a guarded page

| Field | Type | |
| :--- | :--- | :--- |
| `pads` | `*InsnPattern` | the instructions a destination may start with that its branch lands on, any one holding, each at the destination itself, static |
| `pad_count` | `usize` | how many |
| `role` | `*Role` | the template role laid in front of a destination that starts with none, which the branch then lands on |

### Template

```mach
pub rec Template {
    role:        *Role;
    variant:     *Variant;
    when:        Condition;
    name:        str;
    bytes:       *u8;
    len:         u64;
    align:       u64;
    patches:     *Patch;
    patch_count: usize;
    lands:       opt[*Landing];
}
```

linker-made code or a slot, as fixed bytes and the points patched in them

| Field | Type | |
| :--- | :--- | :--- |
| `role` | `*Role` | what the template is to the linker |
| `variant` | `*Variant` | the form it is of its role |
| `when` | `Condition` | what must hold of the output and the traits for the link to take it, naming no target and no value range |
| `name` | `str` | its spelling in a diagnostic |
| `bytes` | `*u8` | its fixed bytes, static |
| `len` | `u64` | how many bytes |
| `align` | `u64` | its alignment, a power of two |
| `patches` | `*Patch` | the points patched in it |
| `patch_count` | `usize` | how many |
| `lands` | `opt[*Landing]` | what its indirect branch to its destination needs there, none where it ends in no such branch or it needs nothing |

### Set

```mach
pub rec Set {
    rows:  **Template;
    roles: **Template;
    count: usize;
}
```

the templates of one (format, architecture) pair

| Field | Type | |
| :--- | :--- | :--- |
| `rows` | `**Template` | pointers to the templates, static |
| `roles` | `**Template` | the same pointers ascending by role name, then variant name, static |
| `count` | `usize` | how many |

### Arched

```mach
pub rec Arched {
    arch: *mink.catalog.arch.Arch;
    set:  *Set;
}
```

the templates a format's link writes for one architecture

| Field | Type | |
| :--- | :--- | :--- |
| `arch` | `*mink.catalog.arch.Arch` | the architecture |
| `set` | `*Set` | its templates |

### Sets

```mach
pub rec Sets {
    rows:  *Arched;
    count: usize;
}
```

the templates of a format's link, one set per architecture

| Field | Type | |
| :--- | :--- | :--- |
| `rows` | `*Arched` | the sets, static |
| `count` | `usize` | how many |

### Bound

```mach
pub rec Bound {
    target: *Target;
    value:  u64;
}
```

the value a target takes in one emitted copy

| Field | Type | |
| :--- | :--- | :--- |
| `target` | `*Target` | the target bound |
| `value` | `u64` | the value it takes |

## Functions

### set_of

```mach
pub fun set_of(s: *Sets, a: *mink.catalog.arch.Arch) opt[*Set]
```

the set of `s` for the architecture `a`, none where the format's link
writes no templates for it

### chosen

```mach
pub fun chosen(s: opt[*Set], r: *Role, k: *mink.catalog.output.Kind, ts: *Vector[Trait]) res[*Template, Fail]
```

the template that fills an entry of the template role `r` in an output of
kind `k` whose merged traits are `ts`, of the pair whose templates are `s`:
the one row of the role whose condition holds. a pair with no templates or
no row of the role that holds is refused

### holds

```mach
pub fun holds(w: *Condition, k: *mink.catalog.output.Kind, ts: *Vector[Trait]) bool
```

whether the condition `w` holds of an output of kind `k` whose merged
traits are `ts`, an axis no input states holding its absent value

### conditions_meet

```mach
pub fun conditions_meet(a: *Condition, b: *Condition) bool
```

whether the conditions `a` and `b` can both hold: their outputs meet and
no axis both state takes two settings

### check

```mach
pub fun check(s: *Set, relocs: *mink.reloc.row.Lookup) err[Fail]
```

refuse a set with a malformed row, a defect of mink: an empty template, a
condition over a target, a value range, the architecture or an input's own
traits, an alignment that is not a power of two, a role index that is not sound, two
rows of one role whose conditions can both hold, or a patch point with no
target, no relocation row of the pair, or a field past the template's end

### lands_on

```mach
pub fun lands_on(l: *Landing, data: *u8, len: u64, order: Order) bool
```

whether the `len` bytes at `data`, read in the byte order `order`, start
with a pad the landing `l` names

### emit

```mach
pub fun emit(relocs: *mink.reloc.row.Lookup, t: *Template, out: *u8, address: u64, bound: *Bound, count: usize) err[Fail]
```

copy `t` into `out`, which holds its length, as the copy loaded at
`address`, and patch every point through the relocation rows `relocs` of its
pair with the value its target takes among the `count` at `bound`, leaving
an optional point whose target is not bound as the template's bytes have it

### reaches

```mach
pub fun reaches(relocs: *mink.reloc.row.Lookup, t: *Template, address: u64, bound: *Bound, count: usize) res[bool, Fail]
```

whether every patch point of `t`, as the copy loaded at `address` with its
targets taking their values among the `count` at `bound`, computes a value
its relocation row's range holds, as a branch of the template reaches its
target. an optional point whose target is not bound holds

