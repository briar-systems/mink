# the first part of .init and of .fini, which run on into the parts b.s holds,
# and a program that walks the functions of the section named walk
	.section .init,"ax",@progbits
	.globl _init
_init:
	subq $8, %rsp

	.section .fini,"ax",@progbits
	.globl _fini
_fini:
	subq $8, %rsp

	.section walk,"ax",@progbits
	movl $1, %eax
	retq

	.section .text._start,"ax",@progbits
	.globl _start
_start:
	callq _init
	leaq __start_walk(%rip), %rax
	leaq __stop_walk(%rip), %rcx
	callq _fini
	retq
	.section .note.GNU-stack,"",@progbits
