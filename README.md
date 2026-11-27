# Neon - JSON Serialization Library for Delphi

<br />

<p align="center">
  <a href="http://blog.paolorossi.net/">
    <img src="https://user-images.githubusercontent.com/4686497/54478586-175c9500-4814-11e9-98c3-09b9aca9ad66.png" alt="Neon Library" width="400" />
  </a>
</p>


## What is Neon

![Top language](https://img.shields.io/github/languages/top/paolo-rossi/delphi-neon)
[![GitHub release](https://img.shields.io/github/release/paolo-rossi/delphi-neon)](https://github.com/paolo-rossi/delphi-neon/release)
[![GitHub issues](https://img.shields.io/github/issues/paolo-rossi/delphi-neon)](https://github.com/paolo-rossi/delphi-neon/issues)
[![GitHub PR](https://img.shields.io/github/issues-pr/paolo-rossi/delphi-neon)](https://github.com/paolo-rossi/delphi-neon/pulls)
![GitHub commit activity](https://img.shields.io/github/commit-activity/m/paolo-rossi/delphi-neon)
![GitHub last commit](https://img.shields.io/github/last-commit/paolo-rossi/delphi-neon)
![GitHub contributors](https://img.shields.io/github/contributors-anon/paolo-rossi/delphi-neon)
[![GitHub license](https://img.shields.io/github/license/paolo-rossi/delphi-neon)](https://github.com/paolo-rossi/delphi-neon/blob/master/LICENSE)

**Neon** is a serialization library for [Delphi](https://www.embarcadero.com/products/delphi) that helps you to convert (back and forth) objects and other values to JSON. It supports simple Delphi types but also complex class and records. **Neon** has been designed with **REST** in mind, to exchange pure data between applications with no *"metadata"* or added fields, in fact **Neon** is the default JSON serialization engine for the [WiRL REST Library](https://github.com/delphi-blocks/WiRL).

### Projects using Neon

| | Project | Description |
| :---: | --- | --- |
| <a href="https://github.com/delphi-blocks/WiRL"><img src="https://raw.githubusercontent.com/delphi-blocks/WiRL/master/media/logo.png" alt="WiRL" width="200" /></a> | [WiRL](https://github.com/delphi-blocks/WiRL) | RESTful library for Delphi, inspired by the Java JAX-RS specification: it exposes plain Delphi classes as REST resources through attributes. Uses Neon to serialize and deserialize the objects and records exchanged in request and response bodies |
| <a href="https://github.com/paolo-rossi/OpenAPI-Delphi"><img src="https://raw.githubusercontent.com/paolo-rossi/OpenAPI-Delphi/master/openapi-delphi-square.png" alt="OpenAPI-Delphi" width="200" /></a> | [OpenAPI-Delphi](https://github.com/paolo-rossi/OpenAPI-Delphi) | OpenAPI 3.0 library for Delphi: build the documentation of your API with plain Delphi classes, or load and parse an existing OpenAPI document. Uses Neon to turn the OpenAPI model into JSON and back, in one line of code |
| <a href="https://github.com/paolo-rossi/nats.delphi"><img src="https://raw.githubusercontent.com/paolo-rossi/nats.delphi/main/nats-delphi-square.png" alt="nats.delphi" width="200" /></a> | [nats.delphi](https://github.com/paolo-rossi/nats.delphi) | Delphi client for NATS, the cloud native messaging system, with Core NATS and JetStream support (streams, consumers, Key/Value and Object Store). Uses Neon to map the JSON messages of the NATS protocol and JetStream API to Delphi entities |
| <a href="https://github.com/delphi-blocks/Delphi-JRPC"><picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/delphi-blocks/Delphi-JRPC/main/logo-for-dark.png" /><img src="https://raw.githubusercontent.com/delphi-blocks/Delphi-JRPC/main/logo-for-light.png" alt="Delphi-JRPC" width="200" /></picture></a> | [Delphi-JRPC](https://github.com/delphi-blocks/Delphi-JRPC) | Attribute-driven JSON-RPC 2.0 framework for Delphi, built on RTTI: map Delphi methods to JSON-RPC endpoints with attributes like `[JRPCMethod]` and `[JRPCParam]`. Uses Neon to marshal parameters and results between JSON and Delphi types (classes, records, arrays, enums) |
| <a href="https://github.com/delphi-blocks/MCPConnect"><img src="https://raw.githubusercontent.com/delphi-blocks/MCPConnect/main/logo-white.png" alt="MCPConnect" width="200" /></a> | [MCPConnect](https://github.com/delphi-blocks/MCPConnect) | Attribute-driven framework for building MCP (Model Context Protocol) servers in Delphi, to expose your tools, resources and prompts to LLMs and AI agents. Built on Delphi-JRPC, it uses Neon for the JSON messages of the protocol and for its configuration |
| <a href="https://github.com/delphi-blocks/WalKey"><picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/delphi-blocks/WalKey/main/walkey-for-dark.png" /><img src="https://raw.githubusercontent.com/delphi-blocks/WalKey/main/walkey-for-light.png" alt="WalKey" width="200" /></picture></a> | [WalKey](https://github.com/delphi-blocks/WalKey) | Pluggable key-value stores for Delphi: write your code against one interface (`IKeyValue`) and swap an in-memory store for a persistent one, or wrap it with compression, logging or a fallback chain, without changing the code that uses it. Its Neon adapter stores records and objects as JSON |

Please take a look at the Demos to see **Neon** in action.

### Neon Main Demo
This is the main demo where you can see how you can serialize/deserialize simple types, records, classes, Delphi specific types (TStringList, TDataSet, etc...):

![Neon Mega Demo](https://github.com/user-attachments/assets/187c0f69-aeda-43a1-9a84-08c9ed51d828)
### Neon Benchmarks Demo
This new demo tries to compare the standard TJSON serialization engine with the TNeon engine, with a few changes you can compare TNeon with other serialization engines out there:

![Neon Benchmarks Demo](https://github.com/user-attachments/assets/d77d79a9-1b9a-4d5f-90a1-1448eaf722a6)

### Console Demos
Console applications grouped in `Demos/Source/ConsoleDemos.groupproj`: two for measuring **Neon** without a UI in the way, two for the code it generates from (and for) a JSON document, and one for a corner of the configuration that a form makes harder, not easier, to see:

- **BenchmarksConsole** compares **Neon** against `REST.Json` and `System.JSON.Serializers` (`TJsonSerializer`) on the same datasets, with a separate source object per library. It prints a summary table, writes the report to disk and saves one pretty-printed JSON sample per library so the output can be diffed for correctness, not just timed
- **ProfilingConsole** breaks **Neon**'s own work down by internal stage (RTTI resolve, member preparation, object/enumerable/map/record writing, the dynamic-type probes...) using the `TNeonLogger` profiler. It runs three scenarios — one flat object per call, many flat objects per call and many composite objects per call — to show what the per-type caches do and do not amortize
- **Classify** turns a JSON document into the Delphi entities that hold it, from the command line (see the [Entity Generator](#entity-generator) below, and the demo's own [README](Demos/Source/Classify/README.md))
- **SchemaConsole** generates a **JSON Schema Draft 2020-12** document from a Delphi type and then validates JSON against it: a serialized object, a document from elsewhere (every violation reported with a JSON Pointer and the keyword that rejected it), a self-referencing type resolved through `$defs`/`$ref`, and a schema written by hand using keywords no Delphi type can express (see the demo's own [README](Demos/Source/SchemaConsole/README.md))
- **ReadOnlyConsole** serializes one object with `SetIgnoreReadOnlyProps` off and on, reads a document back into it both ways, and then does the same for the attributes that overrule the option and for a class of plain fields — six steps, each printing the JSON or the resulting object next to the rule that produced it (see [Read-only and write-only members](#read-only-and-write-only-members) below)

### A Neon Introduction by Holger Flick (Video)
[![Modern Delphi web development #7](https://img.youtube.com/vi/djzfeS9k4KU/0.jpg)](https://www.youtube.com/watch?v=djzfeS9k4KU)

## General Features

### Configuration

Extensive configuration through `INeonConfiguration` interface:
- Word case (Unchanged, UPPERCASE, lowercase, PascalCase, camelCase, snake_case, kebab-case, SCREAMING_SNAKE_CASE)
- CuStOM CAse (through anonymous method)
- Member types (Fields, Properties)
- Option to ignore the "F" prefix of private/protected fields, if you choose to serialize the fields (see the note below: it removes the first letter of *any* such field starting with an F)
- Member visibility (private, protected, public, published)
- Option to leave read-only properties out of the serialized JSON (see [Read-only and write-only members](#read-only-and-write-only-members) below)
- Custom serializer registration
- Use UTC date in serialization
- Auto creation of nil (object) members
- Map/dictionary key sort order (natural, reverse, alphabetical, reverse-alphabetical)

> [!NOTE]
> **A run of capitals counts as one word.** `snake_case`, `kebab-case` and `SCREAMING_SNAKE_CASE` split a member name before a capital that starts a new capitalized word, so an acronym is never split:
>
> | Delphi member | camelCase | snake_case | kebab-case |
> | --- | --- | --- | --- |
> | `FirstName` | `firstName` | `first_name` | `first-name` |
> | `HTTPResponse` | `hTTPResponse` | `httpresponse` | `httpresponse` |
> | `IPAddress` | `iPAddress` | `ipaddress` | `ipaddress` |
> | `MyURLValue` | `myURLValue` | `my_urlvalue` | `my-urlvalue` |
> | `UserID` | `userID` | `user_id` | `user-id` |
> | `ValueX` | `valueX` | `valuex` | `valuex` |
>
> A trailing run of two or more capitals splits (`UserID` → `user_id`), a single trailing capital does not (`ValueX` → `valuex`), and `camelCase` only lowercases the first character.
>
> Inside Neon this is symmetric — the JSON name of a member is computed the same way when writing and when reading, so a Neon-to-Neon round trip matches. It is interop that breaks: a producer that spells the same field `http_response` will not match `httpresponse`. Give the member the name the document uses, which wins over the case conversion:
>
> ```delphi
> [NeonProperty('http_response')]
> property HTTPResponse: string read FHTTPResponse write FHTTPResponse;
> ```
>
> Two more consequences: names that differ only in the capitalization of a run (`ID` and `Id`) converge on the same JSON name, and Neon does not check for collisions; and `TCaseAlgorithm.SnakeToPascal`/`KebabToPascal` are not exact inverses of the conversions above, since the capitalization of a run cannot be recovered (`user_id` comes back as `UserId`, not `UserID`).

> [!NOTE]
> **`IgnoreFieldPrefix` is a convention, not a heuristic.** With it on, Neon removes the *first character* of every private or protected field whose name starts with an `F` — or an `f` — without checking what follows it, so a field that does not follow the `FSomething` convention loses its first letter:
>
> | Field | Visibility | Prefix off | Prefix on |
> | --- | --- | --- | --- |
> | `FFirstName` | private | `FFirstName` | `FirstName` |
> | `firstName` | private | `firstName` | `irstName` |
> | `Formula` | private | `Formula` | `ormula` |
> | `Total` | private | `Total` | `Total` |
> | `FCode` | protected | `FCode` | `Code` |
> | `FPublicField` | public | `FPublicField` | `FPublicField` |
>
> It applies to fields only — a *property* named `FirstName` keeps its name — and only when fields are serialized at all (see the member types setting). It is off by default, but **`TNeonConfiguration.Snake` and `.ScreamingSnake` turn it on**, so `Formula` is published as `ormula` there without anyone asking for it. As always, `[NeonProperty('formula')]` overrides the computed name for a single member.

### Read-only and write-only members

Neon never asks whether a member is "read-only". It asks one question per direction, and a property answers with its `read` and `write` clauses:

- serializing — *can I read this member?*
- deserializing — *can I write this member?*

So the two directions are decided separately, and a member can take part in one without taking part in the other:

| Member | Serialized | Deserialized |
| --- | --- | --- |
| `property Total: Currency read FTotal write FTotal;` | yes | yes |
| `property Total: Currency read FTotal;` | yes | **no** |
| `property Token: string write SetToken;` | **no** | yes |
| `FTotal: Currency;` (a field, any visibility) | yes | yes |

The last row is the one worth reading twice: RTTI reports **every field as both readable and writable**, whatever its visibility and whether or not anything else can reach it, so no field can look read-only to the engine. Everything below is about properties — which is what the option is named after.

#### IgnoreReadOnlyProps

By default a read-only property is still written out. `SetIgnoreReadOnlyProps(True)` leaves it out instead:

```delphi
LConfig := TNeonConfiguration.Default.SetIgnoreReadOnlyProps(True);
```

```delphi
type
  TOrder = class
  private
    FId: Integer;
    FTotal: Currency;
    FSize: TSize;
    FLines: TObjectList<TOrderLine>;
    function GetDisplay: string;
    procedure SetToken(const AValue: string);
  public
    property Id: Integer read FId write FId;
    property Display: string read GetDisplay;              // read-only, computed
    property Total: Currency read FTotal;                  // read-only, field-backed
    property Size: TSize read FSize;                       // read-only, record
    property Lines: TObjectList<TOrderLine> read FLines;   // read-only, class
    property Token: string write SetToken;                 // write-only
  end;
```

```jsonc
// SetIgnoreReadOnlyProps(False) — the default
{"Id":7,"Display":"#7","Total":42.5,"Size":{"Width":320,"Height":200},"Lines":[]}

// SetIgnoreReadOnlyProps(True)
{"Id":7,"Lines":[]}
```

`Token` is in neither: it is write-only, so there is nothing to read. `Lines` is in both, because the rule has one exemption — **a read-only property of a class or interface type is kept**. Creating a sub-object or a collection in the constructor and publishing it read-only is how most composite entities are written, and dropping those would empty out most documents. A read-only *record* property gets no such exemption and goes the way of `Total`.

> [!IMPORTANT]
> **The option applies to serialization only.** Deserialization filters on "can I write it" and never consults `IgnoreReadOnlyProps`, so turning it on or off changes nothing about reading. A read-only property is skipped either way, and a document that names one leaves it as it was.

> [!WARNING]
> **A read-only class-typed property is written but not read back.** The exemption above is a serialization rule, so `Lines` is in the JSON that `ObjectToJSON` produces and is *not* filled by `JSONToObject`: deserialization sees a property it cannot write and moves on, without descending into the instance the property already holds.
>
> ```delphi
> LOrder := TOrder.Create;            // Lines is empty
> TNeon.JSONToObject(LOrder, '{"Id":7,"Lines":[{"Sku":"A"}]}', LConfig);
> // LOrder.Id    = 7
> // LOrder.Lines = still empty
> ```
>
> Give the property a setter — or a `[NeonSetter]`, below — if the document has to be able to fill it. The same is true of every other read-only member: the JSON that `IgnoreReadOnlyProps(False)` produces is a *report* of an object, not a document one can be restored from. Turning the option on is what makes the document honest about the simple members.

#### Overriding the rule

Three ways out:

- `[NeonInclude(IncludeIf.Always)]` is evaluated before every other test — the read-only one and `[NeonIgnore]` included — so an annotated property is serialized whatever the option says. It does not conjure a setter, though: the property is still not filled when reading
- `[NeonIgnore]`, and `SetIgnoreMembers`/`AddIgnoreMembers`, go the other way and drop the member. The ignore list is applied *before* the read-only check, and is the only way to get rid of the class-typed properties the exemption keeps
- `[NeonSetter]` removes the premise instead of the conclusion. It gives Neon another member to write through, so the property counts as writable — which both saves it from `IgnoreReadOnlyProps` and lets a document fill it

```delphi
type
  TEntity = class
  private
    FVersion: string;
  public
    // Public: Delphi emits no RTTI for a private method
    procedure SetVersionValue(const AValue: string);

    [NeonSetter('SetVersionValue')]
    property Version: string read FVersion;
  end;
```

The [ReadOnlyConsole](Demos/Source/ReadOnlyConsole) demo runs all of this and prints the result of every step, and [Neon.Tests.Config.ReadOnlyProps.pas](Tests/Source/Neon.Tests.Config.ReadOnlyProps.pas) pins it down.

### Delphi Types Support

Neon supports the (de)serialization of most Delphi standard types, records, array and of course classes. Classes can be complex as you want them to be, can contain array, (generic) lists, sub-classes, record, etc...


#### Simple values
- Basic types: **string, Integer, Double, Boolean, TDateTime**

#### Complex values
- **Dynamic Arrays** of (basic types, records, classes, etc...)
- **Records** with fields of (basic types, records, classes, arrays, etc...)
- **Classes** with fields of (basic types, records, classes, arrays, etc...)
- **Generic lists**
- **Dictionaries** (key must be of type string)
- **Streamable classes**

#### Custom Serializers
- Inherit from `TCustomSerializer` and register the new serializer class in the configuration

Neon ships with serializers for a number of RTL / FireDAC / VCL types — `TGUID`, `TBytes`, `TStream`, `TJSONValue`, `TCollection` (`Neon.Core.Serializers.RTL`), `TDataSet` (`.DB`), `TImage` (`.VCL`) and `Nullable<T>` (`.Nullables`).

> [!IMPORTANT]
> **None of them is registered for you.** `TNeonConfiguration.Default` — and `Create`, `.Camel`, `.Snake`, `.Kebab`, `.Pretty`, `.ScreamingSnake` — starts with an *empty* serializer registry. A type whose serializer is not registered falls back to the generic RTTI handling, which is rarely what you want:
>
> | Member | Fresh configuration | With its serializer registered |
> | --- | --- | --- |
> | `TGUID` | `{"D1":3298963421,"D2":17471,"D3":18231}` | `"C4A22FDD-443F-4737-AA7D-2323F635E207"` |
> | `TCollection` | `{"Capacity":4,"Count":1,"IsEmpty":false}` — the items are lost | `[{"Name":"first","ID":0}]` |
> | `TJSONValue` | `{"Count":1,"IsEmpty":false,"Null":false,"Owned":true}` | `{"key":"value"}` |
> | `TBytes` | `[104,101,108,108,111]` | `"aGVsbG8="` |
> | `TDataSet` | not the rows: the engine falls back to walking the dataset object itself, and a `TFDMemTable` member access-violates outright | `[{"Name":"Paolo","Age":42}]` |
>
> `TStream` and `Nullable<T>` are the two exceptions: the engine recognizes them structurally, so they are written as Base64 and as their inner value whether or not their serializers are registered.

Register what you need through the **configuration**:

```delphi
uses
  Neon.Core.Serializers.RTL,
  Neon.Core.Serializers.DB,        // needs Data.DB
  Neon.Core.Serializers.VCL,       // needs Vcl.ExtCtrls
  Neon.Core.Serializers.Nullables;

LConfig := TNeonConfiguration.Default
  .RegisterSerializer(TGUIDSerializer)
  .RegisterSerializer(TBytesSerializer)
  .RegisterSerializer(TStreamSerializer)
  .RegisterSerializer(TJSONValueSerializer)
  .RegisterSerializer(TCollectionSerializer)
  .RegisterSerializer(TDataSetSerializer)
  .RegisterSerializer(TImageSerializer);

RegisterNullableSerializers(LConfig.GetSerializers);
```

> [!WARNING]
> `INeonConfiguration.RegisterSerializer` is the registration path to use: it is the one that runs the serializer's `ChangeConfig` hook. The `RegisterDefaultSerializers` helpers in `Neon.Core.Serializers.RTL` / `.DB` add classes straight to the registry and skip that hook — with `TCollectionSerializer` that leaves the `TCollectionItem.Collection` back-reference in play, and serializing a `TCollection` recurses until the stack gives out. (The two `RegisterDefaultSerializers` are also different procedures sharing a name: qualify them with the unit name when both units are in the `uses` clause.)

A configuration is worth keeping around rather than rebuilding per call — it owns the RTTI caches as well as the registry.

#### Writing a custom serializer

A serializer is a class inheriting from `TCustomSerializer`, with four members to override and two optional hooks:

| Member | Role |
| --- | --- |
| `GetTargetInfo` | the `PTypeInfo` of the type the serializer is written for |
| `CanHandle` | whether this serializer claims a given type — `TypeInfoIs(AType)` claims the target class and its descendants, and the most derived registered serializer wins |
| `Serialize` | returns the JSON to write for a value, or `nil` to write nothing at all (which is how the `IncludeIf` policies are honoured) |
| `Deserialize` | returns the value the target must be set to |
| `NeedsInstance` *(optional)* | whether `Deserialize` needs an instance to read into — see below |
| `SerializeSchema` *(optional)* | the JSON Schema describing what `Serialize` writes; returning `nil` (the default) lets the schema generator infer the shape from the RTTI of the type instead |

##### Who builds the instance to read into

Serializing is the easy direction: the value exists, and `Serialize` is handed it. Deserializing a **class-typed** member is not, because something has to create the object before the JSON can be read into it. Neon tries, in this order:

1. a `[NeonFactory]` on the member or on its type, if there is one;
2. `AutoCreate` (`SetAutoCreate(True)`) or `[NeonAutoCreate]` on the member — which builds the instance through the first parameterless constructor RTTI finds for the class;
3. nothing.

Case 3 is the common one: **`AutoCreate` is off by default**, so a class member that starts out `nil` and carries no attribute simply has no instance. `Deserialize` is then not called at all — the member is skipped and the reason logged:

```
Deserialization skipped: instance of [TMoney] is nil and could not be created
```

That is the right default: a serializer written to fill in the object it is given would dereference `nil`. But it is wrong for a serializer that does not need the object in the first place, because it *constructs* the value it returns. Such a serializer says so by overriding `NeedsInstance`:

```delphi
class function TMoneySerializer.NeedsInstance: Boolean;
begin
  Result := False;
end;
```

It is then called even with nothing to read into, and whatever `TValue` it returns is assigned to the member.

> [!NOTE]
> `NeedsInstance` only affects **class-typed** targets. Records, and every simple type, have nothing to construct: their serializers are always called.

##### An example: a class Neon cannot construct meaningfully

`TMoney` below has no parameterless constructor — its two fields are read-only and set at construction. It is exactly the shape that has no useful instance to read into:

```delphi
uses
  System.SysUtils, System.Rtti, System.TypInfo, System.JSON,
  Neon.Core.Types, Neon.Core.Persistence, Neon.Core.Persistence.JSON;

type
  TMoney = class
  private
    FAmount: Currency;
    FCurrency: string;
  public
    constructor Create(AAmount: Currency; const ACurrency: string);
    property Amount: Currency read FAmount;
    property Currency: string read FCurrency;
  end;

  TMoneySerializer = class(TCustomSerializer)
  protected
    class function GetTargetInfo: PTypeInfo; override;
    class function CanHandle(AType: PTypeInfo): Boolean; override;
  public
    class function NeedsInstance: Boolean; override;
    function Serialize(const AValue: TValue; ANeonObject: TNeonRttiObject;
      AContext: ISerializerContext): TJSONValue; override;
    function Deserialize(AValue: TJSONValue; const AData: TValue;
      ANeonObject: TNeonRttiObject; AContext: IDeserializerContext): TValue; override;
  end;

class function TMoneySerializer.GetTargetInfo: PTypeInfo;
begin
  Result := TMoney.ClassInfo;
end;

class function TMoneySerializer.CanHandle(AType: PTypeInfo): Boolean;
begin
  Result := TypeInfoIs(AType);
end;

// Deserialize builds the TMoney itself, so a member with no instance is not a
// reason to skip it
class function TMoneySerializer.NeedsInstance: Boolean;
begin
  Result := False;
end;

function TMoneySerializer.Serialize(const AValue: TValue;
  ANeonObject: TNeonRttiObject; AContext: ISerializerContext): TJSONValue;
var
  LMoney: TMoney;
begin
  LMoney := AValue.AsObject as TMoney;
  Result := TJSONString.Create(Format('%s %s', [LMoney.Currency,
    CurrToStrF(LMoney.Amount, ffFixed, 2, TFormatSettings.Invariant)]));
end;

function TMoneySerializer.Deserialize(AValue: TJSONValue; const AData: TValue;
  ANeonObject: TNeonRttiObject; AContext: IDeserializerContext): TValue;
var
  LParts: TArray<string>;
  LAmount: Currency;
begin
  LParts := AValue.Value.Split([' ']);
  if (Length(LParts) <> 2) or
     not TryStrToCurr(LParts[1], LAmount, TFormatSettings.Invariant) then
  begin
    AContext.LogError(Format('Not a money value [%s]', [AValue.Value]));
    Exit(AData);
  end;

  // Replacing a value means disposing of the one it replaces - nothing else
  // will. Here AData is normally empty, which is the whole point
  if AData.IsObject and not AContext.IsOriginalInstance(AData) then
    AData.AsObject.Free;

  Result := TMoney.Create(LAmount, LParts[0]);
end;
```

With the serializer registered, a `TMoney` member round-trips with no `AutoCreate` and no attribute on the member:

```delphi
LConfig := TNeonConfiguration.Default.RegisterSerializer(TMoneySerializer);

LJSON := TNeon.ObjectToJSON(LInvoice, LConfig);
// {"Number":"INV-1","Price":"EUR 12.50"}

LInvoice := TNeon.JSONToObject<TInvoice>('{"Number":"INV-2","Price":"USD 99.90"}', LConfig);
// LInvoice.Price is a TMoney of USD 99.90
```

Without the `NeedsInstance` override, the same code writes the JSON correctly and reads `Price` back as `nil`.

`TJSONValueSerializer` (`Neon.Core.Serializers.RTL`) is the bundled example: its `Deserialize` returns a clone of the JSON it is given, so it never had a use for the instance either, and a `TJSONValue` member works without `AutoCreate`.

##### Ownership rules for `Deserialize`

`AData` is what the target holds right now, and the returned `TValue` is what it will hold. Three rules follow from that:

- **Return `AData`** once it has been filled in place, or a **different value** to replace it.
- **Replacing means freeing.** The instance being replaced is the serializer's to dispose of — nothing else will do it.
- **One instance must never be replaced**: the one the caller passed to `JSONToObject`. There is no reference to update, and the entry point discards the result, so a serializer that would otherwise return something new has to read into that one instead. `AContext.IsOriginalInstance(AData)` is how it is recognised.
- **Raising hands the instance back.** When the target was `nil` and the engine built `AData` for it (through `AutoCreate`, `[NeonAutoCreate]` or a `[NeonFactory]`), the engine owns that instance until `Deserialize` returns. If `Deserialize` raises, the engine frees it, because nothing else references it. So a serializer must not store `AData` anywhere, or free it, and *then* raise: that frees it twice. An instance the target already had before the read is never freed this way. An object the serializer created itself is its own to free before raising.

Two more things `Deserialize` should expect: `AValue` can be a `TJSONNull` — a null reaches the serializer so it can decide what "no value" means for its type — and the returned `TValue` has to fit the target's declared type, since the engine assigns it as it is.

> [!TIP]
> Turning `AutoCreate` on is not a substitute for `NeedsInstance`. It builds the instance through the first parameterless constructor RTTI finds, which for a class declaring only parameterized ones is the inherited `TObject.Create` — an allocated but *uninitialized* object, which the serializer then has to free before returning its own. `NeedsInstance = False` skips that round trip, and keeps the decision with the serializer instead of with a global setting.

##### A serializer for a single member

`[NeonSerialize(TMySerializer)]` and `[NeonDeserialize(TMySerializer)]` name the serializer for one member instead of registering it for every value of a type. Each attribute covers its own direction: `NeonSerialize` writing (and the JSON Schema, which describes what is written), `NeonDeserialize` reading. Put both on the member to have the serializer handle the round trip:

```delphi
type
  TInvoice = class
  public
    [NeonSerialize(TCentsSerializer)]
    [NeonDeserialize(TCentsSerializer)]
    property Total: Currency read FTotal write FTotal;
  end;
```

- The class does not need to be registered in the configuration, and wins over a serializer registered there for the same type. Its `CanHandle` is not consulted and its `ChangeConfig` is not run
- On a type, the attributes cover every value of that type: members, list and array items
- On a list or array member, they apply to the member itself, not to its items
- A class that is not a `TCustomSerializer` descendant raises an `ENeonException`
- The overload taking a name (`[NeonSerialize('name')]`) is not supported yet

#### Object factories

A factory builds the instance the engine reads the JSON into, in place of the class's parameterless constructor. It is a class inheriting from `TCustomFactory`, with one method to override:

```delphi
function TPetFactory.Build(const AType: TRttiType; AValue: TJSONValue): TObject;
var
  LKind: Integer;
begin
  // AValue is the JSON about to be read: a factory can pick the class from it
  if AValue.TryGetValue<Integer>('$Type', LKind) and (LKind = 1) then
    Result := TCat.Create
  else
    Result := TPet.Create;
end;
```

- `[NeonFactory(TPetFactory)]` on a class member (or on its type) is called when the member is `nil` and the JSON value is not `null`.
- `[NeonItemFactory(TPetFactory)]` on a list, array or dictionary member is called once for every item (or dictionary value) that is not `null`.
- Register the factory class with `Config.RegisterFactory(TPetFactory)`.

##### Ownership rules for `Build`

- **Return a new instance**, never `nil` and never a cached or shared one. The caller owns what `Build` returns.
- **The engine owns it until the read succeeds.** The instance passes to the member, the list or the dictionary only once it has been read and stored. If reading the JSON into it raises, the engine frees it: there is no other reference to it, and with `RaiseExceptions` off (the default) the failing member is only logged and skipped, so keeping it would leak. A factory that returned a shared instance would see it freed while still in use.
- **Return the declared class or a descendant.** The engine reads the JSON with the class of the instance returned, so a descendant gets its own members read as well.

#### Unwrapped members
- `[NeonUnwrapped]` flattens a class/record member: its own members are written directly into the parent object instead of being nested under the member's name

> [!WARNING]
> Neon does **not** check for name collisions when flattening. If the parent and the unwrapped member both declare a member with the same JSON name, that name is written twice — in the serialized JSON and in the generated JSON Schema alike:
>
> ```json
> {"Name":"outer","Name":"inner","Code":7}
> ```
>
> Duplicate names are not forbidden outright by the JSON spec, but it says they SHOULD be unique and leaves the handling of repeats undefined. The practical consequence is that the second value is written out but can never be read back — `TJSONObject.GetValue` returns the first match, so deserializing the JSON above sets **both** properties to `"outer"` and the inner value is lost:
>
> ```
> outer.Name       : outer
> outer.Inner.Name : outer
> ```
>
> Give the two members distinct JSON names, using `[NeonProperty]` if the Delphi names have to stay as they are.

#### Single value or array
- `[NeonSingleOrArray]` lets a list or array member be read from a single JSON value as well as from a JSON array: a value that is not an array becomes the only item. It works on dynamic and static arrays and on every type Neon reads as a list (`TList<T>`, `TObjectList<T>`, ...), and it can be placed on the member or on the list type itself

```delphi
type
  TOrder = class
  private
    FLines: TObjectList<TOrderLine>;
  public
    // Reads both {"Lines": {...}} and {"Lines": [{...}, {...}]}
    [NeonSingleOrArray]
    property Lines: TObjectList<TOrderLine> read FLines write FLines;
  end;
```

Only reading is affected: the member is always written as a JSON array, which reads back the same, and a JSON `null` is still a null, not a list with one nil item.

The generated JSON Schema describes the member as `{"anyOf": [<item schema>, <array schema>]}`, so it validates both forms. A type with a registered custom serializer is read by the serializer, which ignores the attribute, and its schema is left as it is.

### JSON Schema

Neon can generate and validate [JSON Schema](https://json-schema.org/) documents for your Delphi types:
- `TNeonSchemaGenerator` generates a JSON Schema document from a Delphi type (classes, records, arrays, enums...) and its Neon attributes, supporting both **Draft 2020-12** and **Draft-07**
- `TJSONSchemaValidator` validates a `TJSONValue` against any JSON Schema document (`$ref`/`$anchor` resolution, `allOf`/`anyOf`/`oneOf`/`not`, numeric/string/array/object constraints, etc...), working directly against `TJSONObject` with no need for the original Delphi type
- The `JsonSchemaAttribute` lets you annotate types for more complete schema generation (e.g. `title`, `description`, `format`, `examples`)

#### Schema configuration

The generator is configured through `INeonSchemaConfiguration` (in `Neon.Core.Persistence.JSON.Schema`). It holds the settings that only concern the schema, and wraps the `INeonConfiguration` the schema describes:

```delphi
LSchema := TNeonSchemaGenerator.ClassToJSONSchema(TOrder,
  TNeonSchemaConfiguration.Wrap(LConfig)          // the configuration you serialize with
    .SetVersion(TNeonJSchemaVersion.Draft2020_12) // keywords used, e.g. "$defs" vs "definitions"
    .SetEmitSchemaURI(True)                       // "$schema" URI at the root
    .SetClosedSchema(True));                      // "additionalProperties": false on objects
```

| Setting | Default | Effect |
|---|---|---|
| `SetVersion` | `Draft2020_12` | The draft the document follows (`Draft07`, `Draft2019_09` or `Draft2020_12`): it selects the keywords used (`$defs` vs `definitions`, `deprecated`, ...) and the `$schema` URI |
| `SetEmitSchemaURI` | `False` | Writes the `$schema` URI of the version at the root. Off, the result is a fragment (e.g. for an OpenAPI document or a tool definition) that still follows the version's rules |
| `SetClosedSchema` | `False` | Classes, records and method parameters get `"additionalProperties": false` |
| `SetParamResolver` | `nil` | Decides how `MethodParamsToSchema` describes each parameter (see below) |

`TNeonSchemaConfiguration.Wrap(LConfig)` returns the interface, and the wrapped configuration is shared, not copied: member case, visibility, `EnumAsInt`, ignore rules and the registered serializers all come from it, so the schema describes exactly what `TNeon` writes with the same configuration. Change those settings on it, or through `LSchemaConfig.Neon`. `TNeonSchemaConfiguration.Default` wraps a new `TNeonConfiguration.Default`; likewise `.Pretty`, `.Camel`, `.Snake`, `.Kebab` and `.ScreamingSnake` wrap a new instance of the `TNeonConfiguration` factory with the same name, e.g. `ClassToJSONSchema(TOrder, TNeonSchemaConfiguration.Camel)`.

Every entry point (`TypeToJSONSchema`, `ClassToJSONSchema`, `MethodParamsToSchema`, `MethodResultToSchema`, and the `TNeonSchemaGenerator` constructor) takes only an `INeonSchemaConfiguration`; omitting it or passing `nil` is the same as `TNeonSchemaConfiguration.Default`.

> **Breaking change:** the overloads taking an `INeonConfiguration` and/or a `TNeonJSchemaVersion`, and the `MethodParamsToSchema` overload taking a resolver, have been removed, as has `INeonConfiguration.SetClosedSchema`. Wrap the configuration and move the other arguments to the schema configuration:
>
> | Before | After |
> |---|---|
> | `ClassToJSONSchema(T, TNeonJSchemaVersion.v202012)` | `ClassToJSONSchema(T, TNeonSchemaConfiguration.Default.SetVersion(TNeonJSchemaVersion.Draft2020_12).SetEmitSchemaURI(True))` |
> | `ClassToJSONSchema(T, LConfig, AVersion)` | `ClassToJSONSchema(T, TNeonSchemaConfiguration.Wrap(LConfig).SetVersion(AVersion).SetEmitSchemaURI(True))` |
> | `MethodParamsToSchema(M, LConfig, LResolver)` | `MethodParamsToSchema(M, TNeonSchemaConfiguration.Wrap(LConfig).SetParamResolver(LResolver))` |
> | `TNeonConfiguration.Default.SetClosedSchema(True)` | `TNeonSchemaConfiguration.Default.SetClosedSchema(True)` |
>
> `TNeonJSchemaVersion` no longer has a `None` value, and `v202012` is now `Draft2020_12`. The version only selects the draft's rules; whether `$schema` is written is the separate `SetEmitSchemaURI` (off by default). `None` is simply the default configuration, and `SetVersion(X)` becomes `SetVersion(X).SetEmitSchemaURI(True)` where the `$schema` URI is wanted.

#### Describing a method

Besides types, `TNeonSchemaGenerator` describes a method's signature, which is what an RPC layer or a tool registry needs to publish: what a method takes, and what it answers with.

`MethodParamsToSchema` describes the parameters as a JSON object schema, one property per parameter:

```delphi
type
  TOrders = class
  public
    function Find(
      [JsonSchema('name=customer_id,required,description=The customer,minimum=1')] ACustomerId: Integer;
      [JsonSchema('maxLength=20')] const AStatus: string): TArray<TOrder>;
  end;

LSchema := TNeonSchemaGenerator.MethodParamsToSchema(LMethod,
  TNeonSchemaConfiguration.Default.SetEmitSchemaURI(True));
```

```json
{
  "type": "object",
  "properties": {
    "customer_id": { "type": "integer", "description": "The customer", "minimum": 1 },
    "AStatus": { "type": "string", "maxLength": 20 }
  },
  "required": ["customer_id"],
  "$schema": "https://json-schema.org/draft/2020-12/schema"
}
```

- The `[JsonSchema]` tags on a parameter apply to its schema, as they do on a class member
- A property is named by the `name` tag of its `[JsonSchema]`, else by its `[NeonProperty]`, else as the parameter is declared (the member case of the configuration is meant for fields and properties, not parameters)
- A parameter is listed in `required` only when its `[JsonSchema]` carries the `required` tag
- A pure `out` parameter carries no input and is left out, as is one marked `[NeonIgnore]`; a `var` parameter is an input and stays
- A parameter whose type has no JSON form (a method pointer, an untyped `const X`) is still described, as an unconstrained `{}` keeping its tags: the caller has to pass it all the same
- One generator describes all the parameters, so a type referenced by several of them, or by itself, gets a single definition in the `$defs` (or Draft-07 `definitions`) at the root of the document, where every `$ref` points
- Two parameters described under the same name, or one with an empty name, raise `ENeonException`

##### Taking over the description of each parameter

When the name, description or required-ness of a parameter lives somewhere other than Neon's attributes (a protocol's own parameter attribute, say), set a resolver on the schema configuration. The generator fills a `TNeonParamSchemaInfo` with what it would do by itself and hands it to the resolver, which may change any of it, before the parameter's schema is written:

```delphi
LSchema := TNeonSchemaGenerator.MethodParamsToSchema(LMethod,
  TNeonSchemaConfiguration.Wrap(LConfig)
    .SetParamResolver(
      procedure (AParam: TRttiParameter; var AInfo: TNeonParamSchemaInfo)
      begin
        AInfo.Name := MyParamName(AParam);          // the property it is described under
        AInfo.Description := MyDescription(AParam); // replaces the "description" tag; empty keeps it
        AInfo.Required := True;                     // listed in "required"
        // AInfo.Skip: leave the parameter out (preset for "out" and [NeonIgnore])
      end));
```

The parameter's other `[JsonSchema]` tags still apply, and the definitions are still collected once at the root. An exception raised by the resolver aborts the generation, and the partial document is freed. A `nil` resolver is the same as none.

##### The result

`MethodResultToSchema` describes the value a method returns. Delphi has no syntax for an attribute on a result, so the `[JsonSchema]` tags (and the other Neon attributes, e.g. `[NeonSerialize]`) are read from the method itself:

```delphi
[JsonSchema('description=The orders found')]
function Find(...): TArray<TOrder>;

LSchema := TNeonSchemaGenerator.MethodResultToSchema(LMethod);
```

It returns `nil` for a procedure, and for a result type with no JSON form. When the declared result is only a carrier of the value the method actually answers with (a box the caller opens, a future), pass the type to describe instead; the method's attributes still apply to it:

```delphi
LSchema := TNeonSchemaGenerator.MethodResultToSchema(LMethod, LPayloadType, LSchemaConfig);
```

### Entity Generator

`TNeonEntityGenerator` (in `Neon.Core.Generator`) goes the other way around: it takes a JSON document as a sample and writes the Delphi entities that hold it, attributes included.

```delphi
WriteLn(TNeonEntityGenerator.JSONToUnit(LResponse, 'Api.Entities'));
```

```delphi
type
  TAddress = class
  private
    FCity: string;
  public
    [NeonProperty('city')]
    property City: string read FCity write FCity;
  end;

  TRoot = class
  private
    FFirstName: string;
    FCreatedAt: TDateTime;
    FAddress: TAddress;
    FOrders: TObjectList<TOrder>;
  public
    constructor Create;
    destructor Destroy; override;

    [NeonProperty('first_name')]
    property FirstName: string read FFirstName write FFirstName;
    ...
```

- Classes (private fields and properties) or records, `TObjectList<T>`/`TList<T>`/`TArray<T>` for the arrays of objects
- `[NeonProperty]` wherever the Delphi identifier is not the JSON member name, so that the entities round-trip the document they were generated from
- The JSON member names are turned into Delphi identifiers whatever convention they follow (`user_name`, `zip-code`, `USER_ID`), reserved words included
- ISO8601 strings become `TDateTime`, large integers become `Int64`, and members that are null (or missing from some samples) can become `Nullable<T>`
- Objects with the same structure share one entity, and a constructor/destructor pair is generated for the entities owning others
- `AddSample` reads more than one document, so an entity can be generated from a whole set of responses instead of a single one
- Whatever the document could not say (a member that is always null, an array that is always empty, samples with incompatible types) is reported in `Warnings`

`Demos/Source/Classify` is a command line generator built on it — run it with `--help` for the switches, or with no arguments at all for a set of examples:

```
Classify customer.json                                  # print the classes
Classify -k record --no-header customer.json            # records instead
Classify -o Api.Customer.pas -p TApi -r Customer -n customer.json
```

Its [README](Demos/Source/Classify/README.md) walks through each of them with the source they generate.

### Attribute Tags

`Neon.Core.Tags` offers a runtime alternative to compile-time attributes, inspired by Go's struct tags:
- `TAttributeTags` parses a delimited tag string (e.g. `"description=A person's name,required,readOnly"`) and applies the values to a field/property via RTTI
- `TStructTag` parses a string containing multiple named groups of tags (Go struct-tag style, e.g. `` `json:"name" neon:"required"` ``), useful when a single string needs to carry configuration for more than one concern

### Localization

All exception and error messages raised or logged by the library are centralized as `resourcestring` (in `Neon.Core.Types`), so the library can be localized without recompiling.

### Profiling

`TNeonLogger` (in `Neon.Core.Utils`) contains a lightweight, opt-in profiler that accumulates elapsed time and call count per named section of the engine (`Serialize:Object`, `Core:GetNeonMembers`, `Dynamic:GuessList`, ...):

```delphi
TNeonLogger.ProfileReset;
TNeonLogger.ProfileEnabled := True;
try
  LJSON := TNeon.ObjectToJSON(AObject, LConfig);
  LJSON.Free;
finally
  TNeonLogger.ProfileEnabled := False;
end;
WriteLn(TNeonLogger.ProfileReport);  // Section | Calls | Total (ms) | Avg (us) | %
```

It is disabled by default, in which case the instrumentation costs a single boolean check, so the calls are safe to leave in place. Timings are *inclusive* of nested calls, so the rows show where time is nested rather than a flat, mutually-exclusive breakdown.


## Todo

##### Code
- More Unit Tests

## Prerequisite
This library has been tested with **Delphi 12 Athens**, **Delphi 11 Alexandria**, **Delphi 10.4 Sydney**, **Delphi 10.3 Rio**, **Delphi 10.2 Tokyo**, but with a minimum amount of work it should compile with **Delphi XE7 and higher**

#### Libraries/Units dependencies
This library has no dependencies on external libraries/units.

Delphi units used:
- System.JSON (DXE6+)
- System.Rtti (D2010+)
- System.Generics.Collections (D2009+)

## Installation
Simply add the source path "Source" to your Delphi project path and.. you are good to go!

## Code Examples

### Serialize an object

#### Using TNeon utility class
The easiest way to serialize and deserialize is to use the `TNeon` utility class:

Object serialization:
```delphi
var
  LJSON: TJSONValue;
begin
  LJSON := TNeon.ObjectToJSON(AObject);
  try
    Memo1.Lines.Text := TNeon.Print(LJSON, True);
  finally
    LJSON.Free;
  end;
end;
```

Object deserialization:
```delphi
var
  LJSON: TJSONValue;
begin
  LJSON := TJSONObject.ParseJSONValue(Memo1.Lines.Text);
  try
    TNeon.JSONToObject(AObject, LJSON, AConfig);
  finally
    LJSON.Free;
  end;
```

#### Using TNeonSerializer and TNeonDeserializer classes
Using the `TNeonSerializerJSON` and `TNeonDeserializerJSON` classes you have more control over the process.

Object serialization:
```delphi
var
  LJSON: TJSONValue;
  LWriter: TNeonSerializerJSON;
begin
  LWriter := TNeonSerializerJSON.Create(AConfig);
  try
    LJSON := LWriter.ObjectToJSON(AObject);
    try
      Memo1.Lines.Text := TNeon.Print(LJSON, True);
      MemoError.Lines.AddStrings(LWriter.Errors);
    finally
      LJSON.Free;
    end;
  finally
    LWriter.Free;
  end;
end;
```

Object deserialization:
```delphi
var
  LJSON: TJSONValue;
  LReader: TNeonDeserializerJSON;
begin
  LJSON := TJSONObject.ParseJSONValue(Memo1.Lines.Text);
  if not Assigned(LJSON) then
    raise Exception.Create('Error parsing JSON string');

  try
    LReader := TNeonDeserializerJSON.Create(AConfig);
    try
      LReader.JSONToObject(AObject, LJSON);
      MemoError.Lines.AddStrings(LWriter.Errors);
    finally
      LReader.Free;
    end;
  finally
    LJSON.Free;
  end;
```

#### Neon configuration
It's very easy to configure **Neon**, 

```delphi
var
  LConfig: INeonConfiguration;
begin
  LConfig := TNeonConfiguration.Default
    .SetMemberCase(TNeonCase.SnakeCase)     // Case settings
    .SetMembers(TNeonMembers.Properties)    // Member type settings
    .SetIgnoreFieldPrefix(True)             // F Prefix settings
    .SetVisibility([mvPublic, mvPublished]) // Visibility settings

    // Custom serializer registration (nothing is registered by default)
    .RegisterSerializer(TGUIDSerializer)
  ;
end;
```

The case setting shapes member names and enum names alike. With
`TNeonCase.CamelCase` a `TUserType = (Admin, Guest)` value is written as
`"admin"` / `"guest"`, and `TNeonCase.SnakeCase` turns `VeryHighSpeed` into
`"very_high_speed"`. An explicit `[NeonEnumNames(...)]` value is used verbatim
and wins over the case setting, the way `[NeonProperty]` wins for a member
name. On the way in, Neon accepts the name it wrote, the raw RTTI spelling
(case-insensitively) and, for an enum with `[NeonEnumNames(...)]`, the explicit
spelling.


<hr />
<div style="text-align:right">Paolo Rossi</div>
