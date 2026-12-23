#!/bin/sh
# make the inputs the init function tests read: start.o holds an init function
# and a function that nothing calls the init functions for, and calls.o the
# same with a call of __wasm_call_ctors.
#
# run by hand from anywhere: sh tools/wasm/inits/make.sh. the build never runs
# this. needs clang.
set -e
cd "$(dirname "$0")"
clang --target=wasm32 -O1 -c start.c -o start.o
clang --target=wasm32 -O1 -DCALLS -c start.c -o calls.o
