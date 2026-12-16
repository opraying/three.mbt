// Native-target aborting twins for JS externs in this package.


///|
#cfg(target = "native")
fn _wgsl_js_sample_count(record : @core.JsValue) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _wgsl_js_int(value : @core.JsValue) -> Int32 {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _wgsl_node_function_parse(source : String) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _wgsl_node_function_get( value : @core.JsValue, i : Int32, ) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _wgsl_node_function_length(value : @core.JsValue) -> Int32 {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _wgsl_node_function_trim(s : String) -> String {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn wgpu_array_buffer_slice( buffer : @core.ArrayBuffer, ) -> @core.ArrayBuffer {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn wgpu_new_promise( executor : (() -> Unit) -> Unit, ) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}


///|
#cfg(target = "native")
fn wgpu_request_paint(canvas : @core.JsValue) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn wgpu_element_image_source( image : @core.JsValue, ) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn wgpu_element_image_destination( texture : @gpu.GPUTexture, width : Int32, height : Int32, ) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn wgpu_texture_destination( texture : @gpu.GPUTexture, ) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}











///|
#cfg(target = "native")
fn wgpu_device_loss_info( info : @gpu.GPUDeviceLostInfo, ) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn wgpu_uncaptured_error_info( event : @gpu.GPUUncapturedErrorEvent, ) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn wgpu_error_string(e : @core.JsValue) -> String {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn wgpu_array_length(a : @core.JsValue) -> Int32 {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn wgpu_array_get(a : @core.JsValue, i : Int32) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

