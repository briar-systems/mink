[mink](../README.md) / [catalog](README.md) / **arch**

# mink.catalog.arch

the architecture catalog

one row per architecture, and the only place mink names one. formats and
the linker read a row through its codes and capabilities and never compare
an architecture against a constant. a new architecture is a new row in its
family's file under arch, its ABI traits are trait rows of its family, and
arch/list enumerates the rows.

two machines are separate rows when a format codes them differently and a
default link refuses to mix them, as riscv32 and riscv32e are.

Source: [`src/catalog/arch.mach`](../../../src/catalog/arch.mach)

Uses types from [`mink.base.rule`](../base/rule.md).

| Type | | |
| :--- | :--- | :--- |
| [`Caps`](#caps) | `def` | what an architecture asks of a link, a set of the bits below |
| [`Ident`](#ident) | `rec` | one field of a code: the field `key` holds `value` under `mask` |
| [`Code`](#code) | `rec` | how a row names itself in one format: the fields of the format that tell it from every other row, the primary field first |
| [`Stated`](#stated) | `rec` | what an input states in the fields a format codes an architecture by, indexed by the field keys |
| [`Pointer`](#pointer) | `rec` | the width of an address of the default address space |
| [`Pages`](#pages) | `rec` | the page granules of an architecture: the base page and the largest page an image may be aligned to |
| [`Unwind`](#unwind) | `rec` | the DWARF register numbers a frame names |
| [`ArrayFloor`](#arrayfloor) | `rec` | a floor a psABI states for the alignment of a global array variable: one of at least `size` bytes is aligned to at least `align` bytes |
| [`Abi`](#abi) | `rec` | a psABI ABI name, the trait settings it implies and the floors it states for a global array variable, on the one row it applies to |
| [`Level`](#level) | `rec` | a published group of extensions under one name, which a target's instruction set may name in place of spelling them, as RISC-V's profile rva22u64 does |
| [`Selected`](#selected) | `tag` | an instruction set a derivation reads: an ISA string, or a level of the family named in its place |
| [`Derived`](#derived) | `rec` | a psABI row a derivation gives, for the row's architecture, when the instruction set meets `ext`, extension k of the derivation being capability bit k |
| [`Derivation`](#derivation) | `rec` | how a default psABI row follows from the instruction set a link states, as a compiler derives its default ABI from the ISA it targets |
| [`Family`](#family) | `rec` | the architectures that share an instruction set, its trait axes and its ABI names |
| [`Arch`](#arch) | `rec` | name:         the architecture's spelling family:       the family it belongs to code:         how each format that names it does so code_count:   how many codes pointer:      the width of an address, none where addressing is not the               architecture's but its host's address_unit: the bytes one address step covers order:        byte order of multi-byte data pages:        the page granules, none where there are no pages spaces:       how many address spaces it has unwind:       the frame registers, none where DWARF frames do not apply caps:         the capabilities the architecture declares axes:         the trait axes an object for it may state axis_count:   how many fixed:        the value the row fixes of each of its axes whose owner is               fixed, which an object for it never states fixed_count:  how many joins:        the architecture whose objects link into an image of this row               beside its own, as x64 objects link into an ARM64EC image               (overview of ARM64EC ABI conventions), none for a row whose               images hold its own code alone |
| [`Hybrid`](#hybrid) | `rec` | an image that holds the code of several rows, each running with its own view of the image, as an ARM64X image holds arm64 and ARM64EC code, which no single row describes and which a format names by a code of its own |

| Functions | |
| :--- | :--- |
| [`array_align`](#array_align) | the least alignment `abi` states for a global array variable of `size` bytes, 1 where it states none |
| [`level`](#level-1) | the level of `f` named `name`, none where none is |
| [`selected`](#selected-1) | the instruction set the text `s` names in the family `f`: its level where it names one, else the ISA string it spells |
| [`derive`](#derive) | the one row of `d` for `a` whose condition the instruction set `s` meets, read from the members it names |
| [`code`](#code-1) | how `f` names `a`, none when it does not |
| [`field`](#field) | the field `key` of `c`, none when the code does not state it |
| [`matches`](#matches) | whether what `s` states is what `c` names: the same format, and every field of the code holding its value under its mask |
| [`links`](#links) | whether an object for `b` links into an image of `a`: its own row, or the row `a` joins |
| [`has`](#has) | whether `a` declares every capability of `c` |
| [`has_axis`](#has_axis) | whether an object for `a` may state the trait axis `x` |
| [`fixed_value`](#fixed_value) | the value `a` fixes of the axis `x`, none when its row fixes none |
| [`pointer_bytes`](#pointer_bytes) | the width of an address of `a`, none where the architecture has none |
| [`page_bytes`](#page_bytes) | the bytes of a page of `a`, which a page-relative computation counts in, zero where the architecture has no pages |
| [`abi`](#abi-1) | the ABI of `a`'s family named `name`, none when the family has no such ABI for `a` |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `ADDRESSED` | `Caps` | `1` | sections are placed at addresses in an image or a linear memory |
| `INDEXED` | `Caps` | `2` | symbols resolve to entries of typed index spaces, as wasm functions and SPIR-V ids do |
| `SIGNED` | `Caps` | `4` | a pointer the loader writes is signed, as arm64e's pointer authentication ABI signs it |
| `WORD32` | `Caps` | `8` | its integer registers hold 32 bits, as those of RV32 and i386 do |
| `GLOBAL_POINTER` | `Caps` | `0x10` | its psABI keeps a register for a pointer into the small data of the image, which startup code loads, as the RISC-V psABI keeps gp |
| `ELF_MACHINE` | `u8` | `0` | the fields each format codes an architecture by, the keys of an ident |
| `ELF_CLASS` | `u8` | `1` |  |
| `ELF_DATA` | `u8` | `2` |  |
| `ELF_FLAGS` | `u8` | `3` |  |
| `COFF_MACHINE` | `u8` | `0` | the field COFF codes an architecture by |
| `MACHO_CPU` | `u8` | `0` | the fields Mach-O codes an architecture by |
| `MACHO_SUBTYPE` | `u8` | `1` |  |
| `WASM_INDEX` | `u8` | `0` | the field wasm codes an architecture by |
| `SPIRV_MAGIC` | `u8` | `0` | the field SPIR-V codes an architecture by |
| `FIELD_COUNT` | `usize` | `4` | the most fields a format codes an architecture by |
| `CLASS32` | `u64` | `1` | ELF EI_CLASS and EI_DATA |
| `CLASS64` | `u64` | `2` |  |
| `LSB` | `u64` | `1` |  |
| `MSB` | `u64` | `2` |  |
| `EXACT` | `u64` | `0xffff_ffff_ffff_ffff` | the mask of a field compared whole |
| `DERIVED_EXTENSION_LIMIT` | `usize` | `64` | the extensions a derivation reads, extension k being capability bit k |

## Types

### Caps

```mach
pub def Caps: u64
```

what an architecture asks of a link, a set of the bits below

### Ident

```mach
pub rec Ident {
    key:   u8;
    value: u64;
    mask:  u64;
}
```

one field of a code: the field `key` holds `value` under `mask`

### Code

```mach
pub rec Code {
    format: *Format;
    fields: *Ident;
    count:  usize;
}
```

how a row names itself in one format: the fields of the format that tell it
from every other row, the primary field first

| Field | Type | |
| :--- | :--- | :--- |
| `format` | `*Format` | the format |
| `fields` | `*Ident` | the fields, static |
| `count` | `usize` | how many |

### Stated

```mach
pub rec Stated {
    format: *Format;
    values: [FIELD_COUNT]u64;
    count:  usize;
}
```

what an input states in the fields a format codes an architecture by,
indexed by the field keys

| Field | Type | |
| :--- | :--- | :--- |
| `format` | `*Format` | the format whose fields they are |
| `values` | `[FIELD_COUNT]u64` | each field's value, by key |
| `count` | `usize` | how many fields the format codes by |

### Pointer

```mach
pub rec Pointer {
    bytes: u8;
}
```

the width of an address of the default address space

### Pages

```mach
pub rec Pages {
    size: u64;
    max:  u64;
}
```

the page granules of an architecture: the base page and the largest page an
image may be aligned to

### Unwind

```mach
pub rec Unwind {
    sp:        u16;
    ra:        u16;
    registers: u32;
    source:    str;
    negate_ra: opt[u8];
}
```

the DWARF register numbers a frame names. the alignment factors are the
frame's own

| Field | Type | |
| :--- | :--- | :--- |
| `sp` | `u16` | the register number of the stack pointer |
| `ra` | `u16` | the return address column |
| `registers` | `u32` | one past the highest register number the psABI's DWARF register mapping defines, which a frame names none at or above |
| `source` | `str` | the document that defines the mapping |
| `negate_ra` | `opt[u8]` | the vendor call frame instruction that flips whether the return address is signed, none where the architecture has none |

### ArrayFloor

```mach
pub rec ArrayFloor {
    size:  u64;
    align: u64;
}
```

a floor a psABI states for the alignment of a global array variable: one of
at least `size` bytes is aligned to at least `align` bytes

### Abi

```mach
pub rec Abi {
    name:        str;
    arch:        *Arch;
    settings:    *Trait;
    count:       usize;
    arrays:      *ArrayFloor;
    array_count: usize;
}
```

a psABI ABI name, the trait settings it implies and the floors it states for
a global array variable, on the one row it applies to

| Field | Type | |
| :--- | :--- | :--- |
| `name` | `str` | the ABI's spelling, such as `lp64d` |
| `arch` | `*Arch` | the architecture row it applies to |
| `settings` | `*Trait` | the traits it implies, static |
| `count` | `usize` | how many |
| `arrays` | `*ArrayFloor` | the floors it states for a global array variable's alignment, static, none where it gives an array its element's alone |
| `array_count` | `usize` | how many |

### Level

```mach
pub rec Level {
    name:    str;
    arch:    str;
    members: *str;
    count:   usize;
}
```

a published group of extensions under one name, which a target's
instruction set may name in place of spelling them, as RISC-V's profile
rva22u64 does. a level and an ISA string of the family's grammar are two
ways of naming an instruction set, and a derivation reads either by the
extensions it names

| Field | Type | |
| :--- | :--- | :--- |
| `name` | `str` | the name an instruction set spells, never one the family's grammar also reads |
| `arch` | `str` | the name of the architecture row it is for, of the register width and the base integer set it states |
| `members` | `*str` | the extensions it names, by the names the family's grammar spells them, the base integer set among them |
| `count` | `usize` | how many |

### Selected

```mach
pub tag Selected: u8 {
    string: Bytes;
    level:  *Level;
}
```

an instruction set a derivation reads: an ISA string, or a level of the
family named in its place

| Case | Payload | |
| :--- | :--- | :--- |
| `string` | `Bytes` | the string, in the derivation's grammar |
| `level` | `*Level` | the level |

### Derived

```mach
pub rec Derived {
    abi: *Abi;
    ext: mink.base.rule.Axis;
}
```

a psABI row a derivation gives, for the row's architecture, when the
instruction set meets `ext`, extension k of the derivation being capability
bit k

### Derivation

```mach
pub rec Derivation {
    axis:            *Axis;
    grammar:         *Grammar;
    extensions:      *str;
    extension_count: usize;
    rows:            *Derived;
    row_count:       usize;
}
```

how a default psABI row follows from the instruction set a link states, as
a compiler derives its default ABI from the ISA it targets. the rows of one
architecture are pairwise disjoint

| Field | Type | |
| :--- | :--- | :--- |
| `axis` | `*Axis` | the text axis that holds the ISA string |
| `grammar` | `*Grammar` | the grammar the string is spelled in |
| `extensions` | `*str` | the extensions the rows read, at most DERIVED_EXTENSION_LIMIT |
| `extension_count` | `usize` | how many |
| `rows` | `*Derived` | the rows |
| `row_count` | `usize` | how many |

### Family

```mach
pub rec Family {
    name:        str;
    axes:        **Axis;
    axis_count:  usize;
    grammar:     opt[*Grammar];
    levels:      *Level;
    level_count: usize;
    abis:        **Abi;
    abi_count:   usize;
    derivation:  opt[*Derivation];
}
```

the architectures that share an instruction set, its trait axes and its ABI
names

| Field | Type | |
| :--- | :--- | :--- |
| `name` | `str` | the family's spelling |
| `axes` | `**Axis` | the trait axes an object for a row of the family may state |
| `axis_count` | `usize` | how many |
| `grammar` | `opt[*Grammar]` | the ISA string grammar of the family, none where it has none |
| `levels` | `*Level` | the levels an instruction set of the family may name, beside the strings its grammar reads |
| `level_count` | `usize` | how many |
| `abis` | `**Abi` | pointers to the family's psABI ABI rows, each a public val |
| `abi_count` | `usize` | how many |
| `derivation` | `opt[*Derivation]` | how the psABI row a target takes by default follows from its instruction set, none where it does not |

### Arch

```mach
pub rec Arch {
    name:         str;
    family:       *Family;
    code:         *Code;
    code_count:   usize;
    pointer:      opt[Pointer];
    address_unit: u8;
    order:        Order;
    pages:        opt[Pages];
    spaces:       u8;
    unwind:       opt[Unwind];
    caps:         Caps;
    axes:         **Axis;
    axis_count:   usize;
    fixed:        *Trait;
    fixed_count:  usize;
    joins:        opt[*Arch];
}
```

name:         the architecture's spelling
family:       the family it belongs to
code:         how each format that names it does so
code_count:   how many codes
pointer:      the width of an address, none where addressing is not the
              architecture's but its host's
address_unit: the bytes one address step covers
order:        byte order of multi-byte data
pages:        the page granules, none where there are no pages
spaces:       how many address spaces it has
unwind:       the frame registers, none where DWARF frames do not apply
caps:         the capabilities the architecture declares
axes:         the trait axes an object for it may state
axis_count:   how many
fixed:        the value the row fixes of each of its axes whose owner is
              fixed, which an object for it never states
fixed_count:  how many
joins:        the architecture whose objects link into an image of this row
              beside its own, as x64 objects link into an ARM64EC image
              (overview of ARM64EC ABI conventions), none for a row whose
              images hold its own code alone

### Hybrid

```mach
pub rec Hybrid {
    name:       str;
    code:       *Code;
    code_count: usize;
    rows:       **Arch;
    row_count:  usize;
}
```

an image that holds the code of several rows, each running with its own view
of the image, as an ARM64X image holds arm64 and ARM64EC code, which no
single row describes and which a format names by a code of its own

| Field | Type | |
| :--- | :--- | :--- |
| `name` | `str` | the hybrid's spelling |
| `code` | `*Code` | how each format that names it does so |
| `code_count` | `usize` | how many codes |
| `rows` | `**Arch` | the rows whose code it holds |
| `row_count` | `usize` | how many |

## Functions

### array_align

```mach
pub fun array_align(abi: *Abi, size: u64) u64
```

the least alignment `abi` states for a global array variable of `size`
bytes, 1 where it states none. a floor never lowers an alignment, so the
caller takes the greater of this and what it holds

### level

```mach
pub fun level(f: *Family, name: Bytes) opt[*Level]
```

the level of `f` named `name`, none where none is

### selected

```mach
pub fun selected(f: *Family, s: Bytes) Selected
```

the instruction set the text `s` names in the family `f`: its level where it
names one, else the ISA string it spells

### derive

```mach
pub fun derive(d: *Derivation, a: *Arch, s: Selected) res[*Abi, Fail]
```

the one row of `d` for `a` whose condition the instruction set `s` meets,
read from the members it names. a malformed string is refused, as is one
no row of `a` holds for, and two rows holding is a defect of the catalog

### code

```mach
pub fun code(a: *Arch, f: *Format) opt[*Code]
```

how `f` names `a`, none when it does not

### field

```mach
pub fun field(c: *Code, key: u8) opt[*Ident]
```

the field `key` of `c`, none when the code does not state it

### matches

```mach
pub fun matches(c: *Code, s: *Stated) bool
```

whether what `s` states is what `c` names: the same format, and every field
of the code holding its value under its mask

### links

```mach
pub fun links(a: *Arch, b: *Arch) bool
```

whether an object for `b` links into an image of `a`: its own row, or the
row `a` joins

### has

```mach
pub fun has(a: *Arch, c: Caps) bool
```

whether `a` declares every capability of `c`

| Parameter | |
| :--- | :--- |
| `a` | the architecture |
| `c` | the capabilities asked for |
| **returns** | true when every bit of `c` is among `a`'s capabilities |

### has_axis

```mach
pub fun has_axis(a: *Arch, x: *Axis) bool
```

whether an object for `a` may state the trait axis `x`

### fixed_value

```mach
pub fun fixed_value(a: *Arch, x: *Axis) opt[Setting]
```

the value `a` fixes of the axis `x`, none when its row fixes none

### pointer_bytes

```mach
pub fun pointer_bytes(a: *Arch) opt[u8]
```

the width of an address of `a`, none where the architecture has none

### page_bytes

```mach
pub fun page_bytes(a: *Arch) u64
```

the bytes of a page of `a`, which a page-relative computation counts in,
zero where the architecture has no pages

### abi

```mach
pub fun abi(a: *Arch, name: str) opt[*Abi]
```

the ABI of `a`'s family named `name`, none when the family has no such ABI
for `a`

