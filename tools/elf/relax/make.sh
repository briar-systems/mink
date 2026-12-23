#!/bin/sh
# make the inputs the relaxation tests read: a.o calls aligned and wider, which
# b.o and c.o define at alignments of 16 and 32 bytes, each object's code
# marked for relaxation. b.o holds an alignment of 8 bytes past a call as well.
# the ones ending in 4 hold no compressed instruction. past.o states a padding
# longer than its section, and many.o holds 48 paddings, each behind a call.
#
# run by hand from anywhere: sh tools/elf/relax/make.sh. the build never runs
# this. needs llvm-mc.
set -e
cd "$(dirname "$0")"
for s in a b c; do
    llvm-mc -triple=riscv64 -mattr=+m,+a,+f,+d,+c,+relax -target-abi=lp64d -filetype=obj "$s.s" -o "$s.o"
    llvm-mc -triple=riscv64 -mattr=+m,+a,+f,+d,+relax -target-abi=lp64d -filetype=obj "$s.s" -o "$s"4.o
done
llvm-mc -triple=riscv64 -mattr=+m,+a,+f,+d,+c,+relax -target-abi=lp64d -filetype=obj past.s -o past.o
llvm-mc -triple=riscv64 -mattr=+m,+a,+f,+d,+c,+relax -target-abi=lp64d -filetype=obj many.s -o many.o
