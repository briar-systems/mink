[mink](../README.md) / [link](README.md) / **placement**

# mink.link.placement

the text of a layout file, which `mink link --layout` names

a layout is a text file of lines, each a placement key of the link without
its dashes: `key`, or `key = value`, with spaces or tabs around the `=` and at
either end of the line. a blank line and a line whose first byte past its
spaces is `#` state nothing. the layout reads only the shape of its lines, and
which keys exist and what a value means is the flag table's. a line that
names no key, a key with an empty value, a key followed by anything but `=`
and a zero byte are refused, naming the line.

Source: [`src/link/placement.mach`](../../../src/link/placement.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Line`](#line) | `rec` | one line of a layout file that states a key |
| [`LayoutFile`](#layoutfile) | `rec` | a layout file as it is read |

| Functions | |
| :--- | :--- |
| [`init`](#init) | a layout file of no lines, to read one into |
| [`read`](#read) | read the layout file at `path` |
| [`dnit`](#dnit) | give back what the layout file holds |

---

## Types

### Line

```mach
pub rec Line {
    line:  u64;
    key:   str;
    value: str;
}
```

one line of a layout file that states a key

| Field | Type | |
| :--- | :--- | :--- |
| `line` | `u64` | its number, the first line one |
| `key` | `str` | the key, a flag's long name without its dashes |
| `value` | `str` | what follows its `=`, nil where nothing does |

### LayoutFile

```mach
pub rec LayoutFile {
    path:  str;
    bytes: Vector[u8];
    lines: Vector[Line];
}
```

a layout file as it is read

| Field | Type | |
| :--- | :--- | :--- |
| `path` | `str` | the file it was read from |
| `bytes` | `Vector[u8]` | its text, a zero written after each key and value, which every line's key and value point into |
| `lines` | `Vector[Line]` | the lines that state a key, in the order the file states them |

## Functions

### init

```mach
pub fun init(a: *std.allocator.Allocator) LayoutFile
```

a layout file of no lines, to read one into

| Parameter | |
| :--- | :--- |
| `a` | the allocator its tables live in |
| **returns** | the empty file, released with dnit |

### read

```mach
pub fun read(p: *LayoutFile, a: *std.allocator.Allocator, path: str) err[Fail]
```

read the layout file at `path`

| Parameter | |
| :--- | :--- |
| `p` | the file to read into, made by init and read once, released with dnit whether or not reading succeeds |
| `a` | the allocator its bytes are loaded in |
| `path` | where the file lies, which `p` borrows |
| **returns** | the failure to load it, or the refusal of a line, naming the line |

### dnit

```mach
pub fun dnit(p: *LayoutFile) err[Fail]
```

give back what the layout file holds

| Parameter | |
| :--- | :--- |
| `p` | the file, made by init |
| **returns** | the first refusal of a release, ok when all of it was given back |

