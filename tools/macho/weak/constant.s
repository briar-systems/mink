# the address of an exported weak definition in data the loader cannot write
	.section __TEXT,__text,regular,pure_instructions
	.globl _start
_start:
	movq _pointer(%rip), %rax
	retq
	.section __TEXT,__const
	.p2align 3
_pointer:
	.quad _shared
	.section __DATA,__data
	.globl _shared
	.weak_definition _shared
	.p2align 3
_shared:
	.quad 1
	.subsections_via_symbols
