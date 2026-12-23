[mink](../../README.md) / [link](../README.md) / [wasm](README.md) / **types**

# mink.link.wasm.types

the type index space of a wasm link

a type's fact holds it as its input wrote it, in that input's type indices,
and a recursion group's first type opens with the group's head, so a group
stays whole. the link shares a group that states what an earlier one states,
compared with every index outside the group given that type's class and
every index inside it as its place in the group, so two inputs that number
the same types differently share them, and a type's class says what it is
wherever it is read, as the fold phase reads a function's signature. the
group is written to the image with every index outside it given the image's. a single type is a group of one without a
head, as the specification's canonicalization reads it. a type names only
the types before it and its own group, which is what lets the link number
them in order.

Source: [`src/link/wasm/types.mach`](../../../../src/link/wasm/types.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Arity`](#arity) | `rec` | how many values a function type takes and gives |

| Functions | |
| :--- | :--- |
| [`entry_of`](#entry_of) | the entry of `ob` the type index `index` names, as its types are its first entries |
| [`stated`](#stated) | the bytes of the type fact of the type entry `e` of `ob` |
| [`written`](#written) | the group the entry `k` of `ob` heads, into the module's tables with the image's indices, its first type at the image's index `base` |
| [`arity`](#arity-1) | the arity of the function type stated by the fact bytes `b`, refused for a type of another form |
| [`takes_nothing`](#takes_nothing) | whether the function type stated by the fact bytes `b` takes and returns no value, refused for a type of another form |
| [`plain_locals`](#plain_locals) | refuse a function body one of whose locals names a type by its index, which no relocation of the tool conventions renumbers |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `SHARING` | `Sharing` | `Sharing{...}` | how the link shares the wasm type space |

## Types

### Arity

```mach
pub rec Arity {
    params:  u64;
    results: u64;
}
```

how many values a function type takes and gives

| Field | Type | |
| :--- | :--- | :--- |
| `params` | `u64` | its parameters |
| `results` | `u64` | its results |

## Functions

### entry_of

```mach
pub fun entry_of(ob: *Object, index: u64) res[Id[Entry], Fail]
```

the entry of `ob` the type index `index` names, as its types are its first
entries

### stated

```mach
pub fun stated(ob: *Object, e: Id[Entry]) res[Bytes, Fail]
```

the bytes of the type fact of the type entry `e` of `ob`

### written

```mach
pub fun written(m: *Module, ob: *Object, id: Id[Input], k: usize, base: u64, s: *Assigned) res[RecType, Fail]
```

the group the entry `k` of `ob` heads, into the module's tables with the
image's indices, its first type at the image's index `base`

### arity

```mach
pub fun arity(b: Bytes) res[Arity, Fail]
```

the arity of the function type stated by the fact bytes `b`, refused for a
type of another form

### takes_nothing

```mach
pub fun takes_nothing(b: Bytes) res[bool, Fail]
```

whether the function type stated by the fact bytes `b` takes and returns no
value, refused for a type of another form

### plain_locals

```mach
pub fun plain_locals(body: Bytes) err[Fail]
```

refuse a function body one of whose locals names a type by its index, which
no relocation of the tool conventions renumbers

