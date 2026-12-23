[mink](../README.md) / [catalog](README.md) / **kind**

# mink.catalog.kind

the kinds of file an input can be

a format's registration answers the kind of every model it reads with one of
these rows, and whoever takes the input asks the row's capabilities, never
compares it against a constant. a kind joins by adding a row. a container
answers its own kind, and each file it holds answers its own through the
member's format.

these are what a file is. the kinds a link builds are the rows of
mink.catalog.output.

Source: [`src/catalog/kind.mach`](../../../src/catalog/kind.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Caps`](#caps) | `def` |  |
| [`Kind`](#kind) | `rec` | name: the kind's spelling in a diagnostic and on the command line caps: the capabilities the kind declares |

| Functions | |
| :--- | :--- |
| [`has`](#has) | whether a kind has every capability in `c` |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `OBJECT` | `Caps` | `0x1` | a link takes its sections, symbols and relocations as an object, through the neutral object |
| `CONTAINER` | `Caps` | `0x2` | it holds other files, each of which answers its own kind |
| `BINDS` | `Caps` | `0x4` | a link binds references to what it exports, as a library linked against |
| `LOADED` | `Caps` | `0x8` | a loader maps it into another image at run time |
| `ENTERED` | `Caps` | `0x10` | it runs from an entry point |
| `PIC` | `Caps` | `0x20` | its loader may place it at any address |
| `RELOCATABLE` | `Kind` | `Kind{...}` | an object a link takes as input: an ELF ET_REL, a COFF object, a Mach-O MH_OBJECT, a wasm object with a linking section |
| `EXECUTABLE` | `Kind` | `Kind{...}` | an executable at a fixed address |
| `PIE` | `Kind` | `Kind{...}` | an executable its loader may place at any address |
| `SHARED` | `Kind` | `Kind{...}` | a library a loader maps into another image and a link binds against: an ELF shared object, a Mach-O dylib, a PE DLL |
| `PIE_SHARED` | `Kind` | `Kind{...}` | an image that is both a position independent executable and a shared library, as an ELF ET_DYN with an entry point and no DF_1_PIE is |
| `BUNDLE` | `Kind` | `Kind{...}` | code a loader maps into a running image that no link binds against, as a Mach-O bundle or kernel extension is |
| `STUB` | `Kind` | `Kind{...}` | a library's interface a link binds against and no loader maps, as a Mach-O dylib stub or a COFF short import object is |
| `INTERPRETER` | `Kind` | `Kind{...}` | the program that loads the others, as Mach-O's MH_DYLINKER is |
| `MODULE` | `Kind` | `Kind{...}` | a module a runtime instantiates rather than a loader maps, as a wasm or a SPIR-V module is |
| `CORE` | `Kind` | `Kind{...}` | the memory of a process, as an ELF ET_CORE or a Mach-O MH_CORE is |
| `DEBUG` | `Kind` | `Kind{...}` | the debug information of another image, as a Mach-O MH_DSYM is |
| `ARCHIVE` | `Kind` | `Kind{...}` | a static library: an archive of members |
| `UNIVERSAL` | `Kind` | `Kind{...}` | a universal file holding one thin file per architecture, as a fat Mach-O is |
| `FILESET` | `Kind` | `Kind{...}` | a set of images in one file, as a Mach-O MH_FILESET is |

## Types

### Caps

```mach
pub def Caps: u64
```

### Kind

```mach
pub rec Kind {
    name: str;
    caps: Caps;
}
```

name: the kind's spelling in a diagnostic and on the command line
caps: the capabilities the kind declares

## Functions

### has

```mach
pub fun has(k: *Kind, c: Caps) bool
```

whether a kind has every capability in `c`

| Parameter | |
| :--- | :--- |
| `k` | the kind |
| `c` | the capabilities asked |
| **returns** | true when all of them are set |

