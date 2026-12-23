#!/bin/sh
# make the module the recursion group test converts and writes back.
#
# run by hand from anywhere: sh tools/wasm/recgroup/make.sh. the build never
# runs this. needs wasm-tools.
set -e
cd "$(dirname "$0")"
wasm-tools parse group.wat -o group.wasm
