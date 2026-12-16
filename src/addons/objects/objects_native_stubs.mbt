// Native-target aborting twins for JS externs in this package.

///|
#cfg(target = "native")
fn a6_options(base : String, extra : String) -> String {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn a6_stub_now() -> () -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn a6_json_programs_uniforms(options : String) -> String {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn objects_math_sign(x : Double) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn objects_math_sqrt(x : Double) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn objects_math_floor(x : Double) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn objects_math_abs(x : Double) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn objects_math_min(a : Double, b : Double) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn ffi_mock_gl_module(options : Unit) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn ffi_mock_create( module_ : @core.JsValue, options : String, ) -> @webgl.WebGL2RenderingContext {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn ffi_mock_log( gl : @webgl.WebGL2RenderingContext, ) -> FixedArray[String] {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn mock_clear(gl : @webgl.WebGL2RenderingContext) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn mock_note( gl : @webgl.WebGL2RenderingContext, label : String, value : @core.JsValue, ) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn diff_enabled() -> Bool {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn ffi_log_json(gl : @webgl.WebGL2RenderingContext) -> String {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn ffi_renderer_common() -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn ffi_renderer_mock_options( common : @core.JsValue, extra : String, drop : String, ) -> String {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn ffi_renderer_mock_canvas( common : @core.JsValue, gl : @webgl.WebGL2RenderingContext, width : Int32, height : Int32, ) -> @webgl.HTMLCanvasElement {
  abort("three: this JS-interop helper has no native twin yet")
}
