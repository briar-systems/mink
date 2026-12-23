[mink](../../README.md) / [lower](../README.md) / [unwind](README.md) / **compact**

# mink.lower.unwind.compact

the object's frame records as compact unwind entries

a compact unwind table holds one fixed entry per function: its start, its
length, a 32-bit encoding of how it unwinds, its personality routine and
its language specific data, each address relocated by the absolute kind of
an address. the encodings are an architecture's rows here, as
mach-o/compact_unwind_encoding.h states them: a mode for a frame whose
canonical frame address is a fixed distance above its frame register, a
mode or two for a frameless one whose stack size the encoding holds or
reads from the instruction that allocates it, and how each mode states the
registers a function saves, as numbered slots, a permutation of a register
list or saved pairs. the encoder reads the rows, never which architecture
it encodes. a frame's encoding describes the rules in effect in its body,
from its prologue's end to its end outside its epilogues. an epilogue is a
span the frame marks, or the rows that take a remembered state down until it
is restored. a frame that marks no prologue end has one encoding only where
its rows outside its epilogues never take the frame down, the last of them
being the body's: one laid around a part of the function, as a shrink
wrapped frame is, takes it down again before other code. a frame whose body
changes its rules, a rule no mode states, a scaled, escaped, value or
register rule, an undefined register and a signal frame take the DWARF mode,
whose entry defers to the frame's FDE in the DWARF table the destination
names, written through the one DWARF encoder. an entry states a personality
and language data only directly, and a DWARF mode entry leaves them to the
FDE.

Source: [`src/lower/unwind/compact.mach`](../../../../src/lower/unwind/compact.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Bits`](#bits) | `rec` | a run of an encoding's bits, `bits` wide from bit `at` |
| [`Register`](#register) | `rec` | a register an encoding names by number |
| [`Pair`](#pair) | `rec` | a pair of registers an encoding states saved together by one bit |
| [`Slots`](#slots) | `rec` | each saved register's number in one of `slots` slots of `bits` bits, the slots at ascending addresses from `offset` units of `unit` bytes below the frame register, as an x86_64 RBP frame states them |
| [`Permuted`](#permuted) | `rec` | how many registers are saved, in `saved`, and their order as a permutation of the `count` registers, in `permutation`, the registers saved one per `unit` bytes right below the frame's fixed slots, as an x86_64 frameless function states them |
| [`Pairs`](#pairs) | `rec` | each pair saved, by its bit, the pairs one after another right below the frame's fixed slots in the order the rows list them, each register `unit` bytes, as arm64 states them |
| [`Saves`](#saves) | `tag` | how a mode states the registers a function saves |
| [`Return`](#return) | `tag` | where a frameless mode finds the return address |
| [`FrameMode`](#framemode) | `rec` | the mode of a frame whose canonical frame address is `cfa` above the frame register `fp`, which is saved at `fp_at` from it, the return address at `ra_at` |
| [`Immediate`](#immediate) | `rec` | a frameless stack size the encoding holds in `size`, in units of `unit` |
| [`Indirect`](#indirect) | `rec` | a frameless stack size read from the `immediate` bytes ending where the step that allocates the stack takes effect, the encoding holding their offset in the function in `at`, and in `adjust` the units of `unit` bytes the stack held before the allocation |
| [`Frameless`](#frameless) | `rec` | the modes of a function whose canonical frame address is above the stack pointer |
| [`Encodings`](#encodings) | `rec` | an architecture's compact unwind encodings |
| [`Compact`](#compact) | `rec` | an architecture and its encodings |

| Functions | |
| :--- | :--- |
| [`of`](#of) | the encodings of the architecture `a`, refused for one with none |
| [`unfoldable`](#unfoldable) | the mode of an encoding that reads its function's own code, so two functions of one encoding cannot share an entry, none for none |
| [`encode`](#encode) | encode the frames of `o` into `out` as the compact unwind table `t` states, for a target whose relocations `set` writes, the frames it cannot describe written to the DWARF table its row names as well |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `MODE_MASK` | `u32` | `0x0f00_0000` | the bits of an encoding that state its mode, on every architecture |
| `DWARF_OFFSET` | `u32` | `0x00ff_ffff` | the bits of an encoding deferring to DWARF that state the offset of its function's FDE in the image's __eh_frame, on every architecture |
| `HAS_LSDA` | `u32` | `0x4000_0000` | the encoding's function has language specific data |

## Types

### Bits

```mach
pub rec Bits {
    at:   u8;
    bits: u8;
}
```

a run of an encoding's bits, `bits` wide from bit `at`

### Register

```mach
pub rec Register {
    dwarf:  u16;
    number: u32;
}
```

a register an encoding names by number

| Field | Type | |
| :--- | :--- | :--- |
| `dwarf` | `u16` | its DWARF number |
| `number` | `u32` | its number in the encoding |

### Pair

```mach
pub rec Pair {
    first:  u16;
    second: u16;
    bit:    u32;
}
```

a pair of registers an encoding states saved together by one bit

| Field | Type | |
| :--- | :--- | :--- |
| `first` | `u16` | the DWARF number of the register saved nearer the frame's top |
| `second` | `u16` | the DWARF number of the one saved below it |
| `bit` | `u32` | the pair's bit |

### Slots

```mach
pub rec Slots {
    registers: *Register;
    count:     usize;
    slots:     u8;
    bits:      u8;
    offset:    Bits;
    unit:      u64;
}
```

each saved register's number in one of `slots` slots of `bits` bits, the
slots at ascending addresses from `offset` units of `unit` bytes below the
frame register, as an x86_64 RBP frame states them

### Permuted

```mach
pub rec Permuted {
    registers:   *Register;
    count:       usize;
    saved:       Bits;
    permutation: Bits;
    unit:        u64;
}
```

how many registers are saved, in `saved`, and their order as a permutation
of the `count` registers, in `permutation`, the registers saved one per
`unit` bytes right below the frame's fixed slots, as an x86_64 frameless
function states them

### Pairs

```mach
pub rec Pairs {
    pairs: *Pair;
    count: usize;
    unit:  u64;
}
```

each pair saved, by its bit, the pairs one after another right below the
frame's fixed slots in the order the rows list them, each register `unit`
bytes, as arm64 states them

### Saves

```mach
pub tag Saves: u8 {
    slots:    Slots;
    permuted: Permuted;
    pairs:    Pairs;
}
```

how a mode states the registers a function saves

### Return

```mach
pub tag Return: u8 {
    saved: i64;
    kept;
}
```

where a frameless mode finds the return address

| Case | Payload | |
| :--- | :--- | :--- |
| `saved` | `i64` | at this offset from the canonical frame address |
| `kept` |  | in the return address register, which is not saved |

### FrameMode

```mach
pub rec FrameMode {
    code:  u32;
    fp:    u16;
    cfa:   i64;
    fp_at: i64;
    ra_at: i64;
    saves: Saves;
}
```

the mode of a frame whose canonical frame address is `cfa` above the frame
register `fp`, which is saved at `fp_at` from it, the return address at
`ra_at`

### Immediate

```mach
pub rec Immediate {
    code: u32;
    size: Bits;
    unit: u64;
}
```

a frameless stack size the encoding holds in `size`, in units of `unit`

### Indirect

```mach
pub rec Indirect {
    code:      u32;
    at:        Bits;
    adjust:    Bits;
    unit:      u64;
    immediate: u8;
}
```

a frameless stack size read from the `immediate` bytes ending where the
step that allocates the stack takes effect, the encoding holding their
offset in the function in `at`, and in `adjust` the units of `unit` bytes
the stack held before the allocation

### Frameless

```mach
pub rec Frameless {
    ra:        Return;
    immediate: Immediate;
    indirect:  opt[Indirect];
    saves:     Saves;
}
```

the modes of a function whose canonical frame address is above the stack
pointer

| Field | Type | |
| :--- | :--- | :--- |
| `ra` | `Return` | where the return address is |
| `immediate` | `Immediate` | the mode whose encoding holds the stack size |
| `indirect` | `opt[Indirect]` | the mode that reads it from the code, none for none |
| `saves` | `Saves` | how both state the registers saved |

### Encodings

```mach
pub rec Encodings {
    dwarf:     u32;
    frame:     FrameMode;
    frameless: Frameless;
    every_fde: bool;
    bare:      bool;
}
```

an architecture's compact unwind encodings

| Field | Type | |
| :--- | :--- | :--- |
| `dwarf` | `u32` | the mode of an encoding that defers to the function's FDE |
| `frame` | `FrameMode` | the mode of a function with a frame register |
| `frameless` | `Frameless` | the modes of one with none |
| `every_fde` | `bool` | whether every frame takes an FDE beside its entry, as clang writes x86_64, rather than only a DWARF mode one |
| `bare` | `bool` | whether a frame that states no step takes an entry, rather than only its FDE |

### Compact

```mach
pub rec Compact {
    arch:      *Arch;
    encodings: *Encodings;
}
```

an architecture and its encodings

## Functions

### of

```mach
pub fun of(a: *Arch) res[*Encodings, Fail]
```

the encodings of the architecture `a`, refused for one with none

### unfoldable

```mach
pub fun unfoldable(e: *Encodings) opt[u32]
```

the mode of an encoding that reads its function's own code, so two
functions of one encoding cannot share an entry, none for none

### encode

```mach
pub fun encode(o: *Object, set: *Lookup, t: *CompactTable, mapping: opt[*Mapping], out: *Lowered) err[Fail]
```

encode the frames of `o` into `out` as the compact unwind table `t`
states, for a target whose relocations `set` writes, the frames it cannot
describe written to the DWARF table its row names as well. an object with
no frame adds nothing. a refusal adds nothing either, and names the frame:
- malformed for a frame the DWARF encoder refuses as malformed
- unsupported for an architecture with no encodings, a fallback that is
  no DWARF table, a personality or language data reached through a slot,
  and a length over code the linker may resize the set has no difference
  for
- overflow for a function longer than an entry's length holds

