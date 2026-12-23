[mink](../../README.md) / [lower](../README.md) / [unwind](README.md) / **win64**

# mink.lower.unwind.win64

a frame as Win64 UNWIND_INFO in .xdata

the function's prologue is the primary unwind info, its codes the
operations each prologue step states, latest first, each at the offset its
step is at. a push is a step that moves the stack by eight bytes and saves a
general register at the new top, any other move of the stack an
allocation, a save that is no push a SAVE_NONVOL or SAVE_XMM128 from the
frame's base, and a canonical frame address moved from the stack pointer to
another register sets that register as the frame register. the base is the
stack pointer where the frame register is set, and at the end of the
prologue in a frame with none. a signal frame begins with a machine frame,
its canonical frame address forty bytes above the stack pointer at entry,
forty eight with an error code, and its return address forty below it.
every other frame begins with the return address just pushed. Win64 states
no epilogue: the rules within an epilogue are not written, and past one the
rules return to the body's. a step outside the prologue and the epilogues
that saves more or allocates more begins a chained region, unwind info of
its own that states what the step adds and chains to the region before it.
the personality routine is the primary info's exception and termination
handler, and the language data the address that follows it.

Source: [`src/lower/unwind/win64.mach`](../../../../src/lower/unwind/win64.mach)

| Functions | |
| :--- | :--- |
| [`encode`](#encode) | write the unwind info of `f`, whose function is the symbol `symbol`, to the unwind data `c` names, naming its regions |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `UNW_VERSION` | `u8` | `1` |  |
| `UNW_FLAG_EHANDLER` | `u8` | `0x1` |  |
| `UNW_FLAG_UHANDLER` | `u8` | `0x2` |  |
| `UNW_FLAG_CHAININFO` | `u8` | `0x4` |  |
| `UWOP_PUSH_NONVOL` | `u8` | `0` |  |
| `UWOP_ALLOC_LARGE` | `u8` | `1` |  |
| `UWOP_ALLOC_SMALL` | `u8` | `2` |  |
| `UWOP_SET_FPREG` | `u8` | `3` |  |
| `UWOP_SAVE_NONVOL` | `u8` | `4` |  |
| `UWOP_SAVE_NONVOL_FAR` | `u8` | `5` |  |
| `UWOP_SAVE_XMM128` | `u8` | `8` |  |
| `UWOP_SAVE_XMM128_FAR` | `u8` | `9` |  |
| `UWOP_PUSH_MACHFRAME` | `u8` | `10` |  |

## Functions

### encode

```mach
pub fun encode(c: *Out, f: *Frame, symbol: u64) err[Fail]
```

write the unwind info of `f`, whose function is the symbol `symbol`, to
the unwind data `c` names, naming its regions. a refusal is unsupported for
a shape Win64 cannot state, naming the frame's function and the offset

