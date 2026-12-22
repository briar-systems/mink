.globl _start
.type _start, @function
_start:
    movq answer@GOTPCREL(%rip), %rax
    leaq place(%rip), %rcx
    ret
.weak answer
.hidden answer
.data
.balign 8
place:
    .quad answer
.section .note.GNU-stack,"",@progbits
