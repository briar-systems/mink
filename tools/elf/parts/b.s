# the last part of .init and of .fini, of the same bytes, and another function
# of the section named walk, of the bytes of the one a.s holds
	.section .init,"ax",@progbits
	addq $8, %rsp
	retq

	.section .fini,"ax",@progbits
	addq $8, %rsp
	retq

	.section walk,"ax",@progbits
	movl $1, %eax
	retq
	.section .note.GNU-stack,"",@progbits
