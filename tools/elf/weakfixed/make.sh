#!/bin/sh
# make the input the weak reference test reads: fixed.o, an object that takes
# the address of two weak names nothing defines, as -fno-pie code does.
#
# run by hand from anywhere: sh tools/elf/weakfixed/make.sh. the build never
# runs this. needs GNU binutils for x86-64.
set -e
cd "$(dirname "$0")"
as --64 fixed.s -o fixed.o
