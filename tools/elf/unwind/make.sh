#!/bin/sh
# make the inputs the tests of folding across unwind records read: catch.o
# holds five functions of equal code in sections of their own, two of which
# unwind alike, and ends.o three for riscv64, whose unwind records name where
# their code ends by relocation.
#
# run by hand from anywhere: sh tools/elf/unwind/make.sh. the build never runs
# this. needs clang.
set -e
cd "$(dirname "$0")"
clang --target=x86_64-linux-gnu -c catch.s -o catch.o
clang --target=riscv64-linux-gnu -march=rv64gc -c ends.s -o ends.o
