# the function the entry calls, with call frame records of its own
	.section __TEXT,__text,regular,pure_instructions
	.globl _other
_other:
	xorl %eax, %eax
	retq
L_other_end:

	.section __TEXT,__eh_frame,coalesced,no_toc+strip_static_syms+live_support
	.p2align 3
Lcie:
	.long Lcie_end - Lcie_id
Lcie_id:
	.long 0
	.byte 1
	.asciz "zR"
	.byte 1, 0x78, 16, 1, 0x10
	.byte 0x0c, 7, 8, 0x90, 1
	.byte 0, 0
Lcie_end:
Lfde:
	.long Lfde_end - Lfde_id
Lfde_id:
	.long Lfde_id - Lcie
Lbegin:
	.quad _other - Lbegin
	.quad L_other_end - _other
	.byte 0
	.byte 0, 0, 0
Lfde_end:
	.subsections_via_symbols
