[mink](../README.md) / [bytes](README.md) / **stamp**

# mink.bytes.stamp

a run of a file's bytes filled with a hash of the whole file

an identifier a file carries of its own contents, as a build id or a
CodeView signature, is a hash of the file written with the identifier's
bytes zero, so equal inputs give an equal identifier and the identifier
never hashes itself. the hash is SHA-256, and the run takes its first bytes.

Source: [`src/bytes/stamp.mach`](../../../src/bytes/stamp.mach)

| Functions | |
| :--- | :--- |
| [`stamp`](#stamp) | fill the `size` bytes at `at` of the `n` bytes of the file at `base` with the first bytes of the hash of the file written with them zero |

---

## Functions

### stamp

```mach
pub fun stamp(base: *u8, n: usize, at: usize, size: usize) err[Fail]
```

fill the `size` bytes at `at` of the `n` bytes of the file at `base` with
the first bytes of the hash of the file written with them zero. a run past
the file or longer than the hash is refused

