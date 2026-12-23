# the x86-64 large code model's local dynamic access with its offset in a
# doubleword, a thread pointer offset held as data, and debugging information
# holding an offset in the thread-local block
	.text
	.globl _start
_start:
	leaq x@tlsld(%rip), %rdi
	movabsq $__tls_get_addr@pltoff, %rax
	addq %rbx, %rax
	call *%rax
	movabsq $x@dtpoff, %rcx
	ret
	.quad x@tpoff
	.globl __tls_get_addr
__tls_get_addr:
	ret
	.section .debug_offsets,"",@progbits
	.ascii "offset: "
	.quad x@dtpoff
	.section .tbss,"awT",@nobits
	.zero 4
x:
	.zero 4
