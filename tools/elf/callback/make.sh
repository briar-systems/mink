#!/bin/sh
# make the inputs the library reference tests read: main.o and hidden.o, two
# executables' objects, libpulled.a, an archive of one member, and libcb.so
# and libhide.so, two shared libraries that refer to what those define.
# libcb.so also refers to a name at the version V1 of a library no test links.
#
# run by hand from anywhere: sh tools/elf/callback/make.sh. the build never
# runs this. needs GNU binutils for x86-64.
set -e
cd "$(dirname "$0")"
out=$(mktemp -d)
trap 'rm -rf "$out"' EXIT
for s in main hidden pulled lib hide version; do as --64 "$s.s" -o "$out/$s.o"; done
echo 'V1 { global: cb_version; };' > "$out/version.map"
ld -shared -soname libversion.so --version-script "$out/version.map" "$out/version.o" -o "$out/libversion.so"
ld -shared -s -soname libcb.so "$out/lib.o" "$out/libversion.so" -o libcb.so
ld -shared -s -soname libhide.so "$out/hide.o" -o libhide.so
rm -f libpulled.a
ar rcsD libpulled.a "$out/pulled.o"
cp "$out/main.o" "$out/hidden.o" .
