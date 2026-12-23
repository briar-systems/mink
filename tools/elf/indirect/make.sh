#!/bin/sh
# make the input the indirect function test reads: indirect.o defines a
# function whose address its resolver chooses, of type STT_GNU_IFUNC, calls
# it, and holds a section of type SHT_GNU_SFRAME.
#
# run by hand from anywhere: sh tools/elf/indirect/make.sh. the build never
# runs this. needs GNU as for x86-64.
set -e
cd "$(dirname "$0")"
as --64 indirect.s -o indirect.o
