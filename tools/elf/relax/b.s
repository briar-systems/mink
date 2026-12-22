.section .text,"ax",@progbits
.globl aligned
.p2align 4
aligned:
    lui a0, 0x5a6b7
    ret
