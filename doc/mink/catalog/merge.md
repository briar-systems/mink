[mink](../README.md) / [catalog](README.md) / **merge**

# mink.catalog.merge

the one merge vocabulary of trait axes and format facts

a rule says how the values a link's inputs state of one trait axis or one
format fact combine into the value the output carries. an axis names its
rule on its row, and a format names one per fact key, so settle reads a rule
and never asks which axis, format or key it is. every rule is order-free:
the same inputs in any order give the same value, or are refused alike.
which rules fit which values is checked where the rows are, by
trait.consistent for an axis. a key no row names is refused, never guessed.

Source: [`src/catalog/merge.mach`](../../../src/catalog/merge.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Merge`](#merge) | `tag` | how the values of one axis or fact combine |
| [`Joined`](#joined) | `tag` | what merging two values gives |
| [`Merged`](#merged) | `tag` | what merging two values held as bytes gives |
| [`Order`](#order) | `rec` | the values of a highest rule, lowest first |
| [`Mark`](#mark) | `rec` | a state a member of a set takes, and the byte that marks it |
| [`Meet`](#meet) | `rec` | what a member held in state `held` and stated in state `next` merges into, a `kept` of zero for refused |
| [`Policy`](#policy) | `rec` | how the members of a set merge |
| [`Keying`](#keying) | `tag` | what tells the facts of one key apart |
| [`Names`](#names) | `tag` | what a local fact names, so a relocatable output moves it to the output section or symbol: its index is the fact's value shifted right by the count, and the bits below it are the fact's own |
| [`Rule`](#rule) | `rec` | key:   the format's key by:    what tells its facts apart merge: how the inputs' facts combine |
| [`Rules`](#rules) | `rec` | the fact rows of one format, ascending by key |

| Functions | |
| :--- | :--- |
| [`rule_of`](#rule_of) | the row of `key`, none when the format states none |
| [`bottom`](#bottom) | whether `value` is the bottom of `o`, its lowest value |
| [`highest`](#highest) | the value a highest rule over `o` keeps when the link holds `held` and an input states `next`, none when the two are refused |
| [`ranked`](#ranked) | whether `o` ranks at least two values, each once |
| [`flags`](#flags) | the flags a link keeps of the bits `held` and `next`, by the rule `m` |
| [`written_set`](#written_set) | whether `s` is a set written as `p` writes one: members ascending by name, each once, each a mark of the policy and a name of at least one byte |
| [`consistent_policy`](#consistent_policy) | whether a policy is consistent: its marks are distinct, none is zero or the separator, and each two marks meet once in each order, alike both ways |
| [`merge_bytes`](#merge_bytes) | what the link carries by the rule `m` when it holds the bytes `held` and an input states the bytes `next` |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `EQUAL` | `Merge` | `Merge.equal{...}` | the merge rules that take no operand |
| `UNION` | `Merge` | `Merge.union{...}` |  |
| `INTERSECTION` | `Merge` | `Merge.intersection{...}` |  |
| `ORDERED` | `Merge` | `Merge.ordered{...}` |  |
| `AGREED` | `Merge` | `Merge.agreed{...}` |  |
| `LOCAL` | `Merge` | `Merge.local{...}` |  |
| `DRAINED` | `Merge` | `Merge.drained{...}` |  |
| `REFUSED` | `Merge` | `Merge.refused{...}` |  |
| `DROPPED` | `Merge` | `Merge.dropped{...}` |  |
| `BY_KEY` | `Keying` | `Keying.key{...}` | each keying as a value |
| `BY_VALUE` | `Keying` | `Keying.value{...}` |  |
| `BY_DATA` | `Keying` | `Keying.data{...}` |  |
| `NONE` | `Rules` | `Rules{...}` | the rules of a format whose objects carry no facts settle combines |

## Types

### Merge

```mach
pub tag Merge: u8 {
    equal;
    union;
    intersection;
    ordered;
    extensions: *Grammar;
    agreed;
    highest: *Order;
    set:     *Policy;
    local;
    drained;
    refused;
    dropped;
}
```

how the values of one axis or fact combine

| Case | Payload | |
| :--- | :--- | :--- |
| `equal` |  | every input that states one states the same, or the link is refused |
| `union` |  | a flag is set when any input sets it, so a format fact's value bits merge into those any input states |
| `intersection` |  | a flag is set only when every input that states it sets it |
| `ordered` |  | choices merge into the least choice that contains both, by the relation their rows state, and are refused when none does |
| `extensions` | `*Grammar` | ISA strings of the grammar merge into every extension either names at the higher version, and strings of different register widths are refused |
| `agreed` |  | the value every input states is kept, and when inputs state different values the link drops it, as an ABI that resolves the disagreement so has it |
| `highest` | `*Order` | the values rank in the order, and the highest any input states is kept. the lowest value of the order is its bottom, which places no constraint whether an input states it or not. a value outside the order is refused only against another value that is not the bottom and differs |
| `set` | `*Policy` | sets of named members merge member by member by the policy, a member one input leaves out taking the other's state |
| `local` |  | a fact scoped to its object, as one describing a section or symbol of it is, travels with the input, so the output's settled facts carry none of it |
| `drained` |  | a fact holding what the trait rows left of a field carries nothing more when its data is all zero bytes, and any other is refused as unsupported |
| `refused` |  | a fact the link cannot carry, as an attribute no row knows that a tool must not ignore, so an input stating one is refused as unsupported |
| `dropped` |  | a fact the output never carries, as an attribute no row knows that a tool may ignore, which the link drops and reports |

### Joined

```mach
pub tag Joined[V]: u8 {
    refused;
    dropped;
    kept: V;
}
```

what merging two values gives

| Case | Payload | |
| :--- | :--- | :--- |
| `refused` |  | the two cannot be linked together |
| `dropped` |  | the link carries no value |
| `kept` | `V` | the value the link carries |

### Merged

```mach
pub tag Merged: u8 {
    refused;
    dropped;
    held;
    written: Span;
}
```

what merging two values held as bytes gives

| Case | Payload | |
| :--- | :--- | :--- |
| `refused` |  | the two cannot be linked together |
| `dropped` |  | the link carries no value |
| `held` |  | the value already held stands |
| `written` | `Span` | a new value, at this place of the bytes the merge wrote to |

### Order

```mach
pub rec Order {
    values: *u64;
    count:  usize;
}
```

the values of a highest rule, lowest first

### Mark

```mach
pub rec Mark {
    mark: u8;
    name: str;
}
```

a state a member of a set takes, and the byte that marks it

### Meet

```mach
pub rec Meet {
    held: u8;
    next: u8;
    kept: u8;
}
```

what a member held in state `held` and stated in state `next` merges into,
a `kept` of zero for refused

### Policy

```mach
pub rec Policy {
    marks:      *Mark;
    mark_count: usize;
    meets:      *Meet;
    meet_count: usize;
    separator:  u8;
}
```

how the members of a set merge. a set is written as its members ascending
by name, each its mark and its name, separated by `separator`

| Field | Type | |
| :--- | :--- | :--- |
| `marks` | `*Mark` | the states a member takes |
| `mark_count` | `usize` | how many |
| `meets` | `*Meet` | what each two states merge into, both orders listed |
| `meet_count` | `usize` | how many |
| `separator` | `u8` | the byte between members, which no name holds |

### Keying

```mach
pub tag Keying: u8 {
    key;
    value;
    data;
}
```

what tells the facts of one key apart

| Case | Payload | |
| :--- | :--- | :--- |
| `key` |  | nothing, so an input states one fact of the key and its value is what the fact states |
| `value` |  | the value names what the fact is, as a property type does, so facts of one key and different values are different facts |
| `data` |  | the data names what the fact is, a string as an extension or a feature name is, so facts of one key and different data are different facts and the value is what each states |

### Names

```mach
pub tag Names: u8 {
    header;
    section: u8;
    place:   u8;
    places;
    symbol:     u8;
    relocation: u8;
}
```

what a local fact names, so a relocatable output moves it to the output
section or symbol: its index is the fact's value shifted right by the
count, and the bits below it are the fact's own

| Case | Payload | |
| :--- | :--- | :--- |
| `header` |  | nothing, as it describes its input's own header |
| `section` | `u8` | a section of its object |
| `place` | `u8` | a place in a section of its object, the bits below the index its offset |
| `places` |  | the places of its object its data lists, a section's index and an offset in it each, as two little endian words. its value names nothing |
| `symbol` | `u8` | a symbol of its object |
| `relocation` | `u8` | a relocation of its object |

### Rule

```mach
pub rec Rule {
    key:   u32;
    by:    *Keying;
    merge: *Merge;
    names: Names;
}
```

key:   the format's key
by:    what tells its facts apart
merge: how the inputs' facts combine. a fact the inputs state alike merges
       by its rule, and facts told apart are each carried, the union of
       what every input states
names: what a local fact names

### Rules

```mach
pub rec Rules {
    rows:  *Rule;
    count: usize;
}
```

the fact rows of one format, ascending by key

## Functions

### rule_of

```mach
pub fun rule_of(r: *Rules, key: u32) opt[*Rule]
```

the row of `key`, none when the format states none

### bottom

```mach
pub fun bottom(o: *Order, value: u64) bool
```

whether `value` is the bottom of `o`, its lowest value

### highest

```mach
pub fun highest(o: *Order, held: u64, next: u64) opt[u64]
```

the value a highest rule over `o` keeps when the link holds `held` and an
input states `next`, none when the two are refused

### ranked

```mach
pub fun ranked(o: *Order) bool
```

whether `o` ranks at least two values, each once

### flags

```mach
pub fun flags(m: *Merge, held: u64, next: u64) opt[u64]
```

the flags a link keeps of the bits `held` and `next`, by the rule `m`

| Parameter | |
| :--- | :--- |
| `m` | the rule |
| `held` | the bits the link holds |
| `next` | the bits an input states |
| **returns** | the bits kept, none for a rule that does not merge flags |

### written_set

```mach
pub fun written_set(p: *Policy, s: Bytes) bool
```

whether `s` is a set written as `p` writes one: members ascending by name,
each once, each a mark of the policy and a name of at least one byte

### consistent_policy

```mach
pub fun consistent_policy(p: *Policy) bool
```

whether a policy is consistent: its marks are distinct, none is zero or the
separator, and each two marks meet once in each order, alike both ways

### merge_bytes

```mach
pub fun merge_bytes(a: *std.allocator.Allocator, m: *Merge, held: Bytes, next: Bytes, out: *Vector[u8]) res[Merged, Fail]
```

what the link carries by the rule `m` when it holds the bytes `held` and an
input states the bytes `next`. a new value is appended to `out`, which
`held` may lie in, and nothing is appended when the held value stands or
the two are refused

