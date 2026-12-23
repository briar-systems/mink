[mink](../README.md) / [model](README.md) / **binding**

# mink.model.binding

the capabilities the dynamic linking model states of a reference's target,
by how its binding resolves in the link. the dynamic phase states them of
every target, its rules read them, and a relocation form's condition holds
over them

Source: [`src/model/binding.mach`](../../../src/model/binding.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Caps`](#caps) | `def` | a set of the capabilities a binding gives its target |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `DEFINED` | `Caps` | `0x1` | target: the image defines it |
| `IMPORTED` | `Caps` | `0x2` | target: a shared library defines it |
| `PREEMPTIBLE` | `Caps` | `0x4` | target: the image defines it and another image's definition may preempt it |
| `UNDEFINED` | `Caps` | `0x8` | target: nothing defines it, as a weak reference or an output that keeps undefined references allows |
| `BOUND` | `Caps` | `0x10` | target: the loader decides its address, since it is imported, preemptible, or undefined in an output a loader binds |
| `ABSOLUTE` | `Caps` | `0x20` | target: its value is fixed rather than an address in the image |
| `CODE` | `Caps` | `0x40` | target: names code |
| `DATA` | `Caps` | `0x80` | target: names data |
| `THREAD` | `Caps` | `0x200` | target: names thread-local data |
| `CELL` | `Caps` | `0x400` | target: names the cell the loader fills with an import's address |
| `BASE` | `Caps` | `0x800` | target: the start of its image's thread-local block, the base a descriptor access counts a module's offsets from |
| `NATIVE` | `Caps` | `0x1000` | target: names what a native caller reaches an import through, apart from what an emulated caller reaches it through |
| `DELAYED` | `Caps` | `0x2000` | target: a library the image loads on the first call into it defines it, so its import binds on that call rather than at start |
| `COALESCED` | `Caps` | `0x4000` | target: a weak definition the loader binds every image's references to one of, whichever image it takes it from |
| `COMPUTED` | `Caps` | `0x10000` | target: names the code that computes the address the reference reaches as the image loads |
| `WEAK` | `Caps` | `0x8000` | target: the reference is weak and nothing defines it |

## Types

### Caps

```mach
pub def Caps: u64
```

a set of the capabilities a binding gives its target

