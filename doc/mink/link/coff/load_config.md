[mink](../../README.md) / [link](../README.md) / [coff](README.md) / **load_config**

# mink.link.coff.load_config

the load configuration directory of a PE image

the loader reads the load configuration through its data directory. an input
supplies the structure as _load_config_used, which the link asks the
archives for, or the link lays one itself for an ARM64EC image whose inputs
supply none (mink.link.coff.hybrid).

Source: [`src/link/coff/load_config.mach`](../../../../src/link/coff/load_config.mach)

Uses types from [`mink.link.resolve`](../resolve.md).

| Functions | |
| :--- | :--- |
| [`asked`](#asked) | the link asks the archives for the member that defines the load configuration structure, as the loader reads it by name and no input refers to it |
| [`load_config_out`](#load_config_out) | the load configuration directory of an image whose input defines _load_config_used, which names the structure and whose first word states its size, in the layout of the image's word size ("The Load Configuration Structure (Image Only)") |

---

## Functions

### asked

```mach
pub fun asked(c: *mink.link.resolve.Context) err[Fail]
```

the link asks the archives for the member that defines the load
configuration structure, as the loader reads it by name and no input refers
to it. an image with no archive that defines it goes without

| Parameter | |
| :--- | :--- |
| `c` | the resolution under way |
| **returns** | nothing, or why the name was not asked for |

### load_config_out

```mach
pub fun load_config_out(b: *Build) err[Fail]
```

the load configuration directory of an image whose input defines
_load_config_used, which names the structure and whose first word states
its size, in the layout of the image's word size ("The Load Configuration
Structure (Image Only)"). an image the link laid one for, or one that has
none, leaves the directory as it stands

| Parameter | |
| :--- | :--- |
| `b` | the image being built |
| **returns** | nothing, or why the image was refused |

