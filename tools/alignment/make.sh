#!/bin/sh
# make the inputs the alignment tests read: elf.o, macho.o and wasm.o, an
# object of each format that states the alignment of its data. the tests raise
# it in place, as an assembler pads the file to the alignment it writes.
#
# run by hand from anywhere: sh tools/alignment/make.sh. the build never runs
# this. needs llvm-mc.
set -e
cd "$(dirname "$0")"
llvm-mc --filetype=obj --triple=x86_64-linux-gnu elf.s -o elf.o
llvm-mc --filetype=obj --triple=x86_64-apple-macos13 macho.s -o macho.o
llvm-mc --filetype=obj --triple=wasm32-unknown-unknown wasm.s -o wasm.o
