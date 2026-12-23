[mink](../../README.md) / [lower](../README.md) / [unwind](README.md) / **state**

# mink.lower.unwind.state

the rules of a frame walked offset by offset, for an unwind form that
states a function's prologue, body and epilogues as codes

a walk holds the state the frame's rules put in effect at an offset of its
function: the register and offset of the canonical frame address and, per
DWARF register, the offset from it where the register is saved. the state
at an offset is that of the rules of the frame's CIE and of every step at
or below it, as a step's rules take effect once the instruction ending
there has run. the prologue ends at the frame's prologue end mark and each
epilogue is the span its mark states, both relative to the function's
start. a rule no unwind code states, a scaled one, an escaped expression, a
value or register rule and an undefined register, is refused, as is any
refusal of a walk, naming the frame's function by its symbol and the step's
offset.

Source: [`src/lower/unwind/state.mach`](../../../../src/lower/unwind/state.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Slot`](#slot) | `rec` | where a register is saved |
| [`State`](#state) | `rec` | the rules in effect at one offset |
| [`Walk`](#walk) | `rec` | frame:     the frame walked symbol:    the index of its function's symbol, which refusals name initial:   the state its CIE's rules put in effect s:         the state at the offset walked to stack:     the states remembered next:      the index of the first step not yet in effect length:    the bytes its function covers prologue:  where its prologue ends, none when it marks no end epilogues: its epilogues, relative to its start, in ascending order |

| Functions | |
| :--- | :--- |
| [`fault`](#fault) | `f` refused at offset `at` of its section in the walk of `w` |
| [`fault_in`](#fault_in) | `f` refused at offset `at` of the function `w` walks |
| [`same_slot`](#same_slot) | whether `a` and `b` state the same save, or both none |
| [`same`](#same) | whether `a` and `b` state the same rules |
| [`builds`](#builds) | whether a frame of the rules `deep` is one of the rules `shallow` built up or left alone, as a prologue does a step at a time and an epilogue undoes: every register `shallow` saves is saved where it was, and the canonical frame address is as far above the same register or further, or was from the stack pointer and is from another register now |
| [`begin`](#begin) | start the walk of `f`, whose function is the symbol `symbol`, at its function's start |
| [`prologue`](#prologue) | where the prologue ends, refused for a frame that marks no end while it states a rule past its function's start |
| [`pending`](#pending) | the offset, relative to the function, of the first step not yet in effect, none past the last |
| [`advance`](#advance) | put in effect every step at or below `x`, relative to the function |
| [`direct`](#direct) | the frame names its personality routine and language data directly, as unwind data that names a handler and its data by address states them |
| [`dnit`](#dnit) | give back the tables of `w` |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `REGISTERS` | `usize` | `128` | the DWARF registers a state follows, past which a save is refused |

## Types

### Slot

```mach
pub rec Slot {
    saved: bool;
    at:    i64;
    width: u16;
}
```

where a register is saved

| Field | Type | |
| :--- | :--- | :--- |
| `saved` | `bool` | whether it is saved |
| `at` | `i64` | the offset from the canonical frame address it is saved at |
| `width` | `u16` | the bytes saved, frame.NATURAL for the convention's width |

### State

```mach
pub rec State {
    reg:    u16;
    off:    i64;
    slots:  [REGISTERS]Slot;
    signed: bool;
}
```

the rules in effect at one offset

| Field | Type | |
| :--- | :--- | :--- |
| `reg` | `u16` | the register the canonical frame address is from |
| `off` | `i64` | the offset from it |
| `slots` | `[REGISTERS]Slot` | per DWARF register, where it is saved |
| `signed` | `bool` | the return address is signed |

### Walk

```mach
pub rec Walk {
    frame:     *Frame;
    symbol:    u64;
    initial:   State;
    s:         State;
    stack:     Vector[State];
    next:      usize;
    length:    u64;
    prologue:  opt[u64];
    epilogues: Vector[Span];
}
```

frame:     the frame walked
symbol:    the index of its function's symbol, which refusals name
initial:   the state its CIE's rules put in effect
s:         the state at the offset walked to
stack:     the states remembered
next:      the index of the first step not yet in effect
length:    the bytes its function covers
prologue:  where its prologue ends, none when it marks no end
epilogues: its epilogues, relative to its start, in ascending order

## Functions

### fault

```mach
pub fun fault(w: *Walk, f: Fail, at: u64) Fail
```

`f` refused at offset `at` of its section in the walk of `w`

### fault_in

```mach
pub fun fault_in(w: *Walk, f: Fail, at: u64) Fail
```

`f` refused at offset `at` of the function `w` walks

### same_slot

```mach
pub fun same_slot(a: *Slot, b: *Slot) bool
```

whether `a` and `b` state the same save, or both none

### same

```mach
pub fun same(a: *State, b: *State) bool
```

whether `a` and `b` state the same rules

### builds

```mach
pub fun builds(deep: *State, shallow: *State, sp: u16) bool
```

whether a frame of the rules `deep` is one of the rules `shallow` built up
or left alone, as a prologue does a step at a time and an epilogue undoes:
every register `shallow` saves is saved where it was, and the canonical
frame address is as far above the same register or further, or was from the
stack pointer and is from another register now

| Parameter | |
| :--- | :--- |
| `deep` | the rules of the frame built up |
| `shallow` | the rules of the frame it is built from |
| `sp` | the DWARF number of the stack pointer |
| **returns** | whether `deep` takes nothing of `shallow` down |

### begin

```mach
pub fun begin(a: *std.allocator.Allocator, f: *Frame, symbol: u64) res[Walk, Fail]
```

start the walk of `f`, whose function is the symbol `symbol`, at its
function's start. a rule its CIE states that is a mark or changes the
remembered states, which only a step states, a second prologue end mark, and
an epilogue outside the function, below its prologue end or overlapping
another are refused

### prologue

```mach
pub fun prologue(w: *Walk) res[u64, Fail]
```

where the prologue ends, refused for a frame that marks no end while it
states a rule past its function's start

### pending

```mach
pub fun pending(w: *Walk) opt[u64]
```

the offset, relative to the function, of the first step not yet in effect,
none past the last

### advance

```mach
pub fun advance(w: *Walk, x: u64) err[Fail]
```

put in effect every step at or below `x`, relative to the function

### direct

```mach
pub fun direct(w: *Walk) err[Fail]
```

the frame names its personality routine and language data directly, as
unwind data that names a handler and its data by address states them. a
slot holding either's address is refused

### dnit

```mach
pub fun dnit(w: *Walk) err[Fail]
```

give back the tables of `w`

| Parameter | |
| :--- | :--- |
| `w` | the walk |
| **returns** | the first refused release |

