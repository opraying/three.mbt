// Native-target aborting twins for JS externs in this package.

///|
#cfg(target="native")
fn _wgsl_js_sample_count(_record : @core.JsValue) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn _wgsl_js_int(_value : @core.JsValue) -> Int32 {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn wgpu_array_buffer_slice(_buffer : @core.ArrayBuffer) -> @core.ArrayBuffer {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn wgpu_new_promise(_executor : (() -> Unit) -> Unit) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn wgpu_request_paint(_canvas : @core.JsValue) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn wgpu_element_image_destination(
  _texture : @gpu.GPUTexture,
  _width : Int32,
  _height : Int32,
) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn wgpu_texture_destination(_texture : @gpu.GPUTexture) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn wgpu_error_string(_e : @core.JsValue) -> String {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn wgpu_array_length(_a : @core.JsValue) -> Int32 {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn wgpu_array_get(_a : @core.JsValue, _i : Int32) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}
