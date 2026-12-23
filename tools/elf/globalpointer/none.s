# startup code that loads gp in an image with no small data
	.text
	.globl _start
	.type _start, @function
_start:
	.option push
	.option norelax
1:	auipc gp, %pcrel_hi(__global_pointer$)
	addi gp, gp, %pcrel_lo(1b)
	.option pop
	ret
	.data
	.ascii "bounds: "
	.dword __global_pointer$
	.section .note.GNU-stack,"",@progbits
