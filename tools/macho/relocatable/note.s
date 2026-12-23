# a mink note, the last relocated section, after a debug information section
# whose offset into the abbreviations has no relocation
.section __TEXT,__text,regular,pure_instructions
.globl _f
_f:
 nop
 ret
.section __DWARF,__debug_abbrev,regular,debug
 .byte 1, 0x11, 0, 0, 0, 0
.section __DWARF,__debug_info,regular,debug
 .long 8
 .short 5
 .byte 1, 8
 .long 0
 .byte 1
.section __MINK,__ct,regular,debug
 .long 1
 .long 1
 .long 0
 .quad _f
 .quad _f+2
.subsections_via_symbols
