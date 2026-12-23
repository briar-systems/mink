[mink](../../README.md) / [catalog](../README.md) / [arch](README.md) / **aarch64**

# mink.catalog.arch.aarch64

the 64-bit Arm architecture, its arm64e row and the trait axes its ELF
property notes and its Mach-O cpusubtype state

Source: [`src/catalog/arch/aarch64.mach`](../../../../src/catalog/arch/aarch64.mach)

Uses types from [`mink.catalog.code`](../code.md).

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `AARCH64_CODES` | `[AARCH64_CODE_COUNT]Code` | `[AARCH64_CODE_COUNT]Code{...}` |  |
| `ARM64E_CODES` | `[ARM64E_CODE_COUNT]Code` | `[ARM64E_CODE_COUNT]Code{...}` |  |
| `ARM64EC_CODES` | `[ARM64EC_CODE_COUNT]Code` | `[ARM64EC_CODE_COUNT]Code{...}` |  |
| `ARM64X_CODES` | `[ARM64X_CODE_COUNT]Code` | `[ARM64X_CODE_COUNT]Code{...}` |  |
| `AARCH64_BTI` | `Axis` | `Axis{...}` | every indirect branch target is marked, so branch target identification can be enforced |
| `AARCH64_PAC` | `Axis` | `Axis{...}` | return addresses are signed with pointer authentication |
| `AARCH64_GCS` | `Axis` | `Axis{...}` | the code keeps a guarded control stack of return addresses |
| `AARCH64_PAUTH_PLATFORM` | `Axis` | `Axis{...}` | the platform whose pointer authentication ABI the code follows, and the version of that ABI, which the platform defines |
| `AARCH64_PAUTH_VERSION` | `Axis` | `Axis{...}` |  |
| `AARCH64_PTRAUTH_ABI_VERSION` | `Axis` | `Axis{...}` | the arm64e pointer authentication ABI an object follows, which Mach-O carries in the cpusubtype: the ABI version, 0 to 15, whether the code follows the kernel ABI rather than the user one, and whether the version is meant at all |
| `AARCH64_PTRAUTH_KERNEL_ABI` | `Axis` | `Axis{...}` |  |
| `AARCH64_PTRAUTH_VERSIONED` | `Axis` | `Axis{...}` |  |
| `AARCH64_SMALL` | `CodeModel` | `CodeModel{...}` | aaelf64's small code model, which reaches within 4 GiB of the code |
| `AARCH64_SMALL_MODELS` | `mink.catalog.code.Offered` | `code.Offered{...}` |  |
| `AARCH64_AAPCS64` | `Abi` | `Abi{...}` |  |
| `AARCH64_DARWINPCS` | `Abi` | `Abi{...}` |  |
| `AARCH64_AAPCS64WIN` | `Abi` | `Abi{...}` |  |
| `ARM64E_DARWINPCS` | `Abi` | `Abi{...}` |  |
| `ARM64EC_ARM64EC` | `Abi` | `Abi{...}` |  |
| `AARCH64_FAMILY` | `Family` | `Family{...}` |  |
| `AARCH64` | `Arch` | `Arch{...}` | a 4 KiB base page, and 64 KiB, the largest translation granule, as the largest page an image is aligned to |
| `ARM64E` | `Arch` | `Arch{...}` | the arm64e row: AArch64 with pointer authentication, which Mach-O alone names |
| `ARM64EC` | `Arch` | `Arch{...}` | the arm64 instruction set under the ARM64EC ABI, its pages and registers the arm64 row's |
| `ARM64X` | `Hybrid` | `Hybrid{...}` |  |

