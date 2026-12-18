// Native-target aborting twins for JS externs in this package.

///|
#cfg(target="native")
fn _glsl_pbo_width(_num_elements : Int32, _item_size : Int32) -> Int32 {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn _glsl_pbo_height(
  _num_elements : Int32,
  _item_size : Int32,
  _width : Int32,
) -> Int32 {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn _glsl_js_slice(_s : String, _start : Int32, _end : Int32) -> String {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn _webgl_attribute_data(
  _buffer_gpu : @core.JsValue,
  _buffer_type : Int32,
  _type_ : Int32,
  _byte_length : Int32,
  _bytes_per_element : Int32,
  _version : Int32,
  _pbo : @core.JsValue,
  _is_integer : Bool,
  _id : Int32,
) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn _webgl_attribute_gl_type(
  _array : @core.JsValue,
  _is_float16 : Bool,
) -> Int32 {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn _webgl_js_string(_value : @core.JsValue) -> String {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn _webgl_new_uint8_array(_byte_length : Int32) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn _webgl_array_buffer_of(_view : @core.JsValue) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn _webgl_record_buffers(
  _record : @core.JsValue,
) -> FixedArray[@webgl.GLBuffer] {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn _webgl_extensions_names(_list : @core.JsValue) -> FixedArray[String] {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn _web_gl_state_blend_func_separatei_oes(
  _ext : @webgl.GLExtension,
  _buf : Int32,
  _src_rgb : Int32,
  _dst_rgb : Int32,
  _src_alpha : Int32,
  _dst_alpha : Int32,
) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn _web_gl_state_blend_equation_separatei_oes(
  _ext : @webgl.GLExtension,
  _buf : Int32,
  _mode_rgb : Int32,
  _mode_alpha : Int32,
) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn _web_gl_state_pixel_storei_js(
  _gl : @webgl.WebGL2RenderingContext,
  _name : Int32,
  _value : @core.JsValue,
) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn _tu_record5(
  _texture_gpu : @core.JsValue,
  _gl_texture_type : @core.JsValue,
  _gl_format : @core.JsValue,
  _gl_type : @core.JsValue,
  _gl_internal_format : @core.JsValue,
) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn _tu_record2(
  _texture_gpu : @core.JsValue,
  _gl_texture_type : @core.JsValue,
) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn _tu_delete_key(_record : @core.JsValue, _key : String) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn _tu_get_number_key(_record : @core.JsValue, _key : Double) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn _tu_keys(_record : @core.JsValue) -> FixedArray[String] {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn _tu_truthy(_value : @core.JsValue) -> Bool {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn _tu_length(_value : @core.JsValue) -> Int32 {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn _tu_index(_value : @core.JsValue, _i : Int32) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn _tu_dom_image(_source : @core.JsValue) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn _tu_new_typed_array(_name : String, _length : Double) -> @core.TypedArray {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn _tu_bytes_per_element(_name : String) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn _tu_floor(_x : Double) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn _tu_pow(_x : Double, _y : Double) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn _tu_ceil(_x : Double) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn _webgl_timestamp_frame_of(_uid : String) -> Int32 {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn _webgl_timestamp_number(_value : @core.JsValue) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn _web_gl_utils_request_animation_frame(_f : () -> Unit) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn _webgl_vao_js_string(_value : @core.JsValue) -> String {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn _webgl_vao_active_buffer_index(_record : @core.JsValue) -> String {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn _webgl_vao_add_key(_record : @core.JsValue, _key : String) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn _webgl_vao_delete_key(_record : @core.JsValue, _key : String) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn _webgl_vao_keys(_record : @core.JsValue) -> FixedArray[String] {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn _webgl_vao_array(_values : FixedArray[@core.JsValue]) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn _webgl_vao_array_length(_array : @core.JsValue) -> Int32 {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn _webgl_vao_array_get(_array : @core.JsValue, _i : Int32) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn _web_gl_backend_supports_invalidate_framebuffer() -> Bool {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn _wgl_truthy(_v : @core.JsValue) -> Bool {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn _wgl_index(_o : @core.JsValue, _i : Int32) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn _wgl_set_index(_o : @core.JsValue, _i : Int32, _v : @core.JsValue) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn _wgl_new_array(_n : Int32) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn _wgl_length(_a : @core.JsValue) -> Int32 {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn _wgl_new_weak_set() -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn _wgl_weak_set_add(_s : @core.JsValue, _v : @core.JsValue) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn _wgl_weak_set_has(_s : @core.JsValue, _v : @core.JsValue) -> Bool {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn _wgl_add_event_listener(
  _target : @core.JsValue,
  _type_ : String,
  _listener : @core.JsValue,
) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn _wgl_remove_event_listener(
  _target : @core.JsValue,
  _type_ : String,
  _listener : @core.JsValue,
) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn _wgl_context_lost_listener(
  _on_lost : (@core.JsValue) -> Unit,
) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn _wgl_request_animation_frame(_f : () -> Unit) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn _wgl_status_promise(
  _check : () -> Bool,
  _complete : () -> Unit,
) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn _wgl_get_context(
  _canvas : @core.JsValue,
  _attributes : @core.JsValue,
) -> @webgl.WebGL2RenderingContext {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn _wgl_uniform1i(
  _gl : @webgl.WebGL2RenderingContext,
  _location : @core.JsValue,
  _x : Int32,
) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn _wgl_uniform1ui(
  _gl : @webgl.WebGL2RenderingContext,
  _location : @core.JsValue,
  _x : Int32,
) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn _wgl_warn_once(_message : String) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn _wgl_double_to_int(_v : Double) -> Int32 {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn _wgl_floor(_v : Double) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn _wgl_handle_source(_source : String, _error_line : Int32) -> String {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn _wgl_error_line(_errors : String) -> Int32 {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn _wgl_trim(_s : String) -> String {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn _wgl_js_string(_v : @core.JsValue) -> String {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn _wgl_call_on_shader_error(
  _f : @core.JsValue,
  _gl : @webgl.WebGL2RenderingContext,
  _program : @webgl.GLProgram,
  _vertex_shader : @webgl.GLShader,
  _fragment_shader : @webgl.GLShader,
) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn _wgl_is_function(_f : @core.JsValue) -> Bool {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn _wgl_is_typed_array(_v : @core.JsValue) -> Bool {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn _wgl_delete_buffer(
  _gl : @webgl.WebGL2RenderingContext,
  _buffer : @core.JsValue,
) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn _wgl_record_int(_record : @core.JsValue, _key : String) -> Int32 {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn _wgl_get_num(_o : @core.JsValue, _key : Double) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn _wgl_set_num(_o : @core.JsValue, _key : Double, _v : @core.JsValue) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}
