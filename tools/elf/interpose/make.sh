#!/bin/sh
# make the input the test of folding across preemption reads: library.o holds
# two equal exported functions and a hidden caller of each.
#
# run by hand from anywhere: sh tools/elf/interpose/make.sh. the build never
# runs this. needs clang.
set -e
cd "$(dirname "$0")"
clang --target=x86_64-linux-gnu -c library.s -o library.o
