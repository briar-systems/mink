[mink](../../README.md) / [lower](../README.md) / [unwind](README.md) / **dwarf**

# mink.lower.unwind.dwarf

the object's frame records as DWARF call frame information

one encoder writes every DWARF destination, a runtime unwinder's table and
a debugger's on every format, through the destination's row, which states
the CIE id and version, whether a CIE carries an augmentation, how an FDE
names its CIE, the pointer encodings and how each pointer field is
relocated, and nothing here tests which destination, format or
architecture it writes. a frame becomes one FDE after a CIE of its
alignment factors, the architecture's return address column, its pointer
encodings and its starting rules, which the next frame shares when its CIE
would be the same. each rule takes DWARF's shortest form, a scaled rule a
DWARF expression that adds a multiple of its quantity register through
DW_OP_bregx, and an escape its own bytes. the prologue and epilogue marks
have no DWARF form and are not written. an advance over code the linker
may resize is a difference relocation between labels at its two places,
its opcode the narrowest whose operand the set has a difference of, as GNU
as and llvm-mc write them, and an FDE's length there is a difference too.
over fixed code an FDE's start is named as the row's anchor names it.

Source: [`src/lower/unwind/dwarf.mach`](../../../../src/lower/unwind/dwarf.mach)

| Functions | |
| :--- | :--- |
| [`encode`](#encode) | encode the frames of `o` into `out` as the DWARF call frame table `row` states, for a target whose relocations `set` writes, its start marked with the data symbol of `mapping` when the row takes one and the pair expects one |
| [`procedure`](#procedure) | the section of the procedure frame `f` of `o` describes, refused as `encode` refuses a malformed frame, for an architecture whose frame registers are `u` |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `DW_CFA_ADVANCE_LOC` | `u8` | `0x40` |  |
| `DW_CFA_OFFSET` | `u8` | `0x80` |  |
| `DW_CFA_RESTORE` | `u8` | `0xc0` |  |
| `DW_CFA_ADVANCE_LOC1` | `u8` | `0x02` |  |
| `DW_CFA_ADVANCE_LOC2` | `u8` | `0x03` |  |
| `DW_CFA_ADVANCE_LOC4` | `u8` | `0x04` |  |
| `DW_CFA_OFFSET_EXTENDED` | `u8` | `0x05` |  |
| `DW_CFA_RESTORE_EXTENDED` | `u8` | `0x06` |  |
| `DW_CFA_UNDEFINED` | `u8` | `0x07` |  |
| `DW_CFA_SAME_VALUE` | `u8` | `0x08` |  |
| `DW_CFA_REGISTER` | `u8` | `0x09` |  |
| `DW_CFA_REMEMBER_STATE` | `u8` | `0x0a` |  |
| `DW_CFA_RESTORE_STATE` | `u8` | `0x0b` |  |
| `DW_CFA_DEF_CFA` | `u8` | `0x0c` |  |
| `DW_CFA_DEF_CFA_REGISTER` | `u8` | `0x0d` |  |
| `DW_CFA_DEF_CFA_OFFSET` | `u8` | `0x0e` |  |
| `DW_CFA_DEF_CFA_EXPRESSION` | `u8` | `0x0f` |  |
| `DW_CFA_EXPRESSION` | `u8` | `0x10` |  |
| `DW_CFA_OFFSET_EXTENDED_SF` | `u8` | `0x11` |  |
| `DW_CFA_DEF_CFA_SF` | `u8` | `0x12` |  |
| `DW_CFA_DEF_CFA_OFFSET_SF` | `u8` | `0x13` |  |
| `DW_CFA_VAL_OFFSET` | `u8` | `0x14` |  |
| `DW_CFA_VAL_OFFSET_SF` | `u8` | `0x15` |  |
| `DW_OP_BREG0` | `u8` | `0x70` |  |
| `DW_OP_BREGX` | `u8` | `0x92` |  |
| `DW_OP_CONSTS` | `u8` | `0x11` |  |
| `DW_OP_MUL` | `u8` | `0x1e` |  |
| `DW_OP_PLUS` | `u8` | `0x22` |  |

## Functions

### encode

```mach
pub fun encode(o: *Object, set: *Lookup, row: *DwarfFrame, chosen: opt[*Vector[u8]], mapping: opt[*Mapping], out: *Lowered) err[Fail]
```

encode the frames of `o` into `out` as the DWARF call frame table `row`
states, for a target whose relocations `set` writes, its start marked with
the data symbol of `mapping` when the row takes one and the pair expects one.
`chosen` holds one per frame that takes an FDE, every frame when none, as
compact unwind leaves only the frames it cannot describe to the table. an
object with no frame chosen adds nothing. a refusal adds nothing either,
and names the frame, the rule and its offset:
- malformed for a frame whose function is defined in no section or that
  ends past its section, a row outside its procedure or below the previous
  one, a restore of a state never remembered or a state remembered and
  never restored, and a register the architecture's DWARF register mapping
  does not define
- unsupported for an offset no multiple of its alignment factor, a pointer
  form or base the destination does not relocate, and an advance over code
  the linker may resize the set has no difference for
- overflow for an advance or a table larger than a 32-bit length counts

### procedure

```mach
pub fun procedure(o: *Object, u: *Unwind, f: *Frame) res[Id[Section], Fail]
```

the section of the procedure frame `f` of `o` describes, refused as
`encode` refuses a malformed frame, for an architecture whose frame
registers are `u`. every encoding of a frame holds it to this

