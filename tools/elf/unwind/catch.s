# functions of equal code that unwind apart: first and third name equal
# language specific data, each its own, second names other data, and plain and
# framed name none and differ in their call frame instructions alone
	.macro begin name
	.section .text.\name,"ax",@progbits
	.type \name, @function
\name:
	.cfi_startproc
	.endm

	.macro end name
	movl $7, %eax
	retq
	.cfi_endproc
	.size \name, .-\name
	.endm

	.macro catches name, byte
	.section .gcc_except_table.\name,"a",@progbits
.Ldata_\name:
	.byte 255, 155, 0, \byte
	begin \name
	.cfi_personality 0x1b, personality
	.cfi_lsda 0x1b, .Ldata_\name
	end \name
	.endm

	catches first, 1
	catches second, 2
	catches third, 1

	begin plain
	end plain

	begin framed
	.cfi_escape 0x2e, 0x10
	end framed

	.section .text.start,"ax",@progbits
	.globl _start
_start:
	callq first
	callq second
	callq third
	callq plain
	callq framed
	retq

	.globl personality
personality:
	xorl %eax, %eax
	retq
	.section .note.GNU-stack,"",@progbits
