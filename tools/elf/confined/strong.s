.globl _start
.type _start, @function
_start:
    call answer@PLT
.hidden answer
.section .note.GNU-stack,"",@progbits
