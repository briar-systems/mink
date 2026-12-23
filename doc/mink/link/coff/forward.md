[mink](../../README.md) / [link](../README.md) / [coff](README.md) / **forward**

# mink.link.coff.forward

the fast-forward sequences of an ARM64EC image

every exported native function, and a native entry point, is entered through
a fast-forward sequence among the x64 code, which the export table and the
entry point name instead of the function ("fast-forward sequences"). this
holds which functions are entered through one and the place of each among the
sequences.

Source: [`src/link/coff/forward.mach`](../../../../src/link/coff/forward.mach)

Uses types from [`mink.link.reserve`](../reserve.md).

| Type | | |
| :--- | :--- | :--- |
| [`Forwards`](#forwards) | `rec` | the native functions an emulated caller enters through a fast-forward sequence |

| Functions | |
| :--- | :--- |
| [`forwards_init`](#forwards_init) | no forwards yet, held by `a` |
| [`forwards_dnit`](#forwards_dnit) | give back what `f` holds |
| [`forwards_add`](#forwards_add) | append `v` unless `out` holds it |
| [`forward_index`](#forward_index) | the index among `forwards` of the sequence that enters the native function at `address`, none where no sequence enters it |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `FAST_FORWARDS` | `mink.link.reserve.Measure` | `reserve.Measure{...}` | the fast-forward sequences, one per native function an emulated caller enters through one, measured from the laid out image |
| `FORWARD_SIZE` | `u64` | `16` | a fast-forward sequence takes sixteen bytes |

## Types

### Forwards

```mach
pub rec Forwards {
    list:  Vector[u64];
    index: std.collections.map.Map[u64, u32];
}
```

the native functions an emulated caller enters through a fast-forward
sequence

| Field | Type | |
| :--- | :--- | :--- |
| `list` | `Vector[u64]` | their addresses, in the order of the sequences |
| `index` | `std.collections.map.Map[u64, u32]` | per address, its place in `list` |

## Functions

### forwards_init

```mach
pub fun forwards_init(a: *std.allocator.Allocator) Forwards
```

no forwards yet, held by `a`

| Parameter | |
| :--- | :--- |
| `a` | the allocator, borrowed |
| **returns** | an empty set |

### forwards_dnit

```mach
pub fun forwards_dnit(f: *Forwards) err[Fail]
```

give back what `f` holds

| Parameter | |
| :--- | :--- |
| `f` | the forwards |
| **returns** | nothing, or the first failure releasing them |

### forwards_add

```mach
pub fun forwards_add(out: *Forwards, v: u64) err[Fail]
```

append `v` unless `out` holds it

| Parameter | |
| :--- | :--- |
| `out` | the set |
| `v` | a native function's address |
| **returns** | nothing, or why it was not added |

### forward_index

```mach
pub fun forward_index(forwards: *Forwards, address: u64) opt[usize]
```

the index among `forwards` of the sequence that enters the native function
at `address`, none where no sequence enters it

| Parameter | |
| :--- | :--- |
| `forwards` | the set |
| `address` | a native function's address |
| **returns** | its place among the sequences |

