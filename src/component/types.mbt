///|
/// Minimal component-model types for parsing imports/exports
#derive(Eq)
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
}

///|
pub extend PrimitiveType with Eq::{not_equal, equal}

///|
#derive(Eq)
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
}

///|
pub extend ComponentValType with Eq::{not_equal, equal}

///|
#derive(Eq)
pub(all) struct RecordField {
  name : Bytes
  type_ : ComponentValType
}

///|
pub extend RecordField with Eq::{not_equal, equal}

///|
#derive(Eq)
pub(all) struct VariantCase {
  name : Bytes
  type_ : ComponentValType?
  refines : UInt32?
}

///|
pub extend VariantCase with Eq::{not_equal, equal}

///|
#derive(Eq)
pub(all) struct ComponentParam {
  name : Bytes
  type_ : ComponentValType
}

///|
pub extend ComponentParam with Eq::{not_equal, equal}

///|
#derive(Eq)
pub(all) struct ComponentResult {
  name : Bytes?
  type_ : ComponentValType
}

///|
pub extend ComponentResult with Eq::{not_equal, equal}

///|
#derive(Eq)
pub(all) struct ComponentFuncType {
  params : Array[ComponentParam]
  results : Array[ComponentResult]
  is_async : Bool
}

///|
pub extend ComponentFuncType with Eq::{not_equal, equal}

///|
#derive(Eq)
pub(all) enum TypeBounds {
  Eq(UInt32)
  SubResource
}

///|
pub extend TypeBounds with Eq::{not_equal, equal}

///|
#derive(Eq)
pub(all) enum ComponentExternDesc {
  Module(UInt32)
  Func(UInt32)
  Value(ComponentValType)
  Type(TypeBounds)
  Component(UInt32)
  Instance(UInt32)
}

///|
pub extend ComponentExternDesc with Eq::{not_equal, equal}

///|
/// Simplified extern kind used by plug logic
#derive(Eq)
pub(all) enum ExternKind {
  CoreModule
  Func
  Value
  Type
  Component
  Instance
}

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
#derive(Eq)
pub(all) enum ComponentTypeRef {
  Module(UInt32)
  Func(UInt32)
  Value(ComponentValType)
  Type(TypeBounds)
  Component(UInt32)
  Instance(UInt32)
}

///|
pub extend ComponentTypeRef with Eq::{not_equal, equal}

///|
#derive(Eq)
pub(all) struct ImportInfo {
  name : Bytes
  kind : ExternKind
  raw_desc : Bytes
}

///|
pub extend ImportInfo with Eq::{not_equal, equal}

///|
#derive(Eq)
pub(all) struct ComponentImportDetail {
  name : Bytes
  kind : ExternKind
  type_ref : ComponentTypeRef
}

///|
pub extend ComponentImportDetail with Eq::{not_equal, equal}

///|
#derive(Eq)
pub(all) struct ExportInfo {
  name : Bytes
  kind : ExternKind
}

///|
pub extend ExportInfo with Eq::{not_equal, equal}

///|
#derive(Eq)
pub(all) struct ComponentExportDetail {
  name : Bytes
  kind : ExternKind
  index : UInt32
  type_ref : ComponentTypeRef?
}

///|
pub extend ComponentExportDetail with Eq::{not_equal, equal}

///|
#derive(Eq)
pub(all) struct ComponentInfo {
  imports : Array[ImportInfo]
  exports : Array[ExportInfo]
}

///|
pub extend ComponentInfo with Eq::{not_equal, equal}

///|
#derive(Eq)
pub(all) struct InstanceExport {
  name : Bytes
  type_ref : ComponentTypeRef
}

///|
pub extend InstanceExport with Eq::{not_equal, equal}

///|
#derive(Eq)
pub(all) enum ComponentTypeDef {
  Defined(ComponentValType)
  Func(ComponentFuncType)
  Instance(InstanceTypeDef)
  Resource
  Component(ComponentTypeDetail)
}

///|
pub extend ComponentTypeDef with Eq::{not_equal, equal}

///|
#derive(Eq)
pub(all) struct ComponentTypeDetail {
  exports : Array[InstanceExport]
  entries : Array[InstanceTypeEntry]
  core_types : Array[CoreTypeRaw]
}

///|
pub extend ComponentTypeDetail with Eq::{not_equal, equal}

///|
#derive(Eq)
pub(all) enum CoreTypeKind {
  Module
  Other
}

///|
pub extend CoreTypeKind with Eq::{not_equal, equal}

///|
#derive(Eq)
pub(all) struct CoreTypeRaw {
  kind : CoreTypeKind
  raw : Bytes
}

///|
pub extend CoreTypeRaw with Eq::{not_equal, equal}

///|
#derive(Eq)
pub(all) enum InstanceTypeEntry {
  Local(ComponentTypeDef)
  Alias(InstanceAliasTarget)
}

///|
pub extend InstanceTypeEntry with Eq::{not_equal, equal}

///|
#derive(Eq)
pub(all) enum InstanceAliasTarget {
  Outer(UInt32, UInt32)
  Export(UInt32, Bytes)
  Unknown
}

///|
pub extend InstanceAliasTarget with Eq::{not_equal, equal}

///|
#derive(Eq)
pub(all) struct InstanceTypeDef {
  exports : Array[InstanceExport]
  entries : Array[InstanceTypeEntry]
}

///|
pub extend InstanceTypeDef with Eq::{not_equal, equal}

///|
#derive(Eq)
pub(all) enum ComponentInstanceDef {
  Instantiate(UInt32)
  FromExports(Array[ExportInfo])
}

///|
pub extend ComponentInstanceDef with Eq::{not_equal, equal}

///|
#derive(Eq)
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
}

///|
pub extend ComponentDetail with Eq::{not_equal, equal}
