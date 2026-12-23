[mink](../README.md) / [base](README.md) / **checked**

# mink.base.checked

checked arithmetic over the counts, sizes and offsets an input declares

every declared quantity is untrusted, so every sum and product over them
goes through these, and an overflow is a failure at `at`.

Source: [`src/base/checked.mach`](../../../src/base/checked.mach)

| Functions | |
| :--- | :--- |
| [`add`](#add) | the sum of two untrusted quantities |
| [`sub`](#sub) | the difference of two untrusted quantities |
| [`mul`](#mul) | the product of two untrusted quantities |
| [`align_up`](#align_up) | `v` rounded up to `align`, a power of two |
| [`to_usize`](#to_usize) | `v` as a host size |

---

## Functions

### add

```mach
pub fun add(at: Location, a: u64, b: u64) res[u64, Fail]
```

the sum of two untrusted quantities

| Parameter | |
| :--- | :--- |
| `at` | where the quantities were read, placed on the failure |
| `a` | the first addend |
| `b` | the second addend |
| **returns** | the sum, or an overflow failure at `at` when it exceeds 64 bits |

### sub

```mach
pub fun sub(at: Location, a: u64, b: u64) res[u64, Fail]
```

the difference of two untrusted quantities

| Parameter | |
| :--- | :--- |
| `at` | where the quantities were read, placed on the failure |
| `a` | the minuend |
| `b` | the subtrahend |
| **returns** | `a - b`, or an overflow failure at `at` when `b` exceeds `a` |

### mul

```mach
pub fun mul(at: Location, a: u64, b: u64) res[u64, Fail]
```

the product of two untrusted quantities

| Parameter | |
| :--- | :--- |
| `at` | where the quantities were read, placed on the failure |
| `a` | the first factor |
| `b` | the second factor |
| **returns** | the product, or an overflow failure at `at` when it exceeds 64 bits |

### align_up

```mach
pub fun align_up(at: Location, v: u64, align: u64) res[u64, Fail]
```

`v` rounded up to `align`, a power of two. an alignment that is not one is
malformed input

### to_usize

```mach
pub fun to_usize(at: Location, v: u64) res[usize, Fail]
```

`v` as a host size

