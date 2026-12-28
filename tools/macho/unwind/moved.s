# three functions and the call frame records an assembler is given for them as
# data, each pointer a difference: _dead, which nothing refers to and whose
# record comes first, _leaf, whose function and language specific data count
# from the table's start, and _start, whose record starts at a label of its own,
# as old GCC wrote it, so the distance back to its CIE is a difference between
# two atoms of the table
	.macro function name, count
	.globl \name
	.p2align 2
\name:
	.rept \count
	nop
	.endr
	ret
Lend\name:
	.endm

	.macro record name, data
	.set Lsize\name, Ldone\name - Lbody\name
	.long Lsize\name
Lbody\name:
	.long Lbody\name - Ltable
	.quad \name - .
	.set Lrange\name, Lend\name - \name
	.quad Lrange\name
	.uleb128 8
	.quad \data
	.p2align 3
Ldone\name:
	.endm

	.section __TEXT,__text,regular,pure_instructions
	function _dead, 1
	function _leaf, 2
	.globl _start
	.p2align 2
_start:
	bl _leaf
	ret
Lend_start:

	.section __TEXT,__gcc_except_tab
	.p2align 2
Ldata:
	.long 0

	.section __TEXT,__eh_frame,coalesced,no_toc+strip_static_syms+live_support
Ltable:
	.set Lcie, Lciedone - Lciebody
	.long Lcie
Lciebody:
	.long 0
	.byte 1
	.asciz "zLR"
	.uleb128 1
	.sleb128 -8
	.uleb128 30
	.uleb128 2
	.byte 0x10
	.byte 0x10
	.byte 0xc
	.uleb128 31
	.uleb128 0
	.p2align 3
Lciedone:
	record _dead, 0
	record _leaf, "Ldata - ."
_start.eh:
	record _start, 0
	.subsections_via_symbols
