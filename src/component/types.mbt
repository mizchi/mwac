///|
/// Minimal component-model types for parsing imports/exports
pub(all) enum PrimitiveType {
  Bool
  S8
  U8
  S16
  U16
  S32
  U32
  S64
  U64
  F32
  F64
  Char
  String
} derive(Eq)

///|
pub extend PrimitiveType with Eq::{not_equal, equal}

///|
pub(all) enum ComponentValType {
  Primitive(PrimitiveType)
  TypeIndex(UInt32)
  List(ComponentValType)
  Map(ComponentValType, ComponentValType)
  Record(Array[RecordField])
  Variant(Array[VariantCase])
  Tuple(Array[ComponentValType])
  Flags(Array[Bytes])
  Enum(Array[Bytes])
  Option(ComponentValType)
  Result(ComponentValType?, ComponentValType?)
  Own(UInt32)
  Borrow(UInt32)
  ErrorContext
  Future(ComponentValType?)
  Stream(ComponentValType?)
  FixedSizeList(ComponentValType, UInt32)
} derive(Eq)

///|
pub extend ComponentValType with Eq::{not_equal, equal}

///|
pub(all) struct RecordField {
  name : Bytes
  type_ : ComponentValType
} derive(Eq)

///|
pub extend RecordField with Eq::{not_equal, equal}

///|
pub(all) struct VariantCase {
  name : Bytes
  type_ : ComponentValType?
  refines : UInt32?
} derive(Eq)

///|
pub extend VariantCase with Eq::{not_equal, equal}

///|
pub(all) struct ComponentParam {
  name : Bytes
  type_ : ComponentValType
} derive(Eq)

///|
pub extend ComponentParam with Eq::{not_equal, equal}

///|
pub(all) struct ComponentResult {
  name : Bytes?
  type_ : ComponentValType
} derive(Eq)

///|
pub extend ComponentResult with Eq::{not_equal, equal}

///|
pub(all) struct ComponentFuncType {
  params : Array[ComponentParam]
  results : Array[ComponentResult]
  is_async : Bool
} derive(Eq)

///|
pub extend ComponentFuncType with Eq::{not_equal, equal}

///|
pub(all) enum TypeBounds {
  Eq(UInt32)
  SubResource
} derive(Eq)

///|
pub extend TypeBounds with Eq::{not_equal, equal}

///|
pub(all) enum ComponentExternDesc {
  Module(UInt32)
  Func(UInt32)
  Value(ComponentValType)
  Type(TypeBounds)
  Component(UInt32)
  Instance(UInt32)
} derive(Eq)

///|
pub extend ComponentExternDesc with Eq::{not_equal, equal}

///|
/// Simplified extern kind used by plug logic
pub(all) enum ExternKind {
  CoreModule
  Func
  Value
  Type
  Component
  Instance
} derive(Eq)

///|
pub extend ExternKind with Eq::{not_equal, equal}

///|
pub extend ExternKind with Show::{to_string, output}

///|
pub impl Show for ExternKind with fn output(self, logger) {
  let name = match self {
    CoreModule => "CoreModule"
    Func => "Func"
    Value => "Value"
    Type => "Type"
    Component => "Component"
    Instance => "Instance"
  }
  logger.write_string(name)
}

///|
pub(all) enum ComponentTypeRef {
  Module(UInt32)
  Func(UInt32)
  Value(ComponentValType)
  Type(TypeBounds)
  Component(UInt32)
  Instance(UInt32)
} derive(Eq)

///|
pub extend ComponentTypeRef with Eq::{not_equal, equal}

///|
pub(all) struct ImportInfo {
  name : Bytes
  kind : ExternKind
  raw_desc : Bytes
} derive(Eq)

///|
pub extend ImportInfo with Eq::{not_equal, equal}

///|
pub(all) struct ComponentImportDetail {
  name : Bytes
  kind : ExternKind
  type_ref : ComponentTypeRef
} derive(Eq)

///|
pub extend ComponentImportDetail with Eq::{not_equal, equal}

///|
pub(all) struct ExportInfo {
  name : Bytes
  kind : ExternKind
} derive(Eq)

///|
pub extend ExportInfo with Eq::{not_equal, equal}

///|
pub(all) struct ComponentExportDetail {
  name : Bytes
  kind : ExternKind
  index : UInt32
  type_ref : ComponentTypeRef?
} derive(Eq)

///|
pub extend ComponentExportDetail with Eq::{not_equal, equal}

///|
pub(all) struct ComponentInfo {
  imports : Array[ImportInfo]
  exports : Array[ExportInfo]
} derive(Eq)

///|
pub extend ComponentInfo with Eq::{not_equal, equal}

///|
pub(all) struct InstanceExport {
  name : Bytes
  type_ref : ComponentTypeRef
} derive(Eq)

///|
pub extend InstanceExport with Eq::{not_equal, equal}

///|
pub(all) enum ComponentTypeDef {
  Defined(ComponentValType)
  Func(ComponentFuncType)
  Instance(InstanceTypeDef)
  Resource
  Component(ComponentTypeDetail)
} derive(Eq)

///|
pub extend ComponentTypeDef with Eq::{not_equal, equal}

///|
pub(all) struct ComponentTypeDetail {
  exports : Array[InstanceExport]
  entries : Array[InstanceTypeEntry]
  core_types : Array[CoreTypeRaw]
} derive(Eq)

///|
pub extend ComponentTypeDetail with Eq::{not_equal, equal}

///|
pub(all) enum CoreTypeKind {
  Module
  Other
} derive(Eq)

///|
pub extend CoreTypeKind with Eq::{not_equal, equal}

///|
pub(all) struct CoreTypeRaw {
  kind : CoreTypeKind
  raw : Bytes
} derive(Eq)

///|
pub extend CoreTypeRaw with Eq::{not_equal, equal}

///|
pub(all) enum InstanceTypeEntry {
  Local(ComponentTypeDef)
  Alias(InstanceAliasTarget)
} derive(Eq)

///|
pub extend InstanceTypeEntry with Eq::{not_equal, equal}

///|
pub(all) enum InstanceAliasTarget {
  Outer(UInt32, UInt32)
  Export(UInt32, Bytes)
  Unknown
} derive(Eq)

///|
pub extend InstanceAliasTarget with Eq::{not_equal, equal}

///|
pub(all) struct InstanceTypeDef {
  exports : Array[InstanceExport]
  entries : Array[InstanceTypeEntry]
} derive(Eq)

///|
pub extend InstanceTypeDef with Eq::{not_equal, equal}

///|
pub(all) enum ComponentInstanceDef {
  Instantiate(UInt32)
  FromExports(Array[ExportInfo])
} derive(Eq)

///|
pub extend ComponentInstanceDef with Eq::{not_equal, equal}

///|
pub(all) struct ComponentDetail {
  types : Array[ComponentTypeDef]
  imports : Array[ComponentImportDetail]
  exports : Array[ComponentExportDetail]
  components : Array[Bytes]
  instances : Array[ComponentInstanceDef]
  imported_components : Array[ComponentTypeRef]
  imported_instances : Array[ComponentTypeRef]
  core_modules : Array[Bytes]
  core_types : Array[CoreTypeRaw]
  raw_type_sections : Array[Bytes]
} derive(Eq)

///|
pub extend ComponentDetail with Eq::{not_equal, equal}
