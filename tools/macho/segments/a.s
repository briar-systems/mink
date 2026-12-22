# the entry, whose call frame records end 4 bytes short of the alignment of
# the section that holds them, beside data the loader writes, data, zero fill
# and debug information
	.section __TEXT,__text,regular,pure_instructions
	.globl _start
_start:
	callq _other
	movq _table(%rip), %rax
	retq
L_start_end:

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
	.quad _start - Lbegin
	.quad L_start_end - _start
	.byte 0
	.byte 0, 0, 0
Lfde_end:

	.section __DATA_CONST,__const
	.p2align 3
_table:
	.quad _word

	.section __DATA,__data
	.p2align 3
_word:
	.quad _zeros

	.zerofill __DATA,__bss,_zeros,64,3

	.section __DWARF,__debug_info,regular,debug
	.long 0x11223344
	.subsections_via_symbols
