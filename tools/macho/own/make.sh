#!/bin/sh
# make the input the test of an object's own segments reads: two of them, their
# sections interleaved.
#
# run by hand from anywhere: sh tools/macho/own/make.sh. the build never
# runs this. needs clang.
set -e
cd "$(dirname "$0")"
clang --target=arm64-apple-macos11 -c own.s -o own.o
