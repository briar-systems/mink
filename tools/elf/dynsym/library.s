# a library that defines two versions of foo and calls the default one by its
# plain name, and refers to a function, a function it may do without and a
# thread-local variable that nothing defines
	.text
	.globl v1_foo
	.type v1_foo, @function
v1_foo:
	movl $1, %eax
	retq
	.size v1_foo, .-v1_foo
	.symver v1_foo, foo@V1, remove

	.globl v2_foo
	.type v2_foo, @function
v2_foo:
	movl $2, %eax
	retq
	.size v2_foo, .-v2_foo
	.symver v2_foo, foo@@V2, remove

	.globl use
	.type use, @function
use:
	pushq %rbx
	callq foo@PLT
	callq host@PLT
	movq maybe@GOTPCREL(%rip), %rax
	movq tv@gottpoff(%rip), %rax
	popq %rbx
	retq
	.size use, .-use

	.weak maybe
	.type tv, @tls_object
	.section .note.GNU-stack,"",@progbits
