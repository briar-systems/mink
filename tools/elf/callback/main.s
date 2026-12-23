# an executable that calls into the library and defines what the library
# binds to it: a strong and a weak reference, a name the library offers too,
# one it refers to at another library's version, and one it never names
	.globl _start, cb_strong, cb_weak, cb_offered, cb_version, cb_quiet
	.type _start, @function
_start:
	call cb_run@PLT
	mov $60, %eax
	xor %edi, %edi
	syscall
	.type cb_strong, @function
cb_strong:
	ret
	.type cb_weak, @function
cb_weak:
	ret
	.type cb_offered, @function
cb_offered:
	ret
	.type cb_version, @function
cb_version:
	ret
	.type cb_quiet, @function
cb_quiet:
	ret
