#!/bin/sh
# make the GNU import library the gnu import tests read: libvendor.a is
# binutils dlltool's import library of vendor.dll, whose members are long
# COFF objects holding .idata$ sections (head, one per symbol, tail) rather
# than short import objects. the tests link it with ../delay/main.obj.
#
# run by hand from anywhere: sh tools/coff/gnuimport/make.sh. the build never
# runs this. needs x86_64-w64-mingw32-dlltool from binutils. the library is
# generated from vendor.def alone, so it holds no binutils code.
set -e
cd "$(dirname "$0")"
x86_64-w64-mingw32-dlltool -m i386:x86-64 -d vendor.def -l libvendor.a
