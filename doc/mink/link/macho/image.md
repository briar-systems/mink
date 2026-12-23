[mink](../../README.md) / [link](../README.md) / [macho](README.md) / **image**

# mink.link.macho.image

the Mach-O image writer: an executable or a dylib from the image record of
a link

every address, file offset and size of a section comes from the layout
record, and every byte of one from the relocated record, so the writer
computes no address of the layout. it builds the Mach-O model the Mach-O
writer turns into bytes. the header takes its cpu type and subtype from the
architecture's code, the settled capability bits and the traits, and its file
type and the flags of that type from the row of the output kind. a segment
command maps each segment of the layout under the name of its format's
segment, an executable's page zero below it reaching up to the image base,
and __LINKEDIT after the last. an executable's LC_LOAD_DYLINKER names the
system's loader and its LC_MAIN the entry, and a dylib's LC_ID_DYLIB its
install name, the runtime search prefix before the file name the image is
written to, which an image that links against it loads it by.
LC_BUILD_VERSION states the platform of the environment, the oldest version
of the target or else of the system, and the target's SDK. LC_LOAD_DYLIB, or
LC_LOAD_WEAK_DYLIB where every import from it is weak, names each library the
image loads with its install name and versions, its place among them the
two-level ordinal its imports bind through, LC_RPATH each directory a runtime
search path finds one of them in, and a main executable loads the libraries
the system links every program against, as dyld refuses to run one that loads
no libSystem. the link-edit data is the rebases and binds, the export trie,
the function starts, the data in code, the symbol table, the indirect symbol
table and the names, each through its codec, and LC_UUID a hash of the image.
the export trie and the symbol table carry every definition the image
exports, an executable's own __mh_execute_header at the mach header among
them, a dylib's __mh_dylib_header there kept to itself and listed in neither,
each relative to the headers in the image's first section, the trie in
LC_DYLD_EXPORTS_TRIE where the loader binds through chained fixups and in
LC_DYLD_INFO_ONLY's export range before. the symbol table ends with an
undefined symbol per import, by name, its library's ordinal in its
description. a section holding a table of symbol pointers or stubs takes its
type, and each of its slots an indirect symbol table entry in order, the
symbol the loader binds it to or the local marker. the writer writes each
lazy pointer with its stub helper entry's address and emits the stub helper
from its templates, each entry naming where its lazy binding lies. each
thread-local variable descriptor binds the loader's accessor and holds the
variable's offset in the thread-local template, its section and the section
of the pointers to it taking their types, and the header states
MH_HAS_TLV_DESCRIPTORS where the image holds one. where the link reserves a
code signature at the end of the file, LC_CODE_SIGNATURE names an ad hoc
superblob after every other link-edit blob, sized from the offset it starts
at and the identifier the output's file name gives, whose code directory the
Mach-O writer hashes once every byte before it is written.

an address the image holds is rebased and a slot or pointer the loader binds
is bound: through chained fixups from the version the system binds through
them on, and through rebase, bind, weak bind and lazy bind opcodes before it.
the loader takes one of the weak definitions images export of a name for all
of them, so a pointer to one is bound rather than rebased, to the image's own
definition too: a chained import finds it by the special ordinal that looks
in every image, and the opcodes bind it first where its ordinal says and list
it by name in the weak bind stream, which also names each strong definition
the image exports in place of a library's weak one. the header states
MH_WEAK_DEFINES and MH_BINDS_TO_WEAK where the image holds such definitions
and pointers. a link that needs what the image cannot hold yet is refused,
naming what it needs.

Source: [`src/link/macho/image.mach`](../../../../src/link/macho/image.mach)

Uses types from [`mink.link.boundary`](../boundary.md), [`mink.link.reserve`](../reserve.md).

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `WRITER` | `Writer` | `Writer{...}` | the Mach-O image writer, which builds executables and dylibs |
| `BOUNDS` | `mink.link.boundary.Bounds` | `boundary.Bounds{...}` | the symbols a Mach-O link defines at places of its layout |
| `SIGNATURE` | `mink.link.reserve.Measure` | `reserve.Measure{...}` | the measure of the code signature, which the writer reads at the offset it starts at |
| `SIGNATURE_TABLE` | `Declarer` | `Declarer{...}` | the code signature, declared after all else in the file |
| `ACCESSOR_WORDS` | `Declarer` | `Declarer{...}` | the words of the tables the loader fixes up |
| `MEASURES` | `Measures` | `Measures{...}` |  |

