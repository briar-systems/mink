[mink](../../README.md) / [format](../README.md) / [tbd](README.md) / **read**

# mink.format.tbd.read

the text stub reader: YAML documents to the model

the text is read through mach-yaml, and each document is one of the
versions the reader takes, told by its tag: `!tapi-tbd-v3`, or `!tapi-tbd`
with a tbd-version of 4. a document's mapping holds the keys its version
names, and a key the reader has no use for, as a document's uuids, is
passed over. a key neither version names, a value of the wrong shape and a
version or target that does not parse are refused as malformed, at the
offset of the node, and a version of the format the reader does not take as
unsupported. a version is written `X[.Y[.Z]]` or as a plain number, and an
absent one is 1.0.0, as llvm's TextAPI reads it. a v3 document names its
targets as its architectures on its one platform.

Source: [`src/format/tbd/read.mach`](../../../../src/format/tbd/read.mach)

| Functions | |
| :--- | :--- |
| [`read`](#read) | read the text stub `in` into a model |

---

## Functions

### read

```mach
pub fun read(a: *std.allocator.Allocator, in: *Input) res[Tbd, Fail]
```

read the text stub `in` into a model

