#!/bin/sh
# make the input the dropped function test reads: c.o holds the debug
# information of _start and of a function nothing reaches.
#
# run by hand from anywhere: sh tools/wasm/dropped/make.sh. the build never
# runs this. needs clang.
set -e
cd "$(dirname "$0")"
clang --target=wasm32 -g -O0 -ffile-compilation-dir=. -c c.c
