[mink](../README.md) / [lower](README.md) / **difference**

# mink.lower.difference

distances over code the linker may resize, one owner for every lowering

a relocation whose kind lets the linker resize the code it marks, as RISC-V
relaxation deletes bytes, leaves no fixed distance between two places of its
section it lies between until the link lays it out. a lowering writes such a
distance as a difference relocation between labels at the two places, which
the format writes as its set's pair of records and the linker recomputes.
the width is the narrowest the set has a difference row for among those the
encoding takes, never one an architecture names. a distance over code with
no such relocation is fixed, and a lowering writes it as a number.

Source: [`src/lower/difference.mach`](../../../src/lower/difference.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Resizing`](#resizing) | `rec` | where the linker may resize the code of an object: the place of each relocation whose kind lets it, ascending by section and offset, made in one pass over the relocations and one sort |
| [`Resizable`](#resizable) | `rec` | section: the section the relocation lies in offset:  where in it |

| Functions | |
| :--- | :--- |
| [`resizing`](#resizing-1) | collect where the linker may resize the code of `o` |
| [`resizes`](#resizes) | whether the linker may resize any code of section `s` |
| [`resizes_between`](#resizes_between) | whether the linker may resize code of section `s` from offset `from` up to `to`, so the distance between the two is not fixed until the link |
| [`dnit`](#dnit) | free the places of `r` |
| [`pick`](#pick) | the narrowest difference `set` writes among the `n` widths at `widths`, ascending bit counts the encoding takes, that holds `span` |
| [`record`](#record) | record in `out` the distance from `from` to `to` as the difference `p`, written at `offset` of the added section `sec` |

---

## Types

### Resizing

```mach
pub rec Resizing {
    places: Vector[Resizable];
}
```

where the linker may resize the code of an object: the place of each
relocation whose kind lets it, ascending by section and offset, made in one
pass over the relocations and one sort

### Resizable

```mach
pub rec Resizable {
    section: u32;
    offset:  u64;
}
```

section: the section the relocation lies in
offset:  where in it

## Functions

### resizing

```mach
pub fun resizing(a: *std.allocator.Allocator, o: *Object) res[Resizing, Fail]
```

collect where the linker may resize the code of `o`

| Parameter | |
| :--- | :--- |
| `a` | the allocator the places are held in |
| `o` | the object whose relocations are read |
| **returns** | the places, owned by the caller and freed with dnit, or a malformed failure naming the relocation when one whose kind lets the linker resize names a section `o` does not have, or the allocator's failure |

### resizes

```mach
pub fun resizes(r: *Resizing, s: Id[Section]) bool
```

whether the linker may resize any code of section `s`

### resizes_between

```mach
pub fun resizes_between(r: *Resizing, s: Id[Section], from: u64, to: u64) bool
```

whether the linker may resize code of section `s` from offset `from` up to
`to`, so the distance between the two is not fixed until the link

### dnit

```mach
pub fun dnit(r: *Resizing) err[Fail]
```

free the places of `r`

| Parameter | |
| :--- | :--- |
| `r` | the places to free |
| **returns** | the allocator's failure when freeing fails |

### pick

```mach
pub fun pick(set: *Lookup, widths: *u32, n: usize, span: u64) opt[Pairing]
```

the narrowest difference `set` writes among the `n` widths at `widths`,
ascending bit counts the encoding takes, that holds `span`. none when the set
has no difference of any of them that holds it

### record

```mach
pub fun record(out: *Lowered, sec: Id[Added], offset: u64, p: *Pairing, to: Aim, from: Aim) err[Fail]
```

record in `out` the distance from `from` to `to` as the difference `p`,
written at `offset` of the added section `sec`

