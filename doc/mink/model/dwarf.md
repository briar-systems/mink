[mink](../README.md) / [model](README.md) / **dwarf**

# mink.model.dwarf

the DWARF sections a link cuts into contributions, and the part each plays

each of these sections is a run of contributions, every one opened by its
unit length, so a link can keep or drop each on its own. a unit describes
code, and lives while any address it holds does, its own or one held for
it by a table it names. a table serves the units that name it, such as a
line table or a unit's lists, and lives while one of them does. an index
looks units up, and lives while a unit it names does. the frame section of
one function is a contribution whole, and lives while the function does. a
section is named alike in every format but for its prefix, a dot, or two
underscores in a Mach-O segment's sections, whose name may lead with its
segment's and a comma (DWARF 5, 7.2.2 and 7.4).

Source: [`src/model/dwarf.mach`](../../../src/model/dwarf.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Role`](#role) | `def` |  |

| Functions | |
| :--- | :--- |
| [`role_of`](#role_of) | the part the contributions of the section named `name` play, none for a section a link does not cut into contributions |
| [`disposition_of`](#disposition_of) | how garbage collection treats a section that describes code named `name`: cut into contributions where DWARF gives them a part, and a root otherwise, as nothing reaches debug information |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `UNIT` | `Role` | `1` | a compile, type or partial unit |
| `TABLE` | `Role` | `2` | what units name by offset: a line table, a unit's lists, its addresses or its string offsets |
| `INDEX` | `Role` | `3` | what looks units up: address ranges and name indexes |
| `FRAME` | `Role` | `4` | the call frame records of one function, a whole section |

## Types

### Role

```mach
pub def Role: u8
```

## Functions

### role_of

```mach
pub fun role_of(name: View) opt[Role]
```

the part the contributions of the section named `name` play, none for a
section a link does not cut into contributions

| Parameter | |
| :--- | :--- |
| `name` | the section's name, with its format's prefix, and its segment's name and a comma before it where the format names one |
| **returns** | the part its contributions play |

### disposition_of

```mach
pub fun disposition_of(name: View) *Disposition
```

how garbage collection treats a section that describes code named `name`:
cut into contributions where DWARF gives them a part, and a root otherwise,
as nothing reaches debug information

| Parameter | |
| :--- | :--- |
| `name` | the section's name, with its format's prefix |
| **returns** | its disposition |

