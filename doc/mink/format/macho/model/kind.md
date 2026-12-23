[mink](../../../README.md) / [format](../../README.md) / [macho](../README.md) / [model](README.md) / **kind**

# mink.format.macho.model.kind

the kind of file a thin Mach-O model is

one row per filetype, looked up by code. a row states its kind, or the flag
that chooses between two, as MH_PIE makes an executable one its loader may
place at any address. MH_FVMLIB, a fixed virtual memory library no
toolchain has built since the 1990s, has no row and is refused.

Source: [`src/format/macho/model/kind.mach`](../../../../../src/format/macho/model/kind.mach)

| Functions | |
| :--- | :--- |
| [`of`](#of) | the kind of a model, from the filetype and flags of its header |
| [`of_type`](#of_type) | the kind of a file of the filetype `filetype` and the header flags `flags` |

---

## Functions

### of

```mach
pub fun of(m: *MachO) res[*Kind, Fail]
```

the kind of a model, from the filetype and flags of its header

| Parameter | |
| :--- | :--- |
| `m` | the model |
| **returns** | the kind, or a failure when no kind of file has the filetype |

### of_type

```mach
pub fun of_type(filetype: u32, flags: u32) res[*Kind, Fail]
```

the kind of a file of the filetype `filetype` and the header flags `flags`

