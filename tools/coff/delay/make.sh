#!/bin/sh
# make the inputs the delayed input tests read: main.obj calls vendor_add
# through its import and defines the binder, vendor.lib is the import library
# of vendor.dll, and descriptor.lib holds only its import descriptor member.
#
# run by hand from anywhere: sh tools/coff/delay/make.sh. the build never
# runs this. needs clang, llvm-dlltool and llvm-ar.
set -e
cd "$(dirname "$0")"
clang --target=x86_64-pc-windows-msvc -O1 -fno-asynchronous-unwind-tables -fno-addrsig -fno-ident -g0 -c main.c -o main.obj
llvm-dlltool -m i386:x86-64 -d vendor.def -l vendor.lib
rm -f descriptor.lib
llvm-ar xN 1 vendor.lib vendor.dll
mv vendor.dll descriptor.obj
llvm-ar rcs --format=coff descriptor.lib descriptor.obj
rm descriptor.obj
