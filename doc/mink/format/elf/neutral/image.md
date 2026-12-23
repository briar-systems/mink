[mink](../../../README.md) / [format](../../README.md) / [elf](../README.md) / [neutral](README.md) / **image**

# mink.format.elf.neutral.image

an ELF image to the neutral object and back

an image has no form as an object to link: its symbols hold addresses, its
relocations are applied or are its loader's and its layout is settled. so
its neutral object states what the file states and nothing recovered. each
section is a neutral section of its bytes, of the kind its name and flags
give, the tables a loader reads among them as bytes, with .symtab, .dynsym
and .rela.dyn untouched, so a stripped table reads as the absent one it is
and a relocation already applied is never undone by guesswork. a section
overlaid on bytes another extent holds has no bytes of its own. the header,
every program header and section header, and each extent in file order are
facts, so a file with no section headers reads as its raw extents. a shared
object describes its library as well, which is what a link takes of it.

from_neutral rebuilds the file from those facts around the sections' bytes,
so a section that keeps its size carries an edit back, and one that does not
is refused by the writer, as its extents no longer tile the file. an object
with no image facts is refused, as there is no layout to give it. a raw
section's bytes are borrowed from the file, so the model outlives the object.

Source: [`src/format/elf/neutral/image.mach`](../../../../../src/format/elf/neutral/image.mach)

| Functions | |
| :--- | :--- |
| [`held`](#held) | add the image `m` to `o` |
| [`to_neutral`](#to_neutral) | add the image `m` of the kind `k`, which describes no library, to `o`, which holds nothing yet |
| [`from_neutral`](#from_neutral) | the model of the image the facts of `o` state, around its sections' bytes |

---

## Functions

### held

```mach
pub fun held(m: *Elf, o: *Object) err[Fail]
```

add the image `m` to `o`

### to_neutral

```mach
pub fun to_neutral(m: *Elf, k: *Kind, o: *Object) err[Fail]
```

add the image `m` of the kind `k`, which describes no library, to `o`, which
holds nothing yet. a refusal leaves `o` as it was

### from_neutral

```mach
pub fun from_neutral(a: *std.allocator.Allocator, o: *Object) res[Elf, Fail]
```

the model of the image the facts of `o` state, around its sections' bytes

