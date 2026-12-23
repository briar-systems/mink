[mink](../../README.md) / [cli](../README.md) / [cmds](README.md) / **dump**

# mink.cli.cmds.dump

`mink dump`: print the model of a file field by field, or only the format
its magic names

Source: [`src/cli/cmds/dump.mach`](../../../../src/cli/cmds/dump.mach)

| Functions | |
| :--- | :--- |
| [`run`](#run) | load a file, read its model, and print the model field by field, or only the format its magic names |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `COMMAND` | `std.args.Command` | `args.Command{...}` | the command |

## Functions

### run

```mach
pub fun run(r: *Run) i64
```

load a file, read its model, and print the model field by field,
or only the format its magic names

| Parameter | |
| :--- | :--- |
| `r` | the run context |
| **returns** | EXIT_OK, or the code of reporting why the model could not be read or printed |

