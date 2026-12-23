[mink](../../README.md) / [format](../README.md) / [res](README.md) / **neutral**

# mink.format.res.neutral

a resource file to the neutral object of the resources it carries

every resource after the first, which only marks the file, becomes a
resource of the object: its type, name, language and data, its strings and
data borrowed from the file. a resource file states no code page, and its
data version, memory flags, version and characteristics have no place in
an image's resource tree, so they are not carried (PE Format, The .rsrc
Section). a resource held raw is refused. a resource file names no
architecture, so the object keeps the one it was made for.

Source: [`src/format/res/neutral.mach`](../../../../src/format/res/neutral.mach)

| Functions | |
| :--- | :--- |
| [`to_neutral`](#to_neutral) | add the resources of `m` to `o`, which holds nothing yet |

---

## Functions

### to_neutral

```mach
pub fun to_neutral(m: *Res, o: *Object) err[Fail]
```

add the resources of `m` to `o`, which holds nothing yet. a refusal leaves
`o` as it was

| Parameter | |
| :--- | :--- |
| `m` | the resource file, whose strings and data `o` borrows |
| `o` | the empty neutral object |
| **returns** | ok, or the refusal of an `o` that is not empty, of a raw resource or of adding one |

