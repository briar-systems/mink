# the names a C runtime starts and ends a program by, as pairs of words
	.text
	.globl _start
	.type _start, @function
_start:
	ret
	.section .init_array,"aw",@init_array
	.quad _start
	.quad _start
	.data
	.ascii "bounds: "
	.quad __init_array_start
	.quad __init_array_end
	.quad __fini_array_start
	.quad __fini_array_end
	.quad __ehdr_start
	.quad __dso_handle
	.weak _DYNAMIC
	.quad _DYNAMIC
	.section .note.GNU-stack,"",@progbits
