#!/bin/sh
# make the inputs the passive segment test reads: first.o drops its own passive
# element segment, and other.o is the same of the function `other`.
#
# run by hand from anywhere: sh tools/wasm/passive/make.sh. the build never
# runs this. needs wasm-tools.
set -e
cd "$(dirname "$0")"
wasm-tools parse first.wat -o first.o
sed 's/05first/05other/' first.wat | wasm-tools parse -o other.o
