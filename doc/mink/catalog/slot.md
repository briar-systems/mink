[mink](../README.md) / [catalog](README.md) / **slot**

# mink.catalog.slot

the entries the linker makes per target, and the templates that fill them

a slot role is what one linker-made entry is to the target it serves: a GOT
slot, a PLT entry, a pair of thread-local slots, an import address, a stub,
a table element or a branch island. a relocation kind names the role it
reaches, a table declares the roles of its entries, and a relocation reads
the address of its target's entry of a role from the anchors its link
publishes, indexed by the role's stated index. a role joins by adding a row
with the next index. a template role is what a code template is to the
linker, the key its rows are found by.

Source: [`src/catalog/slot.mach`](../../../src/catalog/slot.mach)

| Type | | |
| :--- | :--- | :--- |
| [`Role`](#role) | `rec` | what a code template is to the linker, the key it is found by |
| [`Reach`](#reach) | `tag` | how a reference reaches an entry of the role |
| [`SlotRole`](#slotrole) | `rec` | name:       the role's spelling in a diagnostic at:         its index among the roles, where a relocation's anchors hold the             address of its target's entry of the role per_target: how many consecutive entries one target takes reach:      how a reference reaches an entry template:   the template that fills an entry, none for an entry the link             writes as data whole:      one entry serves every reference of the image whatever its             target, as the module slot of a local dynamic access stands for             the image's whole thread-local block mirrors:    the role whose entries a reference that lands in this role             takes, this role's table lying slot for slot beside that             role's, as an ARM64EC auxiliary import address mirrors the             import address of the same import |
| [`GotBase`](#gotbase) | `rec` | where a GOT-relative computation counts from, which the symbol naming the GOT takes: the start of the output section holding the table of `role`'s slots, laid even with no slot of the role once the base is read |

| Functions | |
| :--- | :--- |
| [`at`](#at) | the slot role whose stated index is `index` |

---

## Constants

| Name | Type | Value | |
| :--- | :--- | :--- | :--- |
| `PLT_HEADER` | `Role` | `Role{...}` | the first entry of a PLT, which the other entries jump to while unbound |
| `PLT_ENTRY` | `Role` | `Role{...}` | one PLT entry, a jump through its GOT slot |
| `PLT_LAZY_ENTRY` | `Role` | `Role{...}` | the lazy path of one PLT entry laid apart from its jump, where its GOT slot leads until the loader binds it, which names its relocation and jumps to the PLT header |
| `GOT_PLT_HEADER` | `Role` | `Role{...}` | the slots that head the GOT of the PLT, reserved for the loader |
| `GOT_PLT_SLOT` | `Role` | `Role{...}` | one GOT slot of a PLT entry, as written before the loader binds it |
| `STUB_CODE` | `Role` | `Role{...}` | a stub that reaches an imported function |
| `VENEER` | `Role` | `Role{...}` | a veneer that extends a branch past its range |
| `SELECTOR_STUB` | `Role` | `Role{...}` | the stub an Objective-C method is called through, which loads its selector and jumps to the dispatcher |
| `LANDING_PAD` | `Role` | `Role{...}` | a landing pad a veneer's indirect branch reaches its destination through, which marks itself a target of that branch and branches on directly, as a destination that marks itself none needs under AArch64 BTI |
| `THUNK` | `Role` | `Role{...}` | a thunk a call goes through on its way to its destination, as a call to an import jumps through the import's address |
| `STUB_HELPER_HEAD` | `Role` | `Role{...}` | the code that heads a stub helper, which passes the loader's cache cell to the routine that binds a lazy pointer and jumps to it |
| `STUB_HELPER_ENTRY` | `Role` | `Role{...}` | one entry of a stub helper, where a lazy pointer leads until it is bound, which names where its binding lies and jumps to the head |
| `NATIVE_THUNK_CODE` | `Role` | `Role{...}` | a thunk a native caller reaches an import through, which jumps through the import's auxiliary address, as an ARM64EC `#` import symbol names |
| `IMPORT_CHECK_CODE` | `Role` | `Role{...}` | the code an import's auxiliary address leads to until the loader binds it to native code, which asks the emulator for a callable form of what the import's address holds and goes there, leaving through the callee's exit thunk where it is emulated ("auxiliary IAT", ARM64EC ABI) |
| `FAST_FORWARD` | `Role` | `Role{...}` | the x64 code an emulated caller enters a native function an image exports or starts at through, which the emulator steps over to the native code its jump reaches ("fast-forward sequences", understanding Arm64EC ABI and assembly code) |
| `DELAY_THUNK_CODE` | `Role` | `Role{...}` | the code an import's delay import address leads to until its first call binds it, which names that address and goes to its DLL's tail merge ("Linker support for delay-loaded DLLs") |
| `DELAY_TAIL` | `Role` | `Role{...}` | the code a DLL's delay load thunks go to, which keeps the call's argument registers, has the binder bind the import address the thunk named through the DLL's delay import descriptor, and goes to what it bound |
| `GOT` | `SlotRole` | `SlotRole{...}` |  |
| `GOT_PLT` | `SlotRole` | `SlotRole{...}` |  |
| `PLT` | `SlotRole` | `SlotRole{...}` |  |
| `TLS_GD` | `SlotRole` | `SlotRole{...}` | the module and offset slots of a general dynamic access |
| `TLS_LD` | `SlotRole` | `SlotRole{...}` | the module slot of the image and its zero offset, which every local dynamic access of the image shares |
| `TLS_IE` | `SlotRole` | `SlotRole{...}` | the thread pointer offset of an initial exec access |
| `TLSDESC` | `SlotRole` | `SlotRole{...}` | the resolver and argument of a thread-local descriptor |
| `AUTH_GOT` | `SlotRole` | `SlotRole{...}` | a GOT slot holding a signed pointer |
| `IAT` | `SlotRole` | `SlotRole{...}` | an import address the loader fills |
| `DELAY_IAT` | `SlotRole` | `SlotRole{...}` | an import address filled on first call |
| `STUB` | `SlotRole` | `SlotRole{...}` |  |
| `LAZY_PTR` | `SlotRole` | `SlotRole{...}` | the pointer a lazy stub loads, bound on first call |
| `TLV` | `SlotRole` | `SlotRole{...}` | a thread-local variable descriptor, the accessor, key and offset words that stand for the variable |
| `FUNCTION_TABLE` | `SlotRole` | `SlotRole{...}` | a slot of a function table, the index an indirect call reaches its target by |
| `ISLAND` | `SlotRole` | `SlotRole{...}` | a branch island a far call goes through |
| `COPY` | `SlotRole` | `SlotRole{...}` | the image's copy of a library's data |
| `IMPORT_THUNK` | `SlotRole` | `SlotRole{...}` | a thunk that jumps through an import's address |
| `STUB_HELPER` | `SlotRole` | `SlotRole{...}` | the stub helper entry a lazy pointer holds until the loader binds it, one per lazy pointer |
| `TLV_PTR` | `SlotRole` | `SlotRole{...}` | the pointer a thread-local variable access loads its descriptor's address from |
| `LAZY_PLT` | `SlotRole` | `SlotRole{...}` | the lazy path of a PLT entry laid apart from the jump a call goes through, one per slot of the GOT of the PLT, where the slot leads until the loader binds it |
| `AUX_IAT` | `SlotRole` | `SlotRole{...}` | an import's auxiliary address, which a native caller of an image holding code of two conventions loads its import from, slot for slot beside the import address table ("auxiliary IAT", ARM64EC ABI) |
| `NATIVE_IMPORT_THUNK` | `SlotRole` | `SlotRole{...}` | a thunk a native caller's call to an import goes through, which jumps through the import's auxiliary address |
| `IMPORT_CHECK` | `SlotRole` | `SlotRole{...}` | the import check an import's auxiliary address leads to until the loader binds it, one per import address |
| `DELAY_THUNK` | `SlotRole` | `SlotRole{...}` | the delay load thunk an import's delay import address leads to until its first call binds it, one per delay import address |
| `SLOT_ROLES` | `usize` | `24` |  |

## Types

### Role

```mach
pub rec Role {
    name: str;
}
```

what a code template is to the linker, the key it is found by

### Reach

```mach
pub tag Reach: u8 {
    loaded;
    called;
    held;
}
```

how a reference reaches an entry of the role

| Case | Payload | |
| :--- | :--- | :--- |
| `loaded` |  | it loads the target's address or value from the entry, as through a GOT slot |
| `called` |  | it branches to the entry, as to a PLT entry or a stub |
| `held` |  | the entry holds the target itself or what stands for it, as a copy or a table element does |

### SlotRole

```mach
pub rec SlotRole {
    name:       str;
    at:         u8;
    per_target: u8;
    reach:      Reach;
    template:   opt[*Role];
    whole:      bool;
    mirrors:    opt[*SlotRole];
}
```

name:       the role's spelling in a diagnostic
at:         its index among the roles, where a relocation's anchors hold the
            address of its target's entry of the role
per_target: how many consecutive entries one target takes
reach:      how a reference reaches an entry
template:   the template that fills an entry, none for an entry the link
            writes as data
whole:      one entry serves every reference of the image whatever its
            target, as the module slot of a local dynamic access stands for
            the image's whole thread-local block
mirrors:    the role whose entries a reference that lands in this role
            takes, this role's table lying slot for slot beside that
            role's, as an ARM64EC auxiliary import address mirrors the
            import address of the same import. none for a role with
            entries of its own

### GotBase

```mach
pub rec GotBase {
    role:   *SlotRole;
    source: str;
}
```

where a GOT-relative computation counts from, which the symbol naming the
GOT takes: the start of the output section holding the table of `role`'s
slots, laid even with no slot of the role once the base is read

| Field | Type | |
| :--- | :--- | :--- |
| `role` | `*SlotRole` | the slot role whose table's output section starts the GOT |
| `source` | `str` | the linker whose choice the row follows |

## Functions

### at

```mach
pub fun at(index: usize) *SlotRole
```

the slot role whose stated index is `index`

| Parameter | |
| :--- | :--- |
| `index` | the index, below SLOT_ROLES |
| **returns** | the role |

