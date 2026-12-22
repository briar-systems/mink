# debug information that names two thread-local variables
	.text
	.globl _start
	.type _start, @function
_start:
	ret
	.section .tdata,"awT",@progbits
	.balign 4
	.globl first, second
	.type first, @object
first:
	.word 1
	.size first, 4
	.type second, @object
second:
	.word 2
	.size second, 4
	.section .debug_loc,"",@progbits
	.ascii "bounds: "
	.dword first
	.dword second
	.dword second+2
	.section .note.GNU-stack,"",@progbits
