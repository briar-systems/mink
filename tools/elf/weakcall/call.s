# PC-relative references to a weak name nothing defines
	.text
	.globl _start
	.type _start, @function
_start:
	bl nothing
	b nothing
	adr x0, nothing
	ldr w1, nothing
	cbz x0, nothing
	ret
	.weak nothing
	.section .note.GNU-stack,"",@progbits
