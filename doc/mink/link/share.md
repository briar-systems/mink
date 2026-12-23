[mink](../README.md) / [link](README.md) / **share**

# mink.link.share

the classes of a shared space: the entries that say the same thing

a format may share the entries of one space that say the same thing, each
run of them standing for one run of indices, as a wasm link holds each type
once. the format's sharing row writes what identifies a run, naming the
entries before it in the space by their classes, so two inputs that number
the same entries differently give one key. runs are classed in input order,
and a run whose key an earlier run gave takes that run's classes, entry for
entry, so two entries say the same thing exactly when they hold one class.
what a link decides by an entry's meaning rather than its place, as the
fold phase reads a function's signature, compares classes, and the assign
phase numbers each class once. only the entries of an input the image links
take a class, never those of a shared library.

Source: [`src/link/share.mach`](../../../src/link/share.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Sharing`](#sharing) | `rec` | how a format shares the entries of one space that say the same thing, each run of them taking one run of classes |
| [`Shared`](#shared) | `rec` | a:       the allocator its storage and the keys' scratch are drawn from firsts:  the index in classes of each input's first entry classes: the class of each entry of each input, plus one, zero for one of          another space or of an input the image does not link keys:    the key of each run classed so far heads:   per key, the class of its run's first entry, plus one count:   how many classes there are |

| Functions | |
| :--- | :--- |
| [`init`](#init) | an empty record whose storage is drawn from `a` |
| [`dnit`](#dnit) | give back the storage of `s` |
| [`class_of`](#class_of) | the class of the entry `e` of the input `in`, none for an entry the space does not share or that has no class yet |
| [`run`](#run) | class the entries of the space `sharing` shares, of every input the image links, into `out`, which is emptied first |

---

## Types

### Sharing

```mach
pub rec Sharing {
    space: *Space;
    group: fun(*Object, Id[Input], usize, *Shared, *Sink) res[usize, Fail];
}
```

how a format shares the entries of one space that say the same thing, each
run of them taking one run of classes

| Field | Type | |
| :--- | :--- | :--- |
| `space` | `*Space` | the space |
| `group` | `fun(*Object, Id[Input], usize, *Shared, *Sink) res[usize, Fail]` | writes to the sink what identifies the run the entry of the object heads, naming the entries before it in the space by their classes so far, and answers how many entries the run holds |

### Shared

```mach
pub rec Shared {
    a:       *std.allocator.Allocator;
    firsts:  Vector[u32];
    classes: Vector[u32];
    keys:    Interner;
    heads:   Vector[u32];
    count:   u32;
}
```

a:       the allocator its storage and the keys' scratch are drawn from
firsts:  the index in classes of each input's first entry
classes: the class of each entry of each input, plus one, zero for one of
         another space or of an input the image does not link
keys:    the key of each run classed so far
heads:   per key, the class of its run's first entry, plus one
count:   how many classes there are

## Functions

### init

```mach
pub fun init(a: *std.allocator.Allocator) Shared
```

an empty record whose storage is drawn from `a`

### dnit

```mach
pub fun dnit(s: *Shared) err[Fail]
```

give back the storage of `s`

| Parameter | |
| :--- | :--- |
| `s` | the record to release |
| **returns** | the first failure releasing any of its tables |

### class_of

```mach
pub fun class_of(s: *Shared, in: Id[Input], e: Id[Entry]) opt[u32]
```

the class of the entry `e` of the input `in`, none for an entry the space
does not share or that has no class yet

### run

```mach
pub fun run(inputs: *Inputs, resolved: *Resolved, sharing: opt[*Sharing], out: *Shared) err[Fail]
```

class the entries of the space `sharing` shares, of every input the image
links, into `out`, which is emptied first. a refusal leaves it empty

| Parameter | |
| :--- | :--- |
| `inputs` | the input set |
| `resolved` | the resolution, which says which inputs are shared libraries |
| `sharing` | the format's sharing row, none where it shares no space |
| `out` | the classes |

