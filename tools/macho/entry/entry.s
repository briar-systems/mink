# a function nothing refers to, then one that runs on into an alternate entry in
# its middle
	.section __TEXT,__text,regular,pure_instructions
	.globl _start
	.p2align 2
_start:
	bl _whole
	ret
	.globl _dead
	.p2align 2
_dead:
	nop
	ret
	.globl _whole
	.p2align 2
_whole:
	mov w0, #1
	.globl _entry
	.alt_entry _entry
_entry:
	add w0, w0, #41
	ret
	.subsections_via_symbols
