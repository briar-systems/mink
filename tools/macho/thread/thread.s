	.section __TEXT,__text,regular,pure_instructions
	.globl _main
_main:
	movq _tv@TLVP(%rip), %rdi
	xorl %eax, %eax
	ret
	.section __DATA,__thread_data,thread_local_regular
_tv$tlv$init:
	.long 5
	.section __DATA,__thread_vars,thread_local_variables
	.globl _tv
Ltarget:
_tv:
	.quad __tlv_bootstrap
	.quad 0
	.quad _tv$tlv$init
	.section __DWARF,__debug_info,regular,debug
Ldescriptor:
	.quad _tv
Lbysection:
	.quad Ltarget
