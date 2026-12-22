#!/bin/sh
# make the input the thread-local debug information test reads: debug.o, a
# riscv64 object whose debug information names two thread-local variables.
#
# run by hand from anywhere: sh tools/elf/variables/make.sh. the build never
# runs this. needs llvm-mc.
set -e
cd "$(dirname "$0")"
llvm-mc --filetype=obj --triple=riscv64-linux-gnu --mattr=+d --target-abi=lp64d debug.s -o debug.o
