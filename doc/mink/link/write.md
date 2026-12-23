[mink](../README.md) / [link](README.md) / **write**

# mink.link.write

the write phase: the image record through its format's image writer

an image whose kind exports, written by a writer that makes an interface
file, comes with that file, the one a later link binds against the image
through in its place, as a DLL's import library.

Source: [`src/link/write.mach`](../../../src/link/write.mach)

| Type | | |
| :--- | :--- | :--- |
| [`In`](#in) | `rec` | what the write phase reads |
| [`Started`](#started) | `tag` | where the written image starts, the entry the link resolved and gave the image |
| [`Written`](#written) | `rec` | what a link writes |

| Functions | |
| :--- | :--- |
| [`init`](#init) | nothing written yet, in `a` |
| [`dnit`](#dnit) | give back what `w` holds |
| [`run`](#run) | the image's bytes, and its interface file where it has one, into `out`, which holds nothing before |
| [`started_dnit`](#started_dnit) | give back the spelling `s` owns, for a caller that takes a written link apart rather than giving it all back with dnit |

---

## Types

### In

```mach
pub rec In {
    a:       *std.allocator.Allocator;
    writers: *Writers;
    image:   *Image;
}
```

what the write phase reads

| Field | Type | |
| :--- | :--- | :--- |
| `a` | `*std.allocator.Allocator` | the allocator the image's bytes live in |
| `writers` | `*Writers` | the output format's image writers |
| `image` | `*Image` | what the link built |

### Started

```mach
pub tag Started: u8 {
    none;
    points;
    absent: OwnedString;
    symbol: OwnedString;
}
```

where the written image starts, the entry the link resolved and gave the
image

| Case | Payload | |
| :--- | :--- | :--- |
| `none` |  | its kind starts at no entry, as a library or an object does |
| `points` |  | it names its own entry points, which its format states, as a SPIR-V module does |
| `absent` | `OwnedString` | its kind starts at the entry symbol of this spelling, which the host leaves optional and the link defines nowhere, so it starts at none |
| `symbol` | `OwnedString` | it starts at the entry symbol of this spelling |

### Written

```mach
pub rec Written {
    image:     Sink;
    interface: opt[Sink];
    entry:     Started;
}
```

what a link writes

| Field | Type | |
| :--- | :--- | :--- |
| `image` | `Sink` | the image's bytes |
| `interface` | `opt[Sink]` | the bytes of the file a later link binds against the image through in its place, none for an image whose kind exports nothing or whose format's links bind against the image itself |
| `entry` | `Started` | where the image starts |

## Functions

### init

```mach
pub fun init(a: *std.allocator.Allocator) Written
```

nothing written yet, in `a`

### dnit

```mach
pub fun dnit(w: *Written) err[Fail]
```

give back what `w` holds

### run

```mach
pub fun run(in: *In, out: *Written) err[Fail]
```

the image's bytes, and its interface file where it has one, into `out`,
which holds nothing before

### started_dnit

```mach
pub fun started_dnit(s: *Started) err[Fail]
```

give back the spelling `s` owns, for a caller that takes a written link
apart rather than giving it all back with dnit

