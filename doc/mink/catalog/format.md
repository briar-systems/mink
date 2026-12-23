[mink](../README.md) / [catalog](README.md) / **format**

# mink.catalog.format

the identity of every format mink knows

a format's identity is a leaf row, so the architecture and system catalogs
can name the codes a format gives them without depending on the format's
modules. a row holds the name and nothing else: what a format does is its
registration, and the registry is the one list of the formats mink is built
with.

Source: [`src/catalog/format.mach`](../../../src/catalog/format.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Format`](#format) | `rec` | name: how the format is spelled on the command line and in a dump |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `ELF` | `Format` | `Format{...}` |  |
| `COFF` | `Format` | `Format{...}` |  |
| `MACHO` | `Format` | `Format{...}` |  |
| `UNIVERSAL` | `Format` | `Format{...}` | a fat Mach-O file, one thin file per architecture |
| `AR` | `Format` | `Format{...}` |  |
| `TBD` | `Format` | `Format{...}` |  |
| `RES` | `Format` | `Format{...}` | a 32-bit resource file, as a resource compiler writes one |
| `WASM` | `Format` | `Format{...}` |  |
| `SPIRV` | `Format` | `Format{...}` |  |
| `FLAT` | `Format` | `Format{...}` |  |

## Types

### Format

```mach
pub rec Format {
    name: str;
}
```

name: how the format is spelled on the command line and in a dump

