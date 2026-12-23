#!/bin/sh
# make the inputs the Mach-O segment tests read: a.o holds the entry, call
# frame records that end 4 bytes short of their section's alignment, data only
# the loader writes, data, zero fill and debug information, and b.o the
# function the entry calls with call frame records of its own.
#
# run by hand from anywhere: sh tools/macho/segments/make.sh. the build never
# runs this. needs clang.
set -e
cd "$(dirname "$0")"
for f in a b; do
    clang --target=x86_64-apple-macos11 -c $f.s -o $f.o
done
