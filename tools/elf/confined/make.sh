#!/bin/sh
# make the inputs the visibility tests read: strong.o and weak.o, objects that
# refer to a hidden answer strongly and weakly, libgiven.so, a shared library
# that defines answer, and libgiven.a, an archive whose member does.
#
# run by hand from anywhere: sh tools/elf/confined/make.sh. the build never
# runs this. needs GNU binutils for x86-64.
set -e
cd "$(dirname "$0")"
out=$(mktemp -d)
trap 'rm -rf "$out"' EXIT
for s in strong weak answer; do as --64 "$s.s" -o "$out/$s.o"; done
ld -shared -s -soname libgiven.so "$out/answer.o" -o libgiven.so
rm -f libgiven.a
ar rcsD libgiven.a "$out/answer.o"
cp "$out/strong.o" "$out/weak.o" .
