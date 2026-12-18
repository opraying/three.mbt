// renderers/webgpu/nodes/WGSLNodeParser.js

///|
/// `new WGSLNodeParser()`: a `NodeParser` whose `parseFunction` returns a
/// `WGSLNodeFunction`.
#cfg(target="js")
#external
pub type WGSLNodeParser

///|
#cfg(target="native")
pub struct WGSLNodeParser {
  handle : @core.JsValue
}

///|
/// `new WGSLNodeParser()`.
pub fn WGSLNodeParser::new() -> @nodes.NodeParser {
  let parser = @nodes.NodeParser::new()
  parser.parse_function_impl = Some(fn(source) { WGSLNodeFunction::new(source) })
  parser
}
