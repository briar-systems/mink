	.section __TEXT,__text,regular,pure_instructions
	.globl _main
_main:
	ret
	.section __TEXT,__gcc_except_tab
	.long 0x11223344
	.comm _narrow,8,3
.subsections_via_symbols
