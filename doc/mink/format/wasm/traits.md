[mink](../../README.md) / [format](../README.md) / [wasm](README.md) / **traits**

# mink.format.wasm.traits

the WebAssembly encoding of trait axes

wasm states one axis, the target features, in the `target_features` custom
section (WebAssembly tool conventions, Linking). the reader raises the
section to the object's trait and the writer writes it back, so a producer
states the features as a trait and never as section bytes, and an assembler
names no attribute for them.

Source: [`src/format/wasm/traits.mach`](../../../../src/format/wasm/traits.mach)

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `CODEC` | `TraitCodec` | `TraitCodec{...}` | the codec of the wasm target features |

