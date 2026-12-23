[mink](../README.md) / [model](README.md) / **space**

# mink.model.space

the index spaces of the neutral model

a module format that names its entries by index rather than by address, as
wasm and SPIR-V do, keeps them in index spaces. each space is a row stating
how a link numbers it, so the assign phase reads the row and never asks
which format or space it is.

Source: [`src/model/space.mach`](../../../src/model/space.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Space`](#space) | `rec` | name:          the space's spelling in a diagnostic first:         the index its first entry takes last:          the highest index it holds, past which a link is refused imports_first: the entries a link keeps as imports take the lowest indexes,                before every definition, as wasm's do |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `FUNCTIONS` | `Space` | `Space{...}` |  |
| `GLOBALS` | `Space` | `Space{...}` |  |
| `TABLES` | `Space` | `Space{...}` |  |
| `MEMORIES` | `Space` | `Space{...}` |  |
| `TAGS` | `Space` | `Space{...}` |  |
| `TYPES` | `Space` | `Space{...}` |  |
| `SEGMENTS` | `Space` | `Space{...}` |  |
| `ELEMENTS` | `Space` | `Space{...}` |  |
| `IDS` | `Space` | `Space{...}` | SPIR-V result ids: zero is no id, and the module's bound, one past the highest, is a word |

## Types

### Space

```mach
pub rec Space {
    name:          str;
    first:         u64;
    last:          u64;
    imports_first: bool;
}
```

name:          the space's spelling in a diagnostic
first:         the index its first entry takes
last:          the highest index it holds, past which a link is refused
imports_first: the entries a link keeps as imports take the lowest indexes,
               before every definition, as wasm's do

