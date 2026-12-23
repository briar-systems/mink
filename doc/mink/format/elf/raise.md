[mink](../../README.md) / [format](../README.md) / [elf](README.md) / **raise**

# mink.format.elf.raise

the traits a section of an ELF object holds, raised from its bytes

a producer that writes a section the format holds the traits of, as an
assembler does from directives that spell the GNU property note or the
build attributes, learns the traits the bytes encode through the parser and
the rows the reader decodes the section with. the reader keeps what no row
maps as a fact or the section's bytes, and a producer's object holds no such
fact, so here a property, a bit or an attribute no row maps is refused by
name. a section states only what it holds: of an axis with an encoding in
another section, as AArch64 states branch protection in both, it states only
its own, and reconciling the two is the reader's.

Source: [`src/format/elf/raise.mach`](../../../../src/format/elf/raise.mach)

| Functions | |
| :--- | :--- |
| [`raise`](#raise) | state on `out` the traits of an object for `a` the section named `name` holds in `data`: the GNU property note or the architecture's build attributes section, laid out as an object for `a` lays them out |

---

## Functions

### raise

```mach
pub fun raise(a: *Arch, name: Bytes, data: Bytes, out: *Vector[Trait]) err[Fail]
```

state on `out` the traits of an object for `a` the section named `name`
holds in `data`: the GNU property note or the architecture's build
attributes section, laid out as an object for `a` lays them out. a section
that holds no traits of `a` is refused, as are bytes that do not parse and,
by name, a property, a bit or an attribute no row maps. a text is borrowed
from `data`, and a refusal leaves `out` as it was

