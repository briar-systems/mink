	.text
	.globl	start
start:
	call	a_hello
	call	a_long
	call	a_scale
	call	b_hello
	call	b_long
	call	b_scale
	ret
	.globl	c_world
c_world:
	leaq	.rodata.str1.1+6(%rip), %rax
	ret
	.section	.rodata.str1.1,"aMS",@progbits,1
	.asciz	"hello world"
