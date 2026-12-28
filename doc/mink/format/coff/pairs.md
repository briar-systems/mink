[mink](../../README.md) / [format](../README.md) / [coff](README.md) / **pairs**

# mink.format.coff.pairs

the (COFF, architecture) pairs: what COFF states for each machine it names,
which the COFF registration lists

a record's row key is its type, written back as it is. a COFF record always
holds a symbol table index, so no pair has a symbol reference for a record
that names no target: a row whose record holds its addend in the symbol
field, as the AMD64 PAIR does, is the one form a nameless record takes. an
x86 C symbol carries a leading underscore, which the other machines leave
off. no pair states a thread-local layout, as an image reaches its
thread-local block through the TLS directory and an index. gas marks code and
data in an AArch64 object as it does in ELF's, and clang does not.

Source: [`src/format/coff/pairs.mach`](../../../../src/format/coff/pairs.mach)

| Functions | |
| :--- | :--- |
| [`of`](#of) | the pair of `a` |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `COUNT` | `usize` | `4` |  |
| `PAIRS` | `[COUNT]Pair` | `[COUNT]Pair{...}` |  |

## Functions

### of

```mach
pub fun of(a: *Arch) res[*Pair, Fail]
```

the pair of `a`

