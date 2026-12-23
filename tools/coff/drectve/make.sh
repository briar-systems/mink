#!/bin/sh
# make the input the .drectve definition test reads: main.obj defines start
# and holds one option, its .drectve section definition stating CheckSum 0
# and Number 0 as cl.exe writes one, where llvm computes both.
#
# run by hand from anywhere: sh tools/coff/drectve/make.sh. the build never
# runs this. needs clang and python3.
set -e
cd "$(dirname "$0")"
clang --target=x86_64-pc-windows-msvc -c main.s -o main.obj
python3 -I - main.obj <<'EOF'
import struct, sys

data = bytearray(open(sys.argv[1], 'rb').read())
symbols, count = struct.unpack_from('<II', data, 8)
at = symbols
while at < symbols + 18 * count:
    aux = data[at + 17]
    if data[at:at + 8] == b'.drectve' and aux == 1:
        # the CheckSum and Number of the auxiliary record after the symbol
        struct.pack_into('<IH', data, at + 18 + 8, 0, 0)
    at += 18 * (1 + aux)
open(sys.argv[1], 'wb').write(data)
EOF
