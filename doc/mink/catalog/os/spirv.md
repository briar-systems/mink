[mink](../../README.md) / [catalog](../README.md) / [os](README.md) / **spirv**

# mink.catalog.os.spirv

vulkan and opencl, the systems of SPIR-V modules

Source: [`src/catalog/os/spirv.mach`](../../../../src/catalog/os/spirv.mach)

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `VULKAN_1_0` | `Env` | `Env{...}` | the vulkan versions, named as the compiler spells them |
| `VULKAN_1_1` | `Env` | `Env{...}` |  |
| `VULKAN_1_2` | `Env` | `Env{...}` |  |
| `VULKAN_1_3` | `Env` | `Env{...}` |  |
| `ZERO_INITIALIZED_WORKGROUP` | `Fact` | `Fact{...}` | what a vulkan version guarantees of every module that no spir-v name states, as its feature enables no capability |
| `LOCAL_SIZE_ID` | `Fact` | `Fact{...}` |  |
| `RELAXED_BLOCK_LAYOUT` | `Fact` | `Fact{...}` |  |
| `UNIFORM_STANDARD_LAYOUT` | `Fact` | `Fact{...}` |  |
| `MAINTENANCE8` | `Fact` | `Fact{...}` | held by no environment: vulkan leaves each feature optional in every version, so every vulkan host offers it and a target whose device enables it declares it by name (`mink.catalog.target.Narrowing.facts`) |
| `SCALAR_BLOCK_LAYOUT` | `Fact` | `Fact{...}` |  |
| `VULKAN` | `System` | `System{...}` |  |
| `OPENCL` | `System` | `System{...}` |  |

