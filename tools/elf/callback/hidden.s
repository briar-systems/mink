# an executable that hides the one definition its library refers to
	.globl _start, cb_hidden
	.hidden cb_hidden
	.type _start, @function
_start:
	call hide_run@PLT
	mov $60, %eax
	xor %edi, %edi
	syscall
	.type cb_hidden, @function
cb_hidden:
	ret
