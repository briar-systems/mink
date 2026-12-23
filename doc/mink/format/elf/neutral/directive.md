[mink](../../../README.md) / [format](../../README.md) / [elf](../README.md) / [neutral](README.md) / **directive**

# mink.format.elf.neutral.directive

the directives an ELF object carries

a dependent libraries section, SHT_LLVM_DEPENDENT_LIBRARIES, holds the
names of libraries the link takes, each NUL-terminated. each is a library
directive of the neutral object, and from_neutral writes them back as one
`.deplibs` section in order. an export directive is no section but the
visibility of the symbol it is about, which the symbol table states and
which must export it. a GNU warning section, `.gnu.warning` or
`.gnu.warning.<symbol>`, holds a text up to its first zero byte, a warning
directive about the object or about the symbol its name ends in, and
from_neutral writes each back as a section of its own. ELF has no form for
the other kinds.

Source: [`src/format/elf/neutral/directive.mach`](../../../../../src/format/elf/neutral/directive.mach)

| Functions | |
| :--- | :--- |
| [`libraries_in`](#libraries_in) | add a library directive to `o` for each name the `len` bytes at `data` hold, refusing a name that is not terminated |
| [`warns`](#warns) | whether a section of the name `name` is a GNU warning section |
| [`warning_in`](#warning_in) | add to `o` the warning directive of the GNU warning section of the name `name`, whose `len` bytes at `data` hold its text up to the first zero byte |
| [`warning_of`](#warning_of) | write the name of the GNU warning section of the warning directive `d` of `o` into `name`, and its text with a zero byte after it into `text` |
| [`libraries_of`](#libraries_of) | write the names of `o`'s library directives into `out`, each NUL-terminated, and say how many there are |

---

## Functions

### libraries_in

```mach
pub fun libraries_in(o: *Object, data: *u8, len: usize) err[Fail]
```

add a library directive to `o` for each name the `len` bytes at `data` hold,
refusing a name that is not terminated

### warns

```mach
pub fun warns(name: View) bool
```

whether a section of the name `name` is a GNU warning section

### warning_in

```mach
pub fun warning_in(o: *Object, name: View, data: *u8, len: usize) err[Fail]
```

add to `o` the warning directive of the GNU warning section of the name
`name`, whose `len` bytes at `data` hold its text up to the first zero byte

### warning_of

```mach
pub fun warning_of(o: *Object, d: *Directive, name: *Sink, text: *Sink) err[Fail]
```

write the name of the GNU warning section of the warning directive `d` of
`o` into `name`, and its text with a zero byte after it into `text`

### libraries_of

```mach
pub fun libraries_of(o: *Object, out: *Sink) res[usize, Fail]
```

write the names of `o`'s library directives into `out`, each NUL-terminated,
and say how many there are. an export directive is left to the symbol
table, a warning directive to a section of its own, and a directive of a
kind ELF has no form for is refused naming the kind

