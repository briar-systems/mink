[mink](../README.md) / [cli](README.md) / **readout**

# mink.cli.readout

what a command prints of its work as it goes, at the level its command line
asks for, in the shape of mach's readout

with neither flag a command prints its diagnostics and its result. under -v
it also writes a log line for the target it resolved and for each stage of
the link as the stage closes, and under -vv a line for each input a stage
read before the stage's own line, and the target's facts beneath its line.
log lines go to stderr as each event arrives, and the result goes to stdout
unless --quiet leaves it out, so a pipe that reads stdout sees the same at
every level. -v and -vv cannot be combined with --quiet.

the readout counts what each stage made at every level, as a result names
what the link made. a line it could not write does not stop the link: its
failure is reported once the command ends.

Source: [`src/cli/readout.mach`](../../../src/cli/readout.mach)

Uses types from [`mink.catalog.target`](../catalog/target.md), [`mink.cli.lines`](lines.md), [`mink.link.readout`](../link/readout.md).

| Type | | |
| :--- | :--- | :--- |
| [`Level`](#level) | `def` | what a level shows beside the diagnostics and the result |
| [`Readout`](#readout) | `rec` | a:      the allocator each line is built in level:  what the command line asks to see quiet:  the result is left out origin: when the command began, which each stamp counts from counts: what each stage made, as its close measured it closed: whether each stage closed failed: the first failure writing a line, reported once the command ends |

| Functions | |
| :--- | :--- |
| [`init`](#init) | the readout the command line `line` asks for at `rd`, its clock started |
| [`watcher`](#watcher) | the watcher of a link that writes its stages to `rd`, which stays where it is while the link runs |
| [`since`](#since) | the time since the command began |
| [`target`](#target) | the target the command resolved, spelled `spelled` and resolved to `t` in `took`: under -v its line, and under -vv its facts beneath it |
| [`made`](#made) | what the stage `s` made as its close measured it, zero for a stage that did not close |
| [`ran`](#ran) | whether the stage `s` closed |
| [`result`](#result) | write the result of `n` fields at `fields` to stdout, unless --quiet leaves it out |
| [`ended`](#ended) | the code a command that kept the readout `rd` exits with: `code`, or the code of reporting a line the readout could not write where `code` is EXIT_OK |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `VERBOSE` | `std.args.Flag` | `args.Flag{...}` | the flags a command that keeps a readout lists |
| `QUIET` | `std.args.Flag` | `args.Flag{...}` |  |
| `RESULTS` | `Level` | `0` | nothing more |
| `STAGES` | `Level` | `1` | a log line for each stage as it closes |
| `ITEMS` | `Level` | `2` | a line for each item a stage processed, and the target's facts |

## Types

### Level

```mach
pub def Level: u8
```

what a level shows beside the diagnostics and the result

### Readout

```mach
pub rec Readout {
    a:      *std.allocator.Allocator;
    level:  Level;
    quiet:  bool;
    origin: mink.link.readout.Instant;
    counts: [link_readout.STAGE_COUNT]u64;
    closed: [link_readout.STAGE_COUNT]bool;
    failed: err[Fail];
}
```

a:      the allocator each line is built in
level:  what the command line asks to see
quiet:  the result is left out
origin: when the command began, which each stamp counts from
counts: what each stage made, as its close measured it
closed: whether each stage closed
failed: the first failure writing a line, reported once the command ends

## Functions

### init

```mach
pub fun init(rd: *Readout, a: *std.allocator.Allocator, line: *std.args.Parsed) err[Fail]
```

the readout the command line `line` asks for at `rd`, its clock started.
-v or -vv given with --quiet is refused

### watcher

```mach
pub fun watcher(rd: *Readout) mink.link.readout.Watcher
```

the watcher of a link that writes its stages to `rd`, which stays where it
is while the link runs

### since

```mach
pub fun since(rd: *Readout) Duration
```

the time since the command began

### target

```mach
pub fun target(rd: *Readout, spelled: str, t: *mink.catalog.target.Target, took: Duration)
```

the target the command resolved, spelled `spelled` and resolved to `t` in
`took`: under -v its line, and under -vv its facts beneath it

### made

```mach
pub fun made(rd: *Readout, s: mink.link.readout.Stage) u64
```

what the stage `s` made as its close measured it, zero for a stage that did
not close

### ran

```mach
pub fun ran(rd: *Readout, s: mink.link.readout.Stage) bool
```

whether the stage `s` closed

### result

```mach
pub fun result(rd: *Readout, v: mink.cli.lines.Verb, subject: str, fields: *mink.cli.lines.Field, n: usize) i64
```

write the result of `n` fields at `fields` to stdout, unless --quiet leaves
it out

| Parameter | |
| :--- | :--- |
| `rd` | the readout |
| `v` | what was done |
| `subject` | what it was done to |
| **returns** | EXIT_OK, or the code of reporting why it could not be written |

### ended

```mach
pub fun ended(rd: *Readout, code: i64) i64
```

the code a command that kept the readout `rd` exits with: `code`, or the
code of reporting a line the readout could not write where `code` is EXIT_OK

