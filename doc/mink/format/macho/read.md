[mink](../../README.md) / [format](../README.md) / [macho](README.md) / **read**

# mink.format.macho.read

the Mach-O reader, bytes into the Mach-O model

both widths and both byte orders read through the shared parse shell, and a
fat file reads into its own model, a header and the bytes of each slice. the
reader walks exactly ncmds load commands inside sizeofcmds, types the fixed
fields of each by its cmd and holds the rest of the command as it was, then
lays out the file after the commands as extents: section bytes, section
relocations and the data one field pair of a load command names, with raw
extents over every byte no record covers, so a writer gives back every input
byte. the symbol, string, table of contents, module, reference, indirect
symbol, hint and relocation tables are decoded here, and so is every link-edit
blob and unwind section a codec decodes: the rebase, bind, lazy bind and weak
bind streams, the export trie, chained fixups, function starts, data in code,
the code signature, the unwind info and the compact unwind. a decoded blob is
held as its entries only when encoding them gives its bytes back, and as raw
bytes with the reason otherwise. a codec that finds the content malformed,
truncated or overflowing refuses the file. every declared count, offset and
size is untrusted.

Source: [`src/format/macho/read.mach`](../../../../src/format/macho/read.mach)

| Functions | |
| :--- | :--- |
| [`read`](#read) | read `in` as a thin Mach-O file |
| [`filetype`](#filetype) | the filetype the header of `in`, a thin file, states |
| [`read_fat`](#read_fat) | read `in` as a fat Mach-O file |
| [`read_slice`](#read_slice) | read the slice `id` of `f` as a thin file named `file` |
| [`rebased`](#rebased) | `f` placed `base` bytes further on, for a failure in a slice |

---

## Functions

### read

```mach
pub fun read(a: *std.allocator.Allocator, in: *Input) res[MachO, Fail]
```

read `in` as a thin Mach-O file. the model borrows the bytes of `in` and
every table of it lives in `a`, so give it back with model.dnit

### filetype

```mach
pub fun filetype(in: *Input) res[u32, Fail]
```

the filetype the header of `in`, a thin file, states

### read_fat

```mach
pub fun read_fat(a: *std.allocator.Allocator, in: *Input) res[Fat, Fail]
```

read `in` as a fat Mach-O file. the model borrows the bytes of `in`. each
slice is held as its bytes, and read_slice reads one as a thin file

### read_slice

```mach
pub fun read_slice(a: *std.allocator.Allocator, f: *Fat, id: Id[Slice], file: str) res[MachO, Fail]
```

read the slice `id` of `f` as a thin file named `file`. the model borrows
the bytes of the fat file, and a failure is placed at its offset in that
file, the slice's offset plus the offset in the slice

### rebased

```mach
pub fun rebased(f: Fail, base: u64) Fail
```

`f` placed `base` bytes further on, for a failure in a slice

