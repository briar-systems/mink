#!/bin/sh
# make the input the alternate entry test reads: a dead function ahead of one
# with an alternate entry in its middle.
#
# run by hand from anywhere: sh tools/macho/entry/make.sh. the build never
# runs this. needs clang.
set -e
cd "$(dirname "$0")"
clang --target=arm64-apple-macos11 -c entry.s -o entry.o
