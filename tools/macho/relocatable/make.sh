#!/bin/sh
# make the inputs the Mach-O relocatable tests read, each as its source states.
#
# run by hand from anywhere: sh tools/macho/relocatable/make.sh. the build
# never runs this. needs llvm-mc.
set -e
cd "$(dirname "$0")"
for f in note difference whole split main; do
    llvm-mc -triple=x86_64-apple-macos11 -filetype=obj $f.s -o $f.o
done
