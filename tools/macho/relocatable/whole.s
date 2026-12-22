# no subsections flag: _f falls through into _g
.text
.globl _f
_f:
 nop
.globl _g
_g:
 ret
