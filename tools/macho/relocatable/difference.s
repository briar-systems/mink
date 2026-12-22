# a difference whose subtracting side is named by its section, having no
# symbol before it
.section __TEXT,__const
Ltab:
 .long _x-Ltab
.data
.globl _x
_x:
 .long 7
.subsections_via_symbols
