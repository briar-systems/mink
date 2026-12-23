#!/bin/sh
# make the input the group signature test reads: section.o holds two COMDAT
# groups named as their sections, each signed by the section symbol, whose
# own name is empty.
#
# run by hand from anywhere: sh tools/elf/group/make.sh. the build never
# runs this. needs GNU as for x86-64.
set -e
cd "$(dirname "$0")"
as --64 section.s -o section.o
strip --strip-debug section.o
