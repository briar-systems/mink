.build_version macos, 11, 0
.text
.globl _main
_main:
 bl _foo
 bl _bar
 mov w0, #0
 ret
.subsections_via_symbols
