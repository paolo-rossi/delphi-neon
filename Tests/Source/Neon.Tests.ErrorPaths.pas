{******************************************************************************}
{                                                                              }
{  Neon: JSON Serialization Library for Delphi                                 }
{  Copyright (c) 2018 Paolo Rossi                                              }
{  https://github.com/paolo-rossi/neon-library                                 }
{                                                                              }
{  Licensed under the MIT license                                              }
{                                                                              }
{******************************************************************************}
unit Neon.Tests.ErrorPaths;

interface

uses
  System.SysUtils, System.Classes, System.Rtti, System.TypInfo, System.JSON,
  System.Generics.Collections,
  DUnitX.TestFramework,

  Neon.Core.Attributes,
  Neon.Core.Persistence,
  Neon.Core.Persistence.JSON,
  Neon.Core.Types;

type
  /// <summary>
  ///   Counts its live instances, so a test can tell whether a read that
  ///   failed left any of them behind
  /// </summary>
  TLeakItem = class
  private
    class var FLive: Integer;
  private
    FName: string;
  public
    constructor Create; virtual;
    destructor Destroy; override;

    class property Live: Integer read FLive;
    property Name: string read FName write FName;
  end;

  /// <summary>
  ///   Has a serializer (TBoomItemSerializer) that always raises on read and
  ///   raises on write when Name is 'boom'
  /// </summary>
  TBoomItem = class(TLeakItem);

  TBoomEnum = (beOne, beTwo);
  TBoomSet = set of TBoomEnum;

  TLeakPair = array[0..1] of TLeakItem;

  TLeakRecord = record
    Name: string;
  end;

  TLeakListHolder = class
  private
    FItems: TObjectList<TLeakItem>;
  public
    constructor Create;
    destructor Destroy; override;
    property Items: TObjectList<TLeakItem> read FItems write FItems;
  end;

  TLeakSingleOrArrayHolder = class
  private
    FItems: TObjectList<TLeakItem>;
  public
    constructor Create;
    destructor Destroy; override;
    [NeonSingleOrArray]
    property Items: TObjectList<TLeakItem> read FItems write FItems;
  end;

  TLeakArrayHolder = class
  private
    FItems: TArray<TLeakItem>;
  public
    destructor Destroy; override;
    property Items: TArray<TLeakItem> read FItems write FItems;
  end;

  TLeakPairHolder = class
  private
    FItems: TLeakPair;
  public
    destructor Destroy; override;
    property Items: TLeakPair read FItems write FItems;
  end;

  TLeakMapHolder = class
  private
    FMap: TObjectDictionary<string, TLeakItem>;
  public
    constructor Create;
    destructor Destroy; override;
    property Map: TObjectDictionary<string, TLeakItem> read FMap write FMap;
  end;

  TLeakChildHolder = class
  private
    FChild: TLeakItem;
  public
    destructor Destroy; override;
    property Child: TLeakItem read FChild write FChild;
  end;

  TLeakRecordHolder = class
  private
    FRec: TLeakRecord;
  public
    property Rec: TLeakRecord read FRec write FRec;
  end;

  TBoomChildHolder = class
  private
    FChild: TBoomItem;
  public
    destructor Destroy; override;
    property Child: TBoomItem read FChild write FChild;
  end;

  TBoomArrayHolder = class
  private
    FItems: TArray<TBoomItem>;
  public
    destructor Destroy; override;
    property Items: TArray<TBoomItem> read FItems write FItems;
  end;

  TBoomListHolder = class
  private
    FItems: TObjectList<TBoomItem>;
  public
    constructor Create;
    destructor Destroy; override;
    property Items: TObjectList<TBoomItem> read FItems write FItems;
  end;

  TBoomSetHolder = class
  private
    FFlags: TBoomSet;
  public
    property Flags: TBoomSet read FFlags write FFlags;
  end;

  TBoomCollectionItem = class(TCollectionItem)
  private
    FName: string;
  published
    property Name: string read FName write FName;
  end;

  TBoomCollectionHolder = class
  private
    FColl: TCollection;
  public
    constructor Create;
    destructor Destroy; override;
    property Coll: TCollection read FColl write FColl;
  end;

  TBoomItemSerializer = class(TCustomSerializer)
  protected
    class function GetTargetInfo: PTypeInfo; override;
    class function CanHandle(AType: PTypeInfo): Boolean; override;
  public
    function Serialize(const AValue: TValue; ANeonObject: TNeonRttiObject; AContext: ISerializerContext): TJSONValue; override;
    function Deserialize(AValue: TJSONValue; const AData: TValue; ANeonObject: TNeonRttiObject; AContext: IDeserializerContext): TValue; override;
  end;

  TBoomEnumSerializer = class(TCustomSerializer)
  protected
    class function GetTargetInfo: PTypeInfo; override;
    class function CanHandle(AType: PTypeInfo): Boolean; override;
  public
    function Serialize(const AValue: TValue; ANeonObject: TNeonRttiObject; AContext: ISerializerContext): TJSONValue; override;
    function Deserialize(AValue: TJSONValue; const AData: TValue; ANeonObject: TNeonRttiObject; AContext: IDeserializerContext): TValue; override;
  end;

  TBoomCollectionItemSerializer = class(TCustomSerializer)
  protected
    class function GetTargetInfo: PTypeInfo; override;
    class function CanHandle(AType: PTypeInfo): Boolean; override;
  public
    function Serialize(const AValue: TValue; ANeonObject: TNeonRttiObject; AContext: ISerializerContext): TJSONValue; override;
    function Deserialize(AValue: TJSONValue; const AData: TValue; ANeonObject: TNeonRttiObject; AContext: IDeserializerContext): TValue; override;
  end;

  /// <summary>
  ///   A read that raises must free every object the engine created and had
  ///   not handed over yet. With RaiseExceptions off the failing member is
  ///   logged and skipped, so before these fixes the objects leaked silently.
  ///   Each test runs with RaiseExceptions both off and on
  /// </summary>
  [TestFixture]
  [Category('errorpaths')]
  TTestReadErrorLeaks = class(TObject)
  private
    FLiveAtStart: Integer;
    function Config(ARaise: Boolean): INeonConfiguration;
    procedure Read(AObject: TObject; const AJSON: string; const AConfig: INeonConfiguration; ARaise: Boolean); overload;
    procedure Read(AObject: TObject; AJSON: TJSONValue; const AConfig: INeonConfiguration; ARaise: Boolean); overload;
  public
    [Setup]
    procedure Setup;

    [Test]
    [TestCase('RaiseOff', 'False')]
    [TestCase('RaiseOn', 'True')]
    procedure TestObjectList(ARaise: Boolean);

    [Test]
    [TestCase('RaiseOff', 'False')]
    [TestCase('RaiseOn', 'True')]
    procedure TestDynamicArray(ARaise: Boolean);

    [Test]
    [TestCase('RaiseOff', 'False')]
    [TestCase('RaiseOn', 'True')]
    procedure TestStaticArrayKeepsOldItems(ARaise: Boolean);

    [Test]
    [TestCase('RaiseOff', 'False')]
    [TestCase('RaiseOn', 'True')]
    procedure TestObjectDictionary(ARaise: Boolean);

    [Test]
    [TestCase('RaiseOff', 'False')]
    [TestCase('RaiseOn', 'True')]
    procedure TestDictionaryDuplicateKey(ARaise: Boolean);

    [Test]
    [TestCase('RaiseOff', 'False')]
    [TestCase('RaiseOn', 'True')]
    procedure TestAutoCreatedMember(ARaise: Boolean);

    [Test]
    [TestCase('RaiseOff', 'False')]
    [TestCase('RaiseOn', 'True')]
    procedure TestCustomSerializerRaises(ARaise: Boolean);

    [Test]
    [TestCase('String', '"bad"')]
    [TestCase('Array', '[1]')]
    procedure TestJSONToObjectGeneric(const AJSON: string);
  end;

  /// <summary>
  ///   A JSON value of the wrong shape raises ENeonException with a readable
  ///   message (not EInvalidCast) and leaves the member as it was
  /// </summary>
  [TestFixture]
  [Category('errorpaths')]
  TTestReadShapeErrors = class(TObject)
  private
    FErrors: TStringList;
    function Config(ARaise: Boolean): INeonConfiguration;
    procedure CheckShapeError(AObject: TObject; const AJSON, AMessage: string);
  public
    [Setup]
    procedure Setup;
    [TearDown]
    procedure TearDown;

    [Test]
    procedure TestStringIntoObject;

    [Test]
    procedure TestObjectIntoList;

    [Test]
    procedure TestObjectIntoArray;

    [Test]
    procedure TestNumberIntoRecord;

    [Test]
    procedure TestArrayIntoDictionary;

    [Test]
    procedure TestSingleOrArrayStillReadsSingleValue;
  end;

  /// <summary>
  ///   A write that raises part way through an array, a list, a set or a
  ///   TCollection must free the JSON array it was building. The JSON values
  ///   are not counted objects, so the check compares the memory manager's
  ///   allocated block count before and after (after a warm-up run that fills
  ///   the RTTI caches)
  /// </summary>
  [TestFixture]
  [Category('errorpaths')]
  TTestWriteErrorLeaks = class(TObject)
  private
    function Config(ARaise: Boolean): INeonConfiguration;
    procedure CheckNoLeak(AObject: TObject; const AConfig: INeonConfiguration);
  public
    [Test]
    [TestCase('RaiseOff', 'False')]
    [TestCase('RaiseOn', 'True')]
    procedure TestArray(ARaise: Boolean);

    [Test]
    [TestCase('RaiseOff', 'False')]
    [TestCase('RaiseOn', 'True')]
    procedure TestList(ARaise: Boolean);

    [Test]
    [TestCase('RaiseOff', 'False')]
    [TestCase('RaiseOn', 'True')]
    procedure TestSet(ARaise: Boolean);

    [Test]
    [TestCase('RaiseOff', 'False')]
    [TestCase('RaiseOn', 'True')]
    procedure TestCollection(ARaise: Boolean);
  end;

implementation

uses
  Neon.Core.Serializers.RTL;

{$WARN SYMBOL_PLATFORM OFF}
function AllocatedBlocks: Int64;
var
  LState: TMemoryManagerState;
  LSmall: TSmallBlockTypeState;
begin
  GetMemoryManagerState(LState);
  Result := LState.AllocatedMediumBlockCount + LState.AllocatedLargeBlockCount;
  for LSmall in LState.SmallBlockTypeStates do
    Inc(Result, LSmall.AllocatedBlockCount);
end;
{$WARN SYMBOL_PLATFORM ON}

function NewItem(const AName: string): TLeakItem;
begin
  Result := TLeakItem.Create;
  Result.Name := AName;
end;

function NewBoom(const AName: string): TBoomItem;
begin
  Result := TBoomItem.Create;
  Result.Name := AName;
end;

{ TLeakItem }

constructor TLeakItem.Create;
begin
  inherited Create;
  Inc(FLive);
end;

destructor TLeakItem.Destroy;
begin
  Dec(FLive);
  inherited;
end;

{ TLeakListHolder }

constructor TLeakListHolder.Create;
begin
  FItems := TObjectList<TLeakItem>.Create(True);
end;

destructor TLeakListHolder.Destroy;
begin
  FItems.Free;
  inherited;
end;

{ TLeakSingleOrArrayHolder }

constructor TLeakSingleOrArrayHolder.Create;
begin
  FItems := TObjectList<TLeakItem>.Create(True);
end;

destructor TLeakSingleOrArrayHolder.Destroy;
begin
  FItems.Free;
  inherited;
end;

{ TLeakArrayHolder }

destructor TLeakArrayHolder.Destroy;
var
  LItem: TLeakItem;
begin
  for LItem in FItems do
    LItem.Free;
  inherited;
end;

{ TLeakPairHolder }

destructor TLeakPairHolder.Destroy;
var
  LItem: TLeakItem;
begin
  for LItem in FItems do
    LItem.Free;
  inherited;
end;

{ TLeakMapHolder }

constructor TLeakMapHolder.Create;
begin
  FMap := TObjectDictionary<string, TLeakItem>.Create([doOwnsValues]);
end;

destructor TLeakMapHolder.Destroy;
begin
  FMap.Free;
  inherited;
end;

{ TLeakChildHolder }

destructor TLeakChildHolder.Destroy;
begin
  FChild.Free;
  inherited;
end;

{ TBoomChildHolder }

destructor TBoomChildHolder.Destroy;
begin
  FChild.Free;
  inherited;
end;

{ TBoomArrayHolder }

destructor TBoomArrayHolder.Destroy;
var
  LItem: TBoomItem;
begin
  for LItem in FItems do
    LItem.Free;
  inherited;
end;

{ TBoomListHolder }

constructor TBoomListHolder.Create;
begin
  FItems := TObjectList<TBoomItem>.Create(True);
end;

destructor TBoomListHolder.Destroy;
begin
  FItems.Free;
  inherited;
end;

{ TBoomCollectionHolder }

constructor TBoomCollectionHolder.Create;
begin
  FColl := TCollection.Create(TBoomCollectionItem);
end;

destructor TBoomCollectionHolder.Destroy;
begin
  FColl.Free;
  inherited;
end;

{ TBoomItemSerializer }

class function TBoomItemSerializer.GetTargetInfo: PTypeInfo;
begin
  Result := TBoomItem.ClassInfo;
end;

class function TBoomItemSerializer.CanHandle(AType: PTypeInfo): Boolean;
begin
  Result := TypeInfoIs(AType);
end;

function TBoomItemSerializer.Serialize(const AValue: TValue; ANeonObject: TNeonRttiObject; AContext: ISerializerContext): TJSONValue;
var
  LItem: TBoomItem;
begin
  LItem := AValue.AsObject as TBoomItem;
  if LItem.Name = 'boom' then
    raise ENeonException.Create('boom on write');
  Result := TJSONString.Create(LItem.Name);
end;

function TBoomItemSerializer.Deserialize(AValue: TJSONValue; const AData: TValue; ANeonObject: TNeonRttiObject; AContext: IDeserializerContext): TValue;
begin
  raise ENeonException.Create('boom on read');
end;

{ TBoomEnumSerializer }

class function TBoomEnumSerializer.GetTargetInfo: PTypeInfo;
begin
  Result := TypeInfo(TBoomEnum);
end;

class function TBoomEnumSerializer.CanHandle(AType: PTypeInfo): Boolean;
begin
  Result := AType = GetTargetInfo;
end;

function TBoomEnumSerializer.Serialize(const AValue: TValue; ANeonObject: TNeonRttiObject; AContext: ISerializerContext): TJSONValue;
begin
  if AValue.AsType<TBoomEnum> = beTwo then
    raise ENeonException.Create('boom on write');
  Result := TJSONString.Create('one');
end;

function TBoomEnumSerializer.Deserialize(AValue: TJSONValue; const AData: TValue; ANeonObject: TNeonRttiObject; AContext: IDeserializerContext): TValue;
begin
  raise ENeonException.Create('boom on read');
end;

{ TBoomCollectionItemSerializer }

class function TBoomCollectionItemSerializer.GetTargetInfo: PTypeInfo;
begin
  Result := TBoomCollectionItem.ClassInfo;
end;

class function TBoomCollectionItemSerializer.CanHandle(AType: PTypeInfo): Boolean;
begin
  Result := TypeInfoIs(AType);
end;

function TBoomCollectionItemSerializer.Serialize(const AValue: TValue; ANeonObject: TNeonRttiObject; AContext: ISerializerContext): TJSONValue;
var
  LItem: TBoomCollectionItem;
begin
  LItem := AValue.AsObject as TBoomCollectionItem;
  if LItem.Name = 'boom' then
    raise ENeonException.Create('boom on write');
  Result := TJSONString.Create(LItem.Name);
end;

function TBoomCollectionItemSerializer.Deserialize(AValue: TJSONValue; const AData: TValue; ANeonObject: TNeonRttiObject; AContext: IDeserializerContext): TValue;
begin
  raise ENeonException.Create('boom on read');
end;

{ TTestReadErrorLeaks }

function TTestReadErrorLeaks.Config(ARaise: Boolean): INeonConfiguration;
begin
  Result := TNeonConfiguration.Default.SetRaiseExceptions(ARaise);
end;

procedure TTestReadErrorLeaks.Read(AObject: TObject; const AJSON: string;
  const AConfig: INeonConfiguration; ARaise: Boolean);
var
  LJSON: TJSONValue;
begin
  LJSON := TJSONObject.ParseJSONValue(AJSON, False, True);
  try
    Read(AObject, LJSON, AConfig, ARaise);
  finally
    LJSON.Free;
  end;
end;

procedure TTestReadErrorLeaks.Read(AObject: TObject; AJSON: TJSONValue;
  const AConfig: INeonConfiguration; ARaise: Boolean);
var
  LRaised: Boolean;
begin
  LRaised := False;
  try
    TNeon.JSONToObject(AObject, AJSON, AConfig);
  except
    on E: Exception do
      LRaised := True;
  end;
  // Off: the failing member is logged and skipped. On: the error reaches us
  Assert.AreEqual(ARaise, LRaised, 'exception raised');
end;

procedure TTestReadErrorLeaks.Setup;
begin
  FLiveAtStart := TLeakItem.Live;
end;

procedure TTestReadErrorLeaks.TestObjectList(ARaise: Boolean);
var
  LHolder: TLeakListHolder;
begin
  LHolder := TLeakListHolder.Create;
  try
    Read(LHolder, '{"Items":[{"Name":"a"},"bad"]}', Config(ARaise), ARaise);
  finally
    LHolder.Free;
  end;
  Assert.AreEqual(FLiveAtStart, TLeakItem.Live, 'leaked items');
end;

procedure TTestReadErrorLeaks.TestDynamicArray(ARaise: Boolean);
var
  LHolder: TLeakArrayHolder;
begin
  LHolder := TLeakArrayHolder.Create;
  try
    Read(LHolder, '{"Items":[{"Name":"a"},{"Name":"b"},"bad"]}', Config(ARaise), ARaise);
    // The array being filled is a copy: the member never sees it
    Assert.AreEqual<Integer>(0, Length(LHolder.Items));
  finally
    LHolder.Free;
  end;
  Assert.AreEqual(FLiveAtStart, TLeakItem.Live, 'leaked items');
end;

procedure TTestReadErrorLeaks.TestStaticArrayKeepsOldItems(ARaise: Boolean);
var
  LHolder: TLeakPairHolder;
  LPair: TLeakPair;
begin
  LHolder := TLeakPairHolder.Create;
  try
    LPair[0] := NewItem('old0');
    LPair[1] := NewItem('old1');
    LHolder.Items := LPair;

    Read(LHolder, '{"Items":[{"Name":"a"},"bad"]}', Config(ARaise), ARaise);

    // The new items are freed, the ones the member holds are left alone (a
    // double free would surface in the holder's destructor)
    Assert.AreEqual('old0', LHolder.Items[0].Name);
    Assert.AreEqual('old1', LHolder.Items[1].Name);
  finally
    LHolder.Free;
  end;
  Assert.AreEqual(FLiveAtStart, TLeakItem.Live, 'leaked items');
end;

procedure TTestReadErrorLeaks.TestObjectDictionary(ARaise: Boolean);
var
  LHolder: TLeakMapHolder;
begin
  LHolder := TLeakMapHolder.Create;
  try
    Read(LHolder, '{"Map":{"a":{"Name":"a"},"b":"bad"}}', Config(ARaise), ARaise);
  finally
    LHolder.Free;
  end;
  Assert.AreEqual(FLiveAtStart, TLeakItem.Live, 'leaked items');
end;

procedure TTestReadErrorLeaks.TestDictionaryDuplicateKey(ARaise: Boolean);
var
  LHolder: TLeakMapHolder;
  LMap, LRoot: TJSONObject;
begin
  // TJSONObject keeps duplicate names, so the second Add raises
  LMap := TJSONObject.Create;
  LMap.AddPair('a', TJSONObject.Create.AddPair('Name', 'first'));
  LMap.AddPair('a', TJSONObject.Create.AddPair('Name', 'second'));
  LRoot := TJSONObject.Create.AddPair('Map', LMap);
  try
    LHolder := TLeakMapHolder.Create;
    try
      Read(LHolder, LRoot, Config(ARaise), ARaise);
      Assert.AreEqual('first', LHolder.Map['a'].Name);
    finally
      LHolder.Free;
    end;
  finally
    LRoot.Free;
  end;
  Assert.AreEqual(FLiveAtStart, TLeakItem.Live, 'leaked items');
end;

procedure TTestReadErrorLeaks.TestAutoCreatedMember(ARaise: Boolean);
var
  LHolder: TLeakChildHolder;
begin
  LHolder := TLeakChildHolder.Create;
  try
    // AutoCreate builds the child for the non-null value, then the read fails
    Read(LHolder, '{"Child":"bad"}', Config(ARaise).SetAutoCreate(True), ARaise);
    Assert.IsNull(LHolder.Child);
  finally
    LHolder.Free;
  end;
  Assert.AreEqual(FLiveAtStart, TLeakItem.Live, 'leaked items');
end;

procedure TTestReadErrorLeaks.TestCustomSerializerRaises(ARaise: Boolean);
var
  LHolder: TBoomChildHolder;
  LConfig: INeonConfiguration;
begin
  LConfig := Config(ARaise).SetAutoCreate(True);
  LConfig.RegisterSerializer(TBoomItemSerializer);

  LHolder := TBoomChildHolder.Create;
  try
    Read(LHolder, '{"Child":{"Name":"x"}}', LConfig, ARaise);
    Assert.IsNull(LHolder.Child);
  finally
    LHolder.Free;
  end;
  Assert.AreEqual(FLiveAtStart, TLeakItem.Live, 'leaked items');
end;

procedure TTestReadErrorLeaks.TestJSONToObjectGeneric(const AJSON: string);
var
  LRaised: Boolean;
begin
  // The read of the root itself fails, so it raises whatever RaiseExceptions
  // says, and the instance JSONToObject<T> created must not survive
  LRaised := False;
  try
    TNeon.JSONToObject<TLeakItem>(AJSON).Free;
  except
    on E: ENeonException do
      LRaised := True;
  end;
  Assert.IsTrue(LRaised, 'ENeonException raised');
  Assert.AreEqual(FLiveAtStart, TLeakItem.Live, 'leaked items');
end;

{ TTestReadShapeErrors }

function TTestReadShapeErrors.Config(ARaise: Boolean): INeonConfiguration;
begin
  Result := TNeonConfiguration.Default
    .SetRaiseExceptions(ARaise)
    .SetOnError(
      procedure (const AMessage: string; AOperation: TNeonOperation)
      begin
        FErrors.Add(AMessage);
      end);
end;

procedure TTestReadShapeErrors.CheckShapeError(AObject: TObject; const AJSON, AMessage: string);
var
  LMessage: string;
begin
  // On: the reader's own exception (not EInvalidCast) reaches the caller
  LMessage := '';
  try
    TNeon.JSONToObject(AObject, AJSON, Config(True));
  except
    on E: ENeonException do
      LMessage := E.Message;
  end;
  Assert.AreEqual(AMessage, LMessage);

  // Off: the member is skipped and the message is logged
  FErrors.Clear;
  TNeon.JSONToObject(AObject, AJSON, Config(False));
  Assert.AreEqual(1, FErrors.Count);
  Assert.Contains(FErrors[0], AMessage);
end;

procedure TTestReadShapeErrors.Setup;
begin
  FErrors := TStringList.Create;
end;

procedure TTestReadShapeErrors.TearDown;
begin
  FErrors.Free;
end;

procedure TTestReadShapeErrors.TestStringIntoObject;
var
  LHolder: TLeakChildHolder;
begin
  LHolder := TLeakChildHolder.Create;
  try
    LHolder.Child := NewItem('kept');
    CheckShapeError(LHolder, '{"Child":"bad"}', SNeonErrorObjExpected);
    Assert.AreEqual('kept', LHolder.Child.Name);
  finally
    LHolder.Free;
  end;
end;

procedure TTestReadShapeErrors.TestObjectIntoList;
var
  LHolder: TLeakListHolder;
begin
  LHolder := TLeakListHolder.Create;
  try
    LHolder.Items.Add(NewItem('a'));
    LHolder.Items.Add(NewItem('b'));
    CheckShapeError(LHolder, '{"Items":{"Name":"x"}}', SNeonErrorArrayExpected);
    // The list is cleared only once the shape is known to be right
    Assert.AreEqual(2, LHolder.Items.Count);
    Assert.AreEqual('a', LHolder.Items[0].Name);
  finally
    LHolder.Free;
  end;
end;

procedure TTestReadShapeErrors.TestObjectIntoArray;
var
  LHolder: TLeakArrayHolder;
begin
  LHolder := TLeakArrayHolder.Create;
  try
    CheckShapeError(LHolder, '{"Items":{"Name":"x"}}', SNeonErrorArrayExpected);
    Assert.AreEqual<Integer>(0, Length(LHolder.Items));
  finally
    LHolder.Free;
  end;
end;

procedure TTestReadShapeErrors.TestNumberIntoRecord;
var
  LHolder: TLeakRecordHolder;
  LRec: TLeakRecord;
begin
  LHolder := TLeakRecordHolder.Create;
  try
    LRec.Name := 'kept';
    LHolder.Rec := LRec;
    CheckShapeError(LHolder, '{"Rec":42}', SNeonErrorObjExpected);
    Assert.AreEqual('kept', LHolder.Rec.Name);
  finally
    LHolder.Free;
  end;
end;

procedure TTestReadShapeErrors.TestArrayIntoDictionary;
var
  LHolder: TLeakMapHolder;
begin
  LHolder := TLeakMapHolder.Create;
  try
    LHolder.Map.Add('a', NewItem('a'));
    CheckShapeError(LHolder, '{"Map":[1,2]}', SNeonErrorObjExpected);
    // The map is cleared only once the shape is known to be right
    Assert.AreEqual(1, LHolder.Map.Count);
    Assert.AreEqual('a', LHolder.Map['a'].Name);
  finally
    LHolder.Free;
  end;
end;

procedure TTestReadShapeErrors.TestSingleOrArrayStillReadsSingleValue;
var
  LHolder: TLeakSingleOrArrayHolder;
begin
  LHolder := TLeakSingleOrArrayHolder.Create;
  try
    // The array check must not reject the single value the attribute allows
    TNeon.JSONToObject(LHolder, '{"Items":{"Name":"only"}}', Config(True));
    Assert.AreEqual(1, LHolder.Items.Count);
    Assert.AreEqual('only', LHolder.Items[0].Name);
  finally
    LHolder.Free;
  end;
end;

{ TTestWriteErrorLeaks }

function TTestWriteErrorLeaks.Config(ARaise: Boolean): INeonConfiguration;
begin
  Result := TNeonConfiguration.Default.SetRaiseExceptions(ARaise);
  Result.RegisterSerializer(TBoomItemSerializer);
  Result.RegisterSerializer(TBoomEnumSerializer);
  Result.RegisterSerializer(TCollectionSerializer);
  Result.RegisterSerializer(TBoomCollectionItemSerializer);
end;

procedure TTestWriteErrorLeaks.CheckNoLeak(AObject: TObject; const AConfig: INeonConfiguration);
var
  LIndex: Integer;
  LBefore: Int64;

  procedure WriteOnce;
  begin
    try
      TNeon.ObjectToJSON(AObject, AConfig).Free;
    except
      on E: ENeonException do
        ; // RaiseExceptions on: expected
    end;
  end;

begin
  // Warm-up: fills the configuration's RTTI caches
  WriteOnce;

  LBefore := AllocatedBlocks;
  for LIndex := 1 to 5 do
    WriteOnce;
  Assert.AreEqual(LBefore, AllocatedBlocks, 'leaked memory blocks');
end;

procedure TTestWriteErrorLeaks.TestArray(ARaise: Boolean);
var
  LHolder: TBoomArrayHolder;
begin
  LHolder := TBoomArrayHolder.Create;
  try
    LHolder.Items := [NewBoom('a'), NewBoom('b'), NewBoom('boom')];
    CheckNoLeak(LHolder, Config(ARaise));
  finally
    LHolder.Free;
  end;
end;

procedure TTestWriteErrorLeaks.TestList(ARaise: Boolean);
var
  LHolder: TBoomListHolder;
begin
  LHolder := TBoomListHolder.Create;
  try
    LHolder.Items.Add(NewBoom('a'));
    LHolder.Items.Add(NewBoom('b'));
    LHolder.Items.Add(NewBoom('boom'));
    CheckNoLeak(LHolder, Config(ARaise));
  finally
    LHolder.Free;
  end;
end;

procedure TTestWriteErrorLeaks.TestSet(ARaise: Boolean);
var
  LHolder: TBoomSetHolder;
begin
  LHolder := TBoomSetHolder.Create;
  try
    LHolder.Flags := [beOne, beTwo];
    CheckNoLeak(LHolder, Config(ARaise));
  finally
    LHolder.Free;
  end;
end;

procedure TTestWriteErrorLeaks.TestCollection(ARaise: Boolean);
var
  LHolder: TBoomCollectionHolder;
begin
  LHolder := TBoomCollectionHolder.Create;
  try
    (LHolder.Coll.Add as TBoomCollectionItem).Name := 'a';
    (LHolder.Coll.Add as TBoomCollectionItem).Name := 'b';
    (LHolder.Coll.Add as TBoomCollectionItem).Name := 'boom';
    CheckNoLeak(LHolder, Config(ARaise));
  finally
    LHolder.Free;
  end;
end;

end.
