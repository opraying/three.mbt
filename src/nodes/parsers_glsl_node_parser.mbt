// nodes/parsers/GLSLNodeParser.js

///|
/// `new GLSLNodeParser()`: a `NodeParser` whose `parseFunction` returns a
/// `GLSLNodeFunction`.
#cfg(target="js")
#external
pub type GLSLNodeParser

///|
#cfg(target="native")
pub struct GLSLNodeParser {
  handle : @core.JsValue
}

///|
/// `new GLSLNodeParser()`.
pub fn GLSLNodeParser::new() -> NodeParser {
  let parser = NodeParser::new()
  parser.parse_function_impl = Some(fn(source) { GLSLNodeFunction::new(source) })
  parser
}
