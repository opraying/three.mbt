// Native-target stubs for nodes-package JS externs.
//
// These aborting twins exist so target-neutral shared code that
// names backend/TSL-JS helpers still compiles natively. Utility
// externs with real native semantics are implemented beside their
// JS declarations instead.

///|
#cfg(target = "native")
fn material_node_cos(x : Double) -> Double {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn material_node_sin(x : Double) -> Double {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn reference_js_get( object : @core.JsValue, key : String, ) -> @core.JsValue {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn reference_js_type_of(value : @core.JsValue) -> String {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn reference_snake_case(key : String) -> String {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn _texture_node_is_image_bitmap(image : @core.JsValue) -> Bool {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn backend_assign_object( parameters : @core.JsValue, ) -> @core.JsValue {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn backend_new_weak_map() -> @core.JsValue {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn backend_weak_map_get( map : @core.JsValue, key : @core.JsValue, ) -> @core.JsValue {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn backend_weak_map_set( map : @core.JsValue, key : @core.JsValue, value : @core.JsValue, ) -> Unit {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn backend_dom_set_engine( dom_element : @core.JsValue, value : String, ) -> Unit {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn backend_nan() -> Double {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn canvas_target_dom_width(dom_element : @core.JsValue) -> Double {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn canvas_target_dom_height(dom_element : @core.JsValue) -> Double {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn canvas_target_dom_set_size( dom_element : @core.JsValue, width : Double, height : Double, ) -> Unit {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn canvas_target_dom_set_style_size( dom_element : @core.JsValue, width : Double, height : Double, ) -> Unit {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn canvas_target_math_floor(x : Double) -> Double {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn chain_map_weak_map_new() -> ChainMapWeakMap {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn chain_map_get( map : ChainMapWeakMap, key : @core.JsValue, ) -> @core.JsValue {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn chain_map_has( map : ChainMapWeakMap, key : @core.JsValue, ) -> Bool {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn chain_map_set( map : ChainMapWeakMap, key : @core.JsValue, value : @core.JsValue, ) -> Unit {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn chain_map_delete( map : ChainMapWeakMap, key : @core.JsValue, ) -> Bool {
  abort("three: this nodes backend/JS helper is not available on the native target")
}








///|
#cfg(target = "native")
fn pmrem_math_log2(x : Double) -> Double {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn pmrem_math_pow(x : Double, y : Double) -> Double {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn pmrem_math_min(x : Double, y : Double) -> Double {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn pmrem_math_max(x : Double, y : Double) -> Double {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn pmrem_math_sqrt(x : Double) -> Double {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn info_math_round(x : Double) -> Double {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn node_library_assign_fields_fixed( target : @core.Material, source : @core.Material, skip : FixedArray[String], ) -> Unit {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn render_object_js_compare(a : String, b : String) -> Int32 {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn render_object_js_string(x : Double) -> String {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn renderer_performance_now() -> Double {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn renderer_shr(value : Double, shift : Int32) -> Double {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn renderer_shr_int(value : Int32, shift : Int32) -> Int32 {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn renderer_math_max(a : Double, b : Double) -> Double {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn renderer_compile_yield(on_done : () -> Unit) -> Unit {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn renderer_promise_all_fixed( promises : FixedArray[@core.JsValue], on_done : () -> Unit, ) -> Unit {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn renderer_progress_event( loaded : Int32, total : Int32, ) -> @core.JsValue {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn renderer_undefined() -> XRManager {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn renderer_js_try( f : () -> Unit, on_throw : (String) -> Bool, ) -> Unit {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn renderer_device_lost_message(info : @core.JsValue) -> String {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn renderer_error_message(info : @core.JsValue) -> String {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn renderer_js_length(array : @core.JsValue) -> Int32 {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn renderer_js_index( array : @core.JsValue, i : Int32, ) -> @core.JsValue {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn renderer_js_push( array : @core.JsValue, value : @core.JsValue, ) -> Unit {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn renderer_stub_canvas() -> @core.JsValue {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn js_array_clear(array : @core.JsValue) -> Unit {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn textures_js_get( object : @core.JsValue, key : String, ) -> @core.JsValue {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn textures_js_or_one( object : @core.JsValue, key : String, ) -> Int32 {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn textures_is_video_element(image : @core.JsValue) -> Bool {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn textures_is_video_frame(image : @core.JsValue) -> Bool {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn textures_has_key(object : @core.JsValue, key : String) -> Bool {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn textures_canvas_prepare( canvas : @core.JsValue, image : @core.JsValue, ) -> Unit {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn textures_canvas_on_paint( canvas : @core.JsValue, f : (@core.JsValue) -> Unit, ) -> Unit {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn textures_includes( array : @core.JsValue, value : @core.JsValue, ) -> Bool {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn textures_js_truthy(value : @core.JsValue) -> Bool {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn textures_math_log2(x : Double) -> Double {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn uniforms_group_strict_equal( a : @core.JsValue, b : @core.JsValue, ) -> Bool {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn uniforms_group_set_value( array : @core.TypedArray, index : Int32, value : @core.JsValue, ) -> Unit {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn xr_supports_gl_binding() -> Bool {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn xr_supports_webgpu_binding() -> Bool {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn xr_supports_layers() -> Bool {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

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
fn js_truthy(value : @core.JsValue) -> Bool {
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
fn const_node_trunc(x : Double) -> Double {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn const_node_js_is_true(value : @core.JsValue) -> Bool {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn input_node_js_is_array(value : @core.JsValue) -> Bool {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn input_node_js_type_of(value : @core.JsValue) -> String {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn js_new_array() -> @core.JsValue {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn js_set_index( array : @core.JsValue, index : Int32, value : @core.JsValue, ) -> Unit {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn js_is_string(value : @core.JsValue) -> Bool {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn js_delete(object : @core.JsValue, key : String) -> Unit {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn js_length(array : @core.JsValue) -> Int32 {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn js_extract_from_cache(cache : @core.JsValue) -> @core.JsValue {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn _node_builder_to_float(value : @core.JsValue) -> String {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn _node_builder_trunc_string(value : @core.JsValue) -> String {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn _node_builder_uint_string(value : @core.JsValue) -> String {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn _node_builder_truthy(value : @core.JsValue) -> Bool {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn _node_builder_trunc(value : @core.JsValue) -> Double {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn _node_builder_regex_test( source : String, value : String, ) -> Bool {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn _node_builder_vec_num(type_ : String) -> Int32 {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn _node_builder_component_type_of(type_ : String) -> String {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn _node_builder_replace( s : String, a : String, b : String, ) -> String {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn _node_builder_ends_with_semicolon(code : String) -> Bool {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn _node_builder_js_concat3( a : @core.JsValue, b : @core.JsValue, c : @core.JsValue, ) -> String {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn _node_builder_yield_to_main(callback : () -> Unit) -> Unit {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn node_frame_performance_now() -> Double {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn js_imul(a : Double, b : Double) -> Double {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn js_xor(a : Double, b : Double) -> Double {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn js_and(a : Double, b : Double) -> Double {
  abort("three: this nodes backend/JS helper is not available on the native target")
}

///|
#cfg(target = "native")
fn js_ushr(a : Double, b : Int32) -> Double {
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
