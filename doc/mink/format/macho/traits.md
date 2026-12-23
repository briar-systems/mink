[mink](../../README.md) / [format](../README.md) / [macho](README.md) / **traits**

# mink.format.macho.traits

the Mach-O encoding of trait axes

one row per encoding Mach-O has of a trait axis, keyed by the axis row of the
trait catalog, giving the cpusubtype capability bits that hold its value. a
flag is set when its bits are, and a number is its bits shifted down to the
lowest bit of the mask. the reader states every row of its architecture's
axes and clears their bits, so a bit a row maps is never also kept raw, and
the writer encodes an object's traits through the same rows. Mach-O holds
traits in its header alone, never in a section, and an assembler names none.

Source: [`src/format/macho/traits.mach`](../../../../src/format/macho/traits.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Row`](#row) | `rec` | encoding: the trait axis and whether an object must state it mask:     the capability bits that hold its value |

| Functions | |
| :--- | :--- |
| [`mapped`](#mapped) | the capability bits the rows of the axes of `a` map |
| [`decode`](#decode) | state on `o` what the capability bits `caps` hold on each axis of its architecture a row encodes, returning the bits no row maps |
| [`encode`](#encode) | the capability bits that encode the traits `ts`, refused for a trait of an axis Mach-O does not encode and a value its bits cannot hold |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `ROW_COUNT` | `usize` | `3` | the rows and their encodings, both ascending by axis name, so the encodings' index is the row's |
| `ENCODINGS` | `[ROW_COUNT]*Encoding` | `[ROW_COUNT]*Encoding{...}` | the generic part of each row, which the codec lists |
| `CODEC` | `TraitCodec` | `TraitCodec{...}` | the codec of the Mach-O CPU subtype traits |

## Types

### Row

```mach
pub rec Row {
    encoding: Encoding;
    mask:     *Constant;
}
```

encoding: the trait axis and whether an object must state it
mask:     the capability bits that hold its value

## Functions

### mapped

```mach
pub fun mapped(a: *Arch) u32
```

the capability bits the rows of the axes of `a` map

### decode

```mach
pub fun decode(o: *Object, caps: u32) res[u32, Fail]
```

state on `o` what the capability bits `caps` hold on each axis of its
architecture a row encodes, returning the bits no row maps

### encode

```mach
pub fun encode(ts: *Vector[Trait]) res[u32, Fail]
```

the capability bits that encode the traits `ts`, refused for a trait of an
axis Mach-O does not encode and a value its bits cannot hold

