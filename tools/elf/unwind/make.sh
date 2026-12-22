#!/bin/sh
# make the input the test of folding across unwind records reads: catch.o
# holds five functions of equal code in sections of their own, two of which
# unwind alike.
#
# run by hand from anywhere: sh tools/elf/unwind/make.sh. the build never runs
# this. needs clang.
set -e
cd "$(dirname "$0")"
clang --target=x86_64-linux-gnu -c catch.s -o catch.o
