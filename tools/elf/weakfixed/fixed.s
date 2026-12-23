.text
.globl _start
.type _start, @function
_start:
    movl $nothing, %eax
    movl $function, %ecx
    call function@PLT
    ret
.weak nothing
.weak function
.type function, @function
.section .note.GNU-stack,"",@progbits
