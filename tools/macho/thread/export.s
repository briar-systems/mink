# an exported thread-local variable nothing in the object refers to, as a
# compiler writes `__thread int counter = 7;`: its value in the template, and
# its name on its descriptor
	.section __DATA,__thread_data,thread_local_regular
	.p2align 2
_counter$tlv$init:
	.long 7

	.section __DATA,__thread_vars,thread_local_variables
	.globl _counter
_counter:
	.quad __tlv_bootstrap
	.quad 0
	.quad _counter$tlv$init
	.subsections_via_symbols
