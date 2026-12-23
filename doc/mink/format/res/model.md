[mink](../../README.md) / [format](../README.md) / [res](README.md) / **model**

# mink.format.res.model

the model of a 32-bit resource file, as a resource compiler writes one

a resource file is a run of resources, each a header and then its data,
every header starting on a four byte boundary. a header states the size of
the data and its own size, the resource's type and name, each a number or
a NUL-terminated string of UTF-16 code units, and, from the next four byte
boundary, the data version, the memory flags, the language, the version and
the characteristics. the first resource is an empty one whose type and name
are the number zero, which marks the file as a 32-bit one (Win32
RESOURCEHEADER). a header whose fields do not fill exactly the size it
states is held raw, as written. every string and every resource's data is
borrowed from the file.

Source: [`src/format/res/model.mach`](../../../../src/format/res/model.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Key`](#key) | `tag` | a resource's type or name |
| [`Header`](#header) | `rec` | the fields of a header after its two sizes |
| [`Body`](#body) | `tag` | what a header holds |
| [`Resource`](#resource) | `rec` | one resource |
| [`Res`](#res) | `rec` | a resource file: its resources in file order |

| Functions | |
| :--- | :--- |
| [`init`](#init) | an empty resource file whose resources live in `a`, given back with dnit |
| [`dnit`](#dnit) | release the resources of `r`, whose strings and data stay the file's |
| [`count`](#count) | how many resources the file holds, the mark among them |
| [`at`](#at) | the `i`th resource in file order |

---

## Types

### Key

```mach
pub tag Key: u8 {
    number: u16;
    text:   Bytes;
}
```

a resource's type or name

| Case | Payload | |
| :--- | :--- | :--- |
| `number` | `u16` | a number, as the header states it after the 0xffff that marks one |
| `text` | `Bytes` | the code units of a string, little endian, without its NUL |

### Header

```mach
pub rec Header {
    type:            Key;
    name:            Key;
    data_version:    u32;
    memory_flags:    u16;
    language:        u16;
    version:         u32;
    characteristics: u32;
}
```

the fields of a header after its two sizes

### Body

```mach
pub tag Body: u8 {
    header: Header;
    raw:    Raw;
}
```

what a header holds

| Case | Payload | |
| :--- | :--- | :--- |
| `header` | `Header` | its fields |
| `raw` | `Raw` | its bytes after its two sizes, whose fields do not fill exactly the size it states |

### Resource

```mach
pub rec Resource {
    offset:      u64;
    header_size: u32;
    body:        Body;
    data:        Bytes;
}
```

one resource

| Field | Type | |
| :--- | :--- | :--- |
| `offset` | `u64` | where its header starts in the file |
| `header_size` | `u32` | the size its header states, its two sizes included |
| `body` | `Body` | what its header holds |
| `data` | `Bytes` | its data |

### Res

```mach
pub rec Res {
    resources: Vector[Resource];
}
```

a resource file: its resources in file order

## Functions

### init

```mach
pub fun init(a: *std.allocator.Allocator) Res
```

an empty resource file whose resources live in `a`, given back with dnit

### dnit

```mach
pub fun dnit(r: *Res) err[Fail]
```

release the resources of `r`, whose strings and data stay the file's

### count

```mach
pub fun count(r: *Res) usize
```

how many resources the file holds, the mark among them

### at

```mach
pub fun at(r: *Res, i: usize) *Resource
```

the `i`th resource in file order

