// Native-target stubs for nodes-package JS externs.
//
// These aborting twins exist so target-neutral shared code that
// names backend/TSL-JS helpers still compiles natively. Utility
// externs with real native semantics are implemented beside their
// JS declarations instead.

///|
#cfg(target="native")
fn xr_new_gl_binding(
  _session : @core.JsValue,
  _gl : @core.JsValue,
) -> @core.JsValue {
  abort(
    "three: this nodes backend/JS helper is not available on the native target",
  )
}

///|
#cfg(target="native")
fn xr_new_gpu_binding(
  _session : @core.JsValue,
  _device : @core.JsValue,
) -> @core.JsValue {
  abort(
    "three: this nodes backend/JS helper is not available on the native target",
  )
}

///|
#cfg(target="native")
fn xr_new_rigid_transform(
  _position : @math.Vector3,
  _quaternion : @math.Quaternion,
) -> @core.JsValue {
  abort(
    "three: this nodes backend/JS helper is not available on the native target",
  )
}

///|
#cfg(target="native")
fn xr_new_webgl_layer(
  _session : @core.JsValue,
  _gl : @core.JsValue,
  _init : @core.JsValue,
) -> @core.JsValue {
  abort(
    "three: this nodes backend/JS helper is not available on the native target",
  )
}

///|
#cfg(target="native")
fn xr_call0(_object : @core.JsValue, _name : String) -> @core.JsValue {
  abort(
    "three: this nodes backend/JS helper is not available on the native target",
  )
}

///|
#cfg(target="native")
fn xr_call1(
  _object : @core.JsValue,
  _name : String,
  _a : @core.JsValue,
) -> @core.JsValue {
  abort(
    "three: this nodes backend/JS helper is not available on the native target",
  )
}

///|
#cfg(target="native")
fn xr_call2(
  _object : @core.JsValue,
  _name : String,
  _a : @core.JsValue,
  _b : @core.JsValue,
) -> @core.JsValue {
  abort(
    "three: this nodes backend/JS helper is not available on the native target",
  )
}

///|
#cfg(target="native")
fn xr_has_function(_object : @core.JsValue, _name : String) -> Bool {
  abort(
    "three: this nodes backend/JS helper is not available on the native target",
  )
}

///|
#cfg(target="native")
fn xr_then(
  _promise : @core.JsValue,
  _on_done : (@core.JsValue) -> Unit,
) -> Unit {
  abort(
    "three: this nodes backend/JS helper is not available on the native target",
  )
}

///|
#cfg(target="native")
fn xr_array_includes(_array : @core.JsValue, _value : String) -> Bool {
  abort(
    "three: this nodes backend/JS helper is not available on the native target",
  )
}

///|
#cfg(target="native")
fn xr_array_unshift(_array : @core.JsValue, _value : @core.JsValue) -> Unit {
  abort(
    "three: this nodes backend/JS helper is not available on the native target",
  )
}

///|
#cfg(target="native")
fn xr_array_of_fixed(_values : FixedArray[@core.JsValue]) -> @core.JsValue {
  abort(
    "three: this nodes backend/JS helper is not available on the native target",
  )
}

///|
#cfg(target="native")
fn xr_array_length(_array : @core.JsValue) -> Int32 {
  abort(
    "three: this nodes backend/JS helper is not available on the native target",
  )
}

///|
#cfg(target="native")
fn xr_array_get(_array : @core.JsValue, _i : Int32) -> @core.JsValue {
  abort(
    "three: this nodes backend/JS helper is not available on the native target",
  )
}

///|
#cfg(target="native")
fn xr_number(_value : @core.JsValue) -> Double {
  abort(
    "three: this nodes backend/JS helper is not available on the native target",
  )
}

///|
#cfg(target="native")
fn xr_layers_with_eyes(_mask : Double) -> Double {
  abort(
    "three: this nodes backend/JS helper is not available on the native target",
  )
}

///|
#cfg(target="native")
fn xr_layers_left(_mask : Double) -> Double {
  abort(
    "three: this nodes backend/JS helper is not available on the native target",
  )
}

///|
#cfg(target="native")
fn xr_layers_right(_mask : Double) -> Double {
  abort(
    "three: this nodes backend/JS helper is not available on the native target",
  )
}

///|
#cfg(target="native")
fn xr_math_atan(_x : Double) -> Double {
  abort(
    "three: this nodes backend/JS helper is not available on the native target",
  )
}

///|
#cfg(target="native")
fn xr_error_text(_error : @core.JsValue) -> String {
  abort(
    "three: this nodes backend/JS helper is not available on the native target",
  )
}

///|
#cfg(target="native")
fn xr_try(_f : () -> Unit) -> @core.JsValue {
  abort(
    "three: this nodes backend/JS helper is not available on the native target",
  )
}

///|
#cfg(target="native")
fn xr_nan() -> Double {
  abort(
    "three: this nodes backend/JS helper is not available on the native target",
  )
}

///|
#cfg(target="native")
fn xr_number_array_fixed(_array : @core.JsValue) -> FixedArray[Double] {
  abort(
    "three: this nodes backend/JS helper is not available on the native target",
  )
}

///|
#cfg(target="native")
fn js_error_stack() -> String {
  abort(
    "three: this nodes backend/JS helper is not available on the native target",
  )
}

///|
#cfg(target="native")
fn js_filtered_stack(_stack : String) -> @core.JsValue {
  abort(
    "three: this nodes backend/JS helper is not available on the native target",
  )
}

///|
#cfg(target="native")
fn js_frames_length(_frames : @core.JsValue) -> Int32 {
  abort(
    "three: this nodes backend/JS helper is not available on the native target",
  )
}

///|
#cfg(target="native")
fn js_frame_string(
  _frames : @core.JsValue,
  _i : Int32,
  _key : String,
) -> String {
  abort(
    "three: this nodes backend/JS helper is not available on the native target",
  )
}

///|
#cfg(target="native")
fn js_frame_int(_frames : @core.JsValue, _i : Int32, _key : String) -> Int32 {
  abort(
    "three: this nodes backend/JS helper is not available on the native target",
  )
}

///|
#cfg(target="native")
fn range_node_imul_u32(_a : Double, _b : Double) -> Double {
  abort(
    "three: this nodes backend/JS helper is not available on the native target",
  )
}

///|
#cfg(target="native")
fn projector_light_node_math_min(_a : Double, _b : Double) -> Double {
  abort(
    "three: this nodes backend/JS helper is not available on the native target",
  )
}

///|
#cfg(target="native")
fn spot_light_node_cos(x : Double) -> Double {
  @cmath.cos(x)
}

///|
#cfg(target="native")
fn materialx_separate_channel(_s : String) -> String {
  abort(
    "three: this nodes backend/JS helper is not available on the native target",
  )
}

///|
#cfg(target="native")
fn glsl_node_function_main_code(_source : String) -> @core.JsValue {
  abort(
    "three: this nodes backend/JS helper is not available on the native target",
  )
}

///|
#cfg(target="native")
fn glsl_node_function_declaration(_main_code : String) -> @core.JsValue {
  abort(
    "three: this nodes backend/JS helper is not available on the native target",
  )
}

///|
#cfg(target="native")
fn glsl_node_function_tokens_js(_inputs_code : String) -> @core.JsValue {
  abort(
    "three: this nodes backend/JS helper is not available on the native target",
  )
}

///|
#cfg(target="native")
fn glsl_node_function_length(_value : @core.JsValue) -> Int32 {
  abort(
    "three: this nodes backend/JS helper is not available on the native target",
  )
}

///|
#cfg(target="native")
fn glsl_node_function_parse_int_js(_token : String) -> Double {
  abort(
    "three: this nodes backend/JS helper is not available on the native target",
  )
}

///|
#cfg(target="native")
fn glsl_node_function_trim(_s : String) -> String {
  abort(
    "three: this nodes backend/JS helper is not available on the native target",
  )
}

///|
#cfg(target="native")
fn glsl_node_function_get_int(_value : @core.JsValue, _i : Int32) -> Int32 {
  abort(
    "three: this nodes backend/JS helper is not available on the native target",
  )
}

///|
#cfg(target="native")
fn glsl_node_function_get_string(_value : @core.JsValue, _i : Int32) -> String {
  abort(
    "three: this nodes backend/JS helper is not available on the native target",
  )
}

///|
#cfg(target="native")
fn glsl_node_function_get_bool(_value : @core.JsValue, _i : Int32) -> Bool {
  abort(
    "three: this nodes backend/JS helper is not available on the native target",
  )
}
