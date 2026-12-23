# a function with a frame, a leaf of two instructions with no unwind record,
# and the entry after it, whose record states a frame of no bytes
	.section __TEXT,__text,regular,pure_instructions
	.globl _framed
	.p2align 2
_framed:
	.cfi_startproc
	stp x29, x30, [sp, #-16]!
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	mov x29, sp
	ldp x29, x30, [sp], #16
	ret
	.cfi_endproc
	.globl _bare
	.p2align 2
_bare:
	mov x0, #0
	ret
	.globl _start
	.p2align 2
_start:
	.cfi_startproc
	ret
	.cfi_endproc
	.subsections_via_symbols
