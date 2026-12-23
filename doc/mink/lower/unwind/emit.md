[mink](../../README.md) / [lower](../README.md) / [unwind](README.md) / **emit**

# mink.lower.unwind.emit

what an unwind form writes for one function and how it relocates it

a form writes a function's unwind data into the object's unwind data
section and names, per region of the function, what the region's function
table entry points at: unwind data at an offset of that section, or unwind
data packed into the entry itself. every address it writes is an image
relative one, relocated by the target's image relative kind, and an address
in the function's code is named as the function table's anchor names it.

Source: [`src/lower/unwind/emit.mach`](../../../../src/lower/unwind/emit.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Unwind`](#unwind) | `tag` | what a function table entry points at |
| [`Region`](#region) | `rec` | a stretch of a function one function table entry covers, from `begin` up to `end`, both relative to the function's start |
| [`Out`](#out) | `rec` | o:        the object out:      the record the relocations are added to xdata:    the unwind data section's bytes section:  the id the unwind data section has in `out` rva:      the image relative kind code:     the section of the function start:    the offset in it where the function starts function: the function's symbol anchor:   what an address in the function's code is relocated from regions:  the regions the form names, in ascending order |

| Functions | |
| :--- | :--- |
| [`rva`](#rva) | a four byte image relative address of `target` plus `addend`, written to `s`, the bytes of the added section `sec` |
| [`code`](#code) | what an address `at` bytes into the function is relocated from |
| [`code_rva`](#code_rva) | the address `at` bytes into the function, written to the unwind data |
| [`symbol_rva`](#symbol_rva) | the address of the symbol `y` plus `addend`, written to the unwind data |
| [`xdata_rva`](#xdata_rva) | the address of offset `at` of the unwind data, written to the unwind data |
| [`region`](#region-1) | name the region from `begin` up to `end` pointing at `u` |
| [`here`](#here) | the bytes of the unwind data written so far, the offset the next is at |
| [`align`](#align) | the unwind data padded to four bytes, where every record starts |
| [`regions`](#regions) | the number of regions named so far |

---

## Types

### Unwind

```mach
pub tag Unwind: u8 {
    xdata:  u64;
    packed: u32;
}
```

what a function table entry points at

| Case | Payload | |
| :--- | :--- | :--- |
| `xdata` | `u64` | unwind data at this offset of the unwind data section |
| `packed` | `u32` | unwind data packed into the entry's unwind word, its flag bits set |

### Region

```mach
pub rec Region {
    begin:  u64;
    end:    u64;
    unwind: Unwind;
}
```

a stretch of a function one function table entry covers, from `begin` up
to `end`, both relative to the function's start

### Out

```mach
pub rec Out {
    o:        *Object;
    out:      *Lowered;
    xdata:    *Sink;
    section:  Id[Added];
    rva:      *Kind;
    code:     Id[Section];
    start:    u64;
    function: Id[Symbol];
    anchor:   Anchor;
    regions:  *Vector[Region];
}
```

o:        the object
out:      the record the relocations are added to
xdata:    the unwind data section's bytes
section:  the id the unwind data section has in `out`
rva:      the image relative kind
code:     the section of the function
start:    the offset in it where the function starts
function: the function's symbol
anchor:   what an address in the function's code is relocated from
regions:  the regions the form names, in ascending order

## Functions

### rva

```mach
pub fun rva(low: *Lowered, sec: Id[Added], s: *Sink, kind: *Kind, target: Aim, addend: i64) err[Fail]
```

a four byte image relative address of `target` plus `addend`, written to
`s`, the bytes of the added section `sec`

### code

```mach
pub fun code(c: *Out, at: u64) res[Aimed, Fail]
```

what an address `at` bytes into the function is relocated from

### code_rva

```mach
pub fun code_rva(c: *Out, at: u64) err[Fail]
```

the address `at` bytes into the function, written to the unwind data

### symbol_rva

```mach
pub fun symbol_rva(c: *Out, y: Id[Symbol], addend: i64) err[Fail]
```

the address of the symbol `y` plus `addend`, written to the unwind data

### xdata_rva

```mach
pub fun xdata_rva(c: *Out, at: u64) err[Fail]
```

the address of offset `at` of the unwind data, written to the unwind data

### region

```mach
pub fun region(c: *Out, begin: u64, end: u64, u: Unwind) err[Fail]
```

name the region from `begin` up to `end` pointing at `u`

### here

```mach
pub fun here(c: *Out) u64
```

the bytes of the unwind data written so far, the offset the next is at

### align

```mach
pub fun align(c: *Out) err[Fail]
```

the unwind data padded to four bytes, where every record starts

### regions

```mach
pub fun regions(c: *Out) usize
```

the number of regions named so far

