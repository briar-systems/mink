[mink](../README.md) / [model](README.md) / **debug**

# mink.model.debug

the pieces of the debug records a neutral object states

a producer states the source types and variables a debugger reads as
records, the same as it states line sequences and frames, and the format the
object is written or linked as encodes them, as DWARF debugging information
entries in its lowering. every size and offset a record holds is the
producer's, which owns its layout, and every register is named by the number
the architecture's DWARF register mapping gives it. the records that name a
place in the code or a symbol of the object, the globals, the functions and
the runs of code their scopes hold, live on the object beside the tables these
pieces are kept in. a record names others by id or by a run of a table, and
the lowering refuses one whose id or run lies past its table.

Source: [`src/model/debug.mach`](../../../src/model/debug.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Run`](#run) | `rec` | the items of a table a record names: where the first lies and how many there are |
| [`Encoding`](#encoding) | `tag` | how a scalar's bits read |
| [`Base`](#base) | `rec` | a scalar |
| [`Member`](#member) | `rec` | a member of an aggregate |
| [`Aggregate`](#aggregate) | `rec` | a structure or a union: its size in bytes and its members, a run of the members table, in source order |
| [`Case`](#case) | `rec` | a case of a tagged union: the discriminant value that selects it and the member its payload is, none for a case with no payload |
| [`Tagged`](#tagged) | `rec` | a tagged union: its size in bytes, the member its discriminant is and its cases, a run of the cases table, in source order |
| [`Enumerator`](#enumerator) | `rec` | a named value of an enumeration |
| [`Enumeration`](#enumeration) | `rec` | an enumeration: the type its values are of, its size in bytes and its values, a run of the enumerators table, in source order |
| [`Array`](#array) | `rec` | an array of `count` elements of `element` |
| [`Routine`](#routine) | `rec` | a function type: its result, none for a function that returns nothing, and its parameters, a run of the parameters table |
| [`Declared`](#declared) | `tag` | the kind of a type declared and never defined, whose shape is unknown |
| [`Shape`](#shape) | `tag` | what a type is |
| [`Home`](#home) | `tag` | which object describes a type that has a key, which signs its type unit |
| [`Type`](#type) | `rec` | a source type: its name, empty for an anonymous one, the key that names it alike in every unit that describes it, empty for none, which object describes it when it has a key, and what it is |
| [`Widths`](#widths) | `rec` | the widths in bits a step reads and gives |
| [`Step`](#step) | `tag` | a step that recovers a variable's value from what its location holds, applied in order |
| [`Where`](#where) | `tag` | where a value is |
| [`Located`](#located) | `rec` | a location, the steps over what it holds and whether they give the variable or where it is |
| [`Piece`](#piece) | `rec` | a piece of a variable of `bits` bits, the next above the pieces before it, and where it is, none for a piece that is nowhere |
| [`Location`](#location) | `tag` | where a variable is over a range of code |
| [`Position`](#position) | `rec` | a place in a source file |
| [`Variable`](#variable) | `rec` | a variable of a function |
| [`Function`](#function) | `rec` | how the source declares a function, which its symbol name does not state |
| [`Call`](#call) | `rec` | a call whose callee's code was inlined |
| [`Block`](#block) | `rec` | a block of the source that declares variables |
| [`ScopeKind`](#scopekind) | `tag` | what opens a scope |
| [`Scope`](#scope) | `rec` | a scope within a function's body, which variables are declared in and runs of the function's code belong to |
| [`Unit`](#unit) | `rec` | the unit the records describe |

---

## Types

### Run

```mach
pub rec Run {
    first: usize;
    count: usize;
}
```

the items of a table a record names: where the first lies and how many
there are

### Encoding

```mach
pub tag Encoding: u8 {
    address;
    boolean;
    float;
    signed;
    unsigned;
    character;
}
```

how a scalar's bits read

### Base

```mach
pub rec Base {
    encoding: Encoding;
    bits:     u32;
    known_as: opt[Id[Name]];
}
```

a scalar

| Field | Type | |
| :--- | :--- | :--- |
| `encoding` | `Encoding` | how its bits read |
| `bits` | `u32` | how many it has, at least one |
| `known_as` | `opt[Id[Name]]` | the name debuggers know it by where that is not its source name, as a debugger tells a brain float from a half by name alone, none where it is |

### Member

```mach
pub rec Member {
    name:   Id[Name];
    type:   Id[Type];
    offset: u64;
}
```

a member of an aggregate

| Field | Type | |
| :--- | :--- | :--- |
| `name` | `Id[Name]` | its source name, empty for an anonymous one |
| `type` | `Id[Type]` | its type |
| `offset` | `u64` | its byte offset in the aggregate the record describes |

### Aggregate

```mach
pub rec Aggregate {
    size:    u64;
    members: Run;
}
```

a structure or a union: its size in bytes and its members, a run of the
members table, in source order

### Case

```mach
pub rec Case {
    value:   u64;
    payload: opt[Member];
}
```

a case of a tagged union: the discriminant value that selects it and the
member its payload is, none for a case with no payload

### Tagged

```mach
pub rec Tagged {
    size:         u64;
    discriminant: Member;
    cases:        Run;
}
```

a tagged union: its size in bytes, the member its discriminant is and its
cases, a run of the cases table, in source order

### Enumerator

```mach
pub rec Enumerator {
    name:  Id[Name];
    value: u64;
}
```

a named value of an enumeration

### Enumeration

```mach
pub rec Enumeration {
    base:        Id[Type];
    size:        u64;
    enumerators: Run;
}
```

an enumeration: the type its values are of, its size in bytes and its
values, a run of the enumerators table, in source order

### Array

```mach
pub rec Array {
    element: Id[Type];
    count:   u64;
}
```

an array of `count` elements of `element`

### Routine

```mach
pub rec Routine {
    result: opt[Id[Type]];
    params: Run;
}
```

a function type: its result, none for a function that returns nothing, and
its parameters, a run of the parameters table

### Declared

```mach
pub tag Declared: u8 {
    structure;
    union;
    enumeration;
    other;
}
```

the kind of a type declared and never defined, whose shape is unknown

| Case | Payload | |
| :--- | :--- | :--- |
| `structure` |  | a structure or a tagged union |
| `union` |  | a union |
| `enumeration` |  | an enumeration |
| `other` |  | any other kind, which a declaration cannot state the shape of |

### Shape

```mach
pub tag Shape: u8 {
    declared:    Declared;
    base:        Base;
    structure:   Aggregate;
    union:       Aggregate;
    tagged:      Tagged;
    enumeration: Enumeration;
    array:       Array;
    pointer:     opt[Id[Type]];
    routine:     Routine;
}
```

what a type is

| Case | Payload | |
| :--- | :--- | :--- |
| `declared` | `Declared` | a type declared and never defined |
| `base` | `Base` | a scalar |
| `structure` | `Aggregate` | a structure |
| `union` | `Aggregate` | a union |
| `tagged` | `Tagged` | a tagged union |
| `enumeration` | `Enumeration` | an enumeration |
| `array` | `Array` | an array |
| `pointer` | `opt[Id[Type]]` | a pointer, to the type it names or to nothing stated, the size of an address |
| `routine` | `Routine` | a function type |

### Home

```mach
pub tag Home: u8 {
    shared;
    own;
    outside;
}
```

which object describes a type that has a key, which signs its type unit

| Case | Payload | |
| :--- | :--- | :--- |
| `shared` |  | every object that names it, alike: a type unit of its own in a group a link keeps once where the format's links keep one copy of a group, and written in each unit that names it elsewhere |
| `own` |  | this object, as a type unit every other unit names by its key |
| `outside` |  | another object, whose type unit this one names by its key alone, its shape the kind declared |

### Type

```mach
pub rec Type {
    name:  Id[Name];
    key:   Id[Name];
    home:  Home;
    shape: Shape;
}
```

a source type: its name, empty for an anonymous one, the key that names it
alike in every unit that describes it, empty for none, which object
describes it when it has a key, and what it is

### Widths

```mach
pub rec Widths {
    from: u32;
    to:   u32;
}
```

the widths in bits a step reads and gives

### Step

```mach
pub tag Step: u8 {
    plus:            u64;
    minus:           u64;
    extend_signed:   Widths;
    extend_unsigned: Widths;
    truncate:        Widths;
}
```

a step that recovers a variable's value from what its location holds,
applied in order

| Case | Payload | |
| :--- | :--- | :--- |
| `plus` | `u64` | add a constant, wrapping |
| `minus` | `u64` | subtract a constant, wrapping |
| `extend_signed` | `Widths` | sign extend |
| `extend_unsigned` | `Widths` | zero extend |
| `truncate` | `Widths` | keep the low bits |

### Where

```mach
pub tag Where: u8 {
    register: u32;
    frame:    i64;
    constant: u64;
    local:    u32;
    operand:  u32;
}
```

where a value is

| Case | Payload | |
| :--- | :--- | :--- |
| `register` | `u32` | in the register of this DWARF number |
| `frame` | `i64` | in memory at this offset from the function's frame base, the canonical frame address |
| `constant` | `u64` | nowhere, being this constant |
| `local` | `u32` | in the webassembly local of this index |
| `operand` | `u32` | on the webassembly operand stack, at this depth from the top |

### Located

```mach
pub rec Located {
    where:   Where;
    steps:   Run;
    address: bool;
}
```

a location, the steps over what it holds and whether they give the variable or where it is

| Field | Type | |
| :--- | :--- | :--- |
| `where` | `Where` | where what the steps start from is |
| `steps` | `Run` | the steps over it, a run of the steps table |
| `address` | `bool` | whether what the steps give is the address of the variable, which is in memory there, and not its value. where the location is a frame slot, the slot then holds a whole address the steps start from |

### Piece

```mach
pub rec Piece {
    bits:    u64;
    located: opt[Located];
}
```

a piece of a variable of `bits` bits, the next above the pieces before it,
and where it is, none for a piece that is nowhere

### Location

```mach
pub tag Location: u8 {
    single: Located;
    pieces: Run;
}
```

where a variable is over a range of code

| Case | Payload | |
| :--- | :--- | :--- |
| `single` | `Located` | whole, in one place |
| `pieces` | `Run` | in pieces, a run of the pieces table, from its lowest bits up |

### Position

```mach
pub rec Position {
    file:   Id[File];
    line:   u32;
    column: u32;
}
```

a place in a source file

### Variable

```mach
pub rec Variable {
    name:      Id[Name];
    type:      Id[Type];
    parameter: bool;
    declared:  Position;
    ranges:    Run;
    scope:     opt[Id[Scope]];
    origin:    opt[Id[Variable]];
}
```

a variable of a function

inlining a function copies its variables, a record of their own for each
inlining, and each copy names the function's own variable as its origin. an
origin is never a copy itself, and need not be among any function's variables

| Field | Type | |
| :--- | :--- | :--- |
| `name` | `Id[Name]` | its source name |
| `type` | `Id[Type]` | its type |
| `parameter` | `bool` | it is one of the parameters of the function that declares it |
| `declared` | `Position` | where its declaration is |
| `ranges` | `Run` | where it is over the function's code, a run of the object's debug ranges, each range one where it is somewhere |
| `scope` | `opt[Id[Scope]]` | the scope it is declared in, none for the function's own body |
| `origin` | `opt[Id[Variable]]` | the variable it is an inlined copy of, none for the function's own |

### Function

```mach
pub rec Function {
    name:     Id[Name];
    external: bool;
    declared: Position;
    result:   opt[Id[Type]];
}
```

how the source declares a function, which its symbol name does not state

| Field | Type | |
| :--- | :--- | :--- |
| `name` | `Id[Name]` | its source name, qualified as the name of a global is |
| `external` | `bool` | other units see it |
| `declared` | `Position` | where its declaration is |
| `result` | `opt[Id[Type]]` | the type it returns, none for one that returns nothing |

### Call

```mach
pub rec Call {
    callee: Id[Name];
    call:   opt[Position];
    source: opt[Function];
}
```

a call whose callee's code was inlined

| Field | Type | |
| :--- | :--- | :--- |
| `callee` | `Id[Name]` | the symbol name of the function inlined, which names it in every object |
| `call` | `opt[Position]` | where the call is, none for a call the source writes nowhere |
| `source` | `opt[Function]` | how the source declares the function inlined, none for one the source declares nowhere |

### Block

```mach
pub rec Block {
    origin: opt[Id[Scope]];
}
```

a block of the source that declares variables

| Field | Type | |
| :--- | :--- | :--- |
| `origin` | `opt[Id[Scope]]` | the block it is an inlined copy of, which is never a copy itself, none for the function's own |

### ScopeKind

```mach
pub tag ScopeKind: u8 {
    block:   Block;
    inlined: Call;
}
```

what opens a scope

| Case | Payload | |
| :--- | :--- | :--- |
| `block` | `Block` | a block of the source |
| `inlined` | `Call` | the body of a function inlined |

### Scope

```mach
pub rec Scope {
    parent: opt[Id[Scope]];
    kind:   ScopeKind;
}
```

a scope within a function's body, which variables are declared in and runs
of the function's code belong to

| Field | Type | |
| :--- | :--- | :--- |
| `parent` | `opt[Id[Scope]]` | the scope it lies in, none for the function's own body |
| `kind` | `ScopeKind` | what opens it |

### Unit

```mach
pub rec Unit {
    language:  opt[u16];
    producer:  Id[Name];
    name:      Id[Name];
    directory: Id[Name];
}
```

the unit the records describe

| Field | Type | |
| :--- | :--- | :--- |
| `language` | `opt[u16]` | the DWARF code of its source language, none for a unit that states none |
| `producer` | `Id[Name]` | the name of what produced it |
| `name` | `Id[Name]` | the name of its primary source file |
| `directory` | `Id[Name]` | the directory it was produced in |

