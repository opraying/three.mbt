// Native-target aborting twins for JS externs in this package.











///|
#cfg(target = "native")
fn addon_try_raw(f : () -> Unit) -> JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn bgu_math_max(a : Double, b : Double) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn bgu_math_min(a : Double, b : Double) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn bgu_math_trunc(x : Double) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn bgu_math_log10(x : Double) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn bgu_math_pow(x : Double, y : Double) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn bgu_math_cos(x : Double) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn bgu_math_sqrt(x : Double) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn bgu_math_imul(a : Double, b : Double) -> Int32 {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn bgu_number_string(x : Double) -> String {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn bgu_nan() -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn bgu_infinity() -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn bgu_mikktspace_is_ready(mikktspace : @core.JsValue) -> Bool {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn bgu_mikktspace_generate_tangents( mikktspace : @core.JsValue, position : @core.TypedArray, normal : @core.TypedArray, uv : @core.TypedArray, ) -> @core.TypedArray {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn camera_utils_js_atan(x : Double) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn camera_utils_js_min(a : Double, b : Double) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn color_utils_pow(a : Double, b : Double) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn color_utils_log(x : Double) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn geometry_utils_cos(x : Double) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn geometry_utils_sin(x : Double) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn sku_math_round(x : Double) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn sku_math_min(a : Double, b : Double) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn sku_math_max(a : Double, b : Double) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn sku_neg_infinity() -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn sort_utils_ushr(x : Double, s : Int32) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn sort_utils_digit(x : Double, s : Int32) -> Int32 {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn web_gpu_texture_utils_create_canvas() -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn web_gpu_texture_utils_get_context_2d( canvas : @core.JsValue, ) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn web_gpu_texture_utils_set_size( canvas : @core.JsValue, width : Double, height : Double, ) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn web_gpu_texture_utils_draw_image( context : @core.JsValue, image : @core.JsValue, width : Double, height : Double, ) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn web_gpu_texture_utils_get_number( object : @core.JsValue, key : String, ) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn web_gpu_texture_utils_after_ticks( ticks : Int32, f : () -> Unit, ) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn web_gpu_texture_utils_math_min(a : Double, b : Double) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn worker_pool_new_worker(url : String) -> Worker {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn worker_pool_post_message( worker : Worker, msg : JsValue, transfer : JsValue, ) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn worker_pool_add_event_listener( worker : Worker, type_ : String, listener : (JsValue) -> Unit, ) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn worker_pool_terminate(worker : Worker) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}
