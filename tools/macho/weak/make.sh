#!/bin/sh
# make the inputs the weak definition tests read: weak.c for a system whose
# loader binds through chained fixups, and for one it binds through opcodes.
#
# run by hand from anywhere: sh tools/macho/weak/make.sh. the build never runs
# this. needs clang.
set -e
cd "$(dirname "$0")"
clang --target=arm64-apple-macos13 -O1 -c weak.c -o arm64.o
clang --target=x86_64-apple-macos11 -O1 -c weak.c -o x86_64.o
