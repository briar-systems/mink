# a data section and a common symbol
	.section .aligned,"aw",@progbits
	.balign 16
	.quad 1
	.comm shared,8,16
	.section .note.GNU-stack,"",@progbits
