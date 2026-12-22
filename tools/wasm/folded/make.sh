#!/bin/sh
# make the inputs the fold test of a beaten weak definition reads: a.o defines
# f weakly, b.o defines it strongly, and c.o holds g, whose body is the weak
# f's, beside run, which calls both.
#
# run by hand from anywhere: sh tools/wasm/folded/make.sh. the build never
# runs this. needs clang with the wasm32 target.
set -e
cd "$(dirname "$0")"
for f in a b c; do clang --target=wasm32 -O1 -c "$f.c" -o "$f.o"; done
