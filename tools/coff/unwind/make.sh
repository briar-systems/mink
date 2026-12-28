#!/bin/sh
# make the object the COFF unwind selection test reads: a COMDAT function
# whose .pdata$ and .xdata$ sections have a selection only their own section
# symbols lead, as GCC and clang write them for mingw.
#
# run by hand from anywhere: sh tools/coff/unwind/make.sh. the build never runs
# this. needs clang.
set -e
cd "$(dirname "$0")"
clang --target=x86_64-w64-mingw32 -O1 -fno-ident -fno-addrsig -c framed.cpp -o framed.o
