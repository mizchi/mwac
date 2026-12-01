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
#derive(ToJson)
pub(all) struct WacDocument {
  pkg : String
  targets : String?
  stmts : Array[WacStmt]
}

///|
pub extend WacDocument with ToJson::{to_json}

///|
#derive(ToJson)
pub(all) enum WacStmt {
  Let(String, WacExpr)
  Export(WacExport)
  Import(WacImport)
}

///|
pub extend WacStmt with ToJson::{to_json}

///|
#derive(ToJson)
pub(all) struct WacName {
  value : String
  exact : Bool
}

///|
pub extend WacName with ToJson::{to_json}

///|
#derive(ToJson)
pub(all) struct WacImport {
  local_name : String
  import_name : String
  ty : WacImportType
}

///|
pub extend WacImport with ToJson::{to_json}

///|
#derive(ToJson)
pub(all) enum WacImportType {
  Package(String)
  Ident(String)
  InlineInterface(String)
  InlineFunc(String)
}

///|
pub extend WacImportType with ToJson::{to_json}

///|
#derive(ToJson)
pub(all) struct WacExport {
  expr : WacExpr
  all : Bool
  as_name : String?
}

///|
pub extend WacExport with ToJson::{to_json}

///|
#derive(ToJson)
pub(all) enum WacExpr {
  Name(String)
  Access(WacExpr, WacName)
  New(WacNew)
}

///|
pub extend WacExpr with ToJson::{to_json}

///|
#derive(ToJson)
pub(all) struct WacNew {
  pkg : String
  args : Array[WacArg]
}

///|
pub extend WacNew with ToJson::{to_json}

///|
#derive(ToJson)
pub(all) enum WacArg {
  SpreadAll
  SpreadInstance(String)
  Named(WacName, WacExpr)
  Inferred(WacExpr)
}

///|
pub extend WacArg with ToJson::{to_json}

///|
#derive(ToJson)
pub(all) struct WacResolveSummary {
  pkg : String
  components : Array[String]
  instantiations : Array[WacInstantiationSummary]
  exports : Array[String]
  imports : Array[String]
}

///|
pub extend WacResolveSummary with ToJson::{to_json}

///|
#derive(ToJson)
pub(all) struct WacInstantiationSummary {
  name : String
  component : String
  args : Array[String]
}

///|
pub extend WacInstantiationSummary with ToJson::{to_json}

///|
