[mink](../README.md) / [link](README.md) / **crew**

# mink.link.crew

the threads a link spreads its divisible steps over

a crew runs the items of one step, each independent of the others once the
serial phases before it fixed the facts they read. a step hands it a count
and a function, and every item runs exactly once, on the caller's thread or
on one of the crew's, its index taken in ascending order from one counter.
each item writes only what its index owns and returns whether it held, and
the step merges what the items made in index order once every item ran, so
what a link makes never depends on which thread ran which item or when.

a crew of one lane starts no thread: its items run in sequence on the
caller's thread, the same calls in the same order. a crew of more lanes
starts one thread fewer than its lanes, the caller's thread being lane
zero, each thread with STACK_RESERVE of address space for its stack. an
item that fails stops the items after it from starting, and every item
before it runs, so the first failure in index order is the same at every
lane count.

the items of a step share the link's allocator, so a crew of more than one
lane needs one that is safe to share between threads.

Source: [`src/link/crew.mach`](../../../src/link/crew.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Item`](#item) | `def` | one item of a step: given the step's context, the lane it runs on, below the crew's lanes, and its index, it writes only what the index owns and what the lane owns, and returns whether it held |
| [`Crew`](#crew) | `rec` | a:        what the crew's storage is drawn from lanes:    the lanes a step runs on, the caller's thread among them pool:     the threads, one fewer than the lanes queue:    the pool's queue, one task per thread threads:  the pool's threads workers:  the pool's worker records shares:   each thread's share of the step running finished: the lanes whose share ran out, which only the caller reads slots:    the finished channel's storage held:     how many of each record the storage holds |

| Functions | |
| :--- | :--- |
| [`init`](#init) | a crew of one lane, which starts no thread and holds nothing |
| [`lanes`](#lanes) | the lanes of `c` |
| [`open`](#open) | open `c`, made by init, to run its steps on `lanes` lanes, starting a thread for each lane past the caller's |
| [`each`](#each) | run the `count` items of a step through `run`, each given `context`, and answer the lowest index whose item failed, none when every item held |
| [`dnit`](#dnit) | stop the crew's threads and give back what it holds |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `STACK_RESERVE` | `usize` | `64 * 1024 * 1024` | the address space each of a crew's threads reserves for its stack, as much as the thread that drives a link may hold, of which only what is touched is committed |

## Types

### Item

```mach
pub def Item: fun(ptr, u32, usize) bool
```

one item of a step: given the step's context, the lane it runs on, below
the crew's lanes, and its index, it writes only what the index owns and
what the lane owns, and returns whether it held

### Crew

Declared by the first of these arms whose condition holds.

Where `capability.HAS_CLOCK && capability.HAS_THREADS`:

```mach
pub rec Crew {
    a:        *std.allocator.Allocator;
    lanes:    u32;
    held:     usize;
    pool:     std.sync.worker_pool.Pool;
    queue:    *std.sync.worker_pool.Task;
    threads:  *std.sync.thread.Thread;
    workers:  *std.sync.worker_pool.Worker;
    shares:   *Share;
    finished: std.sync.channel.Channel[u32];
    slots:    *u32;
}
```

Otherwise:

```mach
pub rec Crew {
    a:     *std.allocator.Allocator;
    lanes: u32;
}
```

a:        what the crew's storage is drawn from
lanes:    the lanes a step runs on, the caller's thread among them
pool:     the threads, one fewer than the lanes
queue:    the pool's queue, one task per thread
threads:  the pool's threads
workers:  the pool's worker records
shares:   each thread's share of the step running
finished: the lanes whose share ran out, which only the caller reads
slots:    the finished channel's storage
held:     how many of each record the storage holds

## Functions

### init

```mach
pub fun init(a: *std.allocator.Allocator) Crew
```

a crew of one lane, which starts no thread and holds nothing

### lanes

```mach
pub fun lanes(c: *Crew) u32
```

the lanes of `c`

### open

```mach
pub fun open(c: *Crew, lanes: u32) err[Fail]
```

open `c`, made by init, to run its steps on `lanes` lanes, starting a
thread for each lane past the caller's. none or one starts nothing, as a
host with no threads does for any count, and a host that refuses a thread
leaves `c` on one lane. `c` must not move while it is open,
and is released by dnit whether or not opening it succeeds

### each

```mach
pub fun each(c: *Crew, count: usize, context: ptr, run: Item) opt[usize]
```

run the `count` items of a step through `run`, each given `context`, and
answer the lowest index whose item failed, none when every item held. every
item below that index ran and held, and an item above it may or may not
have run, so the step tells which ran by what each wrote

### dnit

```mach
pub fun dnit(c: *Crew)
```

stop the crew's threads and give back what it holds. a crew of one lane
holds nothing

