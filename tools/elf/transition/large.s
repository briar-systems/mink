# the x86-64 large code model's local dynamic access
	.text
	.globl _start
_start:
	leaq x@tlsld(%rip), %rdi
	movabsq $__tls_get_addr@pltoff, %rax
	addq %rbx, %rax
	call *%rax
	movl x@dtpoff(%rax), %edi
	ret
	.globl __tls_get_addr
__tls_get_addr:
	ret
	.section .tbss,"awT",@nobits
	.zero 4
x:
	.zero 4
