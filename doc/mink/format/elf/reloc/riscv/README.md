[mink](../../../../README.md) / [format](../../../README.md) / [elf](../../README.md) / [reloc](../README.md) / **riscv**

# mink.format.elf.reloc.riscv

the relocations of the RISC-V ELF psABI

one table serves RV32 and RV64: no reading row differs by class, the loader
kinds having no fields, so each set is the whole array, and only the writing
row of a bound GOT slot takes the class's address width.
the kinds only this pair states are its kinds module's, and a relaxation is
a rewrite to the kind of the form it relaxes to.

The directory's root module is [`mink.format.elf.reloc.riscv`](../riscv.md).

| Module | |
| :--- | :--- |
| [`kinds`](kinds.md) | the relocation kinds only the RISC-V ELF pair states |

