[mink](../../../README.md) / [format](../../README.md) / [coff](../README.md) / [import](README.md) / **implib**

# mink.format.coff.import.implib

the writer of a Windows import library

an import library for a DLL is an archive of the three members that make the
DLL's import descriptor and one short import object for every export, in the
Windows archive variant with its two linker members. the descriptor, the
null descriptor and the null thunk are COFF objects, built here from the
machine's row of the targets. a symbol table names `__imp_<name>` for every
export and `<name>` for the exports whose import type defines the name too,
code and constants.

Source: [`src/format/coff/import/implib.mach`](../../../../../src/format/coff/import/implib.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Target`](#target) | `rec` | what an import descriptor needs of a machine |

| Functions | |
| :--- | :--- |
| [`target_of`](#target_of) | the row that serves `machine`, none for a machine without one |
| [`build`](#build) | an import library of `count` exports of the DLL `dll`, for `machine` |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `TARGET_COUNT` | `usize` | `4` | how many descriptor layouts there are |
| `TARGETS` | `[TARGET_COUNT]Target` | `[TARGET_COUNT]Target{...}` | the descriptor layout of each machine an import library is written for |

## Types

### Target

```mach
pub rec Target {
    machines: **MachineRow;
    count:    usize;
    rebase:   *Constant;
    pointer:  usize;
    align:    *Constant;
    flags:    *Constant;
}
```

what an import descriptor needs of a machine

| Field | Type | |
| :--- | :--- | :--- |
| `machines` | `**MachineRow` | the machine types the row serves |
| `count` | `usize` | how many there are |
| `rebase` | `*Constant` | the relocation of an address without the image base |
| `pointer` | `usize` | the bytes of a thunk |
| `align` | `*Constant` | the section alignment of a thunk table |
| `flags` | `*Constant` | the header characteristic its objects carry, nil for none |

## Functions

### target_of

```mach
pub fun target_of(machine: u64) opt[*Target]
```

the row that serves `machine`, none for a machine without one

### build

```mach
pub fun build(a: *std.allocator.Allocator, machine: u16, dll: Bytes, exports: *Export, count: usize) res[Sink, Fail]
```

an import library of `count` exports of the DLL `dll`, for `machine`. the
exports and the name of the DLL are borrowed for the call

