// Real native twins for the controls package's JS-interop helpers:
// Math shims, JSON helpers, event-object accessors, and a DOM-event
// registry over JsValue object graphs. Host input arrives via
// `dom_dispatch_event` (future host bridge); controls otherwise work
// through their programmatic APIs (update/rotate/pan/zoom).

///|
#cfg(target = "native")
fn nnum(v : @core.JsValue) -> Double {
  match v {
    @core.JsValue::NumV(n) => n
    @core.JsValue::BoolV(true) => 1.0
    @core.JsValue::BoolV(false) => 0.0
    @core.JsValue::StrV(s) => nparse_num(s)
    _ => 0.0 / 0.0
  }
}

///|
#cfg(target = "native")
fn nparse_num(s : String) -> Double {
  let cs : Array[Char] = s.iter().collect()
  let mut value = 0.0
  let mut idx = 0
  let mut sign = 1.0
  if idx < cs.length() && cs[idx] == '-' {
    sign = -1.0
    idx += 1
  }
  let mut any = false
  while idx < cs.length() && cs[idx] >= '0' && cs[idx] <= '9' {
    value = value * 10.0 + (cs[idx].to_int() - '0'.to_int()).to_double()
    any = true
    idx += 1
  }
  if !any { 0.0 / 0.0 } else { sign * value }
}

///|
#cfg(target = "native")
fn njs_number_string(x : Double) -> String {
  if x != x {
    return "NaN"
  }
  if x == 1.0 / 0.0 {
    return "Infinity"
  }
  if x == -1.0 / 0.0 {
    return "-Infinity"
  }
  if x == x.trunc() && x.abs() < 1.0e21 {
    x.to_int64().to_string()
  } else {
    x.to_string()
  }
}

///|
#cfg(target = "native")
fn js_undefined_string() -> String {
  "undefined"
}

///|
#cfg(target = "native")
fn js_json_parse(text : String) -> @core.JsValue {
  let ok = Ref(true)
  let parsed = @json.parse(text) catch {
    _ => {
      ok.val = false
      @json.Json::null()
    }
  }
  if ok.val {
    @core.JsValue::from_json(parsed)
  } else {
    abort("SyntaxError: JSON.parse failed")
  }
}

///|
#cfg(target = "native")
fn js_loose_not_undefined(value : @core.JsValue) -> Bool {
  match value {
    @core.JsValue::Undefined | @core.JsValue::Null => false
    _ => true
  }
}

///|
#cfg(target = "native")
fn js_index_num(array : @core.JsValue, index : Int32) -> Double {
  match array {
    @core.JsValue::ArrV(items) =>
      if index >= 0 && index < items.length() {
        nnum(items[index])
      } else {
        0.0 / 0.0
      }
    @core.JsValue::TaV(ta) => ta.get(index)
    _ => 0.0 / 0.0
  }
}

///|
#cfg(target = "native")
fn js_pow(x : Double, y : Double) -> Double {
  @cmath.pow(x, y)
}

///|
#cfg(target = "native")
fn js_tan(x : Double) -> Double {
  @cmath.tan(x)
}

///|
#cfg(target = "native")
fn js_atan(x : Double) -> Double {
  @cmath.atan2(x, 1.0)
}

///|
#cfg(target = "native")
fn js_atan2(y : Double, x : Double) -> Double {
  @cmath.atan2(y, x)
}

///|
#cfg(target = "native")
fn js_sin(x : Double) -> Double {
  @cmath.sin(x)
}

///|
#cfg(target = "native")
fn js_cos(x : Double) -> Double {
  @cmath.cos(x)
}

///|
#cfg(target = "native")
fn js_sqrt(x : Double) -> Double {
  x.sqrt()
}

///|
#cfg(target = "native")
fn js_abs(x : Double) -> Double {
  x.abs()
}

///|
#cfg(target = "native")
fn js_round(x : Double) -> Double {
  (x + 0.5).floor()
}

///|
#cfg(target = "native")
fn js_is_finite(x : Double) -> Bool {
  x == x && x != 1.0 / 0.0 && x != -1.0 / 0.0
}

///|
#cfg(target = "native")
fn js_undefined_number() -> Double {
  0.0 / 0.0
}

///|
#cfg(target = "native")
fn js_number_truthy(x : Double) -> Bool {
  x != 0.0 && x == x
}

///|
#cfg(target = "native")
fn ev_num(event : @core.JsValue, key : String) -> Double {
  nnum(event.get(key))
}

///|
#cfg(target = "native")
fn ev_bool(event : @core.JsValue, key : String) -> Bool {
  match event.get(key) {
    @core.JsValue::BoolV(b) => b
    @core.JsValue::NumV(n) => n != 0.0 && n == n
    @core.JsValue::StrV(s) => s != ""
    @core.JsValue::Undefined | @core.JsValue::Null => false
    _ => true
  }
}

///|
#cfg(target = "native")
fn ev_is(
  event : @core.JsValue,
  key : String,
  value : String,
) -> Bool {
  match event.get(key) {
    @core.JsValue::StrV(s) => s == value
    _ => false
  }
}

///|
#cfg(target = "native")
fn js_typeof_string(value : @core.JsValue) -> Bool {
  match value {
    @core.JsValue::StrV(_) => true
    _ => false
  }
}

///|
#cfg(target = "native")
fn make_pointer_event(
  pointer_id : Double,
  page_x : Double,
  page_y : Double,
) -> @core.JsValue {
  let obj : Map[String, @core.JsValue] = Map([])
  obj["pointerId"] = @core.JsValue::NumV(pointer_id)
  obj["pageX"] = @core.JsValue::NumV(page_x)
  obj["pageY"] = @core.JsValue::NumV(page_y)
  @core.JsValue::ObjV(obj)
}

///|
#cfg(target = "native")
fn make_wheel_event(
  client_x : Double,
  client_y : Double,
  delta_y : Double,
) -> @core.JsValue {
  let obj : Map[String, @core.JsValue] = Map([])
  obj["clientX"] = @core.JsValue::NumV(client_x)
  obj["clientY"] = @core.JsValue::NumV(client_y)
  obj["deltaY"] = @core.JsValue::NumV(delta_y)
  @core.JsValue::ObjV(obj)
}

///|
#cfg(target = "native")
let _dom_listeners : Array[(@core.JsValue, String, Listener)] = []

///|
#cfg(target = "native")
fn dom_add_event_listener_inner(
  target : @core.JsValue,
  type_ : String,
  listener : Listener,
) -> Unit {
  for (t, ty, f) in _dom_listeners {
    if t.strict_equal(target) && ty == type_ && physical_equal(f, listener) {
      return
    }
  }
  _dom_listeners.push((target, type_, listener))
}

///|
#cfg(target = "native")
fn dom_remove_event_listener_inner(
  target : @core.JsValue,
  type_ : String,
  listener : Listener,
) -> Unit {
  let mut i = 0
  while i < _dom_listeners.length() {
    let (t, ty, f) = _dom_listeners[i]
    if t.strict_equal(target) && ty == type_ && physical_equal(f, listener) {
      ignore(_dom_listeners.remove(i))
    } else {
      i += 1
    }
  }
}

///|
/// Dispatch a synthetic/host event to listeners registered on `target`.
#cfg(target = "native")
pub fn dom_dispatch_event(
  target : @core.JsValue,
  type_ : String,
  event : @core.JsValue,
) -> Unit {
  let handlers : Array[Listener] = []
  for (t, ty, f) in _dom_listeners {
    if t.strict_equal(target) && ty == type_ {
      handlers.push(f)
    }
  }
  for f in handlers {
    f(event)
  }
}

///|
#cfg(target = "native")
fn dom_add_event_listener(
  target : @core.JsValue,
  type_ : String,
  listener : Listener,
) -> Unit {
  dom_add_event_listener_inner(target, type_, listener)
}

///|
#cfg(target = "native")
fn dom_remove_event_listener(
  target : @core.JsValue,
  type_ : String,
  listener : Listener,
) -> Unit {
  dom_remove_event_listener_inner(target, type_, listener)
}

///|
#cfg(target = "native")
fn dom_add_event_listener_not_passive(
  target : @core.JsValue,
  type_ : String,
  listener : Listener,
) -> Unit {
  dom_add_event_listener_inner(target, type_, listener)
}

///|
#cfg(target = "native")
fn dom_add_event_listener_passive_capture(
  target : @core.JsValue,
  type_ : String,
  listener : Listener,
) -> Unit {
  dom_add_event_listener_inner(target, type_, listener)
}

///|
#cfg(target = "native")
fn dom_remove_event_listener_capture(
  target : @core.JsValue,
  type_ : String,
  listener : Listener,
) -> Unit {
  dom_remove_event_listener_inner(target, type_, listener)
}

///|
#cfg(target = "native")
fn dom_remove_event_listener_passive_capture(
  target : @core.JsValue,
  type_ : String,
  listener : Listener,
) -> Unit {
  dom_remove_event_listener_inner(target, type_, listener)
}

///|
#cfg(target = "native")
fn dom_owner_document(element : @core.JsValue) -> @core.JsValue {
  element.get("ownerDocument")
}

///|
#cfg(target = "native")
let _dom_window_obj : Ref[@core.JsValue?] = Ref(None)

///|
#cfg(target = "native")
fn dom_window() -> @core.JsValue {
  match _dom_window_obj.val {
    Some(w) => w
    None => {
      let obj : Map[String, @core.JsValue] = Map([])
      obj["document"] = dom_document()
      let wrapped = @core.JsValue::ObjV(obj)
      _dom_window_obj.val = Some(wrapped)
      wrapped
    }
  }
}

///|
#cfg(target = "native")
let _dom_document_obj : Ref[@core.JsValue?] = Ref(None)

///|
#cfg(target = "native")
fn dom_document() -> @core.JsValue {
  match _dom_document_obj.val {
    Some(d) => d
    None => {
      let obj : Map[String, @core.JsValue] = Map([])
      obj["pointerLockElement"] = @core.JsValue::Null
      let wrapped = @core.JsValue::ObjV(obj)
      _dom_document_obj.val = Some(wrapped)
      wrapped
    }
  }
}

///|
#cfg(target = "native")
fn dom_set_pointer_capture(
  element : @core.JsValue,
  pointer_id : Double,
) -> Unit {
  element.set("__capturedPointer", @core.JsValue::NumV(pointer_id))
}

///|
#cfg(target = "native")
fn dom_release_pointer_capture(
  element : @core.JsValue,
  _pointer_id : Double,
) -> Unit {
  element.set("__capturedPointer", @core.JsValue::Undefined)
}

///|
#cfg(target = "native")
fn dom_get_bounding_client_rect(element : @core.JsValue) -> @core.JsValue {
  let width = match element.get("width") {
    @core.JsValue::NumV(v) => v
    _ => 300.0
  }
  let height = match element.get("height") {
    @core.JsValue::NumV(v) => v
    _ => 150.0
  }
  let left = match element.get("left") {
    @core.JsValue::NumV(v) => v
    _ => 0.0
  }
  let top = match element.get("top") {
    @core.JsValue::NumV(v) => v
    _ => 0.0
  }
  let obj : Map[String, @core.JsValue] = Map([])
  obj["left"] = @core.JsValue::NumV(left)
  obj["top"] = @core.JsValue::NumV(top)
  obj["width"] = @core.JsValue::NumV(width)
  obj["height"] = @core.JsValue::NumV(height)
  obj["right"] = @core.JsValue::NumV(left + width)
  obj["bottom"] = @core.JsValue::NumV(top + height)
  @core.JsValue::ObjV(obj)
}

///|
#cfg(target = "native")
fn dom_set_style(
  element : @core.JsValue,
  key : String,
  value : String,
) -> Unit {
  let style = element.get("style")
  match style {
    @core.JsValue::ObjV(_) => style.set(key, @core.JsValue::StrV(value))
    _ => {
      let fresh : Map[String, @core.JsValue] = Map([])
      fresh[key] = @core.JsValue::StrV(value)
      element.set("style", @core.JsValue::ObjV(fresh))
    }
  }
}

///|
#cfg(target = "native")
fn dom_focus(element : @core.JsValue) -> Unit {
  element.set("__focused", @core.JsValue::BoolV(true))
}

///|
#cfg(target = "native")
fn dom_request_pointer_lock(
  element : @core.JsValue,
  _unadjusted_movement : Bool,
) -> Unit {
  element.set("__pointerLock", @core.JsValue::BoolV(true))
  dom_document().set("pointerLockElement", element)
}

///|
#cfg(target = "native")
fn dom_exit_pointer_lock(document : @core.JsValue) -> Unit {
  document.set("pointerLockElement", @core.JsValue::Null)
}

///|
#cfg(target = "native")
fn performance_now() -> Double {
  @core.performance_now()
}

///|
#cfg(target = "native")
let _raf_callbacks : Array[(Double, (Double) -> Unit)] = []

///|
#cfg(target = "native")
let _raf_next_id : Ref[Double] = Ref(1.0)

///|
/// Native rAF never fires on its own (host-driven rendering); callbacks
/// are registered and ids returned, but only fire if the host drives
/// them via `dom_dispatch_animation_frame` (documented divergence).
#cfg(target = "native")
fn window_request_animation_frame(callback : (Double) -> Unit) -> Double {
  let id = _raf_next_id.val
  _raf_next_id.val = id + 1.0
  _raf_callbacks.push((id, callback))
  id
}

///|
#cfg(target = "native")
fn dom_cancel_animation_frame_entry(id : Double) -> Unit {
  let mut i = 0
  while i < _raf_callbacks.length() {
    if _raf_callbacks[i].0 == id {
      ignore(_raf_callbacks.remove(i))
    } else {
      i += 1
    }
  }
}

///|
#cfg(target = "native")
fn window_cancel_animation_frame(id : Double) -> Unit {
  dom_cancel_animation_frame_entry(id)
}

///|
#cfg(target = "native")
fn global_cancel_animation_frame(id : Double) -> Unit {
  dom_cancel_animation_frame_entry(id)
}

///|
#cfg(target = "native")
let _clipboard_text : Ref[String] = Ref("")

///|
#cfg(target = "native")
fn clipboard_write_text(text : String) -> Unit {
  _clipboard_text.val = text
}

///|
#cfg(target = "native")
fn clipboard_read_text(callback : (String) -> Unit) -> Unit {
  callback(_clipboard_text.val)
}

///|
#cfg(target = "native")
fn orbit_default_keys() -> @core.JsValue {
  let obj : Map[String, @core.JsValue] = Map([])
  obj["LEFT"] = @core.JsValue::StrV("ArrowLeft")
  obj["UP"] = @core.JsValue::StrV("ArrowUp")
  obj["RIGHT"] = @core.JsValue::StrV("ArrowRight")
  obj["BOTTOM"] = @core.JsValue::StrV("ArrowDown")
  @core.JsValue::ObjV(obj)
}

///|
#cfg(target = "native")
fn trackball_default_keys() -> @core.JsValue {
  @core.JsValue::ArrV([
    @core.JsValue::StrV("KeyA"),
    @core.JsValue::StrV("KeyS"),
    @core.JsValue::StrV("KeyD"),
  ])
}

///|
#cfg(target = "native")
fn js_index(value : @core.JsValue, index : Int32) -> @core.JsValue {
  match value {
    @core.JsValue::ArrV(items) =>
      if index >= 0 && index < items.length() {
        items[index]
      } else {
        @core.JsValue::Undefined
      }
    @core.JsValue::ObjV(_) => value.get(index.to_string())
    _ => @core.JsValue::Undefined
  }
}

///|
#cfg(target = "native")
fn trackball_pointer_ids(
  first : @core.JsValue,
  second : @core.JsValue,
) -> String {
  njs_number_string(nnum(first.get("pointerId"))) + "," +
    njs_number_string(nnum(second.get("pointerId")))
}

///|
#cfg(target = "native")
fn arcball_matrix_json(elements : FixedArray[Double]) -> @core.JsValue {
  let obj : Map[String, @core.JsValue] = Map([])
  obj["elements"] =
    @core.JsValue::ArrV(Array::from_fixed_array(elements).map(v =>
      @core.JsValue::NumV(v)
    ))
  @core.JsValue::ObjV(obj)
}

///|
#cfg(target = "native")
fn arcball_vector_json(
  x : Double,
  y : Double,
  z : Double,
) -> @core.JsValue {
  let obj : Map[String, @core.JsValue] = Map([])
  obj["x"] = @core.JsValue::NumV(x)
  obj["y"] = @core.JsValue::NumV(y)
  obj["z"] = @core.JsValue::NumV(z)
  @core.JsValue::ObjV(obj)
}

///|
#cfg(target = "native")
fn arcball_state_json(
  far : Double,
  fov : Double,
  has_fov : Bool,
  matrix : @core.JsValue,
  near : Double,
  up : @core.JsValue,
  zoom : Double,
  gizmo_matrix : @core.JsValue,
  target : @core.JsValue,
) -> String {
  let state : Map[String, @core.JsValue] = Map([])
  state["cameraFar"] = @core.JsValue::NumV(far)
  if has_fov {
    state["cameraFov"] = @core.JsValue::NumV(fov)
  }
  state["cameraMatrix"] = matrix
  state["cameraNear"] = @core.JsValue::NumV(near)
  state["cameraUp"] = up
  state["cameraZoom"] = @core.JsValue::NumV(zoom)
  state["gizmoMatrix"] = gizmo_matrix
  state["target"] = target
  let wrapper : Map[String, @core.JsValue] = Map([])
  wrapper["arcballState"] = @core.JsValue::ObjV(state)
  @json.Json::stringify(@core.JsValue::ObjV(wrapper).to_json())
}
