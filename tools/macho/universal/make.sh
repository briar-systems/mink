#!/bin/sh
# make the input the universal dump test reads: fat.a, a universal static
# library of one archive an architecture, each holding the object of member.c.
#
# run by hand from anywhere: sh tools/macho/universal/make.sh. the build never
# runs this. needs clang, llvm-ar and llvm-lipo.
set -e
cd "$(dirname "$0")"
work=$(mktemp -d)
for arch in arm64 x86_64; do
    clang --target=$arch-apple-macos13 -c member.c -o "$work/$arch.o"
    llvm-ar rcD "$work/$arch.a" "$work/$arch.o"
done
llvm-lipo -create "$work/arm64.a" "$work/x86_64.a" -output fat.a
rm -r "$work"
