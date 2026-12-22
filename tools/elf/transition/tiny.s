# the tiny code model's descriptor access, which has no transition
	.text
	.globl _start
_start:
	.reloc ., R_AARCH64_TLSDESC_LD_PREL19, v
	ldr x1, .
	.reloc ., R_AARCH64_TLSDESC_ADR_PREL21, v
	adr x0, .
	.reloc ., R_AARCH64_TLSDESC_CALL, v
	blr x1
	ret
	.section .tbss,"awT",@nobits
	.globl v
	.type v, @tls_object
	.size v, 4
v:
	.zero 4
