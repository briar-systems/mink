#!/bin/sh
# make the inputs the Mach-O thread-local tests read: thread.o holds an entry
# that reaches a thread-local variable and debug information naming the
# variable's descriptor, once by its symbol and once by its section. export.o
# defines and exports a thread-local variable no reference reaches.
#
# run by hand from anywhere: sh tools/macho/thread/make.sh. the build never
# runs this. needs llvm-mc and clang.
set -e
cd "$(dirname "$0")"
llvm-mc --filetype=obj --triple=x86_64-apple-macos11 thread.s -o thread.o
clang --target=arm64-apple-macos13 -c export.s -o export.o
