# two functions of equal code whose language specific data differ, a third
# whose data equals the first's, and the personality that reads them
	.macro function name, data
	.globl \name
	.private_extern \name
\name:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, \data
	pushq %rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq %rsp, %rbp
	.cfi_def_cfa_register %rbp
	popq %rbp
	retq
	.cfi_endproc
	.endm

	.section __TEXT,__text,regular,pure_instructions
	.globl _start
_start:
	callq _first
	callq _second
	callq _third
	retq
	function _first, Lfirst
	function _second, Lsecond
	function _third, Lfirst
	.globl ___gxx_personality_v0
___gxx_personality_v0:
	xorl %eax, %eax
	retq

	.section __TEXT,__gcc_except_tab
	.p2align 2
Lfirst:
	.byte 255, 155, 0, 1
Lsecond:
	.byte 255, 155, 0, 2
	.subsections_via_symbols
