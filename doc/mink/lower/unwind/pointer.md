[mink](../../README.md) / [lower](../README.md) / [unwind](README.md) / **pointer**

# mink.lower.unwind.pointer

DWARF pointer encodings, the DW_EH_PE byte an .eh_frame CIE states its
pointers in, and how a destination relocates a pointer field

the byte's low four bits are how a value is stored, its next three what it
is relative to, and its top bit whether it is the address of a slot that
holds the pointer, as the LSB's exception frames define them. 0xff states
no pointer. each code is one row here, and a destination's table lists the
rows it writes and reads, so the frame encoder, a reader of the table and
an assembler that parses `.cfi_personality` read the byte through one
table.

Source: [`src/lower/unwind/pointer.mach`](../../../../src/lower/unwind/pointer.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Width`](#width) | `tag` | how many bytes a stored value takes |
| [`Format`](#format) | `rec` | how a value is stored, the byte's low four bits |
| [`Base`](#base) | `rec` | what a value is relative to, the byte's bits 4 through 6 |
| [`Encoding`](#encoding) | `rec` | a pointer encoding |
| [`Encodings`](#encodings) | `rec` | the encodings a destination writes and reads |
| [`SlotKind`](#slotkind) | `rec` | the kind one architecture relocates a pointer field by to reach a GOT slot the link makes for the target, place-relative from the field |
| [`SlotKinds`](#slotkinds) | `rec` | the slot kinds of a destination, one row per architecture |
| [`Relocated`](#relocated) | `tag` | how a destination relocates a pointer field |
| [`Field`](#field) | `rec` | a pointer field a destination writes: its encoding and how it is relocated |

| Functions | |
| :--- | :--- |
| [`slot_kind`](#slot_kind) | the kind `t` names for the architecture `a`, none when it names none |
| [`code`](#code) | the byte that states `e` |
| [`admits`](#admits) | whether `t` lists the format and base of `e`, and a slot when `e` states one |
| [`decode`](#decode) | the encoding `t` reads the byte `b` as, none for DW_EH_PE_omit |
| [`bytes`](#bytes) | the bytes a value of `f` takes for a target of `address`-byte addresses, none for a LEB128, whose length its value decides |
| [`bytes_of`](#bytes_of) | the bytes `w` takes for a target of `address`-byte addresses, none for a LEB128 |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `ABSPTR` | `Format` | `Format{...}` | the storage formats of a pointer encoding |
| `ULEB128` | `Format` | `Format{...}` |  |
| `UDATA2` | `Format` | `Format{...}` |  |
| `UDATA4` | `Format` | `Format{...}` |  |
| `UDATA8` | `Format` | `Format{...}` |  |
| `SLEB128` | `Format` | `Format{...}` |  |
| `SDATA2` | `Format` | `Format{...}` |  |
| `SDATA4` | `Format` | `Format{...}` |  |
| `SDATA8` | `Format` | `Format{...}` |  |
| `ABSOLUTE` | `Base` | `Base{...}` | the bases of a pointer encoding |
| `PCREL` | `Base` | `Base{...}` |  |
| `TEXTREL` | `Base` | `Base{...}` |  |
| `DATAREL` | `Base` | `Base{...}` |  |
| `FUNCREL` | `Base` | `Base{...}` |  |
| `ALIGNED` | `Base` | `Base{...}` |  |
| `INDIRECT` | `u8` | `0x80` | the value is the address of a slot that holds the pointer |
| `OMIT` | `u8` | `0xff` | no pointer follows |
| `EH` | `Encodings` | `Encodings{...}` | every DW_EH_PE code, which a runtime unwinder's table reads |
| `DEBUG` | `Encodings` | `Encodings{...}` |  |

## Types

### Width

```mach
pub tag Width: u8 {
    address;
    fixed: u8;
    leb;
}
```

how many bytes a stored value takes

| Case | Payload | |
| :--- | :--- | :--- |
| `address` |  | an address of the target |
| `fixed` | `u8` | this many |
| `leb` |  | a LEB128, as many as its value needs |

### Format

```mach
pub rec Format {
    name:   str;
    code:   u8;
    width:  Width;
    signed: bool;
}
```

how a value is stored, the byte's low four bits

### Base

```mach
pub rec Base {
    name: str;
    code: u8;
}
```

what a value is relative to, the byte's bits 4 through 6

### Encoding

```mach
pub rec Encoding {
    format:   *Format;
    base:     *Base;
    indirect: bool;
}
```

a pointer encoding

### Encodings

```mach
pub rec Encodings {
    formats:      **Format;
    format_count: usize;
    bases:        **Base;
    base_count:   usize;
    indirect:     bool;
}
```

the encodings a destination writes and reads

| Field | Type | |
| :--- | :--- | :--- |
| `formats` | `**Format` | the formats, static |
| `format_count` | `usize` | how many |
| `bases` | `**Base` | the bases, static |
| `base_count` | `usize` | how many |
| `indirect` | `bool` | whether it states a pointer through a slot holding it |

### SlotKind

```mach
pub rec SlotKind {
    arch: *Arch;
    kind: *Kind;
}
```

the kind one architecture relocates a pointer field by to reach a GOT
slot the link makes for the target, place-relative from the field

### SlotKinds

```mach
pub rec SlotKinds {
    rows:  *SlotKind;
    count: usize;
}
```

the slot kinds of a destination, one row per architecture

| Field | Type | |
| :--- | :--- | :--- |
| `rows` | `*SlotKind` | the rows, static |
| `count` | `usize` | how many |

### Relocated

```mach
pub tag Relocated: u8 {
    kind;
    difference;
    got: *SlotKinds;
}
```

how a destination relocates a pointer field

| Case | Payload | |
| :--- | :--- | :--- |
| `kind` |  | a relocation of the absolute or the place-relative kind of the field's width, as the encoding's base states |
| `difference` |  | the target less a label at the field, the set's difference of the field's width, for a place-relative base |
| `got` | `*SlotKinds` | the distance from the field to a GOT slot the link makes for the target, by the kind the architecture's row names, for a place-relative base through a slot. the pointer names its target itself, never a slot of its own, as a Mach-O __eh_frame reaches a personality routine |

### Field

```mach
pub rec Field {
    encoding:  Encoding;
    relocated: Relocated;
}
```

a pointer field a destination writes: its encoding and how it is relocated

## Functions

### slot_kind

```mach
pub fun slot_kind(t: *SlotKinds, a: *Arch) opt[*Kind]
```

the kind `t` names for the architecture `a`, none when it names none

### code

```mach
pub fun code(e: Encoding) u8
```

the byte that states `e`

### admits

```mach
pub fun admits(t: *Encodings, e: Encoding) bool
```

whether `t` lists the format and base of `e`, and a slot when `e` states one

### decode

```mach
pub fun decode(t: *Encodings, b: u8) res[opt[Encoding], Fail]
```

the encoding `t` reads the byte `b` as, none for DW_EH_PE_omit. a byte of
a format, a base or a slot `t` does not list is refused naming the byte

### bytes

```mach
pub fun bytes(f: *Format, address: u8) opt[u8]
```

the bytes a value of `f` takes for a target of `address`-byte addresses,
none for a LEB128, whose length its value decides

### bytes_of

```mach
pub fun bytes_of(w: Width, address: u8) opt[u8]
```

the bytes `w` takes for a target of `address`-byte addresses, none for a
LEB128

