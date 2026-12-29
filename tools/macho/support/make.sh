#!/bin/sh
# make the input the live support test reads: atoms that live while what they
# refer to does.
#
# run by hand from anywhere: sh tools/macho/support/make.sh. the build never
# runs this. needs clang.
set -e
cd "$(dirname "$0")"
clang --target=arm64-apple-macos11 -c support.s -o support.o
