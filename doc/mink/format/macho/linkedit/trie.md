[mink](../../../README.md) / [format](../../README.md) / [macho](../README.md) / [linkedit](README.md) / **trie**

# mink.format.macho.linkedit.trie

the export trie of LC_DYLD_INFO and LC_DYLD_EXPORTS_TRIE

a node is the size of its terminal info, the info, a child count and the
edges, each a label and the ULEB offset of its child. the decoder walks the
trie from the root and yields one export per terminal, named by the labels
on the path to it. it refuses an offset past the blob and a node reached
twice, which is what a cycle is. the encoder builds the trie of the exports
and lays its nodes out the way one of two linkers does, padding the blob with
zeros. ld64 adds children in the order the exports first reach them and lays
the nodes out in the order the exports first pass through them, until the
ULEB offsets settle. the sorted style orders children by label, ends a
terminal on its own node, and puts the root first with every offset five
bytes long, filled with continuation bytes, and every other node after the
nodes it leads to. a trie laid out any other way decodes to the same exports
and encodes to one of these, so a model that must give its bytes back asks
which style reproduces them.

both are pure functions over bytes and exports. names the decoder composes
live in the store it is given, and the encoder reads names through it.

Source: [`src/format/macho/linkedit/trie.mach`](../../../../../src/format/macho/linkedit/trie.mach)

| Functions | |
| :--- | :--- |
| [`decode`](#decode) | the exports of the trie the reader spans, in the order of their nodes in the blob, which is the order a linker added them in |
| [`encode`](#encode) | the trie of `exports` in `style`, zero padded to `align` |
| [`matching_style`](#matching_style) | which style of trie, if either, `exports` encode to the bytes of `stream` |

---

## Functions

### decode

```mach
pub fun decode(a: *std.allocator.Allocator, st: *Store, r: *Reader) res[Vector[Export], Fail]
```

the exports of the trie the reader spans, in the order of their nodes in
the blob, which is the order a linker added them in. `r` starts at the root,
and names are copied into `st`

### encode

```mach
pub fun encode(s: *Sink, a: *std.allocator.Allocator, st: *Store, exports: *Vector[Export], style: Style, align: usize) err[Fail]
```

the trie of `exports` in `style`, zero padded to `align`. the names of the
exports and their reexported names are read through `st`. a trie of the ld64
style takes the exports in the order a linker added them

### matching_style

```mach
pub fun matching_style(a: *std.allocator.Allocator, st: *Store, exports: *Vector[Export], stream: Bytes, align: usize) res[opt[Style], Fail]
```

which style of trie, if either, `exports` encode to the bytes of `stream`

