#!/bin/sh
# make the inputs the alternate name test reads: main.obj calls hook, which
# nothing defines, and names default_hook as its alternate, and default.lib is
# an archive whose member defines default_hook.
#
# run by hand from anywhere: sh tools/coff/alternate/make.sh. the build never
# runs this. needs clang and llvm-ar.
set -e
cd "$(dirname "$0")"
for c in main default; do
    clang --target=x86_64-pc-windows-msvc -O1 -fno-asynchronous-unwind-tables -fno-addrsig -fno-ident -g0 -c "$c.c" -o "$c.obj"
done
rm -f default.lib
llvm-ar rcsD --format=coff default.lib default.obj
rm default.obj
