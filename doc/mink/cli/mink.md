[mink](../README.md) / [cli](README.md) / **mink**

# mink.cli.mink

mink, the linker of the mach toolchain

Source: [`src/cli/mink.mach`](../../../src/cli/mink.mach)

| Functions | |
| :--- | :--- |
| [`dispatch`](#dispatch) | primary entry point for the mink binary |

---

## Functions

### dispatch

```mach
pub fun dispatch(argc: i64, argv: **u8) i64
```

primary entry point for the mink binary

| Parameter | |
| :--- | :--- |
| `argc` | the number of arguments, including the program name |
| `argv` | the arguments, including the program name |

