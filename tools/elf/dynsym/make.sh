#!/bin/sh
# make the input the dynamic symbol tests read: library.o defines foo@V1 and
# foo@@V2, calls foo by its plain name and refers to names nothing defines, one
# strongly, one weakly and one as a thread-local variable.
#
# run by hand from anywhere: sh tools/elf/dynsym/make.sh. the build never runs
# this. needs clang.
set -e
cd "$(dirname "$0")"
clang --target=x86_64-linux-gnu -c library.s -o library.o
