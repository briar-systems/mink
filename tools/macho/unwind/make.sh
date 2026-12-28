#!/bin/sh
# make the input the compact unwind tests read: catch.o holds three functions
# of equal code, each with a compact unwind entry naming a personality and
# language specific data, which one of them does not share. bare.o holds a leaf
# of no unwind record between two functions that have one. moved.o holds call
# frame records whose pointers are differences, the first of a function nothing
# refers to.
#
# run by hand from anywhere: sh tools/macho/unwind/make.sh. the build never
# runs this. needs clang.
set -e
cd "$(dirname "$0")"
clang --target=x86_64-apple-macos11 -c catch.s -o catch.o
clang --target=arm64-apple-macos11 -c bare.s -o bare.o
clang --target=arm64-apple-macos11 -c moved.s -o moved.o
