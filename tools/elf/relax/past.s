.section .text,"ax",@progbits
.globl _start
_start:
    ret
    .reloc ., R_RISCV_ALIGN, 0x7fffffffffffffff
    nop
