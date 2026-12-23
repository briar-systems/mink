[mink](../../README.md) / [catalog](../README.md) / **arch**

# mink.catalog.arch

the architecture catalog

one row per architecture, and the only place mink names one. formats and
the linker read a row through its codes and capabilities and never compare
an architecture against a constant. a new architecture is a new row in its
family's file under arch, its ABI traits are trait rows of its family, and
arch/list enumerates the rows.

two machines are separate rows when a format codes them differently and a
default link refuses to mix them, as riscv32 and riscv32e are.

The directory's root module is [`mink.catalog.arch`](../arch.md).

| Module | |
| :--- | :--- |
| [`aarch64`](aarch64.md) | the 64-bit Arm architecture, its arm64e row and the trait axes its ELF property notes and its Mach-O cpusubtype state |
| [`list`](list.md) | every architecture of the catalog, and the lookups that read them |
| [`riscv`](riscv.md) | the RISC-V architectures and the trait axes their attributes state |
| [`spirv`](spirv.md) | the SPIR-V architecture, whose modules hold no addresses, and the trait axes a module states: the version of the specification it is written to, its addressing model, its memory model and the byte order of its words |
| [`wasm`](wasm.md) | the WebAssembly architectures, told apart by the index type of their memories |
| [`x86`](x86.md) | the x86 architectures, x86_64 and its 32-bit ancestor, and the trait axes their ELF property notes state |

