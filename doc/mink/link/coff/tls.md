[mink](../../README.md) / [link](../README.md) / [coff](README.md) / **tls**

# mink.link.coff.tls

the thread-local data of a PE image: its TLS directory, index cell and
callback array

the image's thread-local template is .tls, which collects the .tls$ input
sections in name order, zero-fill ones behind the initialized ones of an
equal group, and code reaches a variable through the index the loader writes
in _tls_index and the variable's offset in .tls. the TLS directory names the
template's start and the end of its initialized bytes, the index cell, the
callback array and the zero fill, the bytes past that end, and its
characteristics state the template's alignment. a CRT supplies the directory
as _tls_used, with _tls_index beside it and the callbacks between its
.CRT$XLA and .CRT$XLZ bounds, and the image's TLS directory names that
definition. a link that holds thread-local data and whose inputs define no
_tls_used supplies them itself: the image reserves the directory in .rdata
and the index cell in .data, which its directory names, _tls_index is a bound
symbol in that cell, and the link makes the .CRT$XLA and .CRT$XLZ bounds,
each a null pointer, so callbacks in .CRT$XL sections between them form a
closed array, and a callback section that is not read-only data, as they are,
would lie outside them and is refused. the loader reaches a callback only
through that array, so collection keeps every callback section, as it keeps
the tables of functions the loader runs. whether the image holds thread-local
data is what collection kept, and kept code that names _tls_index in an image
that holds none is refused. the directory's addresses are base relocation
sites of an image the loader may place anywhere. a machine whose C symbols
carry a prefix spells these names otherwise, which the link does not hold
yet, so its thread-local data is refused. a link that needs what the image
does not hold yet, thread-local data in a DLL, is refused naming what it
needs.

Source: [`src/link/coff/tls.mach`](../../../../src/link/coff/tls.mach)

Uses types from [`mink.link.reserve`](../reserve.md), [`mink.link.synthesizer`](../synthesizer.md).

| Functions | |
| :--- | :--- |
| [`tls_directory`](#tls_directory) | the bytes the TLS directory of the image `img` takes |
| [`declare_tls`](#declare_tls) | reserve the TLS directory in read-only data and the index cell in written data of an image that supplies its own |
| [`tls_out`](#tls_out) | the TLS directory of an image that holds thread-local data and the data directory naming it: the definition of _tls_used an input holds, its characteristics stating the template's alignment, or else the table the image reserved |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `TLS_DIRECTORY` | `mink.link.reserve.Measure` | `reserve.Measure{...}` | the TLS directory of an image that supplies its own: the template's start and end, the address of the index cell, the address of the callback array, the zero fill and the characteristics, each address as wide as the image's |
| `TLS_INDEX` | `Anchor` | `Anchor{...}` | the index cell of an image that supplies its own TLS directory, where the loader writes the image's index among the thread-local blocks |
| `TLS_CELL` | `str` | `"_tls_index"` | the names a CRT supplies the index cell and the bounds of the callback array by, which the link defines when no input does |
| `CALLBACK_BOUNDS` | `mink.link.synthesizer.Row` | `synthesizer.Row{...}` | the bounds of the callback array of an image that supplies its own TLS directory, made once collection has run |

## Functions

### tls_directory

```mach
pub fun tls_directory(img: *Image) res[u64, Fail]
```

the bytes the TLS directory of the image `img` takes

| Parameter | |
| :--- | :--- |
| `img` | the laid out image |
| **returns** | the bytes its TLS directory take, or why the image was refused |

### declare_tls

```mach
pub fun declare_tls(in: *mink.link.reserve.In, out: *Reserved) err[Fail]
```

reserve the TLS directory in read-only data and the index cell in written
data of an image that supplies its own

| Parameter | |
| :--- | :--- |
| `in` | what a declarer reads of the link |
| `out` | the reservations to add to |
| **returns** | nothing, or why the reservation was refused |

### tls_out

```mach
pub fun tls_out(b: *Build) err[Fail]
```

the TLS directory of an image that holds thread-local data and the data
directory naming it: the definition of _tls_used an input holds, its
characteristics stating the template's alignment, or else the table the
image reserved

| Parameter | |
| :--- | :--- |
| `b` | the image being built |
| **returns** | nothing, or why the image was refused |

