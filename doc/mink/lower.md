[mink](README.md) / **lower**

# mink.lower

the encodings a format lowers a neutral object's records in

a producer states records on the neutral object, line sequences and frames,
and the format the object is written or linked as encodes them as sections
of bytes and relocations, as line and frame tables are tied to the final
offsets of the code and a linker consumes and rewrites them. a format's
registration names its row here, which encoding of each kind of record it
writes, and its conversion and the link read the row, never the format's
identity. the modules under src/lower own the bytes of each encoding, and
lower.encode picks the one the row names. a format's row offers frames one
or more destinations, and an object states which of them its frames lower
to. debug records, the source types and variables a debugger reads, lower
to DWARF debugging information where a format's row names it.

Source: [`src/lower.mach`](../../src/lower.mach)

Uses types from [`mink.lower.unwind.pointer`](lower/unwind/pointer.md), [`mink.model.frame`](model/frame.md), [`mink.model.section`](model/section.md).

| Type | | |
| :--- | :--- | :--- |
| [`DwarfLine`](#dwarfline) | `rec` | a DWARF line table |
| [`LineForm`](#lineform) | `tag` | how a format writes line records |
| [`CieLink`](#cielink) | `tag` | how an FDE names its CIE |
| [`DwarfFrame`](#dwarfframe) | `rec` | a DWARF call frame table, the row the one DWARF frame encoder writes every destination through |
| [`CompactTable`](#compacttable) | `rec` | a compact unwind table, one fixed entry per function, which a function its encodings cannot describe defers to an FDE of a DWARF table |
| [`FrameForm`](#frameform) | `tag` | how a format writes frame records to one destination |
| [`FormatFrames`](#formatframes) | `rec` | frames a format writes from rows of its own, as COFF writes its function table and unwind data, for an object it writes and for one a link takes alike |
| [`FrameOffer`](#frameoffer) | `rec` | a destination a format offers an object's frames, and how it writes them there |
| [`FrameTables`](#frametables) | `rec` | the destinations a format offers frame records |
| [`InfoNames`](#infonames) | `rec` | the names a format gives the sections of DWARF debugging information |
| [`TlsKind`](#tlskind) | `rec` | a relocation kind that writes a thread-local's offset in its block as a datum of `width` bytes |
| [`TlsOffset`](#tlsoffset) | `tag` | how a format states a thread-local's offset in its thread's block, which DW_OP_form_tls_address reads |
| [`TlsKinds`](#tlskinds) | `rec` | the kinds a thread-local's offset may be relocated by, in the order a format prefers them |
| [`DwarfInfo`](#dwarfinfo) | `rec` | DWARF 5 debugging information, a compile unit per section the records name |
| [`Lowering`](#lowering) | `rec` | the encodings a format writes a neutral object's records in |

| Functions | |
| :--- | :--- |
| [`offer`](#offer) | the offer `f` makes of the destination `d`, none when it offers none |
| [`destinations`](#destinations) | the destinations the frames of `o` lower to under `l`: the ones `o` states, or the format's default when it states none |

---

## Types

### DwarfLine

```mach
pub rec DwarfLine {
    version: u8;
    section: str;
    strings: str;
}
```

a DWARF line table

| Field | Type | |
| :--- | :--- | :--- |
| `version` | `u8` | the DWARF version it is written in |
| `section` | `str` | the name of the section that holds it |
| `strings` | `str` | the name of the section that holds the names it states |

### LineForm

```mach
pub tag LineForm: u8 {
    dwarf: DwarfLine;
    codeview;
}
```

how a format writes line records

| Case | Payload | |
| :--- | :--- | :--- |
| `dwarf` | `DwarfLine` | a DWARF line table |
| `codeview` |  | CodeView DEBUG_S_LINES subsections |

### CieLink

```mach
pub tag CieLink: u8 {
    back;
    offset;
    relocated: *Kind;
}
```

how an FDE names its CIE

| Case | Payload | |
| :--- | :--- | :--- |
| `back` |  | the distance from the field back to the CIE, as .eh_frame does |
| `offset` |  | the CIE's offset in the section, a number |
| `relocated` | `*Kind` | the CIE's offset in the section, relocated from a label at the CIE with the 4-byte kind that gives a section offset in the format, an absolute in ELF, whose debug sections sit at address zero, and a section-relative one in COFF |

### DwarfFrame

```mach
pub rec DwarfFrame {
    section:     str;
    kind:        *mink.model.section.Kind;
    disposition: *mink.model.section.Disposition;
    mapped:      bool;
    cie_id:      u32;
    version:     u8;
    augmented:   bool;
    link:        CieLink;
    pad:         mink.lower.unwind.pointer.Width;
    encodings:   *mink.lower.unwind.pointer.Encodings;
    address:     mink.lower.unwind.pointer.Field;
    personality: opt[mink.lower.unwind.pointer.Field];
    lsda:        opt[mink.lower.unwind.pointer.Field];
    anchor:      Anchor;
}
```

a DWARF call frame table, the row the one DWARF frame encoder writes every
destination through

| Field | Type | |
| :--- | :--- | :--- |
| `section` | `str` | the name of the section that holds it |
| `kind` | `*mink.model.section.Kind` | the section's kind |
| `disposition` | `*mink.model.section.Disposition` | how garbage collection treats the section |
| `mapped` | `bool` | whether the section's start takes the pair's mapping symbol for data |
| `cie_id` | `u32` | the id a CIE states in the place an FDE names its CIE |
| `version` | `u8` | the version a CIE states. from version 4 on a CIE states the address and segment selector sizes, and from version 3 on its return address column is a ULEB128 |
| `augmented` | `bool` | whether a CIE states a `z` augmentation, which carries the pointer encodings, a personality, an LSDA and a signal frame. a table with none leaves the last three out, as only a runtime unwinder reads them |
| `link` | `CieLink` | how an FDE names its CIE |
| `pad` | `mink.lower.unwind.pointer.Width` | the alignment of each CIE and FDE, padded with DW_CFA_nop |
| `encodings` | `*mink.lower.unwind.pointer.Encodings` | the DW_EH_PE codes the table writes and reads, the one owner of the byte |
| `address` | `mink.lower.unwind.pointer.Field` | how an FDE's start is written, and its length in the same format relocated as a difference where it is not fixed |
| `personality` | `opt[mink.lower.unwind.pointer.Field]` | how a personality routine is written, none for a table that writes none, which refuses a frame's when it has an augmentation |
| `lsda` | `opt[mink.lower.unwind.pointer.Field]` | how language specific data is written, none likewise |
| `anchor` | `Anchor` | what an FDE's start is relocated from over fixed code |

### CompactTable

```mach
pub rec CompactTable {
    section:     str;
    kind:        *mink.model.section.Kind;
    disposition: *mink.model.section.Disposition;
    fallback:    *FrameForm;
    anchor:      Anchor;
}
```

a compact unwind table, one fixed entry per function, which a function its
encodings cannot describe defers to an FDE of a DWARF table

| Field | Type | |
| :--- | :--- | :--- |
| `section` | `str` | the name of the section that holds it |
| `kind` | `*mink.model.section.Kind` | the section's kind |
| `disposition` | `*mink.model.section.Disposition` | how garbage collection treats the section |
| `fallback` | `*FrameForm` | the DWARF table a function compact unwind cannot describe is written to, a dwarf_eh or dwarf_debug form |
| `anchor` | `Anchor` | what an entry's start is relocated from over fixed code |

### FrameForm

```mach
pub tag FrameForm: u8 {
    dwarf_eh:    DwarfFrame;
    dwarf_debug: DwarfFrame;
    win64;
    arm64_xdata;
    compact: CompactTable;
    windows: FormatFrames;
}
```

how a format writes frame records to one destination

| Case | Payload | |
| :--- | :--- | :--- |
| `dwarf_eh` | `DwarfFrame` | DWARF call frame information for a runtime unwinder |
| `dwarf_debug` | `DwarfFrame` | DWARF call frame information for a debugger |
| `win64` |  | UNWIND_INFO with .pdata function entries |
| `arm64_xdata` |  | packed or full .xdata records with epilogue scopes |
| `compact` | `CompactTable` | compact unwind, a function it cannot describe written to the DWARF table its row names |
| `windows` | `FormatFrames` | a .pdata function table and .xdata unwind data, written by the format in the form, win64 or arm64_xdata, the machine's function table row names |

### FormatFrames

```mach
pub rec FormatFrames {
    write: fun(*Object, *Lookup, *Lowered) err[Fail];
}
```

frames a format writes from rows of its own, as COFF writes its function
table and unwind data, for an object it writes and for one a link takes
alike

| Field | Type | |
| :--- | :--- | :--- |
| `write` | `fun(*Object, *Lookup, *Lowered) err[Fail]` | add to the lowered record the sections the frames of the object are written to, their relocations written by the rows, adding nothing on a refusal |

### FrameOffer

```mach
pub rec FrameOffer {
    destination: *mink.model.frame.Destination;
    form:        FrameForm;
}
```

a destination a format offers an object's frames, and how it writes them
there

### FrameTables

```mach
pub rec FrameTables {
    offers:  *FrameOffer;
    count:   usize;
    default: mink.model.frame.Destinations;
}
```

the destinations a format offers frame records

| Field | Type | |
| :--- | :--- | :--- |
| `offers` | `*FrameOffer` | each destination it offers, once each, static |
| `count` | `usize` | how many |
| `default` | `mink.model.frame.Destinations` | where the frames of an object that states no destinations lower to, each one offered |

### InfoNames

```mach
pub rec InfoNames {
    info:      str;
    abbrev:    str;
    line:      str;
    strings:   str;
    locations: str;
    ranges:    str;
}
```

the names a format gives the sections of DWARF debugging information

### TlsKind

```mach
pub rec TlsKind {
    kind:  *Kind;
    width: u8;
}
```

a relocation kind that writes a thread-local's offset in its block as a
datum of `width` bytes

### TlsOffset

```mach
pub tag TlsOffset: u8 {
    address;
    relocated: TlsKinds;
}
```

how a format states a thread-local's offset in its thread's block, which
DW_OP_form_tls_address reads

| Case | Payload | |
| :--- | :--- | :--- |
| `address` |  | the address of the variable's descriptor, a datum of an address's width, as Mach-O's thread-local variable descriptor is |
| `relocated` | `TlsKinds` | a datum relocated by the first of these kinds, in order, the object's relocation set writes, a thread-local having no location where it writes none of them |

### TlsKinds

```mach
pub rec TlsKinds {
    kinds: *TlsKind;
    count: usize;
}
```

the kinds a thread-local's offset may be relocated by, in the order a
format prefers them

### DwarfInfo

```mach
pub rec DwarfInfo {
    names: *InfoNames;
    tls:   TlsOffset;
    units: bool;
}
```

DWARF 5 debugging information, a compile unit per section the records name

| Field | Type | |
| :--- | :--- | :--- |
| `names` | `*InfoNames` | the names of its sections |
| `tls` | `TlsOffset` | how it states a thread-local's offset |
| `units` | `bool` | the format's links keep one copy of a group of sections by its signature, so each type every unit describes alike is a type unit of its own that a link keeps once, and so is the abbreviations' table |

### Lowering

```mach
pub rec Lowering {
    line:  opt[LineForm];
    frame: opt[FrameTables];
    info:  opt[DwarfInfo];
}
```

the encodings a format writes a neutral object's records in

| Field | Type | |
| :--- | :--- | :--- |
| `line` | `opt[LineForm]` | how it writes line records, none for a format with no line table |
| `frame` | `opt[FrameTables]` | where and how it writes frame records, none for a format with no frame table |
| `info` | `opt[DwarfInfo]` | how it writes debug records, none for a format that writes none |

## Functions

### offer

```mach
pub fun offer(f: *FrameTables, d: *mink.model.frame.Destination) opt[*FrameOffer]
```

the offer `f` makes of the destination `d`, none when it offers none

### destinations

```mach
pub fun destinations(l: opt[*Lowering], o: *Object) res[mink.model.frame.Destinations, Fail]
```

the destinations the frames of `o` lower to under `l`: the ones `o` states,
or the format's default when it states none. a stated destination the
format does not offer is refused naming it, as is one no row names

