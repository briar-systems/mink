#!/bin/sh
# make the input the version chain tests read: main.o holds a version
# requirement and a version definition section whose heads lie before every
# entry, a requirement section whose chain runs over itself and a definition
# section whose two heads share one entry.
#
# run by hand from anywhere: sh tools/elf/versions/make.sh. the build never
# runs this. needs GNU as for x86-64.
set -e
cd "$(dirname "$0")"
as --64 main.s -o main.o
strip --strip-debug main.o
