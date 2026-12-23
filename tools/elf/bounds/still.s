# a library the loader relocates nothing of
	.text
	.globl still
	.type still, @function
still:
	ret
	.section .note.GNU-stack,"",@progbits
