#!/bin/sh
# make the inputs the RISC-V global pointer tests read: small.o, an object that
# loads gp and holds small data, and none.o, one that holds none.
#
# run by hand from anywhere: sh tools/elf/globalpointer/make.sh. the build
# never runs this. needs llvm-mc.
set -e
cd "$(dirname "$0")"
for name in small none; do
    llvm-mc --filetype=obj --triple=riscv64-linux-gnu --mattr=+d --target-abi=lp64d $name.s -o $name.o
done
