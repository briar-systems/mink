#!/bin/sh
# make the input the relocation order test reads: two.o holds two functions,
# each calling a function it imports, so its code has two relocations.
#
# run by hand from anywhere: sh tools/wasm/ordered/make.sh. the build never
# runs this. needs clang with the wasm32 target.
set -e
cd "$(dirname "$0")"
clang --target=wasm32 -O1 -c two.c -o two.o
