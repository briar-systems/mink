#!/bin/sh
# make the object the text stub test links against libnew.tbd, whose
# `$ld$previous$` names move the library, and _bar apart, for a system older
# than 99.0 and state nothing for one older than 10.5.
#
# run by hand from anywhere: sh tools/macho/stub/make.sh. the build never runs
# this. needs llvm-mc.
set -e
cd "$(dirname "$0")"
llvm-mc -triple=arm64-apple-macos11 -filetype=obj main.s -o main.o
