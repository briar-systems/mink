.text
.globl _start
.type _start, @function
_start:
    leaq end(%rip), %rax
    leaq edata(%rip), %rcx
    leaq __bss_start(%rip), %rdx
    leaq __executable_start(%rip), %rsi
    leaq _etext(%rip), %rdi
    ret
.section .note.GNU-stack,"",@progbits
