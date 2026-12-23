	.text
	.globl	_start
	.type	_start, @function
_start:
	call	chosen
	hlt
	.size	_start, .-_start

	.type	resolver, @function
resolver:
	leaq	_start(%rip), %rax
	ret
	.size	resolver, .-resolver

	.globl	chosen
	.type	chosen, @gnu_indirect_function
	.set	chosen, resolver

	.section	.sframe, "a", @0x6ffffff4
	.byte	0xe2, 0xde, 3, 0
