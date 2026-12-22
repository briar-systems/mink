#!/bin/sh
# make the inputs the weak definition tests read: weak.c for a system whose
# loader binds through chained fixups, and for one it binds through opcodes.
# constant.o holds the address of a weak definition in read-only data.
#
# run by hand from anywhere: sh tools/macho/weak/make.sh. the build never runs
# this. needs clang and llvm-mc.
set -e
cd "$(dirname "$0")"
clang --target=arm64-apple-macos13 -O1 -c weak.c -o arm64.o
clang --target=x86_64-apple-macos11 -O1 -c weak.c -o x86_64.o
llvm-mc --filetype=obj --triple=x86_64-apple-macos11 constant.s -o constant.o
