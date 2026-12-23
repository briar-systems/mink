#!/bin/sh
# make the inputs the weak reference tests read: call.o, an aarch64 object that
# calls, branches to and takes the address of a weak name nothing defines, and
# address.o, one that takes the addresses of such a name and of its own code by
# page.
#
# run by hand from anywhere: sh tools/elf/weakcall/make.sh. the build never
# runs this. needs llvm-mc.
set -e
cd "$(dirname "$0")"
for name in call address; do
    llvm-mc --filetype=obj --triple=aarch64-linux-gnu $name.s -o $name.o
done
