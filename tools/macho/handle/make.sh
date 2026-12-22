#!/bin/sh
# make the input the test of an image's own handle reads.
#
# run by hand from anywhere: sh tools/macho/handle/make.sh. the build never
# runs this. needs llvm-mc.
set -e
cd "$(dirname "$0")"
llvm-mc --filetype=obj --triple=x86_64-apple-macos11 handle.s -o handle.o
