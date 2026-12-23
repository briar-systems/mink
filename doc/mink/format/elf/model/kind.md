[mink](../../../README.md) / [format](../../README.md) / [elf](../README.md) / [model](README.md) / **kind**

# mink.format.elf.model.kind

the kind of file an ELF model is

one row per e_type, looked up by code. a row states its kind, or that the
dynamic entries decide it, as for ET_DYN: one whose DT_FLAGS_1 has DF_1_PIE
is a PIE, one with no entry point is a shared object, and one with an entry
point and no DF_1_PIE is both, as libc and the dynamic loader are. an ET_DYN
with an entry point whose dynamic entries are not held is refused, as
whether it is a PIE cannot be told. ET_NONE and the OS and processor ranges
have no row and are refused.

Source: [`src/format/elf/model/kind.mach`](../../../../../src/format/elf/model/kind.mach)

| Functions | |
| :--- | :--- |
| [`of`](#of) | the kind of file `m` is, by its e_type and, for ET_DYN, its dynamic entries and entry point |

---

## Functions

### of

```mach
pub fun of(m: *Elf) res[*Kind, Fail]
```

the kind of file `m` is, by its e_type and, for ET_DYN, its dynamic entries
and entry point

| Parameter | |
| :--- | :--- |
| `m` | the model |
| **returns** | the kind, or a refusal when no row holds the e_type or an ET_DYN with an entry point has dynamic entries the model does not hold |

