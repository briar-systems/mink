[mink](../../../README.md) / [format](../../README.md) / [coff](../README.md) / [model](README.md) / **bridging**

# mink.format.coff.model.bridging

the pairing of an ARM64EC thunk map type word with the bridge role it
states. the word is a COFF fact, so the neutral role rows do not carry it
and every COFF reader and writer of .hybmp$x pairs through this table

Source: [`src/format/coff/model/bridging.mach`](../../../../../src/format/coff/model/bridging.mach)

Uses types from [`mink.format.coff.model.tables`](tables.md), [`mink.model.bridge`](../../../model/bridge.md).

| Type | | |
| :--- | :--- | :--- |
| [`Bridging`](#bridging) | `rec` | one thunk map type word and the bridge role it states |

| Functions | |
| :--- | :--- |
| [`role_of`](#role_of) | the bridge role a thunk map type word states |
| [`code_of`](#code_of) | the thunk map type word that states a bridge role |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `BRIDGING_COUNT` | `usize` | `3` |  |
| `BRIDGINGS` | `[BRIDGING_COUNT]Bridging` | `[BRIDGING_COUNT]Bridging{...}` |  |

## Types

### Bridging

```mach
pub rec Bridging {
    code: *mink.format.coff.model.tables.Constant;
    role: *mink.model.bridge.Role;
}
```

one thunk map type word and the bridge role it states

| Field | Type | |
| :--- | :--- | :--- |
| `code` | `*mink.format.coff.model.tables.Constant` | the type word as the COFF constant table names it |
| `role` | `*mink.model.bridge.Role` | the neutral bridge role |

## Functions

### role_of

```mach
pub fun role_of(code: u32) opt[*mink.model.bridge.Role]
```

the bridge role a thunk map type word states

| Parameter | |
| :--- | :--- |
| `code` | the type word as read from .hybmp$x |
| **returns** | the role, none for a word no pairing names |

### code_of

```mach
pub fun code_of(r: *mink.model.bridge.Role) opt[u32]
```

the thunk map type word that states a bridge role

| Parameter | |
| :--- | :--- |
| `r` | the neutral bridge role |
| **returns** | the type word, none for a role no pairing names |

