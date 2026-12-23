[mink](../../README.md) / [lower](../README.md) / [unwind](README.md) / **anchor**

# mink.lower.unwind.anchor

what a relocation of unwind data names for a place in a function's code

one rule for every unwind table on every format: a table's row states
whether a place in its function's fixed code is named by the function's
own symbol or by the symbol of the function's section, as the format's
assembler names it, the place's distance from that symbol in the addend.
no symbol is made for the place itself. over code the linker may resize
a place has no fixed distance from either, so an encoder that writes
distances there names a label of its own at it, which the linker moves
with the code.

Source: [`src/lower/unwind/anchor.mach`](../../../../src/lower/unwind/anchor.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Anchor`](#anchor) | `tag` | section:  the symbol of the function's section, the place's offset in it           the addend, as llvm-mc names a place it holds a temporary label at function: the function's own symbol, the place's distance from it the           addend, as llvm-mc names a place a Mach-O difference reaches |
| [`Aimed`](#aimed) | `rec` | target: what the relocation computes from addend: what it adds to it |

| Functions | |
| :--- | :--- |
| [`of`](#of) | what `a` names for the place `p` in the fixed code of the function `function` of `o` |

---

## Types

### Anchor

```mach
pub tag Anchor: u8 {
    section;
    function;
}
```

section:  the symbol of the function's section, the place's offset in it
          the addend, as llvm-mc names a place it holds a temporary label at
function: the function's own symbol, the place's distance from it the
          addend, as llvm-mc names a place a Mach-O difference reaches

### Aimed

```mach
pub rec Aimed {
    target: Aim;
    addend: i64;
}
```

target: what the relocation computes from
addend: what it adds to it

## Functions

### of

```mach
pub fun of(o: *Object, a: Anchor, function: Id[Symbol], p: Place) res[Aimed, Fail]
```

what `a` names for the place `p` in the fixed code of the function
`function` of `o`. refused as malformed for a function defined in no
section or in another than `p`'s, and as overflow for a distance an addend
does not hold

