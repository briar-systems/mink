#!/bin/sh
# make the input the Mach-O conversion tests read: a.o holds an entry, plain
# data in __TEXT and a common block aligned to 8 bytes, whose alignment bits
# share the descriptor field of its symbol with the alternate entry flag.
#
# run by hand from anywhere: sh tools/macho/common/make.sh. the build never
# runs this. needs llvm-mc.
set -e
cd "$(dirname "$0")"
llvm-mc --filetype=obj --triple=x86_64-apple-macos11 a.s -o a.o
