// Native-target aborting twins for JS externs in this package.

///|
#cfg(target = "native")
fn arcball_state_json( far : Double, fov : Double, has_fov : Bool, matrix : @core.JsValue, near : Double, up : @core.JsValue, zoom : Double, gizmo_matrix : @core.JsValue, target : @core.JsValue, ) -> String {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn arcball_matrix_json( elements : FixedArray[Double], ) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn arcball_vector_json( x : Double, y : Double, z : Double, ) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn js_undefined_string() -> String {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn js_json_parse(text : String) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn js_loose_not_undefined(value : @core.JsValue) -> Bool {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn js_index_num(array : @core.JsValue, index : Int32) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn js_pow(x : Double, y : Double) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn js_tan(x : Double) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn js_atan(x : Double) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn js_atan2(y : Double, x : Double) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn js_sin(x : Double) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn js_cos(x : Double) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn js_sqrt(x : Double) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn js_abs(x : Double) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn js_round(x : Double) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn js_is_finite(x : Double) -> Bool {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn js_undefined_number() -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn js_number_truthy(x : Double) -> Bool {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn ev_num(event : @core.JsValue, key : String) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn ev_bool(event : @core.JsValue, key : String) -> Bool {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn ev_is( event : @core.JsValue, key : String, value : String, ) -> Bool {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn js_typeof_string(value : @core.JsValue) -> Bool {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn make_pointer_event( pointer_id : Double, page_x : Double, page_y : Double, ) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn make_wheel_event( client_x : Double, client_y : Double, delta_y : Double, ) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn dom_add_event_listener( target : @core.JsValue, type_ : String, listener : Listener, ) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn dom_remove_event_listener( target : @core.JsValue, type_ : String, listener : Listener, ) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn dom_add_event_listener_not_passive( target : @core.JsValue, type_ : String, listener : Listener, ) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn dom_add_event_listener_passive_capture( target : @core.JsValue, type_ : String, listener : Listener, ) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn dom_remove_event_listener_capture( target : @core.JsValue, type_ : String, listener : Listener, ) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn dom_remove_event_listener_passive_capture( target : @core.JsValue, type_ : String, listener : Listener, ) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn dom_owner_document(element : @core.JsValue) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn dom_window() -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn dom_document() -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn dom_set_pointer_capture( element : @core.JsValue, pointer_id : Double, ) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn dom_release_pointer_capture( element : @core.JsValue, pointer_id : Double, ) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn dom_get_bounding_client_rect( element : @core.JsValue, ) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn dom_set_style( element : @core.JsValue, key : String, value : String, ) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn dom_focus(element : @core.JsValue) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn dom_request_pointer_lock( element : @core.JsValue, unadjusted_movement : Bool, ) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn dom_exit_pointer_lock(document : @core.JsValue) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn performance_now() -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn window_request_animation_frame( callback : (Double) -> Unit, ) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn window_cancel_animation_frame(id : Double) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn global_cancel_animation_frame(id : Double) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn clipboard_write_text(text : String) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn clipboard_read_text(callback : (String) -> Unit) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn orbit_default_keys() -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn trackball_default_keys() -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn js_index(value : @core.JsValue, index : Int32) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn trackball_pointer_ids( first : @core.JsValue, second : @core.JsValue, ) -> String {
  abort("three: this JS-interop helper has no native twin yet")
}
