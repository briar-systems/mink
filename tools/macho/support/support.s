# atoms of live support sections, in an order where the first lives only through
# the second: a pointer to a live support atom, one to a variable the entry uses,
# and one to a variable nothing else refers to
	.section __TEXT,__text,regular,pure_instructions
	.globl _start
	.p2align 2
_start:
	adrp x0, _used@PAGE
	ldr w0, [x0, _used@PAGEOFF]
	ret
	.section __DATA,__data
	.p2align 3
_used:
	.quad 1
_unused:
	.quad 2
	.section __DATA,__chain,regular,live_support
	.p2align 3
_through:
	.quad _pointer
	.section __DATA,__live,regular,live_support
	.p2align 3
_pointer:
	.quad _used
_dropped:
	.quad _unused
	.subsections_via_symbols
