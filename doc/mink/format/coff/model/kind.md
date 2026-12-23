[mink](../../../README.md) / [format](../../README.md) / [coff](../README.md) / [model](README.md) / **kind**

# mink.format.coff.model.kind

the kind of file a COFF model is

an object, regular or bigobj, is relocatable and a short import object is a
stub naming one export of a DLL. a PE image is a DLL when its
characteristics say so. any other image is an executable, which its loader
may place at any address when its optional header has DYNAMIC_BASE and its
relocations are not stripped. an executable with no optional header to read
that from is refused, as which it is cannot be told.

Source: [`src/format/coff/model/kind.mach`](../../../../../src/format/coff/model/kind.mach)

| Functions | |
| :--- | :--- |
| [`of`](#of) | the kind of file a parsed COFF input is |

---

## Functions

### of

```mach
pub fun of(p: *Parsed) res[*Kind, Fail]
```

the kind of file a parsed COFF input is

| Parameter | |
| :--- | :--- |
| `p` | the parsed input, an object or image or a short import object |
| **returns** | the kind, or unsupported for an executable image with no optional header |

