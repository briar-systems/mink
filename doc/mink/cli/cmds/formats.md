[mink](../../README.md) / [cli](../README.md) / [cmds](README.md) / **formats**

# mink.cli.cmds.formats

`mink formats`: what mink does with each format it knows

Source: [`src/cli/cmds/formats.mach`](../../../../src/cli/cmds/formats.mach)

| Functions | |
| :--- | :--- |
| [`run`](#run) | print a table of every format and what mink does with it |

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

print a table of every format and what mink does with it

| Parameter | |
| :--- | :--- |
| `r` | the run context |
| **returns** | EXIT_OK, or the code of reporting why the table could not be printed |

