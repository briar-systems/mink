[mink](../../README.md) / [lower](../README.md) / [unwind](README.md) / **arm64**

# mink.lower.unwind.arm64

a frame as ARM64 unwind data, packed into its .pdata entry or in .xdata

every ARM64 unwind code stands for one instruction, so the function's
prologue is one code per instruction from its start, latest first: the
operation the rules of the step after the instruction state, or a nop for
an instruction whose step states none, and the end code past the last. an
epilogue is one code per instruction in the order they run, each the
operation it undoes, and the end code for its last, the return. a step
that moves the stack and saves at the new top is a pre-indexed save, one
that saves alone a save from the stack pointer, a move alone an
allocation, and a canonical frame address moved from the stack pointer to
x29 sets the frame pointer. an epilogue whose codes are the prologue's
latest ones, or another epilogue's, shares them. a frame packs into its
entry when its prologue is the canonical one packed unwind data implies,
homed parameters and a signed return address among them, with one epilogue
at the function's end that mirrors it and no handler, and is written in full
otherwise, its single epilogue at the function's end packed into the header.
a signal frame opens with the machine frame the system pushed, whose code
stands for no instruction. a function longer than one record covers is cut
into fragments, each its own entry, none cut through an epilogue: past the
first, a fragment states the prologue it inherits after an end_c, and one
holding no epilogue packs into its entry where the frame packs. a save takes the register's dedicated code
where one states it and save_any_reg otherwise, a SIMD register as its d
form at its natural width or eight bytes and as its q form at sixteen, and
a pair save that continues the pair whose code follows it in the codes,
the next registers at the next stack space, is save_next. past the
prologue the rules hold the body's state outside every epilogue. a register
saved once the frame pointer is the canonical frame address is refused.

Source: [`src/lower/unwind/arm64.mach`](../../../../src/lower/unwind/arm64.mach)

| Functions | |
| :--- | :--- |
| [`encode`](#encode) | write the unwind data of `f`, whose function is the symbol `symbol`, to the unwind data `c` names, naming its region |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `ALLOC_S` | `u8` | `0x00` |  |
| `SAVE_R19R20_X` | `u8` | `0x20` |  |
| `SAVE_FPLR` | `u8` | `0x40` |  |
| `SAVE_FPLR_X` | `u8` | `0x80` |  |
| `ALLOC_M` | `u8` | `0xc0` |  |
| `SAVE_REGP` | `u8` | `0xc8` |  |
| `SAVE_REGP_X` | `u8` | `0xcc` |  |
| `SAVE_REG` | `u8` | `0xd0` |  |
| `SAVE_REG_X` | `u8` | `0xd4` |  |
| `SAVE_LRPAIR` | `u8` | `0xd6` |  |
| `SAVE_FREGP` | `u8` | `0xd8` |  |
| `SAVE_FREGP_X` | `u8` | `0xda` |  |
| `SAVE_FREG` | `u8` | `0xdc` |  |
| `SAVE_FREG_X` | `u8` | `0xde` |  |
| `ALLOC_L` | `u8` | `0xe0` |  |
| `SET_FP` | `u8` | `0xe1` |  |
| `ADD_FP` | `u8` | `0xe2` |  |
| `NOP` | `u8` | `0xe3` |  |
| `END` | `u8` | `0xe4` |  |
| `END_C` | `u8` | `0xe5` |  |
| `SAVE_NEXT` | `u8` | `0xe6` |  |
| `SAVE_ANY_REG` | `u8` | `0xe7` |  |
| `MACHINE_FRAME` | `u8` | `0xe9` |  |
| `PAC_SIGN_LR` | `u8` | `0xfc` |  |
| `PACKED` | `u32` | `1` | the flag bits of a packed entry: one with a prologue and an epilogue, and a fragment of a function that holds neither |
| `FRAGMENT` | `u32` | `2` |  |

## Functions

### encode

```mach
pub fun encode(c: *Out, f: *Frame, symbol: u64) err[Fail]
```

write the unwind data of `f`, whose function is the symbol `symbol`, to
the unwind data `c` names, naming its region. a refusal is unsupported for
a shape ARM64 unwind codes cannot state, naming the frame's function and
the offset

