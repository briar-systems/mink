# the address of a weak name nothing defines, and of one defined here
	.text
	.globl _start
	.type _start, @function
_start:
	adrp x0, nothing
	add x0, x0, :lo12:nothing
	adrp x1, _start
	add x1, x1, :lo12:_start
	ret
	.weak nothing
	.section .note.GNU-stack,"",@progbits
