[mink](../../README.md) / [format](../README.md) / [spirv](README.md) / **rules**

# mink.format.spirv.rules

the facts a SPIR-V module states of itself

a module states its generator, each capability and each extension it
declares as a fact. the extension link-once linkage needs, like the Linkage
capability, serves only a module that keeps its linkage.

Source: [`src/format/spirv/rules.mach`](../../../../src/format/spirv/rules.mach)

| Functions | |
| :--- | :--- |
| [`is_linkage_extension`](#is_linkage_extension) | whether `name` names the extension link-once linkage needs |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `GENERATOR` | `u32` | `1` | the facts a module states of itself, by key |
| `CAPABILITY` | `u32` | `2` |  |
| `EXTENSION` | `u32` | `3` |  |
| `LINKAGE_EXTENSION` | `str` | `"SPV_KHR_linkonce_odr"` | the extension a LinkOnceODR linkage decoration needs |

## Functions

### is_linkage_extension

```mach
pub fun is_linkage_extension(name: Bytes) bool
```

whether `name` names the extension link-once linkage needs

