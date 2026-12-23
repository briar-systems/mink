# two requirements, both heads first, the second's entry between the two of
# the first
	.section .gnu.version_r,"a",@0x6ffffffe
	.balign 4
.Lneed0:
	.short 1, 2
	.long 1, .Lentry0 - .Lneed0, .Lneed1 - .Lneed0
.Lneed1:
	.short 1, 1
	.long 2, .Lentry2 - .Lneed1, 0
.Lentry0:
	.long 0x10
	.short 0, 2
	.long 3, .Lentry1 - .Lentry0
.Lentry2:
	.long 0x12
	.short 0, 4
	.long 5, 0
.Lentry1:
	.long 0x11
	.short 0, 3
	.long 4, 0

# two definitions, both heads first, their names after them
	.section .gnu.version_d,"a",@0x6ffffffd
	.balign 4
.Ldef0:
	.short 1, 1, 1, 1
	.long 0x20, .Lname0 - .Ldef0, .Ldef1 - .Ldef0
.Ldef1:
	.short 1, 0, 2, 1
	.long 0x21, .Lname1 - .Ldef1, 0
.Lname0:
	.long 6, 0
.Lname1:
	.long 7, 0

# a requirement whose entry is the requirement itself, which no chain orders
	.section .looped,"a",@0x6ffffffe
	.balign 4
	.short 1, 1
	.long 1, 0, 0

# two definitions that share the one entry naming both, as a library named as
# the version it defines holds them
	.section .shared,"a",@0x6ffffffd
	.balign 4
.Lbase:
	.short 1, 1, 1, 1
	.long 0x30, .Lboth - .Lbase, .Lonly - .Lbase
.Lonly:
	.short 1, 0, 2, 1
	.long 0x30, .Lboth - .Lonly, 0
.Lboth:
	.long 8, 0
