[mink](../../../README.md) / [format](../../README.md) / [macho](../README.md) / [neutral](README.md) / **ld**

# mink.format.macho.neutral.ld

the `$ld$` symbols of a Mach-O library

a dylib or a text stub lists, among its exports, names that are no symbols
but directions to the linker about what the library exports to an image of
a platform and a minimum version. `$ld$previous$<install>$<compat>$
<platform>$<from>$<before>$<symbol>$` says that before the version
`<before>`, from `<from>` on, `<symbol>` is found in the library
`<install>` of compatibility version `<compat>`, or with no symbol, that
the library itself is known by those. either version or `<compat>` may be
empty, which leaves it unbounded or unchanged. the others are
`$ld$<action>$os<version>$<argument>`, each about an image whose minimum
version is exactly `<version>`: `install_name` and `compatibility_version`
restate the library, `hide` withholds the symbol, `add` offers it and
`weak` marks it a weak definition.

Source: [`src/format/macho/neutral/ld.mach`](../../../../../src/format/macho/neutral/ld.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Effect`](#effect) | `tag` | what a directive does |
| [`Link`](#link) | `rec` | the link a directive is asked about, none for a fact it states none of, which no conditional directive applies to |
| [`Directive`](#directive) | `rec` | one directive that applies to a link, its text borrowed from the name |

| Functions | |
| :--- | :--- |
| [`named`](#named) | whether `name` is a directive rather than a symbol |
| [`read`](#read) | the directive the `$ld$` name `name` states for the link `link`, none where it applies to another |

---

## Types

### Effect

```mach
pub tag Effect: u8 {
    previous;
    install_name;
    compatibility_version;
    hide;
    add;
    weak;
}
```

what a directive does

| Case | Payload | |
| :--- | :--- | :--- |
| `previous` |  | the library or a symbol of it was elsewhere |
| `install_name` |  | the library is known by another name |
| `compatibility_version` |  | the library states another compatibility version |
| `hide` |  | a symbol is not offered |
| `add` |  | a symbol is offered |
| `weak` |  | a symbol is a weak definition |

### Link

```mach
pub rec Link {
    platform: opt[u32];
    version:  opt[Version];
}
```

the link a directive is asked about, none for a fact it states none of,
which no conditional directive applies to

| Field | Type | |
| :--- | :--- | :--- |
| `platform` | `opt[u32]` | its LC_BUILD_VERSION platform |
| `version` | `opt[Version]` | the oldest version the image runs on |

### Directive

```mach
pub rec Directive {
    effect:  Effect;
    symbol:  Bytes;
    install: Bytes;
    compat:  opt[u32];
}
```

one directive that applies to a link, its text borrowed from the name

| Field | Type | |
| :--- | :--- | :--- |
| `effect` | `Effect` | what it does |
| `symbol` | `Bytes` | the symbol it is about, empty where it is about the library |
| `install` | `Bytes` | the install name it states, empty for none |
| `compat` | `opt[u32]` | the compatibility version it states, packed as Mach-O packs one |

## Functions

### named

```mach
pub fun named(name: Bytes) bool
```

whether `name` is a directive rather than a symbol

| Parameter | |
| :--- | :--- |
| `name` | a name a library's exports list |
| **returns** | whether it spells `$ld$` first |

### read

```mach
pub fun read(name: Bytes, link: Link) res[opt[Directive], Fail]
```

the directive the `$ld$` name `name` states for the link `link`, none where
it applies to another. a name of an action no row spells, or that does not
take its action's form, is refused

| Parameter | |
| :--- | :--- |
| `name` | a `$ld$` name, whose text the directive borrows |
| `link` | the link it is asked about |
| **returns** | the directive, none where it applies to another link |

