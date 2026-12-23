.section .text,"ax",@progbits
.globl _start
.p2align 4
_start:
    call aligned
    call wider
    ret
