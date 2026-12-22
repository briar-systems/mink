# an x86-64 local dynamic access whose lea and call are apart, so no
# transition rewrites it and its offsets stay offsets in the module's block
	.text
	.globl _start
_start:
	leaq x@tlsld(%rip), %rdi
	nop
	call __tls_get_addr@PLT
	movl x@dtpoff(%rax), %edi
	ret
	.globl __tls_get_addr
__tls_get_addr:
	ret
	.section .tbss,"awT",@nobits
	.zero 4
x:
	.zero 4
