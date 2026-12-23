[mink](../README.md) / [cli](README.md) / **context**

# mink.cli.context

what every command of the mink command line shares: its run context, its
exit codes, printing to stdout and stderr, help pages and refusals of the
command line. mink declares its own help, version and exit codes, kept the
same as mach, mirl and masc by hand

Source: [`src/cli/context.mach`](../../../src/cli/context.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Run`](#run) | `rec` | basic CLI entry context |

| Functions | |
| :--- | :--- |
| [`operand`](#operand) | the operand at `i` of the command line, none when it has fewer |
| [`exit_for`](#exit_for) | the code a command exits with for the failure `f`: the user's for input that breaks its specification, a file it names that does not exist or a path too long for the host, the environment's for a file that exists but cannot be read, an output that cannot be written or an allocation the machine refused, and mink's own for an invariant it broke |
| [`report`](#report) | print the diagnostic of `f` on stderr, a blank line after it |
| [`shown`](#shown) | print the diagnostic of `f` built in `s` as `built` ended on stderr, and give `s` back |
| [`attached`](#attached) | append each note of `notes` to `out` beneath the diagnostic it explains, one a line as `  note <text>` |
| [`told`](#told) | print each note of `notes` on stderr as a diagnostic of its own, headed by the note head, a blank line after each |
| [`released`](#released) | the code a command exits with once it has released what it holds, where a refused release is reported only for a command that has not already failed |
| [`say_line`](#say_line) | print `text` alone on one line on stdout |
| [`emit`](#emit) | print what `s` holds on stdout |
| [`usage`](#usage) | print a usage message on stderr |
| [`page`](#page) | print the page of the command `line` matched on stdout, wrapped to the terminal |
| [`refused`](#refused) | print why std.args refused the command line `line` on stderr |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `HELP` | `std.args.Flag` | `args.Flag{...}` | the flag every mink command lists asking for its page in place of a run, which the command line's caller answers and a command's run ignores |
| `EXIT_OK` | `i64` | `0` | the codes every command exits with, the same in mach, mirl, masc and mink |
| `EXIT_USER` | `i64` | `1` | the command line or the input the user controls is wrong, or asks what mink does not do yet |
| `EXIT_INTERNAL` | `i64` | `2` | mink broke an invariant of its own |
| `EXIT_ENVIRONMENT` | `i64` | `3` | the machine refused: a file, an allocation or a write |

## Types

### Run

```mach
pub rec Run {
    a:    *std.allocator.Allocator;
    reg:  *Registry;
    line: *std.args.Parsed;
}
```

basic CLI entry context

| Field | Type | |
| :--- | :--- | :--- |
| `a` | `*std.allocator.Allocator` | the allocator every command allocates in |
| `reg` | `*Registry` | the formats |
| `line` | `*std.args.Parsed` | the command line, read against mink's commands |

## Functions

### operand

```mach
pub fun operand(r: *Run, i: usize) opt[str]
```

the operand at `i` of the command line, none when it has fewer

### exit_for

```mach
pub fun exit_for(f: Fail) i64
```

the code a command exits with for the failure `f`: the user's for input
that breaks its specification, a file it names that does not exist or a path
too long for the host, the environment's for a file that exists but cannot
be read, an output that cannot be written or an allocation the machine
refused, and mink's own for an invariant it broke. a valid request mink does
not do yet is the user's, who asked for it

### report

```mach
pub fun report(a: *std.allocator.Allocator, f: Fail) i64
```

print the diagnostic of `f` on stderr, a blank line after it

| Parameter | |
| :--- | :--- |
| `a` | the allocator to allocate the sink in |
| `f` | the failure to print |
| **returns** | the code exit_for gives `f`, or EXIT_ENVIRONMENT when it could not be printed |

### shown

```mach
pub fun shown(f: Fail, s: *Sink, built: err[Fail]) i64
```

print the diagnostic of `f` built in `s` as `built` ended on stderr, and
give `s` back

| Parameter | |
| :--- | :--- |
| `f` | the failure it reports |
| `s` | the diagnostic, a blank line after it |
| `built` | how building it ended |
| **returns** | the code exit_for gives `f`, or EXIT_ENVIRONMENT when it could not be printed |

### attached

```mach
pub fun attached(notes: *Sink, out: *Sink) err[Fail]
```

append each note of `notes` to `out` beneath the diagnostic it explains,
one a line as `  note <text>`

### told

```mach
pub fun told(a: *std.allocator.Allocator, notes: *Sink) i64
```

print each note of `notes` on stderr as a diagnostic of its own, headed by
the note head, a blank line after each

| Parameter | |
| :--- | :--- |
| `a` | the allocator to allocate the sink in |
| `notes` | what a run that held left to say |
| **returns** | EXIT_OK, or the code of reporting why the notes could not be printed |

### released

```mach
pub fun released(a: *std.allocator.Allocator, code: i64, e: err[Fail]) i64
```

the code a command exits with once it has released what it holds, where a
refused release is reported only for a command that has not already failed

| Parameter | |
| :--- | :--- |
| `a` | the allocator to report a failure in |
| `code` | the code the command exits with so far |
| `e` | the outcome of the release |
| **returns** | `code`, or the code of reporting the refused release where `code` is EXIT_OK |

### say_line

```mach
pub fun say_line(a: *std.allocator.Allocator, text: str) i64
```

print `text` alone on one line on stdout

| Parameter | |
| :--- | :--- |
| `a` | the allocator to allocate the sink in |
| `text` | the text to print |
| **returns** | EXIT_OK, or the code of reporting why it could not be printed |

### emit

```mach
pub fun emit(a: *std.allocator.Allocator, s: *Sink) i64
```

print what `s` holds on stdout

| Parameter | |
| :--- | :--- |
| `a` | the allocator to report a failure in |
| `s` | the text to print |
| **returns** | EXIT_OK, or the code of reporting why it could not be printed |

### usage

```mach
pub fun usage(a: *std.allocator.Allocator, bad: str, why: str) i64
```

print a usage message on stderr

| Parameter | |
| :--- | :--- |
| `a` | the allocator to allocate the sink in |
| `bad` | the command word that was given wrong |
| `why` | the reason it was wrong |
| **returns** | the code of reporting it |

### page

```mach
pub fun page(a: *std.allocator.Allocator, line: *std.args.Parsed) i64
```

print the page of the command `line` matched on stdout, wrapped to the
terminal

| Parameter | |
| :--- | :--- |
| `a` | the allocator to allocate the sink in |
| `line` | the command line |
| **returns** | EXIT_OK, or the code of reporting why the page could not be printed |

### refused

```mach
pub fun refused(a: *std.allocator.Allocator, line: *std.args.Parsed) i64
```

print why std.args refused the command line `line` on stderr

| Parameter | |
| :--- | :--- |
| `a` | the allocator to allocate the sink in |
| `line` | the refused command line |
| **returns** | EXIT_USER, or EXIT_ENVIRONMENT when the refusal could not be printed |

