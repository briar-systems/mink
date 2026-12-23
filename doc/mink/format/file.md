[mink](../README.md) / [format](README.md) / **file**

# mink.format.file

files as inputs and outputs

a file is read whole into memory a model can borrow from, and a sink is
written whole to a path or to an open file. every refusal is a located
failure naming the path.

Source: [`src/format/file.mach`](../../../src/format/file.mach)

Uses types from [`mink.catalog.output`](../catalog/output.md).

| Type | | |
| :--- | :--- | :--- |
| [`Loaded`](#loaded) | `rec` | input: the file as an input, borrowing bytes bytes: the file's contents, owned |

| Functions | |
| :--- | :--- |
| [`mode_of`](#mode_of) | the mode an image of kind `k` is saved with: RUNNABLE for one a loader enters or maps, MODE for every other, as an archive or a module a runtime instantiates |
| [`load`](#load) | the whole of the file at `path` |
| [`unload`](#unload) | give back what `l` owns |
| [`save`](#save) | write the bytes of `s` to the file at `path`, replacing it |
| [`save_mode`](#save_mode) | write the bytes of `s` to the file at `path` with the permission bits `mode`, replacing it whole or leaving what was there, never a partial file |
| [`emit`](#emit) | write the bytes of `s` to the open file `f` |
| [`written`](#written) | the failure of `text` for the writer's refusal `e`, with the host's reason when the writer names one |
| [`refusal`](#refusal) | the failure of `text` about `path` for the filesystem's refusal `e`, with the host's reason |
| [`io_refusal`](#io_refusal) | the failure of `text` about `path` for the host's refusal `e`: a path too long is its caller's to shorten, every other refusal the system's |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `MODE` | `i32` | `0o644` | the permissions of a file that is data: read by all, written by its owner |
| `RUNNABLE` | `i32` | `0o755` | the mode of an image a loader maps or enters |

## Types

### Loaded

```mach
pub rec Loaded {
    input: Input;
    bytes: Vector[u8];
}
```

input: the file as an input, borrowing bytes
bytes: the file's contents, owned

## Functions

### mode_of

```mach
pub fun mode_of(k: *mink.catalog.output.Kind) i32
```

the mode an image of kind `k` is saved with: RUNNABLE for one a loader enters or maps, MODE
for every other, as an archive or a module a runtime instantiates

### load

```mach
pub fun load(a: *std.allocator.Allocator, path: str) res[Loaded, Fail]
```

the whole of the file at `path`

### unload

```mach
pub fun unload(l: *Loaded) err[Fail]
```

give back what `l` owns

### save

```mach
pub fun save(path: str, s: *Sink) err[Fail]
```

write the bytes of `s` to the file at `path`, replacing it

### save_mode

```mach
pub fun save_mode(path: str, s: *Sink, mode: i32) err[Fail]
```

write the bytes of `s` to the file at `path` with the permission bits `mode`,
replacing it whole or leaving what was there, never a partial file. a long run
of zeros, as alignment leaves between two sections, is a hole where the
filesystem keeps one. an existing device, pipe or socket has nothing to
replace and is written in place

### emit

```mach
pub fun emit(f: std.io.stream.File, s: *Sink) err[Fail]
```

write the bytes of `s` to the open file `f`

### written

```mach
pub fun written(e: std.io.writer.WriteError, text: str) Fail
```

the failure of `text` for the writer's refusal `e`, with the host's reason
when the writer names one

### refusal

```mach
pub fun refusal(e: std.filesystem.FsError, text: str, path: str) Fail
```

the failure of `text` about `path` for the filesystem's refusal `e`, with
the host's reason

### io_refusal

```mach
pub fun io_refusal(e: std.io.error.Error, text: str, path: str) Fail
```

the failure of `text` about `path` for the host's refusal `e`: a path too long is its caller's to shorten, every
other refusal the system's

