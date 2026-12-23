[mink](../../README.md) / [lower](../README.md) / [unwind](README.md) / **parse**

# mink.lower.unwind.parse

the records of a runtime unwinder's DWARF table, read back

a table is a run of records, each a length, the escape to a 64-bit length,
then an id: zero for a CIE, and for an FDE the distance from the id back to
the CIE it reads. a zero length ends the table. a CIE states its pointer
encodings in its augmentation, `z` first and then one letter per datum, and
an FDE states its function's start and length in the CIE's encoding, then
its language data when the CIE states an encoding for it. the framing is
read apart, so a reader that only cuts the table into records reads no
augmentation, and every encoding byte is read through the one table of
DW_EH_PE codes. nothing here asks which format the table came from.

Source: [`src/lower/unwind/parse.mach`](../../../../src/lower/unwind/parse.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Record`](#record) | `rec` | the framing of one record, every offset counted from the table's start |
| [`Length`](#length) | `rec` | the field that states a record's length |
| [`Framed`](#framed) | `tag` | what lies at an offset of a table |
| [`Pointer`](#pointer) | `rec` | a pointer field of a record |
| [`Cie`](#cie) | `rec` | what a CIE states that its FDEs read |
| [`Fde`](#fde) | `rec` | what an FDE states |

| Functions | |
| :--- | :--- |
| [`framed`](#framed-1) | the record at `at` of the table `r` spans, whose `size` bytes start at the reader's offset zero |
| [`length_of`](#length_of) | the length field of `rec`, past the escape where its length takes one |
| [`pointer_at`](#pointer_at) | the pointer of encoding `e` at the reader, for `address`-byte addresses |
| [`aimed`](#aimed) | the address a place-relative pointer `p` names, the table's own address `base` counted from where it lies |
| [`cie`](#cie-1) | what the CIE `rec` of the table `t` states, for `address`-byte addresses |
| [`fde`](#fde-1) | what the FDE `rec` of the table `t`, which reads the CIE `c`, states for `address`-byte addresses |
| [`cie_at`](#cie_at) | the CIE at `offset` among `cies`, in table order, nil for none |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `LENGTH_LIMIT` | `u64` | `0xffff_fff0` | the largest length four bytes state, the rest being reserved for the escape |

## Types

### Record

```mach
pub rec Record {
    start: u64;
    id:    u64;
    end:   u64;
    cie:   opt[u64];
}
```

the framing of one record, every offset counted from the table's start

| Field | Type | |
| :--- | :--- | :--- |
| `start` | `u64` | the offset of its length |
| `id` | `u64` | the offset of its id |
| `end` | `u64` | the offset past its last byte |
| `cie` | `opt[u64]` | for an FDE, the offset of the CIE it names, none for a CIE |

### Length

```mach
pub rec Length {
    at:    u64;
    bytes: u8;
    value: u64;
}
```

the field that states a record's length

| Field | Type | |
| :--- | :--- | :--- |
| `at` | `u64` | its offset in the table |
| `bytes` | `u8` | how many bytes it takes |
| `value` | `u64` | the bytes the record runs past it |

### Framed

```mach
pub tag Framed: u8 {
    broken;
    ended;
    record: Record;
}
```

what lies at an offset of a table

| Case | Payload | |
| :--- | :--- | :--- |
| `broken` |  | no record frames there: a length shorter than its id, a record past the table's end, or an FDE naming a CIE before the table's start |
| `ended` |  | a zero length, which ends the table |
| `record` | `Record` | a record |

### Pointer

```mach
pub rec Pointer {
    at:       u64;
    encoding: Encoding;
    size:     u8;
    value:    u64;
}
```

a pointer field of a record

| Field | Type | |
| :--- | :--- | :--- |
| `at` | `u64` | its offset in the table |
| `encoding` | `Encoding` | how it is stored |
| `size` | `u8` | how many bytes it takes |
| `value` | `u64` | the bits it holds, sign-extended for a signed format |

### Cie

```mach
pub rec Cie {
    record:      Record;
    augmented:   bool;
    fde:         Encoding;
    lsda:        opt[Encoding];
    personality: opt[Pointer];
    code_align:  u64;
    data_align:  i64;
    column:      u64;
    rules:       u64;
    signal:      bool;
    keyed:       bool;
}
```

what a CIE states that its FDEs read

| Field | Type | |
| :--- | :--- | :--- |
| `record` | `Record` | its framing |
| `augmented` | `bool` | its augmentation starts with `z`, so each FDE states how long its own augmentation data runs |
| `fde` | `Encoding` | the encoding of its FDEs' function addresses |
| `lsda` | `opt[Encoding]` | the encoding of its FDEs' language data, none when they state none |
| `personality` | `opt[Pointer]` | its personality routine, none for none |
| `code_align` | `u64` | its code alignment factor |
| `data_align` | `i64` | its data alignment factor |
| `column` | `u64` | its return address column |
| `rules` | `u64` | the offset of its instructions |
| `signal` | `bool` | its frames are signal handlers' |
| `keyed` | `bool` | it states a frame's return address is signed with the B key or that its stack is tagged, which `B` and `G` name |

### Fde

```mach
pub rec Fde {
    record:   Record;
    begin:    Pointer;
    range:    u64;
    range_at: u64;
    lsda:     opt[Pointer];
    rules:    u64;
}
```

what an FDE states

| Field | Type | |
| :--- | :--- | :--- |
| `record` | `Record` | its framing |
| `begin` | `Pointer` | the start of its function |
| `range` | `u64` | how many bytes its function runs |
| `range_at` | `u64` | the offset of the field that says so |
| `lsda` | `opt[Pointer]` | its language data, none when its CIE states none |
| `rules` | `u64` | the offset of its instructions |

## Functions

### framed

```mach
pub fun framed(r: *Reader, at: u64, size: u64) res[Framed, Fail]
```

the record at `at` of the table `r` spans, whose `size` bytes start at the
reader's offset zero

### length_of

```mach
pub fun length_of(rec: Record) Length
```

the length field of `rec`, past the escape where its length takes one

### pointer_at

```mach
pub fun pointer_at(r: *Reader, e: Encoding, address: u8) res[Pointer, Fail]
```

the pointer of encoding `e` at the reader, for `address`-byte addresses. an
aligned pointer starts at the next multiple of an address, which an offset
in the table states as well as the field's own address does, as the table
aligns at least to an address

### aimed

```mach
pub fun aimed(p: Pointer, base: u64) u64
```

the address a place-relative pointer `p` names, the table's own address
`base` counted from where it lies

### cie

```mach
pub fun cie(t: *Reader, rec: Record, address: u8) res[Cie, Fail]
```

what the CIE `rec` of the table `t` states, for `address`-byte addresses.
an augmentation that does not start with `z` and states any datum, or a
letter no unwinder defines, is refused, since the data it states has no
known length

### fde

```mach
pub fun fde(t: *Reader, rec: Record, c: *Cie, address: u8) res[Fde, Fail]
```

what the FDE `rec` of the table `t`, which reads the CIE `c`, states for
`address`-byte addresses

### cie_at

```mach
pub fun cie_at(cies: *Vector[Cie], offset: u64) *Cie
```

the CIE at `offset` among `cies`, in table order, nil for none

