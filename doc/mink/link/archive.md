[mink](../README.md) / [link](README.md) / **archive**

# mink.link.archive

a static library: the object files a link names, archived as they are

no link resolves an archive's members. each input file is read as an
object of the target's format, its definitions indexed through its neutral
object, and archived whole, named by its file's last path component, in the
variant the format's registration archives its objects in. a library named
by a search, an object handed over in memory, a container and a file that
is no object are refused, naming the input.

Source: [`src/link/archive.mach`](../../../src/link/archive.mach)

| Functions | |
| :--- | :--- |
| [`build`](#build) | the archive of the input files the `count` requests at `requests` name, read through the formats of `g` for the target and format `o` states |

---

## Functions

### build

```mach
pub fun build(a: *std.allocator.Allocator, g: *Registry, o: *Options, requests: *Request, count: usize, watch: *Watch) res[Sink, Fail]
```

the archive of the input files the `count` requests at `requests` name,
read through the formats of `g` for the target and format `o` states. the
files are read in the read stage `watch` has open, which is told each file
and closed with their count, and the archive is written in a write stage it
is closed on with its bytes

