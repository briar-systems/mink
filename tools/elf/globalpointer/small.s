# startup code that loads gp, small data, and the addresses of both as words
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
	.section .sdata,"aw",@progbits
	.balign 8
small:
	.dword 1
	.section .sdata.other,"aw",@progbits
	.dword 2
	.section .srodata.first,"a",@progbits
	.balign 8
fixed:
	.dword 3
	.section .srodata.second,"a",@progbits
	.dword 4
	.data
	.ascii "bounds: "
	.dword __global_pointer$
	.dword small
	.dword fixed
	.section .note.GNU-stack,"",@progbits
