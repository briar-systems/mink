[mink](../../../README.md) / [format](../../README.md) / [coff](../README.md) / [neutral](README.md) / **directive**

# mink.format.coff.neutral.directive

the directives a COFF object carries

a .drectve section holds linker options in the Windows linker syntax,
tokenized by the Windows command line rules: blanks and
NULs separate tokens, a double quote toggles quoting, a run of backslashes
before a double quote is halved, an odd run's last escaping the quote, and
two double quotes inside quotes are one. an option starts with / or -, its
name is matched ignoring case, and each becomes a neutral directive:
- DEFAULTLIB:name, a library directive of that name
- DELAYLOAD:name, a delay directive of that DLL name
- EXPORT:spec, an export directive whose text is the name the spec
  exports by, that after a trailing EXPORTAS where one is stated, about the
  symbol it names: the internal name after =, the name otherwise, and none
  for a forwarder, which the directive states with the ordinal, NONAME and
  PRIVATE. a forwarder is the export of another DLL, after == or after =
  as `dll.name` or `dll.#ordinal` (MSVC linker reference, EXPORTS), which
  the writer writes. a dotted name after = that the object defines is that
  symbol, as a symbol name may hold a dot. DATA makes the kind of the
  object's definition of the symbol data, a weak external's being the one
  its fallback stands in with, refused where the object defines no such
  symbol or defines it as no data. a forwarder, which has no definition,
  states DATA in its directive
- INCLUDE:symbol, an include directive about the symbol
- EXCLUDE-SYMBOLS:a,b,..., an unexported directive about each symbol of the
  list, as MinGW objects state the symbols a DLL exporting every definition
  leaves out, refused where a name is empty
- ALTERNATENAME:a=b, an alternate directive about a whose text is b
- SUBSYSTEM:name[,major[.minor]], no directive but the object's target: its
  subsystem by the catalog row of that name, matched ignoring case, and its
  system version, the version standing for both. a name no row has,
  a version that is no number or does not fit the target, and a second
  subsystem unlike the first are refused
- NODEFAULTLIB[:name], an unsearched directive of that name
- DISALLOWLIB:name, a forbidden directive of that name
- FAILIFMISMATCH:key=value, a matched directive of `key=value`
- aligncomm:name,n, an aligned directive about name whose text is n, the
  power of two its common block is aligned to, at most 13
- MERGE, MANIFESTDEPENDENCY, GUARDSYM, THROWINGNEW and EDITANDCONTINUE, an
  ignored directive whose text is the token as written
- any other option, an option directive whose text is the token as written,
  which a link refuses
each option the reader names is a row of OPTIONS
from_neutral writes the target's subsystem first, then each directive back in
its form, one token after a blank each, quoted where a blank or a double quote
needs it. an export is written as `name`, `name=symbol` for one exported
by another name or `name=forward` for a forwarder, then its ordinal,
NONAME, DATA where the definition is data and PRIVATE. an export about a
symbol is written in the object that defines it, or that holds it as a weak
external whose fallback it defines. an unexported directive is written as
-exclude-symbols: with its one symbol. COFF has no form for a framework or a
warning directive, nor for a system version without a subsystem or with a
patch level.

Source: [`src/format/coff/neutral/directive.mach`](../../../../../src/format/coff/neutral/directive.mach)

| Type | | |
| :--- | :--- | :--- |
| [`ExportSpec`](#exportspec) | `rec` | an export, as the spec of an export directive states it: `name[=internal\|=dll.export\|==dll.export][,@ordinal[,NONAME]][,DATA][,PRIVATE] [,EXPORTAS,exported]` |

| Functions | |
| :--- | :--- |
| [`export_spec`](#export_spec) | the export the spec `text` of an export directive states, refused where a name is empty, an option is one the syntax does not name or is stated twice, an ordinal is no number from 1 to 65535, NONAME comes before an ordinal, or EXPORTAS is not followed by exactly the name it exports by |
| [`directives_in`](#directives_in) | add to `o` the directive of each token the `len` bytes at `data` hold, refusing a token unterminated by its quote and a malformed alternate name, and note in `exports` the symbol of each export stating DATA, for `data_in` |
| [`data_in`](#data_in) | make data the kind of `o`'s definition of each symbol in `exports`, the symbols of exports stating DATA, refusing one `o` does not define, or defines as code or as no data |
| [`directives_of`](#directives_of) | write the subsystem `t` states and each directive of `o` into `out` as the text of a .drectve section and say how many directives there are |

---

## Types

### ExportSpec

```mach
pub rec ExportSpec {
    name:    View;
    about:   opt[View];
    forward: opt[View];
    ordinal: opt[u16];
    noname:  bool;
    data:    bool;
    private: bool;
    options: usize;
}
```

an export, as the spec of an export directive states it:
`name[=internal|=dll.export|==dll.export][,@ordinal[,NONAME]][,DATA][,PRIVATE]
[,EXPORTAS,exported]`

| Field | Type | |
| :--- | :--- | :--- |
| `name` | `View` | the name the DLL exports it by, `exported` where EXPORTAS states one |
| `about` | `opt[View]` | the symbol it exports, the internal name where one is given and the name otherwise, none for a forwarder after == |
| `forward` | `opt[View]` | the export of another DLL it forwards to, `dll.name` or `dll.#ordinal` as written, none for an export of a symbol. a dotted name after a single = is both `about` and `forward`, which the symbols the object defines settle |
| `ordinal` | `opt[u16]` | the ordinal it states, none where it states none |
| `noname` | `bool` | the DLL exports it by its ordinal alone, naming it nowhere |
| `data` | `bool` | it is data, which an importer reaches only through its import address cell |
| `private` | `bool` | an import library leaves it out |
| `options` | `usize` | where its options start, after the part naming it |

## Functions

### export_spec

```mach
pub fun export_spec(text: View) res[ExportSpec, Fail]
```

the export the spec `text` of an export directive states, refused where
a name is empty, an option is one the syntax does not name or is stated
twice, an ordinal is no number from 1 to 65535, NONAME comes before an
ordinal, or EXPORTAS is not followed by exactly the name it exports by

### directives_in

```mach
pub fun directives_in(a: *std.allocator.Allocator, o: *Object, data: *u8, len: usize, exports: *Vector[Id[Name]]) err[Fail]
```

add to `o` the directive of each token the `len` bytes at `data` hold,
refusing a token unterminated by its quote and a malformed alternate name,
and note in `exports` the symbol of each export stating DATA, for
`data_in`. a refusal leaves the directives added before it

### data_in

```mach
pub fun data_in(o: *Object, exports: *Vector[Id[Name]]) err[Fail]
```

make data the kind of `o`'s definition of each symbol in `exports`, the
symbols of exports stating DATA, refusing one `o` does not define, or
defines as code or as no data. a weak external's definition is the one its
fallback stands in with. the kind is the one place the neutral object
states that an export is data

### directives_of

```mach
pub fun directives_of(o: *Object, t: *Target, out: *Sink) res[usize, Fail]
```

write the subsystem `t` states and each directive of `o` into `out` as the
text of a .drectve section and say how many directives there are. a
directive COFF has no form for is refused naming it

