[mink](../../../README.md) / [format](../../README.md) / [elf](../README.md) / [neutral](README.md) / **priority**

# mink.format.elf.neutral.priority

the priority an ELF section name states

a table of functions the loader runs states where it orders among the
tables of its kind by its name: `.init_array.N` and `.fini_array.N`, a lower
N first. the neutral section carries N as its priority, and a section that
states no name is written with its kind's name and N, five digits wide, as
GCC writes it.

Source: [`src/format/elf/neutral/priority.mach`](../../../../../src/format/elf/neutral/priority.mach)

Uses types from [`mink.model.section`](../../../model/section.md).

| Functions | |
| :--- | :--- |
| [`stated`](#stated) | the priority the name of `len` bytes at `name` states for a section of kind `k`, none when the kind has none or the name states none |
| [`agrees`](#agrees) | whether the name of `len` bytes at `name` states the priority `p` for a section of kind `k` |
| [`name_into`](#name_into) | write the name a section of kind `k` with priority `p` that states no name takes, refusing a kind ELF states no priority for |

---

## Functions

### stated

```mach
pub fun stated(k: *mink.model.section.Kind, name: *u8, len: usize) opt[u32]
```

the priority the name of `len` bytes at `name` states for a section of kind
`k`, none when the kind has none or the name states none

### agrees

```mach
pub fun agrees(k: *mink.model.section.Kind, name: *u8, len: usize, p: opt[u32]) bool
```

whether the name of `len` bytes at `name` states the priority `p` for a
section of kind `k`

### name_into

```mach
pub fun name_into(k: *mink.model.section.Kind, p: u32, out: *Sink) err[Fail]
```

write the name a section of kind `k` with priority `p` that states no name
takes, refusing a kind ELF states no priority for

