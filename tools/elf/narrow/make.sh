#!/bin/sh
# make the input the narrow relocation test reads: far16.o holds an
# R_X86_64_16 against _start, which a linux-x86_64 executable lays past
# 64 KiB, so its value does not fit the field.
#
# run by hand from anywhere: sh tools/elf/narrow/make.sh. the build never
# runs this. needs clang.
set -e
cd "$(dirname "$0")"
clang --target=x86_64-linux-gnu -c far16.s -o far16.o
