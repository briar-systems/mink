[mink](../README.md) / [link](README.md) / **synthesize**

# mink.link.synthesize

the synthesize phase: linker-made inputs, appended to the input set as
ordinary inputs at each moment the link makes them

the output format's synthesizer rows are the one way the link makes an input
itself. a row is added to them and names the stage it runs at, and the
phase does not change.
the state's phase table runs the phase once for each stage, at that stage's
moment, so it stays the one owner of the order.

what a stage made is resolved as the stage declares. before resolution the
resolve phase takes it with every other input. after it, extend resolves
only the new inputs against the answers already bound, no archive is
searched again and a new input holds no group. after collection, the new
inputs also keep every section, since collection is over, and their
undefined references are judged at once.

Source: [`src/link/synthesize.mach`](../../../src/link/synthesize.mach)

Uses types from [`mink.link.resolve`](resolve.md).

| Type | | |
| :--- | :--- | :--- |
| [`In`](#in) | `rec` | what a run of the phase works from |

| Functions | |
| :--- | :--- |
| [`run`](#run) | run the rows of `stage`, then resolve and keep what they made as the stage states |

---

## Types

### In

```mach
pub rec In {
    context: Context;
    resolve: *mink.link.resolve.In;
    rows:    *Synthesizers;
}
```

what a run of the phase works from

| Field | Type | |
| :--- | :--- | :--- |
| `context` | `Context` | what every synthesizer reads, whose inputs the phase appends to |
| `resolve` | `*mink.link.resolve.In` | how the inputs a stage after resolution made are resolved, nil before resolve |
| `rows` | `*Synthesizers` | the output format's synthesizers |

## Functions

### run

```mach
pub fun run(in: *In, stage: *Stage) err[Fail]
```

run the rows of `stage`, then resolve and keep what they made as the stage
states

| Parameter | |
| :--- | :--- |
| `in` | the synthesizers, what they read and how what they make is resolved |
| `stage` | the moment the link has reached |
| **returns** | the first failure to make, resolve or keep an input |

