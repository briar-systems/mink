[mink](../README.md) / [lower](README.md) / **encode**

# mink.lower.encode

the records of a neutral object in the encodings a format's lowering names

`encode` writes the records into a lowered record and leaves the object as
it was. `apply` adds them to an object the caller owns, a copy it made of a
producer's object, so neither a format's conversion nor a link ever changes
the object a producer handed it.

Source: [`src/lower/encode.mach`](../../../src/lower/encode.mach)

| Functions | |
| :--- | :--- |
| [`encode`](#encode) | encode the records `o` states into `out` in the encodings `l` names, their relocations written by `set`, a table of data marked with the data symbol of `mapping` where its row takes one |
| [`apply`](#apply) | lower the records of `o`, an object the caller owns, in place: add what `encode` writes to it and give its records back |

---

## Functions

### encode

```mach
pub fun encode(l: opt[*Lowering], o: *Object, set: *Lookup, mapping: opt[*Mapping], out: *Lowered) err[Fail]
```

encode the records `o` states into `out` in the encodings `l` names, their
relocations written by `set`, a table of data marked with the data symbol of
`mapping` where its row takes one. an object with no records adds nothing. a refusal adds
nothing either, and is unsupported for records `l` names no encoding of and
for an encoding not built

### apply

```mach
pub fun apply(l: opt[*Lowering], o: *Object, set: *Lookup, mapping: opt[*Mapping]) err[Fail]
```

lower the records of `o`, an object the caller owns, in place: add what
`encode` writes to it and give its records back. a refusal leaves `o` as it
was

