[mink](../README.md) / [lower](README.md) / **sites**

# mink.lower.sites

what a relocated table states of its own fields, for a reader decoding it

a table of an object holds zeros or addends where a relocation will write,
so a pointer, an advance or a string offset in it means what the relocation
at its field says. a format's conversion hands a reader the table's bytes,
its relocations by the format's own symbol numbers and a way to ask what
those numbers are, and nothing here asks which format the table came from.
a field two records patch is the distance between their targets, as the
difference relocations of code the linker may resize are. every record must
be read: one no field accounts for states something the reader did not.

Source: [`src/lower/sites.mach`](../../../src/lower/sites.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Patch`](#patch) | `rec` | a relocation of the table |
| [`Located`](#located) | `rec` | where a symbol lies |
| [`Source`](#source) | `rec` | what a table's reader asks of the format reading the file |
| [`Read`](#read) | `rec` | a table to read |

| Functions | |
| :--- | :--- |
| [`sorted`](#sorted) | put the relocations of `r` in the order its fields are found by |
| [`begin`](#begin) | forget which relocations a pass over the table took |
| [`plain`](#plain) | the one relocation that patches the field at `offset`, none for a field none patches |
| [`target`](#target) | where the target of `p` lies, none for a symbol the object places nowhere |
| [`distance`](#distance) | the distance a difference states in the field at `offset`, none for a field none patches |
| [`done`](#done) | refuse a table with a relocation no field accounted for as unsupported |
| [`held`](#held) | whether a failure leaves the table as held bytes: everything but a refused allocation, what the rule on the parse shell holds raw and what an optional decoding of bytes the object keeps anyway cannot state |

---

## Types

### Patch

```mach
pub rec Patch {
    offset: u64;
    kind:   *Kind;
    symbol: u32;
    addend: i64;
    minus:  bool;
    taken:  bool;
}
```

a relocation of the table

| Field | Type | |
| :--- | :--- | :--- |
| `offset` | `u64` | the field it patches |
| `kind` | `*Kind` | what it computes |
| `symbol` | `u32` | the symbol it names, as the format numbers its symbols |
| `addend` | `i64` | its addend |
| `minus` | `bool` | it subtracts its target, as a difference's second record does |
| `taken` | `bool` | a field of the table accounts for it |

### Located

```mach
pub rec Located {
    section: u32;
    offset:  u64;
    size:    u64;
    code:    bool;
}
```

where a symbol lies

| Field | Type | |
| :--- | :--- | :--- |
| `section` | `u32` | the section, as the format numbers its sections |
| `offset` | `u64` | its offset there |
| `size` | `u64` | the size of the section |
| `code` | `bool` | the section holds code |

### Source

```mach
pub rec Source {
    ctx:      ptr;
    locate:   fun(ptr, u32) opt[Located];
    named:    fun(ptr, u32) bool;
    symbol:   fun(ptr, u32) opt[Id[Symbol]];
    section:  fun(ptr, u32) opt[Id[Section]];
    contents: fun(ptr, u32) opt[Bytes];
    by_name:  fun(ptr, str) opt[Bytes];
}
```

what a table's reader asks of the format reading the file

| Field | Type | |
| :--- | :--- | :--- |
| `ctx` | `ptr` | the format's state |
| `locate` | `fun(ptr, u32) opt[Located]` | where a symbol lies, none for a symbol placed in no section of the neutral object |
| `named` | `fun(ptr, u32) bool` | whether a symbol has a neutral form |
| `symbol` | `fun(ptr, u32) opt[Id[Symbol]]` | the neutral symbol of a symbol, none before the symbols are read |
| `section` | `fun(ptr, u32) opt[Id[Section]]` | the neutral section of a section, none before the sections are read |
| `contents` | `fun(ptr, u32) opt[Bytes]` | the bytes of a section, none where they are not held plain |
| `by_name` | `fun(ptr, str) opt[Bytes]` | the bytes of the section of a name, none for none |

### Read

```mach
pub rec Read {
    bytes:   Bytes;
    order:   Order;
    address: u8;
    patches: Vector[Patch];
    source:  Source;
}
```

a table to read

| Field | Type | |
| :--- | :--- | :--- |
| `bytes` | `Bytes` | its bytes |
| `order` | `Order` | the byte order they are in |
| `address` | `u8` | the bytes of an address of the file's architecture |
| `patches` | `Vector[Patch]` | its relocations, ascending by offset |
| `source` | `Source` | what the reader asks the format |

## Functions

### sorted

```mach
pub fun sorted(r: *Read)
```

put the relocations of `r` in the order its fields are found by

### begin

```mach
pub fun begin(r: *Read)
```

forget which relocations a pass over the table took

### plain

```mach
pub fun plain(r: *Read, offset: u64) res[opt[*Patch], Fail]
```

the one relocation that patches the field at `offset`, none for a field
none patches. a field a difference patches holds no one target, which a
reader that asks this cannot state

### target

```mach
pub fun target(r: *Read, p: *Patch) opt[Located]
```

where the target of `p` lies, none for a symbol the object places nowhere

### distance

```mach
pub fun distance(r: *Read, offset: u64) res[opt[u64], Fail]
```

the distance a difference states in the field at `offset`, none for a field
none patches. anything but one difference between two places of one section
is refused as unsupported

### done

```mach
pub fun done(r: *Read) err[Fail]
```

refuse a table with a relocation no field accounted for as unsupported

### held

```mach
pub fun held(f: Fail) bool
```

whether a failure leaves the table as held bytes: everything but a refused
allocation, what the rule on the parse shell holds raw and what an optional
decoding of bytes the object keeps anyway cannot state

