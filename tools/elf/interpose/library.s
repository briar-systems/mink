# two equal functions another image may preempt apart, and a hidden caller of
# each, equal but for the one it calls
	.section .text.foo,"ax",@progbits
	.globl foo
foo:
	movl $1, %eax
	retq

	.section .text.bar,"ax",@progbits
	.globl bar
bar:
	movl $1, %eax
	retq

	.section .text.via_foo,"ax",@progbits
	.globl via_foo
	.hidden via_foo
via_foo:
	callq foo@PLT
	addl $10, %eax
	retq

	.section .text.via_bar,"ax",@progbits
	.globl via_bar
	.hidden via_bar
via_bar:
	callq bar@PLT
	addl $10, %eax
	retq

	.section .text.use,"ax",@progbits
	.globl use
use:
	callq via_foo
	callq via_bar
	retq
	.section .note.GNU-stack,"",@progbits
