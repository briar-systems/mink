#!/bin/sh
# make the input the export name test reads: named.o holds an init function
# and two functions exported under names their symbols do not have.
#
# run by hand from anywhere: sh tools/wasm/named/make.sh. the build never runs
# this. needs clang.
set -e
cd "$(dirname "$0")"
clang --target=wasm32 -O1 -c named.c -o named.o
