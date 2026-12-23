[mink](../README.md) / [reloc](README.md) / **field**

# mink.reloc.field

the shape of a relocation field

a field is a container of whole bytes in a byte order and the bit ranges of
it that hold a value. the value is shifted right by `shift`, rounded first
when the field holds the upper half of a split, and its bits fill the pieces
from the least significant up, so a scattered immediate is a list of pieces
and a padded LEB128 is a piece per byte. a shape is bits only: it names no
format and no architecture.

Source: [`src/reloc/field.mach`](../../../src/reloc/field.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Piece`](#piece) | `rec` | a run of container bits, counted from the container's least significant bit |
| [`Sign`](#sign) | `rec` | the sign form of a field, as a move-wide immediate has it: a negative value is held complemented and `neg` goes in the opcode bits, any other value is held as it is and `pos` goes there |
| [`Field`](#field) | `rec` | bytes:  the container's width in bytes, zero for a field that holds nothing pieces: the bit runs holding the value, least significant first count:  how many pieces shift:  the low bits of the value the field does not hold round:  whether half of the dropped low bits is added first, as the upper         half of a split takes it split:  for a field that holds a low half and a rounded upper half of one         value, as two instructions do, how many low value bits the leading         pieces hold as they are |
| [`Check`](#check) | `tag` | how a value is held to the range of its field |
| [`Range`](#range) | `rec` | the values a field accepts |

| Functions | |
| :--- | :--- |
| [`width`](#width) | how many value bits the pieces hold |
| [`put`](#put) | write `bits` into the pieces of the container at `dst`, keeping every other bit |
| [`put_sign`](#put_sign) | write the opcode bits of the sign form of `f` into the container at `dst` |
| [`get_sign`](#get_sign) | the opcode bits of the sign form of `f` in the container at `src` |
| [`get`](#get) | the value bits the pieces of the container at `src` hold, the first 64 |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `MAX_BYTES` | `u8` | `10` | the widest container a field may have, room for the ten bytes of a padded LEB128 of a 64-bit value, the widest a field holds |

## Types

### Piece

```mach
pub rec Piece {
    at:    u8;
    width: u8;
}
```

a run of container bits, counted from the container's least significant bit

| Field | Type | |
| :--- | :--- | :--- |
| `at` | `u8` | the first bit |
| `width` | `u8` | how many bits |

### Sign

```mach
pub rec Sign {
    at:    u8;
    width: u8;
    neg:   u8;
    pos:   u8;
}
```

the sign form of a field, as a move-wide immediate has it: a negative value
is held complemented and `neg` goes in the opcode bits, any other value is
held as it is and `pos` goes there

| Field | Type | |
| :--- | :--- | :--- |
| `at` | `u8` | the first opcode bit |
| `width` | `u8` | how many opcode bits |
| `neg` | `u8` | the opcode bits of a negative value |
| `pos` | `u8` | the opcode bits of any other value |

### Field

```mach
pub rec Field {
    bytes:  u8;
    pieces: *Piece;
    count:  u8;
    shift:  u8;
    round:  bool;
    split:  u8;
    run:    bool;
    insn:   bool;
    sign:   opt[Sign];
}
```

bytes:  the container's width in bytes, zero for a field that holds nothing
pieces: the bit runs holding the value, least significant first
count:  how many pieces
shift:  the low bits of the value the field does not hold
round:  whether half of the dropped low bits is added first, as the upper
        half of a split takes it
split:  for a field that holds a low half and a rounded upper half of one
        value, as two instructions do, how many low value bits the leading
        pieces hold as they are. the rest of the value is rounded at that
        bit first, as the upper half of a split takes it. zero for none
run:    whether the container is a LEB128 run of at most `bytes`, a piece
        per byte, whose length is that of the encoding already there
insn:   whether the field is in an instruction rather than plain data
sign:   the sign form, none for a field that takes the value as it is

### Check

```mach
pub tag Check: u8 {
    wrap;
    signed;
    unsigned;
    either;
}
```

how a value is held to the range of its field

| Case | Payload | |
| :--- | :--- | :--- |
| `wrap` |  | not checked, the field takes the low bits |
| `signed` |  | a two's complement value of `bits` bits |
| `unsigned` |  | an unsigned value of `bits` bits |
| `either` |  | signed or unsigned, as a plain data word of either sign is |

### Range

```mach
pub rec Range {
    check: Check;
    bits:  u8;
    align: u64;
}
```

the values a field accepts. `bits` counts the value before the shift, and
`align` is a power of two the value is a multiple of

## Functions

### width

```mach
pub fun width(f: *Field) u32
```

how many value bits the pieces hold

### put

```mach
pub fun put(f: *Field, dst: *u8, order: Order, bits: u64, fill: u8)
```

write `bits` into the pieces of the container at `dst`, keeping every other
bit. value bits past the 64th are `fill`, zero or one

### put_sign

```mach
pub fun put_sign(f: *Field, g: Sign, dst: *u8, order: Order, negative: bool)
```

write the opcode bits of the sign form of `f` into the container at `dst`

### get_sign

```mach
pub fun get_sign(f: *Field, g: Sign, src: *u8, order: Order) u8
```

the opcode bits of the sign form of `f` in the container at `src`

### get

```mach
pub fun get(f: *Field, src: *u8, order: Order) u64
```

the value bits the pieces of the container at `src` hold, the first 64

