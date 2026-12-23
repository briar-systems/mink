[mink](../../README.md) / [catalog](../README.md) / [arch](README.md) / **wasm**

# mink.catalog.arch.wasm

the WebAssembly architectures, told apart by the index type of their
memories

Source: [`src/catalog/arch/wasm.mach`](../../../../src/catalog/arch/wasm.mach)

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `WASM32_CODES` | `[WASM32_CODE_COUNT]Code` | `[WASM32_CODE_COUNT]Code{...}` |  |
| `WASM64_CODES` | `[WASM64_CODE_COUNT]Code` | `[WASM64_CODE_COUNT]Code{...}` |  |
| `WASM_FEATURES` | `Axis` | `Axis{...}` | the target features the code uses or disallows, each its mark and name |
| `WASM32_BASIC` | `Abi` | `Abi{...}` |  |
| `WASM64_BASIC` | `Abi` | `Abi{...}` |  |
| `WASM_FAMILY` | `Family` | `Family{...}` |  |
| `WASM32` | `Arch` | `Arch{...}` | a linear memory has no pages an image is aligned to, and its index type is a fact of each memory of the module |
| `WASM64` | `Arch` | `Arch{...}` |  |

