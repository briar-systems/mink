#!/bin/sh
# make the input the Mach-O thread-local tests read: thread.o holds an entry
# that reaches a thread-local variable and debug information naming the
# variable's descriptor, once by its symbol and once by its section.
#
# run by hand from anywhere: sh tools/macho/thread/make.sh. the build never
# runs this. needs llvm-mc.
set -e
cd "$(dirname "$0")"
llvm-mc --filetype=obj --triple=x86_64-apple-macos11 thread.s -o thread.o
