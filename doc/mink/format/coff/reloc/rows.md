[mink](../../../README.md) / [format](../../README.md) / [coff](../README.md) / [reloc](README.md) / **rows**

# mink.format.coff.reloc.rows

the COFF relocation rows of the AMD64, I386, ARM64 and ARM64EC pairs

every relocation type the vendored LLVM list names for the three machines
has a row, keyed by its type and named as the PE Format names it. COFF
records hold no addend, so a row reads its addend from the field it patches,
little endian, except where a row says otherwise: the ARM64 page base holds
its byte addend unscaled in the field that takes the page delta, a code with
no addend states none, and the AMD64 PAIR record holds a number in its
symbol field, which is the addend of the span-dependent record it follows. a
code that counts from past its field, as REL32 counts from the byte after
its four, states that bias, so REL32 is the neutral PC32 and REL16 the
neutral PC16. REL32_1 to REL32_5 count from the end of an instruction with
one to five bytes after the field, so they read as PC32 with that much more
bias, and the writer takes REL32 for PC32: a record always names its
target's symbol, so no target is counted from a second point and none
trails. a branch that may reach a stub is written as the plain
place-relative code, which reads back as PC32 or as the branch's own kind,
and a sign-extended absolute as AMD64 ADDR32, checked as signed where ABS32
is checked as unsigned. the section index takes the field's addend, and
SECREL is the neutral 32-bit section offset, which no 64-bit code holds. an ARM64
code that serves several instructions, BRANCH26 a jump and a call and
PAGEOFFSET_12L and SECREL_LOW12L a load or store of any size, has a row per
instruction form, each reading the neutral kind of its form, a scaled offset
with the alignment its access size asks. BRANCH26 is the displacement to
where the branch lands, so every row of it, the neutral branch it is written
for among them, computes l+a-p from the entry a call reaches: the import
thunk of a call to an import, and the target itself otherwise. the halves of
a difference have codes of mink's own, as the format subtracts no symbol. the codes no
linker gives a value,
AMD64 SREL32, SSPAN32 and SECREL7 and I386 SEG12 and SECREL7, refuse a link.
ARM64EC shares the ARM64 rows by reference under its own machine.

Source: [`src/format/coff/reloc/rows.mach`](../../../../../src/format/coff/reloc/rows.mach)

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `AMD64` | `Set` | `Set{...}` | the rows of the COFF and x86-64 pair |
| `I386` | `Set` | `Set{...}` | the rows of the COFF and x86 pair |
| `ARM64` | `Set` | `Set{...}` | the rows of the COFF and arm64 pair |
| `ARM64EC` | `Set` | `Set{...}` | the rows of the COFF and ARM64EC pair, the arm64 rows by reference |

