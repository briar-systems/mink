.section .text,"ax",@progbits
.globl _start
_start:
.rept 48
    call _start
    nop
.p2align 5
.endr
    lui a0, 0x5a6b7
    ret
