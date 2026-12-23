# a data segment
	.section .data.aligned,"",@
	.globl aligned
	.p2align 4
aligned:
	.int64 1
	.size aligned, 8
