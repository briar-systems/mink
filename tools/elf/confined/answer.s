.globl answer
.type answer, @function
answer:
    movl $0x5a6b7c8d, %eax
    ret
.section .note.GNU-stack,"",@progbits
