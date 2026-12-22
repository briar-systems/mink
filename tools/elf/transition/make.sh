#!/bin/sh
# make the inputs the ELF thread-local transition tests read: descriptor.o and
# tiny.o hold aarch64 descriptor accesses with and without a transition, and
# split.o and large.o x86-64 local dynamic ones.
#
# run by hand from anywhere: sh tools/elf/transition/make.sh. the build never
# runs this. needs llvm-mc.
set -e
cd "$(dirname "$0")"
for name in descriptor tiny; do
    llvm-mc --filetype=obj --triple=aarch64-linux-gnu $name.s -o $name.o
done
for name in split large; do
    llvm-mc --filetype=obj --triple=x86_64-linux-gnu $name.s -o $name.o
done
