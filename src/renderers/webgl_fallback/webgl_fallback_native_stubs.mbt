// Native-target aborting twins for JS externs in this package.

///|
#cfg(target = "native")
fn _glsl_pbo_width( num_elements : Int32, item_size : Int32, ) -> Int32 {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _glsl_pbo_height( num_elements : Int32, item_size : Int32, width : Int32, ) -> Int32 {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _glsl_js_slice(s : String, start : Int32, end : Int32) -> String {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _webgl_dual_attribute_data_define() -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _webgl_dual_attribute_data_new( class_ : @core.JsValue, attribute_data : @core.JsValue, dual_buffer : @core.JsValue, ) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
pub fn DualAttributeData::switch_buffers( data : @core.JsValue, ) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _webgl_attribute_data( buffer_gpu : @core.JsValue, buffer_type : Int32, type_ : Int32, byte_length : Int32, bytes_per_element : Int32, version : Int32, pbo : @core.JsValue, is_integer : Bool, id : Int32, ) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _webgl_attribute_gl_type( array : @core.JsValue, is_float16 : Bool, ) -> Int32 {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _webgl_js_string(value : @core.JsValue) -> String {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _webgl_new_uint8_array(byte_length : Int32) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _webgl_array_buffer_of(view : @core.JsValue) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _webgl_record_buffers( record : @core.JsValue, ) -> FixedArray[@webgl.GLBuffer] {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _webgl_extensions_names( list : @core.JsValue, ) -> FixedArray[String] {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _web_gl_state_blend_func_separatei_oes( ext : @webgl.GLExtension, buf : Int32, src_rgb : Int32, dst_rgb : Int32, src_alpha : Int32, dst_alpha : Int32, ) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _web_gl_state_blend_equation_separatei_oes( ext : @webgl.GLExtension, buf : Int32, mode_rgb : Int32, mode_alpha : Int32, ) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _web_gl_state_pixel_storei_js( gl : @webgl.WebGL2RenderingContext, name : Int32, value : @core.JsValue, ) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _tu_record5( texture_gpu : @core.JsValue, gl_texture_type : @core.JsValue, gl_format : @core.JsValue, gl_type : @core.JsValue, gl_internal_format : @core.JsValue, ) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _tu_record2( texture_gpu : @core.JsValue, gl_texture_type : @core.JsValue, ) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _tu_delete_key(record : @core.JsValue, key : String) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _tu_get_number_key( record : @core.JsValue, key : Double, ) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _tu_keys(record : @core.JsValue) -> FixedArray[String] {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _tu_truthy(value : @core.JsValue) -> Bool {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _tu_length(value : @core.JsValue) -> Int32 {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _tu_index(value : @core.JsValue, i : Int32) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _tu_dom_image(source : @core.JsValue) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _tu_new_typed_array( name : String, length : Double, ) -> @core.TypedArray {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _tu_bytes_per_element(name : String) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _tu_floor(x : Double) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _tu_pow(x : Double, y : Double) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _tu_ceil(x : Double) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _webgl_timestamp_frame_of(uid : String) -> Int32 {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _webgl_timestamp_number(value : @core.JsValue) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _web_gl_utils_request_animation_frame(f : () -> Unit) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _webgl_vao_js_string(value : @core.JsValue) -> String {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _webgl_vao_active_buffer_index(record : @core.JsValue) -> String {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _webgl_vao_add_key(record : @core.JsValue, key : String) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _webgl_vao_delete_key( record : @core.JsValue, key : String, ) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _webgl_vao_keys(record : @core.JsValue) -> FixedArray[String] {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _webgl_vao_array( values : FixedArray[@core.JsValue], ) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _webgl_vao_array_length(array : @core.JsValue) -> Int32 {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _webgl_vao_array_get( array : @core.JsValue, i : Int32, ) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _web_gl_backend_supports_invalidate_framebuffer() -> Bool {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _wgl_truthy(v : @core.JsValue) -> Bool {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _wgl_index(o : @core.JsValue, i : Int32) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _wgl_set_index( o : @core.JsValue, i : Int32, v : @core.JsValue, ) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _wgl_new_array(n : Int32) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _wgl_length(a : @core.JsValue) -> Int32 {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _wgl_new_weak_set() -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _wgl_weak_set_add(s : @core.JsValue, v : @core.JsValue) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _wgl_weak_set_has(s : @core.JsValue, v : @core.JsValue) -> Bool {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _wgl_add_event_listener( target : @core.JsValue, type_ : String, listener : @core.JsValue, ) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _wgl_remove_event_listener( target : @core.JsValue, type_ : String, listener : @core.JsValue, ) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _wgl_context_lost_listener( on_lost : (@core.JsValue) -> Unit, ) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _wgl_request_animation_frame(f : () -> Unit) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _wgl_status_promise( check : () -> Bool, complete : () -> Unit, ) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _wgl_get_context( canvas : @core.JsValue, attributes : @core.JsValue, ) -> @webgl.WebGL2RenderingContext {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _wgl_uniform1i( gl : @webgl.WebGL2RenderingContext, location : @core.JsValue, x : Int32, ) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _wgl_uniform1ui( gl : @webgl.WebGL2RenderingContext, location : @core.JsValue, x : Int32, ) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _wgl_warn_once(message : String) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _wgl_double_to_int(v : Double) -> Int32 {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _wgl_floor(v : Double) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _wgl_handle_source( source : String, error_line : Int32, ) -> String {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _wgl_error_line(errors : String) -> Int32 {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _wgl_trim(s : String) -> String {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _wgl_js_string(v : @core.JsValue) -> String {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _wgl_call_on_shader_error( f : @core.JsValue, gl : @webgl.WebGL2RenderingContext, program : @webgl.GLProgram, vertex_shader : @webgl.GLShader, fragment_shader : @webgl.GLShader, ) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _wgl_is_function(f : @core.JsValue) -> Bool {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _wgl_is_typed_array(v : @core.JsValue) -> Bool {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _wgl_delete_buffer( gl : @webgl.WebGL2RenderingContext, buffer : @core.JsValue, ) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _wgl_record_int(record : @core.JsValue, key : String) -> Int32 {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _wgl_get_num(o : @core.JsValue, key : Double) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn _wgl_set_num( o : @core.JsValue, key : Double, v : @core.JsValue, ) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}
