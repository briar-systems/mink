[mink](../README.md) / [model](README.md) / **directive**

# mink.model.directive

the kinds of directive an object hands the link

a directive is an instruction an object carries for whoever links it rather
than bytes of the image: a library to link, a symbol to export, a text to
report. each format writes them its own way, as ELF's .deplibs and
.gnu.warning sections, COFF's .drectve and Mach-O's LC_LINKER_OPTION, and
reads them back into these rows.

Source: [`src/model/directive.mach`](../../../src/model/directive.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Kind`](#kind) | `rec` | name: the kind's spelling in a diagnostic |
| [`Export`](#export) | `rec` | what an export directive states past its symbol and the name it exports by, shaped against a PE export (PE Format, The .edata Section) |

| Functions | |
| :--- | :--- |
| [`attribute`](#attribute) | the name of the first attribute `e` states, none for an export that states only its symbol and name |
| [`plain`](#plain) | whether `e` states only the symbol and the name |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `LIBRARY` | `Kind` | `Kind{...}` | a library to link, by its name |
| `FRAMEWORK` | `Kind` | `Kind{...}` | a framework to link, by its name |
| `DELAY` | `Kind` | `Kind{...}` | a library the image loads on the first call into it rather than at start, by the name its loader knows it by, as COFF's /DELAYLOAD names a DLL |
| `EXPORT` | `Kind` | `Kind{...}` | a symbol the image exports, about the symbol, its text the name the image exports it by, with the attributes `Export` names |
| `UNEXPORTED` | `Kind` | `Kind{...}` | a symbol an image leaves out of the exports it chooses by itself, as a MinGW DLL exporting every definition does |
| `INCLUDE` | `Kind` | `Kind{...}` | a symbol the link keeps as though referenced |
| `ALTERNATE` | `Kind` | `Kind{...}` | a symbol another stands in for when it is not defined |
| `WARNING` | `Kind` | `Kind{...}` | a text the link reports when its symbol, or the object, is linked |
| `OPTION` | `Kind` | `Kind{...}` | a linker option in the format's own spelling |
| `UNSEARCHED` | `Kind` | `Kind{...}` | a default library the link does not search for, its text the library's name, every default library when the text is empty |
| `FORBIDDEN` | `Kind` | `Kind{...}` | a library the link refuses to take, its text the library's name |
| `MATCHED` | `Kind` | `Kind{...}` | a key and value, its text `key=value`, that every object stating the key must state alike |
| `ALIGNED` | `Kind` | `Kind{...}` | the alignment a common block needs, about the common symbol, its text the power of two exponent |
| `IGNORED` | `Kind` | `Kind{...}` | a linker option the link knowingly ignores and warns of, its text the option in the format's own spelling |

## Types

### Kind

```mach
pub rec Kind {
    name: str;
}
```

name: the kind's spelling in a diagnostic

### Export

```mach
pub rec Export {
    ordinal: opt[u16];
    noname:  bool;
    private: bool;
    forward: opt[Id[Name]];
    data:    bool;
}
```

what an export directive states past its symbol and the name it exports
by, shaped against a PE export (PE Format, The .edata Section). a producer
states none of them, and a format with no form for one refuses it naming
it

| Field | Type | |
| :--- | :--- | :--- |
| `ordinal` | `opt[u16]` | the ordinal the export takes, none for one the image chooses |
| `noname` | `bool` | the export is found by its ordinal alone, naming it nowhere, which only an export stating its ordinal may be |
| `private` | `bool` | an import library of the image leaves the export out |
| `forward` | `opt[Id[Name]]` | the export of another image it forwards to, as `dll.name` or `dll.#ordinal`, an export about no symbol of its own |
| `data` | `bool` | a forwarder forwards to data, which an importer reaches only through its import address cell. an export about a symbol states none, as the kind of the symbol's definition says so |

## Functions

### attribute

```mach
pub fun attribute(e: *Export) opt[str]
```

the name of the first attribute `e` states, none for an export that
states only its symbol and name

### plain

```mach
pub fun plain(e: *Export) bool
```

whether `e` states only the symbol and the name

