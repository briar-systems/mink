# functions of equal code whose language specific data and call frame records
# name where the code ends, as relaxation moves it: first and third unwind
# alike, second names other data
	.macro catches name, byte
	.section .gcc_except_table.\name,"a",@progbits
.Ldata_\name:
	.byte 255, 155, 0, \byte
	.word .Lend_\name-.Lbegin_\name
	.word .Ltype-.
	.section .text.\name,"ax",@progbits
	.p2align 1
	.type \name, @function
\name:
	.cfi_startproc
	.cfi_personality 0x1b, personality
	.cfi_lsda 0x1b, .Ldata_\name
.Lbegin_\name:
	call personality
	ret
.Lend_\name:
	.cfi_endproc
	.size \name, .-\name
	.endm

	catches first, 1
	catches second, 2
	catches third, 1

	.section .rodata.type,"a",@progbits
.Ltype:
	.word 7

	.section .text.start,"ax",@progbits
	.p2align 1
	.globl _start
_start:
	call first
	call second
	call third
	ret

	.globl personality
personality:
	li a0, 0
	ret
	.section .note.GNU-stack,"",@progbits
