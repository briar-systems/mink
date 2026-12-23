#!/bin/sh
# make the inputs the common linker symbol tests read: bounds.o, an object that
# refers to the names a program expects of a linker and holds no data, and
# startup.o, one that holds the names a C runtime expects as data. still.o is a
# library nothing in which the loader relocates.
#
# run by hand from anywhere: sh tools/elf/bounds/make.sh. the build never
# runs this. needs GNU binutils for x86-64.
set -e
cd "$(dirname "$0")"
as --64 bounds.s -o bounds.o
as --64 startup.s -o startup.o
as --64 still.s -o still.o
