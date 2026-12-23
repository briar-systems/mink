#!/bin/sh
# make the inputs the gnu import tests read. libvendor.a is binutils dlltool's
# import library of vendor.dll, whose members are long COFF objects holding
# .idata$ sections (head, one per symbol, tail) rather than short import
# objects, and is linked with ../delay/main.obj too. system.lib is an import
# library of short import objects, and both.obj calls into the two DLLs.
#
# run by hand from anywhere: sh tools/coff/gnuimport/make.sh. the build never
# runs this. needs x86_64-w64-mingw32-dlltool from binutils, llvm-dlltool and
# llvm-mc. the libraries are generated from their .def files alone, so they
# hold no code of either.
set -e
cd "$(dirname "$0")"
llvm-dlltool -m i386:x86-64 -d system.def -l system.lib
llvm-mc --filetype=obj --triple=x86_64-pc-windows-msvc both.s -o both.obj
x86_64-w64-mingw32-dlltool -m i386:x86-64 -d vendor.def -l libvendor.a
