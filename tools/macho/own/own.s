# two segments of the object's own, each with bytes and zero fill, their
# sections interleaved
	.section __TEXT,__text,regular,pure_instructions
	.globl _start
	.p2align 2
_start:
	ret
	.section __FIRST,__held
	.p2align 3
	.quad _start
	.section __SECOND,__held
	.p2align 3
	.quad 2
	.zerofill __FIRST,__zero,_first,64,3
	.zerofill __SECOND,__zero,_second,64,3
	.data
	.p2align 3
	.quad _first, _second
	.zerofill __DATA,__bss,_plain,64,3
