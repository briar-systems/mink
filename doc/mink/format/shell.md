[mink](../README.md) / [format](README.md) / **shell**

# mink.format.shell

the parse shell every format's reader is built on

a reader walks its input through a bounded reader, sizes every table it
reads through checked arithmetic over the counts the input declares, and
reports every failure at the file, record and offset it met. formats differ
only in the records they parse.

a reader refuses or holds raw, and the cause of a failure tells which:
- refused (malformed, truncated, overflow): anything that stops the reader
  from bounding the file's bytes. a wrong magic, class or encoding, a header,
  table or record running past the end of the file or of a container the
  reader walks to bound the file, a declared count times size or offset sum
  that overflows, an index or offset outside a table the reader must follow
  to bound the file, a cycle, and two records claiming the same bytes
- held raw (unsupported): a structure whose extent is known and in bounds
  but whose contents do not parse or break a semantic rule, an inner record
  running past its structure's own extent, and unknown codes in reserved or
  vendor ranges. its bytes are kept as a raw piece or body, so the file still
  reads and round trips. the reader raises such a failure as unsupported,
  carries no side flag, and the boundary of the structure keeps the bytes
  instead of failing

a refusal of an allocation or of mink itself is never held raw

Source: [`src/format/shell.mach`](../../../src/format/shell.mach)

Uses types from [`mink.format.contract`](contract.md).

| Functions | |
| :--- | :--- |
| [`reader_make`](#reader_make) | a reader over the whole input in `order` |
| [`table`](#table) | the table of `count` records of `size` bytes at `offset` in `r`, as a reader of its own |
| [`element`](#element) | the `index`th record of `size` bytes of a table, as a reader of its own |
| [`unparsed`](#unparsed) | the failure of a structure inside an extent the reader has already bounded, as the reader holds it raw: unsupported, at the same place |
| [`run`](#run) | read `in` with the codec of `r`, every failure naming the file |

---

## Functions

### reader_make

```mach
pub fun reader_make(in: *Input, order: Order) Reader
```

a reader over the whole input in `order`

### table

```mach
pub fun table(r: *Reader, record: str, offset: u64, count: u64, size: u64) res[Reader, Fail]
```

the table of `count` records of `size` bytes at `offset` in `r`, as a reader
of its own. a table that overflows or runs past the input is refused naming
`record`

### element

```mach
pub fun element(t: *Reader, record: str, index: u64, size: u64) res[Reader, Fail]
```

the `index`th record of `size` bytes of a table, as a reader of its own

### unparsed

```mach
pub fun unparsed(f: Fail) Fail
```

the failure of a structure inside an extent the reader has already bounded,
as the reader holds it raw: unsupported, at the same place. an allocator
refusal, a failure of mink itself and a refused file keep their cause

### run

```mach
pub fun run(r: *mink.format.contract.Reader, a: *std.allocator.Allocator, in: *Input) res[Model, Fail]
```

read `in` with the codec of `r`, every failure naming the file

