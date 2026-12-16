// Native-target stubs for nodes-package JS externs.
//
// These aborting twins exist so target-neutral shared code that
// names backend/TSL-JS helpers still compiles natively. Utility
// externs with real native semantics are implemented beside their
// JS declarations instead.






































































///|
#cfg(target = "native")
fn xr_new_gl_binding( session : @core.JsValue, gl : @core.JsValue, ) -> @core.JsValue {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn xr_new_gpu_binding( session : @core.JsValue, device : @core.JsValue, ) -> @core.JsValue {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn xr_new_rigid_transform( position : @math.Vector3, quaternion : @math.Quaternion, ) -> @core.JsValue {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn xr_new_webgl_layer( session : @core.JsValue, gl : @core.JsValue, init : @core.JsValue, ) -> @core.JsValue {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn xr_call0(object : @core.JsValue, name : String) -> @core.JsValue {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn xr_call1( object : @core.JsValue, name : String, a : @core.JsValue, ) -> @core.JsValue {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn xr_call2( object : @core.JsValue, name : String, a : @core.JsValue, b : @core.JsValue, ) -> @core.JsValue {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn xr_has_function(object : @core.JsValue, name : String) -> Bool {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn xr_then( promise : @core.JsValue, on_done : (@core.JsValue) -> Unit, ) -> Unit {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn xr_array_includes(array : @core.JsValue, value : String) -> Bool {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn xr_array_unshift( array : @core.JsValue, value : @core.JsValue, ) -> Unit {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn xr_array_of_fixed( values : FixedArray[@core.JsValue], ) -> @core.JsValue {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn xr_array_length(array : @core.JsValue) -> Int32 {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn xr_array_get(array : @core.JsValue, i : Int32) -> @core.JsValue {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn xr_number(value : @core.JsValue) -> Double {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn xr_layers_with_eyes(mask : Double) -> Double {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn xr_layers_left(mask : Double) -> Double {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn xr_layers_right(mask : Double) -> Double {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn xr_math_atan(x : Double) -> Double {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn xr_error_text(error : @core.JsValue) -> String {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn xr_try(f : () -> Unit) -> @core.JsValue {
  abort("three: this nodes backend/JS helper is not available on the native target")
}


///|
#cfg(target = "native")
fn xr_nan() -> Double {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn xr_number_array_fixed( array : @core.JsValue, ) -> FixedArray[Double] {
  abort("three: this nodes backend/JS helper is not available on the native target")
}




























///|
#cfg(target = "native")
fn node_utils_regex_test(pattern : String, value : String) -> Bool {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn node_utils_js_truthy(value : @core.JsValue) -> Bool {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn node_utils_js_value_type(value : @core.JsValue) -> @core.JsValue {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn node_utils_js_is_plain_object(value : @core.JsValue) -> Bool {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn node_utils_js_nullish(value : @core.JsValue) -> Bool {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn node_utils_js_number(value : String) -> Double {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn node_utils_hex(value : Double) -> Int32 {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn node_utils_array_buffer_to_base64( buffer : @core.JsValue, ) -> String {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn node_utils_base64_to_array_buffer( base64 : String, ) -> @core.ArrayBuffer {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn node_utils_nan() -> Double {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn js_error_stack() -> String {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn js_filtered_stack(stack : String) -> @core.JsValue {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn js_frames_length(frames : @core.JsValue) -> Int32 {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn js_frame_string( frames : @core.JsValue, i : Int32, key : String, ) -> String {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn js_frame_int( frames : @core.JsValue, i : Int32, key : String, ) -> Int32 {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn range_node_imul_u32(a : Double, b : Double) -> Double {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn projector_light_node_math_min(a : Double, b : Double) -> Double {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn shadow_node_js_and(a : Double, b : Double) -> Double {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn spot_light_node_cos(x : Double) -> Double {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn node_material_js_string(x : Double) -> String {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn node_material_json_parse(text : String) -> @core.JsValue {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn node_material_js_keys( value : @core.JsValue, ) -> FixedArray[String] {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn node_material_js_type_of(value : @core.JsValue) -> String {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn node_material_instance_copy_properties( target : @core.Material, source : @core.Material, ) -> Unit {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn node_material_instance_clone_user_data( user_data : @core.JsValue, ) -> @core.JsValue {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn materialx_separate_channel(s : String) -> String {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn packed4x8_integer_node_native() -> Bool {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn glsl_node_function_main_code(source : String) -> @core.JsValue {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn glsl_node_function_declaration( main_code : String, ) -> @core.JsValue {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn glsl_node_function_tokens_js( inputs_code : String, ) -> @core.JsValue {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn glsl_node_function_length(value : @core.JsValue) -> Int32 {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn glsl_node_function_parse_int_js(token : String) -> Double {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn glsl_node_function_trim(s : String) -> String {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn glsl_node_function_get_int( value : @core.JsValue, i : Int32, ) -> Int32 {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn glsl_node_function_get_string( value : @core.JsValue, i : Int32, ) -> String {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn glsl_node_function_get_bool( value : @core.JsValue, i : Int32, ) -> Bool {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn tsl_core_js_is_primitive(value : @core.JsValue) -> Bool {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn utils_debug_node_untab(code : String) -> String {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn loop_node_js_number(value : String) -> Double {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn loop_node_strip_update(code : String) -> String {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn utils_max_mip_level( images : @core.JsValue, image : @core.JsValue, ) -> @core.JsValue {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn reflector_math_sign(x : Double) -> Double {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn reflector_math_round(x : Double) -> Double {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn rtt_node_math_floor(x : Double) -> Double {
  abort("three: this nodes backend/JS helper is not available on the native target")
}
