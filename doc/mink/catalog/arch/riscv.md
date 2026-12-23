[mink](../../README.md) / [catalog](../README.md) / [arch](README.md) / **riscv**

# mink.catalog.arch.riscv

the RISC-V architectures and the trait axes their attributes state

Source: [`src/catalog/arch/riscv.mach`](../../../../src/catalog/arch/riscv.mach)

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `RV64_CODES` | `[RV64_CODE_COUNT]Code` | `[RV64_CODE_COUNT]Code{...}` |  |
| `RV32_CODES` | `[RV32_CODE_COUNT]Code` | `[RV32_CODE_COUNT]Code{...}` |  |
| `RV64E_CODES` | `[RV64E_CODE_COUNT]Code` | `[RV64E_CODE_COUNT]Code{...}` |  |
| `RV32E_CODES` | `[RV32E_CODE_COUNT]Code` | `[RV32E_CODE_COUNT]Code{...}` |  |
| `RISCV_SOFT` | `Choice` | `Choice{...}` | the RISC-V psABI calling convention for floating point arguments |
| `RISCV_SINGLE` | `Choice` | `Choice{...}` |  |
| `RISCV_DOUBLE` | `Choice` | `Choice{...}` |  |
| `RISCV_QUAD` | `Choice` | `Choice{...}` |  |
| `RISCV_FLOAT_ABI` | `Axis` | `Axis{...}` |  |
| `RISCV_RVC` | `Axis` | `Axis{...}` | the code holds compressed instructions, as any stretch of it may, so it is the union of every view the code was written under |
| `RISCV_RVE` | `Axis` | `Axis{...}` | the code is for the embedded base, sixteen integer registers |
| `RISCV_TSO` | `Axis` | `Axis{...}` | the code assumes total store ordering |
| `RISCV_GRAMMAR` | `Grammar` | `Grammar{...}` |  |
| `RISCV_EXTENSIONS` | `Merge` | `Merge.extensions{...}` | ISA strings merge over the grammar |
| `RISCV_ARCH` | `Axis` | `Axis{...}` | the ISA string the code is for, as Tag_RISCV_arch states it |
| `RISCV_STACK_ALIGN` | `Axis` | `Axis{...}` | the alignment the code keeps the stack at, in bytes |
| `RISCV_UNALIGNED_ACCESS` | `Axis` | `Axis{...}` | the code makes unaligned memory accesses |
| `RISCV_PRIV_SPEC` | `Axis` | `Axis{...}` | the privileged specification version the code was built for, kept when every input states the same and dropped otherwise, as inputs that disagree state no one version the image was built for |
| `RISCV_PRIV_SPEC_MINOR` | `Axis` | `Axis{...}` |  |
| `RISCV_PRIV_SPEC_REVISION` | `Axis` | `Axis{...}` |  |
| `RISCV_ATOMIC_A6C` | `Choice` | `Choice{...}` | the atomics ABI the code uses, as Tag_RISCV_atomic_abi states it |
| `RISCV_ATOMIC_A7` | `Choice` | `Choice{...}` |  |
| `RISCV_ATOMIC_A6S` | `Choice` | `Choice{...}` |  |
| `RISCV_ATOMIC_UNKNOWN` | `Choice` | `Choice{...}` |  |
| `RISCV_ATOMIC_ABI` | `Axis` | `Axis{...}` |  |
| `RISCV_X3_GP` | `Choice` | `Choice{...}` | what the code uses x3 for, as Tag_RISCV_x3_reg_usage states it: a fixed register of unknown purpose, the global pointer, the shadow stack pointer or a temporary |
| `RISCV_X3_SHADOW_STACK` | `Choice` | `Choice{...}` |  |
| `RISCV_X3_TEMPORARY` | `Choice` | `Choice{...}` |  |
| `RISCV_X3_FIXED` | `Choice` | `Choice{...}` |  |
| `RISCV_X3_REG_USAGE` | `Axis` | `Axis{...}` |  |
| `RISCV_CFI_LP_UNLABELED` | `Axis` | `Axis{...}` | the code marks indirect branch targets with unlabeled landing pads, keeps a shadow stack, and marks them with function signature labels |
| `RISCV_CFI_SS` | `Axis` | `Axis{...}` |  |
| `RISCV_CFI_LP_FUNC_SIG` | `Axis` | `Axis{...}` |  |
| `RISCV_MEDLOW` | `CodeModel` | `CodeModel{...}` | the psABI's code models mirl carries: medlow reaches the 2 GiB about address zero, what lui and addi form through R_RISCV_HI20 and R_RISCV_LO12_I, which at xlen 32 is every address, and medany the 2 GiB about the code |
| `RISCV_MEDANY` | `CodeModel` | `CodeModel{...}` |  |
| `RISCV_ILP32` | `Abi` | `Abi{...}` |  |
| `RISCV_ILP32F` | `Abi` | `Abi{...}` |  |
| `RISCV_ILP32D` | `Abi` | `Abi{...}` |  |
| `RISCV_ILP32E` | `Abi` | `Abi{...}` |  |
| `RISCV_LP64` | `Abi` | `Abi{...}` |  |
| `RISCV_LP64F` | `Abi` | `Abi{...}` |  |
| `RISCV_LP64D` | `Abi` | `Abi{...}` |  |
| `RISCV_DEFAULT_ABI` | `Derivation` | `Derivation{...}` |  |
| `RISCV_FAMILY` | `Family` | `Family{...}` |  |
| `RISCV64` | `Arch` | `Arch{...}` |  |
| `RISCV32` | `Arch` | `Arch{...}` |  |
| `RISCV64E` | `Arch` | `Arch{...}` | the embedded bases, sixteen integer registers, machines of their own |
| `RISCV32E` | `Arch` | `Arch{...}` |  |

