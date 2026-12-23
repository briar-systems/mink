[mink](../../README.md) / [format](../README.md) / [ar](README.md) / **model**

# mink.format.ar.model

the archive model

an archive is a magic and a run of members, each a 60 byte header, a body
and a pad byte to an even offset. an ARM64EC or ARM64X library states a
second index in its EC symbol map, the symbols of its ARM64EC and x64
members. the model keeps every header field exactly
as written, text and padding included, and borrows each body from the input,
so writing a model gives back the bytes it was read from. a symbol table is
kept as the member it is, with its entries decoded beside it. an archive
need not have one.

Source: [`src/format/ar/model.mach`](../../../../src/format/ar/model.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Header`](#header) | `rec` | the fixed fields of a member header, each text padded with spaces |
| [`Role`](#role) | `rec` | what a member is |
| [`Special`](#special) | `rec` | a member name that is a table of the archive rather than a file |
| [`Entry`](#entry) | `rec` | one symbol of a symbol table: its name, borrowed from the table, and the offset of the header of the member that defines it |
| [`Member`](#member) | `rec` | header:  the header as written at:      the offset of the header size:    the size the header states role:    what the member is name:    the resolved name named:   how many bytes at the start of the body are the name body:    the body as written, the name included, empty when held is false held:    whether the archive holds the body |
| [`Archive`](#archive) | `rec` | thin:    whether members are references to files store:   the bytes the model owns, none for a model read from an input members: the members in order entries: the entries of every symbol table |

| Functions | |
| :--- | :--- |
| [`special`](#special-1) | the role `name` is the name of, nil for a file |
| [`special_name`](#special_name) | the name a role's member carries in an archive, nil for a file |
| [`payload`](#payload) | the bytes of a member after its inline name |
| [`bytes`](#bytes) | the bytes `h` holds |
| [`borrowed`](#borrowed) | `b` as bytes held by reference |
| [`init`](#init) | an empty archive model whose store and vectors allocate from `a` |
| [`dnit`](#dnit) | give everything the archive owns back, reporting the first refusal |
| [`same`](#same) | whether the `n` bytes at `p` are the `n` bytes at `q` |
| [`locate`](#locate) | the record that holds byte `offset` of the archive, a nil record when none does |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `MAGIC_LEN` | `usize` | `8` | the bytes of the magic an archive opens with |
| `HEADER_LEN` | `usize` | `60` | the bytes of a member header |
| `MAGIC_ARCH` | `[8]u8` | `[8]u8{...}` | the magic of an archive that holds its members |
| `MAGIC_THIN` | `[8]u8` | `[8]u8{...}` | the magic of a thin archive |
| `FMAG` | `[2]u8` | `[2]u8{...}` | the two bytes that end every member header |
| `NONE` | `u8` | `0` | how a symbol table is laid out |
| `GNU` | `u8` | `1` | the System V and GNU symbol table layout |
| `WINDOWS` | `u8` | `2` | the layout of the second linker member |
| `BSD` | `u8` | `3` | the ranlib layout |
| `EC` | `u8` | `4` | the layout of the EC symbol map |
| `OBJECT` | `Role` | `Role{...}` | a member that is a file |
| `SYMTAB` | `Role` | `Role{...}` | the symbol table of 32 bit offsets, the first linker member of a Windows library |
| `SYMTAB64` | `Role` | `Role{...}` | the symbol table of 64 bit offsets |
| `LINKER2` | `Role` | `Role{...}` | the second linker member of a Windows library |
| `SYMDEF` | `Role` | `Role{...}` | the ranlib table of 32 bit offsets |
| `SYMDEF64` | `Role` | `Role{...}` | the ranlib table of 64 bit offsets |
| `LONGNAMES` | `Role` | `Role{...}` | the table of names too long for a header |
| `ECSYMBOLS` | `Role` | `Role{...}` | the EC symbol map of an ARM64EC or ARM64X library |

## Types

### Header

```mach
pub rec Header {
    name: [16]u8;
    date: [12]u8;
    uid:  [6]u8;
    gid:  [6]u8;
    mode: [8]u8;
    size: [10]u8;
    fmag: [2]u8;
}
```

the fixed fields of a member header, each text padded with spaces

### Role

```mach
pub rec Role {
    name:   str;
    family: u8;
    wide:   bool;
}
```

what a member is

| Field | Type | |
| :--- | :--- | :--- |
| `name` | `str` | how a dump spells it |
| `family` | `u8` | the layout of the symbol table it is, none for the rest |
| `wide` | `bool` | whether a symbol table holds 64 bit numbers |

### Special

```mach
pub rec Special {
    name: str;
    role: *Role;
}
```

a member name that is a table of the archive rather than a file

### Entry

```mach
pub rec Entry {
    name:   Held;
    member: u64;
}
```

one symbol of a symbol table: its name, borrowed from the table, and the
offset of the header of the member that defines it

### Member

```mach
pub rec Member {
    header:  Header;
    at:      u64;
    size:    u64;
    role:    *Role;
    name:    Held;
    named:   usize;
    body:    Held;
    held:    bool;
    padded:  bool;
    pad:     u8;
    first:   usize;
    entries: usize;
}
```

header:  the header as written
at:      the offset of the header
size:    the size the header states
role:    what the member is
name:    the resolved name
named:   how many bytes at the start of the body are the name
body:    the body as written, the name included, empty when held is false
held:    whether the archive holds the body. a thin archive refers to the
         file of each member instead
padded:  whether a pad byte follows the body
pad:     the pad byte
first:   the first of the member's entries, for a symbol table
entries: how many entries it has

### Archive

```mach
pub rec Archive {
    thin:    bool;
    store:   Store;
    members: Vector[Member];
    entries: Vector[Entry];
}
```

thin:    whether members are references to files
store:   the bytes the model owns, none for a model read from an input
members: the members in order
entries: the entries of every symbol table

## Functions

### special

```mach
pub fun special(name: Bytes) *Role
```

the role `name` is the name of, nil for a file

### special_name

```mach
pub fun special_name(role: *Role) str
```

the name a role's member carries in an archive, nil for a file

### payload

```mach
pub fun payload(a: *Archive, m: *Member) Bytes
```

the bytes of a member after its inline name

### bytes

```mach
pub fun bytes(a: *Archive, h: *Held) Bytes
```

the bytes `h` holds

### borrowed

```mach
pub fun borrowed(b: Bytes) Held
```

`b` as bytes held by reference

### init

```mach
pub fun init(a: *std.allocator.Allocator, thin: bool) Archive
```

an empty archive model whose store and vectors allocate from `a`

| Parameter | |
| :--- | :--- |
| `a` | the allocator the model draws from |
| `thin` | whether members are references to files |
| **returns** | the model, owned by the caller and released by dnit |

### dnit

```mach
pub fun dnit(m: *Archive) err[Fail]
```

give everything the archive owns back, reporting the first refusal

### same

```mach
pub fun same(p: *u8, q: *u8, n: usize) bool
```

whether the `n` bytes at `p` are the `n` bytes at `q`

### locate

```mach
pub fun locate(a: *Archive, offset: u64) Location
```

the record that holds byte `offset` of the archive, a nil record when none
does

