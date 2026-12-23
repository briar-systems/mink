[mink](../../README.md) / [cli](../README.md) / [cmds](README.md) / **link**

# mink.cli.cmds.link

`mink link`: link input files into one image, as the command line states
the link

one row table whose rows each write one field of the link's options or of
the command. the operands are the input files, and libraries and frameworks
are named by flags among them, all read in the order they are named. the
rows a command lists to std.args are its flags, std.args refuses a flag no
row names and renders the help page from the same rows, and parse refuses a
flag that does not repeat given twice. a value no catalog row names is
refused here, and a fact the link must be told is never filled in.

the placement rows are the keys of a layout file, the only way to state
placement, and no placement row is a flag. a layout line is applied
through the row its key names, where the layout flag stands among the flags.
a key no placement row names is refused. a value of several fields
separates them by commas, the fields after the first split from the right,
so a section's name may hold a comma. a region a statement names resolves
once every flag is read. the link the command line states runs through the
one entry of mink.link.state, as every other caller's does.

Source: [`src/cli/cmds/link.mach`](../../../../src/cli/cmds/link.mach)

| Functions | |
| :--- | :--- |
| [`run`](#run) | link the input files the command line names into the image it names, and write what it did as a result on stdout: `linked` and the file it wrote, or `failed` once a refusal of the link is printed |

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

link the input files the command line names into the image it names, and
write what it did as a result on stdout: `linked` and the file it wrote, or
`failed` once a refusal of the link is printed. a refused target is printed
with what its part accepts, and a refused link with the notes that explain
it beneath it. the readout the command line asks for shows the target and
each stage of the link on stderr as it closes

| Parameter | |
| :--- | :--- |
| `r` | the run context |
| **returns** | EXIT_OK, or the code of reporting why the link failed |

