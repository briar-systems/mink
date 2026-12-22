#!/bin/sh
# make the input the weak call test reads: call.o, an aarch64 object that
# calls, branches to and takes the address of a weak name nothing defines.
#
# run by hand from anywhere: sh tools/elf/weakcall/make.sh. the build never
# runs this. needs llvm-mc.
set -e
cd "$(dirname "$0")"
llvm-mc --filetype=obj --triple=aarch64-linux-gnu call.s -o call.o
