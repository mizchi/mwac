///|
suberror WacParseError {
  Message(String)
}

///|
pub extend WacParseError with Show::{to_string, output}

///|
pub impl Show for WacParseError with fn output(self, logger) {
  let Message(s) = self
  logger.write_string("Message(")
  Show::output(s, logger)
  logger.write_string(")")
}

///|
pub(all) struct WacDocument {
  pkg : String
  targets : String?
  stmts : Array[WacStmt]
} derive(ToJson)

///|
pub extend WacDocument with ToJson::{to_json}

///|
pub(all) enum WacStmt {
  Let(String, WacExpr)
  Export(WacExport)
  Import(WacImport)
} derive(ToJson)

///|
pub extend WacStmt with ToJson::{to_json}

///|
pub(all) struct WacName {
  value : String
  exact : Bool
} derive(ToJson)

///|
pub extend WacName with ToJson::{to_json}

///|
pub(all) struct WacImport {
  local_name : String
  import_name : String
  ty : WacImportType
} derive(ToJson)

///|
pub extend WacImport with ToJson::{to_json}

///|
pub(all) enum WacImportType {
  Package(String)
  Ident(String)
  InlineInterface(String)
  InlineFunc(String)
} derive(ToJson)

///|
pub extend WacImportType with ToJson::{to_json}

///|
pub(all) struct WacExport {
  expr : WacExpr
  all : Bool
  as_name : String?
} derive(ToJson)

///|
pub extend WacExport with ToJson::{to_json}

///|
pub(all) enum WacExpr {
  Name(String)
  Access(WacExpr, WacName)
  New(WacNew)
} derive(ToJson)

///|
pub extend WacExpr with ToJson::{to_json}

///|
pub(all) struct WacNew {
  pkg : String
  args : Array[WacArg]
} derive(ToJson)

///|
pub extend WacNew with ToJson::{to_json}

///|
pub(all) enum WacArg {
  SpreadAll
  SpreadInstance(String)
  Named(WacName, WacExpr)
  Inferred(WacExpr)
} derive(ToJson)

///|
pub extend WacArg with ToJson::{to_json}

///|
pub(all) struct WacResolveSummary {
  pkg : String
  components : Array[String]
  instantiations : Array[WacInstantiationSummary]
  exports : Array[String]
  imports : Array[String]
} derive(ToJson)

///|
pub extend WacResolveSummary with ToJson::{to_json}

///|
pub(all) struct WacInstantiationSummary {
  name : String
  component : String
  args : Array[String]
} derive(ToJson)

///|
pub extend WacInstantiationSummary with ToJson::{to_json}

///|
