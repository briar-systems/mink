# an absolute 16-bit reference to a function an executable lays past 64 KiB
	.text
	.globl	_start
_start:
	ret
	.data
	.short	_start
