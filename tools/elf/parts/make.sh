#!/bin/sh
# make the inputs the tests of code read where it lies: a.o and b.o each hold
# a part of .init and of .fini and a function of the section named walk, the
# parts equal bytes to each other, which a.o runs through or walks.
#
# run by hand from anywhere: sh tools/elf/parts/make.sh. the build never runs
# this. needs clang.
set -e
cd "$(dirname "$0")"
for f in a b; do
    clang --target=x86_64-linux-gnu -c $f.s -o $f.o
done
