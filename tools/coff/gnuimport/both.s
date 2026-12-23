# calls into two libraries through their address slots
	.text
	.globl start
start:
	subq $40, %rsp
	movl $20, %ecx
	movl $22, %edx
	callq *__imp_vendor_add(%rip)
	movl %eax, %ecx
	callq *__imp_ExitProcess(%rip)
	int3
