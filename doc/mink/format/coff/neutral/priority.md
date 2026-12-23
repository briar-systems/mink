[mink](../../../README.md) / [format](../../README.md) / [coff](../README.md) / [neutral](README.md) / **priority**

# mink.format.coff.neutral.priority

the priority a COFF section name states

PE orders the C++ initializers of the C runtime's .CRT$XC table by the group
past `$`, as it orders every grouped section, between the runtime's own
.CRT$XCA and .CRT$XCZ bounds, and a compiler states a priority by the group
it names. the groups follow clang's for an MSVC target (LLVM,
getCOFFStaticStructorSection): a priority below 200 is .CRT$XCA and five
digits, 200 is .CRT$XCC, as MSVC's init_seg(compiler), one between is
.CRT$XCC and five digits, 400 is .CRT$XCL, as init_seg(lib), and one above
is .CRT$XCT and five digits. so the names order as their priorities do, all
of them ahead of .CRT$XCU, where an initializer stating none lies, and a name
states a priority only as it is written, so reading a name back gives the
priority it was written for. five digits state no priority past 99999.

Source: [`src/format/coff/neutral/priority.mach`](../../../../../src/format/coff/neutral/priority.mach)

Uses types from [`mink.model.section`](../../../model/section.md).

| Functions | |
| :--- | :--- |
| [`stated`](#stated) | the priority the name of `len` bytes at `name` states for a section of kind `k`, none when the kind has none or the name states none |
| [`agrees`](#agrees) | whether the name of `len` bytes at `name` states the priority `p` for a section of kind `k` |
| [`name_into`](#name_into) | write the name a section of kind `k` with priority `p` that states no name takes, refusing a kind COFF states no priority for and a priority past the last band |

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
takes, refusing a kind COFF states no priority for and a priority past the
last band

