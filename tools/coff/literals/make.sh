#!/bin/sh
# make the ELF objects the COFF merged literal tests read: a.o and b.o name
# their strings and a constant by local labels, as clang does, and c.o names
# a string inside another by its section symbol and an addend, and enters
# the link calling every function of a.o and b.o.
#
# run by hand from anywhere: sh tools/coff/literals/make.sh. the build never
# runs this. needs clang, llvm-mc and llvm-objcopy.
set -e
cd "$(dirname "$0")"
for f in a b; do
	clang --target=x86_64-linux-gnu -O1 -fpic -fno-asynchronous-unwind-tables -fno-ident -fno-addrsig -c $f.c -o $f.o
done
llvm-mc -triple x86_64-linux-gnu -filetype=obj c.s -o c.o
for f in a b c; do
	llvm-objcopy --remove-section=.note.GNU-stack $f.o
done
