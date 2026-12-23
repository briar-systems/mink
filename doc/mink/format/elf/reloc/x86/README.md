[mink](../../../../README.md) / [format](../../../README.md) / [elf](../../README.md) / [reloc](../README.md) / **x86**

# mink.format.elf.reloc.x86

the ELF relocation tables of the x86-64 and i386 pairs

every relocation the x86-64 psABI and the i386 psABI define has a row in the
set of its pair, and x86-64 has the halves of a difference under codes of
mink's own. x86-64 keeps addends in the record and i386 in the field, both
little endian. the kinds only these pairs state are their kinds module's.
a relaxation is a rewrite to the kind of the form one step less general
that keeps the length of the sequence. one that drops a load or a call
through memory changes the timing class of the code it rewrites, so it is
not applied inside a constant-time range.

The directory's root module is [`mink.format.elf.reloc.x86`](../x86.md).

| Module | |
| :--- | :--- |
| [`kinds`](kinds.md) | the relocation kinds only the x86-64 and i386 ELF pairs state |

