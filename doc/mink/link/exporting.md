[mink](../README.md) / [link](README.md) / **exporting**

# mink.link.exporting

what an image exports of its own definitions

an image exports where its format's link says one of its kind does, and
then exports what that link chooses. a format whose link exports by
directive, as a PE DLL and every wasm image do, exports every definition
an object input's export directive names, since its symbols carry no
visibility that says so. any other exports every
definition whose visibility shows it, as an ELF or Mach-O library does,
where resolution has read each export directive as the default visibility
of the name it is about, and refuses a directive exporting a symbol by
another name than its own, which such a format has no form for. an image
whose format's link says it exports nothing by itself, as an executable,
still exports what its shared libraries bind to it: a definition one of them
refers to and, on a format where one image's definition preempts another's,
a definition of a name one of them offers, which every image must then find
in the first one that holds it. a hidden definition is neither. a
forwarder exports no definition of the image, which only a format whose
link exports by directive takes. a directive naming what no object input
defines is refused. collection roots what this chooses and the dynamic phase
exports it, so the choice is made here once.

Source: [`src/link/exporting.mach`](../../../src/link/exporting.mach)

| Functions | |
| :--- | :--- |
| [`exported`](#exported) | choose the definitions the image exports |
| [`intended`](#intended) | the binding of the definition the export directive `d` of the object input `o` names, refused where it forwards or no object input defines it, or where the link exports by visibility, not `by_directive`, and it exports by another name than the symbol's |

---

## Functions

### exported

```mach
pub fun exported(inputs: *Inputs, names: *Interner, resolved: *Resolved, exports: bool, directed: bool, interposes: bool, out: *Vector[bool]) err[Fail]
```

choose the definitions the image exports

| Parameter | |
| :--- | :--- |
| `inputs` | the input set |
| `names` | the link's names, which export directives are looked up in |
| `resolved` | where every name is defined |
| `exports` | the image exports of itself, and not only what its libraries bind to it |
| `directed` | it does so by directive rather than by visibility |
| `interposes` | one image's definition preempts another's of the same name |
| `out` | whether each binding of `resolved` is exported, empty before |
| **returns** | the refusal of an export directive the format or the link cannot honour |

### intended

```mach
pub fun intended(names: *Interner, resolved: *Resolved, o: *Object, d: *Directive, by_directive: bool) res[Id[Binding], Fail]
```

the binding of the definition the export directive `d` of the object input
`o` names, refused where it forwards or no object input defines it, or where
the link exports by visibility, not `by_directive`, and it exports by another
name than the symbol's

