# a pointer to the image's own handle, as a compiler passes __cxa_atexit
	.section __TEXT,__text,regular,pure_instructions
	.globl _start
_start:
	movq _handle(%rip), %rax
	retq
	.section __DATA,__data
	.globl _handle
	.p2align 3
_handle:
	.quad ___dso_handle
	.subsections_via_symbols
