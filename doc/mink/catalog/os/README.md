[mink](../../README.md) / [catalog](../README.md) / **os**

# mink.catalog.os

the system catalog

a system is a row of loader facts, an environment one of its ABIs or
runtimes, such as linux's gnu or darwin's macos, and a host what a system,
under an environment, says for one architecture it runs. code reads what a
row declares, never which system it is. a host names its default calling
convention by its psABI row of the architecture catalog, and how a
convention passes values and lays out data is mirl's. each system's rows are
in their own file under os, and os/list enumerates them.

The directory's root module is [`mink.catalog.os`](../os.md).

| Module | |
| :--- | :--- |
| [`darwin`](darwin.md) | darwin, the Mach-O system of macOS |
| [`freestanding`](freestanding.md) | freestanding, an image no loader maps |
| [`linux`](linux.md) | linux, the ELF system of the glibc psABIs |
| [`list`](list.md) | every operating system of the catalog, and the lookups that read them |
| [`spirv`](spirv.md) | vulkan and opencl, the systems of SPIR-V modules |
| [`uefi`](uefi.md) | uefi, the PE/COFF applications a UEFI firmware loads |
| [`wasi`](wasi.md) | wasi, the WebAssembly system interface |
| [`windows`](windows.md) | windows, the PE/COFF system |

