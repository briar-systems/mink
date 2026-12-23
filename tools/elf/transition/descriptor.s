# aarch64 descriptor accesses of a definition of the image: by name and of the
# module base a local dynamic access counts from, each with a transition
	.text
	.globl _start
_start:
	adrp x0, :tlsdesc:v
	ldr x1, [x0, :tlsdesc_lo12:v]
	add x0, x0, :tlsdesc_lo12:v
	.tlsdesccall v
	blr x1
	adrp x0, :tlsdesc:_TLS_MODULE_BASE_
	ldr x1, [x0, :tlsdesc_lo12:_TLS_MODULE_BASE_]
	add x0, x0, :tlsdesc_lo12:_TLS_MODULE_BASE_
	.tlsdesccall _TLS_MODULE_BASE_
	blr x1
	ret
	.section .tbss,"awT",@nobits
	.globl v
	.type v, @tls_object
	.size v, 4
v:
	.zero 4
