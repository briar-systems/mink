	.globl cb_run, cb_offered
	.weak cb_weak
	.type cb_run, @function
cb_run:
	call cb_strong@PLT
	call cb_offered@PLT
	call cb_version@PLT
	call cb_pulled@PLT
	mov cb_weak@GOTPCREL(%rip), %rax
	ret
	.type cb_offered, @function
cb_offered:
	ret
