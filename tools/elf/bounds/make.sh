#!/bin/sh
# make the input the common linker symbol test reads: bounds.o, an object that
# refers to the names a program expects of a linker and holds no data.
#
# run by hand from anywhere: sh tools/elf/bounds/make.sh. the build never
# runs this. needs GNU binutils for x86-64.
set -e
cd "$(dirname "$0")"
as --64 bounds.s -o bounds.o
