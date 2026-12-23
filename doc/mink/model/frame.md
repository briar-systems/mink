[mink](../README.md) / [model](README.md) / **frame**

# mink.model.frame

call frame records: how to unwind each function, as rules over its offsets

a producer states a frame per function and mink owns the bytes of every
format's encoding of it. the return address column is the architecture's,
never the producer's, and a rule a format cannot encode is refused naming
the rule.

Source: [`src/model/frame.mach`](../../../src/model/frame.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Offset`](#offset) | `rec` | a register and an offset from it, or from the canonical frame address |
| [`Saved`](#saved) | `rec` | a register saved at an offset from the canonical frame address, `width` bytes of it from its least significant byte up |
| [`Moved`](#moved) | `rec` | a register saved in another register |
| [`Scaled`](#scaled) | `rec` | a register and a linear offset, fixed plus scale times the run time value of another register, as a vector length scales an SVE or RVV frame |
| [`Span`](#span) | `rec` | the offsets of an epilogue, from `begin` up to, and not including, `end` |
| [`Rule`](#rule) | `tag` | one unwinding rule, as DWARF's call frame instructions state them, plus the prologue and epilogue marks other encodings need |
| [`Step`](#step) | `rec` | a rule that takes effect at offset `at` of the function |
| [`Destination`](#destination) | `rec` | a table an object's frames lower to, as an assembler's .cfi_sections names one |
| [`Destinations`](#destinations) | `rec` | a set of destinations, each a member by its row's bit |

| Functions | |
| :--- | :--- |
| [`has`](#has) | whether `d` is a member of `s` |
| [`with`](#with) | `s` with `d` a member too |
| [`named`](#named) | the destination .cfi_sections spells `b`, none for none |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `NATURAL` | `u16` | `0` | the width of a save that preserves the part of the register the calling convention preserves, as an arm64 d8 to d15 save keeps only the low 64 bits |
| `UNWIND` | `Destination` | `Destination{...}` | the table a runtime unwinder reads |
| `DEBUG` | `Destination` | `Destination{...}` | the table only a debugger reads, as DWARF's .debug_frame |
| `DESTINATIONS` | `[2]*Destination` | `[2]*Destination{...}` | every destination |
| `DESTINATION_COUNT` | `usize` | `2` |  |
| `NOWHERE` | `Destinations` | `Destinations{...}` | the set with no destination, as .cfi_sections with none asks for |

## Types

### Offset

```mach
pub rec Offset {
    reg:    u16;
    offset: i64;
}
```

a register and an offset from it, or from the canonical frame address

### Saved

```mach
pub rec Saved {
    reg:    u16;
    offset: i64;
    width:  u16;
}
```

a register saved at an offset from the canonical frame address, `width`
bytes of it from its least significant byte up

| Field | Type | |
| :--- | :--- | :--- |
| `reg` | `u16` | the register saved |
| `offset` | `i64` | the offset from the canonical frame address it is saved at |
| `width` | `u16` | the bytes saved, NATURAL for the width the architecture's calling convention preserves the register at |

### Moved

```mach
pub rec Moved {
    reg:  u16;
    from: u16;
}
```

a register saved in another register

### Scaled

```mach
pub rec Scaled {
    reg:      u16;
    fixed:    i64;
    scale:    i64;
    quantity: u16;
}
```

a register and a linear offset, fixed plus scale times the run time value of
another register, as a vector length scales an SVE or RVV frame. as a
canonical frame address it is from the register, as a save from the
canonical frame address

| Field | Type | |
| :--- | :--- | :--- |
| `reg` | `u16` | the register the address is from, or the register saved |
| `fixed` | `i64` | the bytes of the offset that do not scale |
| `scale` | `i64` | the multiple of quantity's value the offset adds, never zero |
| `quantity` | `u16` | the register whose value scales the offset, vlenb or vg |

### Span

```mach
pub rec Span {
    begin: u64;
    end:   u64;
}
```

the offsets of an epilogue, from `begin` up to, and not including, `end`

### Rule

```mach
pub tag Rule: u8 {
    def_cfa:        Offset;
    def_cfa_scaled: Scaled;
    cfa_offset:     i64;
    cfa_register:   u16;
    offset:         Saved;
    val_offset:     Offset;
    register:       Moved;
    same:           u16;
    undefined:      u16;
    remember;
    restore_state;
    restore:    u16;
    expression: Held;
    scaled:     Scaled;
    prologue_end;
    epilogue: Span;
    negate_ra;
}
```

one unwinding rule, as DWARF's call frame instructions state them, plus the
prologue and epilogue marks other encodings need. negate_ra flips whether
the return address is signed, as AArch64's vendor instruction does

### Step

```mach
pub rec Step {
    at:   u64;
    rule: Rule;
}
```

a rule that takes effect at offset `at` of the function

### Destination

```mach
pub rec Destination {
    name: str;
    bit:  u8;
}
```

a table an object's frames lower to, as an assembler's .cfi_sections names
one. each format states which it offers and how it writes each

| Field | Type | |
| :--- | :--- | :--- |
| `name` | `str` | how .cfi_sections spells it, on every format |
| `bit` | `u8` | its member of a set of destinations, one per row |

### Destinations

```mach
pub rec Destinations {
    bits: u64;
}
```

a set of destinations, each a member by its row's bit

## Functions

### has

```mach
pub fun has(s: Destinations, d: *Destination) bool
```

whether `d` is a member of `s`

### with

```mach
pub fun with(s: Destinations, d: *Destination) Destinations
```

`s` with `d` a member too

### named

```mach
pub fun named(b: Bytes) opt[*Destination]
```

the destination .cfi_sections spells `b`, none for none

