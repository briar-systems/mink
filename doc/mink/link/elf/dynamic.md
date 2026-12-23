[mink](../../README.md) / [link](../README.md) / [elf](README.md) / **dynamic**

# mink.link.elf.dynamic

the dynamic tables of an ELF image a loader binds libraries into

an image whose output kind imports holds the program loader's path, the
dynamic symbols and their names, the GNU and SysV hash tables, the loader's
relocations and the dynamic section, each a table its declarer reserves
before layout and a measure sizes from the laid out image, so layout places
them and the writer computes no address of a table. the declarer refuses an
image for a host that names no program loader. the measures and the writer
read one plan of the tables, so no table is sized from one list and written
from another.

the dynamic section names each library the image loads in the order the link
first names each, the functions and arrays the loader runs at start and
exit, the tables, DT_DEBUG for an image no other image maps, and DF_1_PIE
for an executable the loader may place anywhere, and DT_FLAGS with each bit
of the flag rows whose sites the image holds. the dynamic symbols are the null symbol, an
undefined symbol per import the loader binds and per name nothing defines
that a site binds, then every export, which the GNU hash table hashes,
ordered by bucket. the hash tables follow the reference algorithms, sized
with a GNU bucket per four hashed symbols, a bloom filter of twelve bits per
symbol rounded up to the next power of two words and a shift of 26, and a
SysV bucket per dynamic symbol.

every loader relocation site of the link takes one relocation, written
through the row of the pair's relocation set for the kind the dynamic rows
give its place's slot role and what the loader does there, to the table
the row names: a rebased word or GOT slot RELATIVE, a bound GOT slot
GLOB_DAT, which a pair whose psABI has none writes under its address
width's absolute key, a bound word the absolute kind of its own relocation,
a slot
holding a thread pointer offset the pair's TPOFF kind of its address width,
bound or not, and a copy COPY in the loader's table, a slot of the GOT of
the PLT JUMP_SLOT in the table the loader binds lazily, which DT_JMPREL
names. a RELA image's rebase holds the word the link wrote at the site as
its addend, a bind its relocation's addend, and a
REL image keeps them in place. the relocation table is .rela.dyn or
.rel.dyn as the pair's RELATIVE row keeps its addend. an import the image
keeps a copy of is defined at the copy and hashed with the exports, as is
every other name of that storage, so every image binds the one copy. an
import an executable takes the address of through its PLT entry is valued at
that entry, undefined, and hashed with the exports for the loader to find
it, so every image takes the function's address as that entry's, as the
psABIs state for a function address in an executable.

Source: [`src/link/elf/dynamic.mach`](../../../../src/link/elf/dynamic.mach)

Uses types from [`mink.catalog.output`](../../catalog/output.md), [`mink.link.boundary`](../boundary.md), [`mink.link.collect`](../collect.md), [`mink.link.dynamic`](../dynamic.md), [`mink.link.input`](../input.md), [`mink.link.reserve`](../reserve.md), [`mink.model.section`](../../model/section.md), [`mink.reloc.row`](../../reloc/row.md).

| Type | | |
| :--- | :--- | :--- |
| [`Width`](#width) | `tag` | the size of one entry of a table |
| [`When`](#when) | `tag` | what an image holds a dynamic table for |
| [`Part`](#part) | `rec` | a dynamic table |
| [`Form`](#form) | `rec` | where the loader's relocations keep their addends, which the pair's RELATIVE row states |
| [`Present`](#present) | `rec` | which of the tables an image holds only for some images it holds |
| [`Words`](#words) | `rec` | a relocation kind by the address width of the image's class |
| [`Applied`](#applied) | `tag` | the relocation kind the loader applies at a site |
| [`Run`](#run) | `tag` | the table a loader relocation is written to |
| [`Act`](#act) | `tag` | what the loader does at a site, the way a row states it |
| [`Loader`](#loader) | `rec` | the ELF dynamic rows: the relocation a site takes and the table it goes to, by its place and what the loader does there, one row per pair of the two, every pair |
| [`Sets`](#sets) | `tag` | when a flag row sets its bit |
| [`Flag`](#flag) | `rec` | a bit of DT_FLAGS an image sets |
| [`Origin`](#origin) | `tag` | what an image's symbol value counts from |
| [`Valued`](#valued) | `rec` | where an image writes a symbol's value from, in .symtab and .dynsym alike |
| [`From`](#from) | `tag` | what a dynamic symbol is |
| [`Copied`](#copied) | `rec` | an import the image keeps a copy of |
| [`Dynsym`](#dynsym) | `rec` | a dynamic symbol after the null symbol |
| [`Defined`](#defined) | `rec` | a version the image defines |
| [`Needed`](#needed) | `rec` | a version of a library the image loads that an import needs |
| [`Addressed`](#addressed) | `rec` | the entry of its own a fixed image names an import at, as its PLT entry stands for a library function whose address it takes |
| [`Plan`](#plan) | `rec` | what the dynamic tables hold, which the measures and the writer read |
| [`Laid`](#laid) | `rec` | where layout put a dynamic table |
| [`Written`](#written) | `rec` | a dynamic table as the image writer places it: the output section it fills alone, and that section's header fields and body |
| [`Tables`](#tables) | `rec` | the dynamic tables of an image, in the order they are declared |

| Functions | |
| :--- | :--- |
| [`present`](#present-1) | which tables an image of kind `k` with the dynamic record `d` holds: the program loader's path when the loader starts it, version definitions for a library the loader maps, which defines its base version, or for an image exporting a versioned symbol, version needs for an import of a version, and the lazily bound relocations where a call goes through a PLT entry |
| [`form_of`](#form_of) | the form of the loader's relocations of the pair `relocs` |
| [`interpreter`](#interpreter) | the program loader's path of `h`, refused naming the host when it names none |
| [`plan_init`](#plan_init) | an empty plan whose tables allocate in `a` |
| [`plan_dnit`](#plan_dnit) | release every table of a plan |
| [`plan`](#plan-1) | the plan of the dynamic tables of `img` |
| [`gnu_hash`](#gnu_hash) | the GNU hash of `v` |
| [`sysv_hash`](#sysv_hash) | the SysV ELF hash of `v` |
| [`measure_symbols`](#measure_symbols) | the bytes of the dynamic symbols of `img`, the null symbol among them, through its plan |
| [`measure_strings`](#measure_strings) | the bytes of the dynamic string table of `img`, through its plan |
| [`measure_hash`](#measure_hash) | the bytes of the SysV hash table of `img`, through its plan |
| [`measure_gnu_hash`](#measure_gnu_hash) | the bytes of the GNU hash table of `img`, through its plan |
| [`measure_dynamic`](#measure_dynamic) | the bytes of the dynamic section of `img`, through its plan |
| [`measure_versym`](#measure_versym) | the bytes of the symbol version table of `img`, through its plan |
| [`measure_verdef`](#measure_verdef) | the bytes of the version definitions of `img`, through its plan |
| [`measure_verneed`](#measure_verneed) | the bytes of the version needs of `img`, through its plan |
| [`measure_interp`](#measure_interp) | the program loader's path and its terminating NUL |
| [`measure_relocs`](#measure_relocs) | a record for each loader relocation site of the loader's table |
| [`measure_plt_relocs`](#measure_plt_relocs) | a record for each loader relocation site the loader binds lazily |
| [`interp_of`](#interp_of) | the reservation of the program loader's path, which PT_INTERP locates |
| [`dynamic_of`](#dynamic_of) | the reservation of the dynamic section, which PT_DYNAMIC locates |
| [`tables_init`](#tables_init) | an empty list of dynamic tables whose list allocates in `a` |
| [`tables_dnit`](#tables_dnit) | release the list of dynamic tables and every body the model has not taken |
| [`written_in`](#written_in) | the dynamic table that fills the output section `id`, none for one that holds none |
| [`write`](#write) | build every dynamic table of `img` for the model `m` of the machine `mc`, into `out`, each body held until the model takes it |
| [`symbol_index`](#symbol_index) | the index of the section a symbol's value lies in, or the reserved index of an absolute one |
| [`symbol_value`](#symbol_value) | the value an image writes for the symbol `s` that layout put at `at`, by the value row of its kind |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `INTERP` | `Measure` | `Measure{...}` | the measures of the dynamic tables |
| `SYMBOLS` | `Measure` | `Measure{...}` |  |
| `STRINGS` | `Measure` | `Measure{...}` |  |
| `HASH` | `Measure` | `Measure{...}` |  |
| `GNU_HASH` | `Measure` | `Measure{...}` |  |
| `RELOCS` | `Measure` | `Measure{...}` |  |
| `DYNAMIC` | `Measure` | `Measure{...}` |  |
| `VERSYM` | `Measure` | `Measure{...}` |  |
| `VERDEF` | `Measure` | `Measure{...}` |  |
| `VERNEED` | `Measure` | `Measure{...}` |  |
| `PLT_RELOCS` | `Measure` | `Measure{...}` |  |
| `BOUNDS` | `mink.link.boundary.Bounds` | `boundary.Bounds{...}` | the symbols an ELF link defines at places of its layout |
| `TABLES` | `Declarer` | `Declarer{...}` | the dynamic tables an ELF image whose kind imports holds |
| `PLANNER` | `Planner` | `Planner{...}` | what makes the plan the ELF measures and writer read |
| `INIT` | `Called` | `Called{...}` | the functions the loader of a dynamic image calls at start and exit, which DT_INIT and DT_FINI name, as the gABI states |
| `FINI` | `Called` | `Called{...}` |  |
| `CALLS` | `mink.link.collect.Calls` | `collect.Calls{...}` | the functions an ELF loader calls by name |
| `PARTS` | `mink.link.collect.Parts` | `collect.Parts{...}` | the parts of one body of code an ELF link keeps whole |

## Types

### Width

```mach
pub tag Width: u8 {
    none;
    half;
    word;
    symbol;
    rel;
    rela;
    entry;
}
```

the size of one entry of a table

| Case | Payload | |
| :--- | :--- | :--- |
| `none` |  | it has no entries of one size |
| `half` |  | a 16-bit half word |
| `word` |  | a 32-bit word |
| `symbol` |  | a symbol of the class |
| `rel` |  | a REL record of the class |
| `rela` |  | a RELA record of the class |
| `entry` |  | a dynamic entry of the class |

### When

```mach
pub tag When: u8 {
    always;
    entered;
    version;
    defines;
    needs;
    lazy;
}
```

what an image holds a dynamic table for

| Case | Payload | |
| :--- | :--- | :--- |
| `always` |  | every image whose kind imports |
| `entered` |  | an image the loader starts, whose program loader is named |
| `version` |  | an image that writes symbol versions |
| `defines` |  | an image that defines versions, as a shared library defines its base version |
| `needs` |  | an image that needs versions of the libraries it loads |
| `lazy` |  | an image whose calls go through PLT entries the loader binds lazily |

### Part

```mach
pub rec Part {
    name:    str;
    kind:    *mink.model.section.Kind;
    flags:   mink.model.section.Flags;
    region:  *mink.link.reserve.Region;
    type:    *Constant;
    measure: *Measure;
    align:   u64;
    width:   Width;
    link:    *Part;
    locals:  bool;
    counted: bool;
    when:    When;
    reason:  str;
    anchor:  opt[*Anchor];
    applies: opt[*SlotRole];
}
```

a dynamic table

| Field | Type | |
| :--- | :--- | :--- |
| `name` | `str` | its section's name |
| `kind` | `*mink.model.section.Kind` | the role its section plays |
| `flags` | `mink.model.section.Flags` | its flags |
| `region` | `*mink.link.reserve.Region` | the region whose end layout puts it at |
| `type` | `*Constant` | its sh_type |
| `measure` | `*Measure` | what sizes it |
| `align` | `u64` | its alignment, zero for the width of the class's addresses |
| `width` | `Width` | the size of one of its entries |
| `link` | `*Part` | the table its sh_link names, nil for none |
| `locals` | `bool` | its sh_info counts its local symbols, the null symbol alone |
| `counted` | `bool` | its sh_info counts the definitions or needs it holds |
| `when` | `When` | what the image holds it for |
| `reason` | `str` | why one past the limit is refused |
| `anchor` | `opt[*Anchor]` | the key a template or a bound symbol finds it by, none for none |
| `applies` | `opt[*SlotRole]` | the slot role of the table its relocations apply to alone, whose section its sh_info names under SHF_INFO_LINK as the gABI states for a relocation section, none for relocations of many sections |

### Form

```mach
pub rec Form {
    part:   *Part;
    lazy:   *Part;
    record: bool;
    table:  *DynTag;
    size:   *DynTag;
    entry:  *DynTag;
}
```

where the loader's relocations keep their addends, which the pair's
RELATIVE row states

| Field | Type | |
| :--- | :--- | :--- |
| `part` | `*Part` | the relocation table |
| `lazy` | `*Part` | the table of the relocations the loader binds lazily |
| `record` | `bool` | each record holds its addend, as RELA records do |
| `table` | `*DynTag` | the dynamic tag of the table's address, which also names the form in DT_PLTREL |
| `size` | `*DynTag` | the dynamic tag of its size |
| `entry` | `*DynTag` | the dynamic tag of the size of one record |

### Present

```mach
pub rec Present {
    imports: bool;
    entered: bool;
    defines: bool;
    needs:   bool;
    lazy:    bool;
}
```

which of the tables an image holds only for some images it holds

| Field | Type | |
| :--- | :--- | :--- |
| `imports` | `bool` | its kind imports |
| `entered` | `bool` | the loader starts it |
| `defines` | `bool` | it defines symbol versions |
| `needs` | `bool` | it needs versions of the libraries it loads |
| `lazy` | `bool` | it imports and a call goes through a PLT entry the loader binds lazily |

### Words

```mach
pub rec Words {
    word32: *Kind;
    word64: *Kind;
}
```

a relocation kind by the address width of the image's class

| Field | Type | |
| :--- | :--- | :--- |
| `word32` | `*Kind` | the kind of an image of four byte addresses |
| `word64` | `*Kind` | the kind of an image of eight byte addresses |

### Applied

```mach
pub tag Applied: u8 {
    kind:  *Kind;
    words: Words;
    own;
}
```

the relocation kind the loader applies at a site

| Case | Payload | |
| :--- | :--- | :--- |
| `kind` | `*Kind` | this kind |
| `words` | `Words` | the kind of the image's address width |
| `own` |  | the kind of the relocation whose field the site is |

### Run

```mach
pub tag Run: u8 {
    loader;
    lazy;
}
```

the table a loader relocation is written to

| Case | Payload | |
| :--- | :--- | :--- |
| `loader` |  | the loader's relocation table |
| `lazy` |  | the table of the relocations the loader binds lazily |

### Act

```mach
pub tag Act: u8 {
    rebase;
    bind;
}
```

what the loader does at a site, the way a row states it

| Case | Payload | |
| :--- | :--- | :--- |
| `rebase` |  | it moves the address the site holds |
| `bind` |  | it binds the site to its name |

### Loader

```mach
pub rec Loader {
    role:    opt[*SlotRole];
    act:     Act;
    word:    u8;
    applied: Applied;
    run:     Run;
    held:    u8;
}
```

the ELF dynamic rows: the relocation a site takes and the table it goes to,
by its place and what the loader does there, one row per pair of the two,
every pair

| Field | Type | |
| :--- | :--- | :--- |
| `role` | `opt[*SlotRole]` | the slot role of the table the site is a slot of, none for a relocation's field |
| `act` | `Act` | what the loader does there |
| `word` | `u8` | the word of its slot the site is, from zero |
| `applied` | `Applied` | the relocation it takes |
| `run` | `Run` | the table it is written to |
| `held` | `u8` | how many words past the site the word lies that holds the addend of a rebase, which the link wrote there, as a thread-local descriptor's argument holds the offset its resolver reads |

### Sets

```mach
pub tag Sets: u8 {
    thread;
}
```

when a flag row sets its bit

| Case | Payload | |
| :--- | :--- | :--- |
| `thread` |  | a loader relocation site holds a thread pointer offset |

### Flag

```mach
pub rec Flag {
    bit:    *Constant;
    output: Axis;
    sets:   Sets;
}
```

a bit of DT_FLAGS an image sets

| Field | Type | |
| :--- | :--- | :--- |
| `bit` | `*Constant` | the bit |
| `output` | `Axis` | over the output kind's capabilities |
| `sets` | `Sets` | which of the image's loader relocation sites set it |

### Origin

```mach
pub tag Origin: u8 {
    address;
    block;
}
```

what an image's symbol value counts from

| Case | Payload | |
| :--- | :--- | :--- |
| `address` |  | its address |
| `block` |  | the start of the image's thread-local block, the PT_TLS template |

### Valued

```mach
pub rec Valued {
    name:   str;
    kind:   Axis;
    origin: Origin;
}
```

where an image writes a symbol's value from, in .symtab and .dynsym alike

| Field | Type | |
| :--- | :--- | :--- |
| `name` | `str` | the row's name |
| `kind` | `Axis` | over the symbol kind's capabilities |
| `origin` | `Origin` | what its value counts from |

### From

```mach
pub tag From: u8 {
    imported: Id[Import];
    absent:   Id[Name];
    exported: Id[Export];
    copied:   Copied;
}
```

what a dynamic symbol is

| Case | Payload | |
| :--- | :--- | :--- |
| `imported` | `Id[Import]` | the import the loader binds it to |
| `absent` | `Id[Name]` | a name nothing defines, which a site binds |
| `exported` | `Id[Export]` | a definition the image exports |
| `copied` | `Copied` | an import the image keeps a copy of, which it defines and exports at the copy so every image binds the one copy |

### Copied

```mach
pub rec Copied {
    import: Id[Import];
    slot:   u32;
}
```

an import the image keeps a copy of

| Field | Type | |
| :--- | :--- | :--- |
| `import` | `Id[Import]` | the import |
| `slot` | `u32` | its copy, among the entries of the copy role |

### Dynsym

```mach
pub rec Dynsym {
    name:   Id[Name];
    from:   From;
    hash:   u32;
    bucket: u32;
    at:     u32;
}
```

a dynamic symbol after the null symbol

| Field | Type | |
| :--- | :--- | :--- |
| `name` | `Id[Name]` | its link name |
| `from` | `From` | what it is |
| `hash` | `u32` | its GNU hash, for a hashed symbol |
| `bucket` | `u32` | its GNU hash bucket, for a hashed symbol |
| `at` | `u32` | its place among the hashed symbols before they are ordered |

### Defined

```mach
pub rec Defined {
    name:   Id[Name];
    string: Id[Name];
}
```

a version the image defines

| Field | Type | |
| :--- | :--- | :--- |
| `name` | `Id[Name]` | its name, in the link's names |
| `string` | `Id[Name]` | its name in the string table |

### Needed

```mach
pub rec Needed {
    name:   Id[Name];
    index:  u16;
    string: Id[Name];
    next:   u32;
}
```

a version of a library the image loads that an import needs

| Field | Type | |
| :--- | :--- | :--- |
| `name` | `Id[Name]` | its name, in the link's names |
| `index` | `u16` | the version index its symbols' .gnu.version entries hold |
| `string` | `Id[Name]` | its name in the string table |
| `next` | `u32` | the next version the same library is needed at, plus one, zero for none |

### Addressed

```mach
pub rec Addressed {
    role: *SlotRole;
    at:   u32;
}
```

the entry of its own a fixed image names an import at, as its PLT entry
stands for a library function whose address it takes

| Field | Type | |
| :--- | :--- | :--- |
| `role` | `*SlotRole` | the slot role of the entry |
| `at` | `u32` | the entry's index among the role's entries plus one, zero for none |

### Plan

```mach
pub rec Plan {
    libraries: Vector[Id[Name]];
    symbols:   Table[Dynsym];
    hashed:    u32;
    imports:   Vector[u32];
    copies:    Vector[u32];
    addressed: Vector[Addressed];
    absent:    Vector[u32];
    exported:  Vector[u32];
    strings:   Strtab;
    names:     Vector[Id[Name]];
    buckets:   u32;
    words:     u32;
    present:   Present;
    soname:    opt[Id[Name]];
    defined:   Table[Defined];
    needed:    Table[Needed];
    heads:     Vector[u32];
    versions:  Vector[u16];
}
```

what the dynamic tables hold, which the measures and the writer read

| Field | Type | |
| :--- | :--- | :--- |
| `libraries` | `Vector[Id[Name]]` | the loader names of the libraries the image loads, in order |
| `symbols` | `Table[Dynsym]` | the dynamic symbols after the null symbol, the hashed last |
| `hashed` | `u32` | how many hashed symbols end the symbols |
| `imports` | `Vector[u32]` | per import, the index of its dynamic symbol |
| `copies` | `Vector[u32]` | per import that heads the imports bound alike, its copy plus one, zero for an import the image keeps no copy of |
| `addressed` | `Vector[Addressed]` | per import that heads the imports bound alike, the entry the image names it at |
| `absent` | `Vector[u32]` | per name of the link, the index of its dynamic symbol, zero for none |
| `exported` | `Vector[u32]` | per binding, the index of the dynamic symbol of its definition, zero for none |
| `strings` | `Strtab` | the dynamic string table |
| `names` | `Vector[Id[Name]]` | per library then per symbol, its name in the string table |
| `buckets` | `u32` | how many GNU hash buckets |
| `words` | `u32` | how many bloom filter words |
| `present` | `Present` | the tables the image holds only for some images |
| `soname` | `opt[Id[Name]]` | the name the image is known by, the file it is written to, in the string table: a library the loader maps states it, and an image that defines versions names its base version by it. none for an image that does neither |
| `defined` | `Table[Defined]` | the versions the image defines past its base version, in the order its exports first define them |
| `needed` | `Table[Needed]` | the versions the image needs of the libraries it loads |
| `heads` | `Vector[u32]` | per library, its first needed version plus one, zero for none |
| `versions` | `Vector[u16]` | per symbol, its .gnu.version entry |

### Laid

```mach
pub rec Laid {
    merged:  Id[Merged];
    offset:  u64;
    address: u64;
    file:    u64;
}
```

where layout put a dynamic table

| Field | Type | |
| :--- | :--- | :--- |
| `merged` | `Id[Merged]` | the output section holding it |
| `offset` | `u64` | where in that section it starts |
| `address` | `u64` | its address |
| `file` | `u64` | its offset in the file |

### Written

```mach
pub rec Written {
    part:    *Part;
    laid:    Laid;
    type:    u32;
    link:    u32;
    info:    u32;
    linked:  bool;
    entsize: u64;
    size:    u64;
    body:    Body;
    given:   bool;
}
```

a dynamic table as the image writer places it: the output section it fills
alone, and that section's header fields and body

| Field | Type | |
| :--- | :--- | :--- |
| `part` | `*Part` | the table |
| `laid` | `Laid` | where layout put it |
| `type` | `u32` | its sh_type |
| `link` | `u32` | its sh_link |
| `info` | `u32` | its sh_info |
| `linked` | `bool` | its sh_info is a section index, which SHF_INFO_LINK marks |
| `entsize` | `u64` | its sh_entsize |
| `size` | `u64` | the bytes its body takes |
| `body` | `Body` | its body, which the model takes once given |
| `given` | `bool` | the model holds the body |

### Tables

```mach
pub rec Tables {
    list: Vector[Written];
}
```

the dynamic tables of an image, in the order they are declared

## Functions

### present

```mach
pub fun present(k: *mink.catalog.output.Kind, d: *mink.link.dynamic.Dynamic) Present
```

which tables an image of kind `k` with the dynamic record `d` holds: the
program loader's path when the loader starts it, version definitions for a
library the loader maps, which defines its base version, or for an image
exporting a versioned symbol, version needs for an import of a version, and
the lazily bound relocations where a call goes through a PLT entry

### form_of

```mach
pub fun form_of(relocs: *mink.reloc.row.Lookup) res[*Form, Fail]
```

the form of the loader's relocations of the pair `relocs`

### interpreter

```mach
pub fun interpreter(h: *Host) res[str, Fail]
```

the program loader's path of `h`, refused naming the host when it names
none

### plan_init

```mach
pub fun plan_init(a: *std.allocator.Allocator) Plan
```

an empty plan whose tables allocate in `a`

| Parameter | |
| :--- | :--- |
| `a` | the allocator every table, vector and the string table take |
| **returns** | the empty plan, which the caller releases with plan_dnit |

### plan_dnit

```mach
pub fun plan_dnit(p: *Plan) err[Fail]
```

release every table of a plan

| Parameter | |
| :--- | :--- |
| `p` | the plan, made by plan_init |
| **returns** | the first failure releasing any of them |

### plan

```mach
pub fun plan(img: *Image, c: *Class, out: *Plan) err[Fail]
```

the plan of the dynamic tables of `img`

| Parameter | |
| :--- | :--- |
| `img` | the image, its loader relocation sites listed |
| `c` | the image's class |
| `out` | an empty plan to fill |
| **returns** | the first failure planning a table |

### gnu_hash

```mach
pub fun gnu_hash(v: View) u32
```

the GNU hash of `v`

### sysv_hash

```mach
pub fun sysv_hash(v: View) u32
```

the SysV ELF hash of `v`

### measure_symbols

```mach
pub fun measure_symbols(img: *Image) res[u64, Fail]
```

the bytes of the dynamic symbols of `img`, the null symbol among them, through its plan

| Parameter | |
| :--- | :--- |
| `img` | the laid out image |
| **returns** | the table's size in bytes |

### measure_strings

```mach
pub fun measure_strings(img: *Image) res[u64, Fail]
```

the bytes of the dynamic string table of `img`, through its plan

| Parameter | |
| :--- | :--- |
| `img` | the laid out image |
| **returns** | the table's size in bytes |

### measure_hash

```mach
pub fun measure_hash(img: *Image) res[u64, Fail]
```

the bytes of the SysV hash table of `img`, through its plan

| Parameter | |
| :--- | :--- |
| `img` | the laid out image |
| **returns** | the table's size in bytes |

### measure_gnu_hash

```mach
pub fun measure_gnu_hash(img: *Image) res[u64, Fail]
```

the bytes of the GNU hash table of `img`, through its plan

| Parameter | |
| :--- | :--- |
| `img` | the laid out image |
| **returns** | the table's size in bytes |

### measure_dynamic

```mach
pub fun measure_dynamic(img: *Image) res[u64, Fail]
```

the bytes of the dynamic section of `img`, through its plan

| Parameter | |
| :--- | :--- |
| `img` | the laid out image |
| **returns** | the table's size in bytes |

### measure_versym

```mach
pub fun measure_versym(img: *Image) res[u64, Fail]
```

the bytes of the symbol version table of `img`, through its plan

| Parameter | |
| :--- | :--- |
| `img` | the laid out image |
| **returns** | the table's size in bytes |

### measure_verdef

```mach
pub fun measure_verdef(img: *Image) res[u64, Fail]
```

the bytes of the version definitions of `img`, through its plan

| Parameter | |
| :--- | :--- |
| `img` | the laid out image |
| **returns** | the table's size in bytes |

### measure_verneed

```mach
pub fun measure_verneed(img: *Image) res[u64, Fail]
```

the bytes of the version needs of `img`, through its plan

| Parameter | |
| :--- | :--- |
| `img` | the laid out image |
| **returns** | the table's size in bytes |

### measure_interp

```mach
pub fun measure_interp(img: *Image) res[u64, Fail]
```

the program loader's path and its terminating NUL

### measure_relocs

```mach
pub fun measure_relocs(img: *Image) res[u64, Fail]
```

a record for each loader relocation site of the loader's table

### measure_plt_relocs

```mach
pub fun measure_plt_relocs(img: *Image) res[u64, Fail]
```

a record for each loader relocation site the loader binds lazily

### interp_of

```mach
pub fun interp_of(img: *Image) opt[Id[Reservation]]
```

the reservation of the program loader's path, which PT_INTERP locates

| Parameter | |
| :--- | :--- |
| `img` | the image |
| **returns** | the reservation, none for an image the loader does not start |

### dynamic_of

```mach
pub fun dynamic_of(img: *Image) opt[Id[Reservation]]
```

the reservation of the dynamic section, which PT_DYNAMIC locates

| Parameter | |
| :--- | :--- |
| `img` | the image |
| **returns** | the reservation, none for an image no loader binds libraries into |

### tables_init

```mach
pub fun tables_init(a: *std.allocator.Allocator) Tables
```

an empty list of dynamic tables whose list allocates in `a`

| Parameter | |
| :--- | :--- |
| `a` | the allocator the list takes |
| **returns** | the empty list, which the caller releases with tables_dnit |

### tables_dnit

```mach
pub fun tables_dnit(t: *Tables) err[Fail]
```

release the list of dynamic tables and every body the model has not taken

| Parameter | |
| :--- | :--- |
| `t` | the list, made by tables_init |
| **returns** | the first failure releasing a body or the list |

### written_in

```mach
pub fun written_in(t: *Tables, id: Id[Merged]) opt[*Written]
```

the dynamic table that fills the output section `id`, none for one that
holds none

### write

```mach
pub fun write(img: *Image, m: *Elf, mc: *Machine, out: *Tables) err[Fail]
```

build every dynamic table of `img` for the model `m` of the machine `mc`,
into `out`, each body held until the model takes it

### symbol_index

```mach
pub fun symbol_index(l: *Layout, s: *Symbol, in: Id[mink.link.input.Input]) res[Index, Fail]
```

the index of the section a symbol's value lies in, or the reserved index
of an absolute one

### symbol_value

```mach
pub fun symbol_value(l: *Layout, s: *Symbol, at: u64) res[u64, Fail]
```

the value an image writes for the symbol `s` that layout put at `at`, by
the value row of its kind

