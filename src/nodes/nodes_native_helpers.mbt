// Real native twins for the small JS-interop helpers the nodes package
// uses at runtime (math shims, JS object/array ops, WeakMap-over-graph,
// promise glue). Bodies mirror the JS externs they replace.

///|
#cfg(target = "native")
fn nkey_equal(a : @core.JsValue, b : @core.JsValue) -> Bool {
  if a.strict_equal(b) {
    return true
  }
  match (a, b) {
    (@core.JsValue::ObjV(ma), @core.JsValue::ObjV(mb)) => {
      for id_key in ["$oid", "$weakref", "$finreg", "$mid", "$tid"] {
        match (ma.get(id_key), mb.get(id_key)) {
          (Some(@core.JsValue::NumV(x)), Some(@core.JsValue::NumV(y))) =>
            if x == y {
              return true
            }
          _ => ()
        }
      }
      // `$tb` ids restart per type store; require matching `$tt` tags.
      match (ma.get("$tb"), mb.get("$tb")) {
        (Some(@core.JsValue::NumV(x)), Some(@core.JsValue::NumV(y))) =>
          if x == y {
            match (ma.get("$tt"), mb.get("$tt")) {
              (Some(@core.JsValue::StrV(ta)), Some(@core.JsValue::StrV(tb))) =>
                if ta == tb {
                  return true
                }
              (None, None) => return true
              _ => ()
            }
          }
        _ => ()
      }
      false
    }
    _ => false
  }
}

///|
#cfg(target = "native")
fn material_node_cos(x : Double) -> Double {
  @cmath.cos(x)
}

///|
#cfg(target = "native")
fn material_node_sin(x : Double) -> Double {
  @cmath.sin(x)
}

///|
#cfg(target = "native")
fn reference_js_get(
  object : @core.JsValue,
  key : String,
) -> @core.JsValue {
  match object {
    @core.JsValue::Null | @core.JsValue::Undefined =>
      @core.JsValue::Undefined
    _ => object.get(key)
  }
}

///|
#cfg(target = "native")
fn reference_js_type_of(value : @core.JsValue) -> String {
  match value {
    @core.JsValue::Null => "null"
    @core.JsValue::Undefined => "undefined"
    @core.JsValue::BoolV(_) => "boolean"
    @core.JsValue::NumV(_) => "number"
    @core.JsValue::StrV(_) => "string"
    @core.JsValue::ArrV(_) => "array"
    @core.JsValue::JsonFnV(_) | @core.JsValue::UnitFnV(_) => "function"
    _ => "object"
  }
}

///|
#cfg(target = "native")
fn reference_snake_case(key : String) -> String {
  let sb = StringBuilder()
  for c in key {
    if c >= 'A' && c <= 'Z' {
      sb.write_char('_')
      sb.write_char(Int::unsafe_to_char(c.to_int() - 'A'.to_int() + 'a'.to_int()))
    } else {
      sb.write_char(c)
    }
  }
  sb.to_string()
}

///|
#cfg(target = "native")
fn _texture_node_is_image_bitmap(_image : @core.JsValue) -> Bool {
  false
}

///|
#cfg(target = "native")
fn backend_new_weak_map() -> @core.JsValue {
  let obj : Map[String, @core.JsValue] = Map([])
  obj["__entries"] = @core.JsValue::ArrV([])
  @core.JsValue::ObjV(obj)
}

///|
#cfg(target = "native")
fn nweak_entries(map : @core.JsValue) -> Array[@core.JsValue] {
  match map.get("__entries") {
    @core.JsValue::ArrV(items) => items
    _ => []
  }
}

///|
#cfg(target = "native")
fn backend_weak_map_get(
  map : @core.JsValue,
  key : @core.JsValue,
) -> @core.JsValue {
  for entry in nweak_entries(map) {
    match entry {
      @core.JsValue::ArrV(pair) =>
        if pair.length() == 2 && nkey_equal(pair[0], key) {
          return pair[1]
        }
      _ => ()
    }
  }
  @core.JsValue::undefined()
}

///|
#cfg(target = "native")
fn backend_weak_map_set(
  map : @core.JsValue,
  key : @core.JsValue,
  value : @core.JsValue,
) -> Unit {
  let entries = nweak_entries(map)
  for i in 0..<entries.length() {
    match entries[i] {
      @core.JsValue::ArrV(pair) =>
        if pair.length() == 2 && nkey_equal(pair[0], key) {
          entries[i] = @core.JsValue::ArrV([key, value])
          return
        }
      _ => ()
    }
  }
  entries.push(@core.JsValue::ArrV([key, value]))
}

///|
#cfg(target = "native")
fn backend_nan() -> Double {
  (0.0 / 0.0)
}

///|
#cfg(target = "native")
fn chain_map_weak_map_new() -> ChainMapWeakMap {
  { handle: backend_new_weak_map(), }
}

///|
#cfg(target = "native")
fn chain_map_get(
  map : ChainMapWeakMap,
  key : @core.JsValue,
) -> @core.JsValue {
  backend_weak_map_get(map.handle, key)
}

///|
#cfg(target = "native")
fn chain_map_has(map : ChainMapWeakMap, key : @core.JsValue) -> Bool {
  !backend_weak_map_get(map.handle, key).is_undefined()
}

///|
#cfg(target = "native")
fn chain_map_set(
  map : ChainMapWeakMap,
  key : @core.JsValue,
  value : @core.JsValue,
) -> Unit {
  backend_weak_map_set(map.handle, key, value)
}

///|
#cfg(target = "native")
fn chain_map_delete(map : ChainMapWeakMap, key : @core.JsValue) -> Bool {
  let entries = nweak_entries(map.handle)
  let mut i = 0
  while i < entries.length() {
    match entries[i] {
      @core.JsValue::ArrV(pair) =>
        if pair.length() == 2 && nkey_equal(pair[0], key) {
          ignore(entries.remove(i))
          return true
        }
      _ => ()
    }
    i += 1
  }
  false
}

///|
#cfg(target = "native")
fn pmrem_math_log2(x : Double) -> Double {
  @cmath.log2(x)
}

///|
#cfg(target = "native")
fn pmrem_math_pow(x : Double, y : Double) -> Double {
  @cmath.pow(x, y)
}

///|
#cfg(target = "native")
fn pmrem_math_min(x : Double, y : Double) -> Double {
  if x != x || y != y {
    return (0.0 / 0.0)
  }
  if x < y { x } else { y }
}

///|
#cfg(target = "native")
fn pmrem_math_max(x : Double, y : Double) -> Double {
  if x != x || y != y {
    return (0.0 / 0.0)
  }
  if x > y { x } else { y }
}

///|
#cfg(target = "native")
fn pmrem_math_sqrt(x : Double) -> Double {
  x.sqrt()
}

///|
#cfg(target = "native")
fn info_math_round(x : Double) -> Double {
  (x + 0.5).floor()
}

///|
#cfg(target = "native")
fn render_object_js_compare(a : String, b : String) -> Int32 {
  let ac : Array[Char] = a.iter().collect()
  let bc : Array[Char] = b.iter().collect()
  let mut i = 0
  while i < ac.length() && i < bc.length() {
    if ac[i] != bc[i] {
      return if ac[i].to_int() < bc[i].to_int() { -1 } else { 1 }
    }
    i += 1
  }
  if ac.length() < bc.length() {
    -1
  } else if ac.length() > bc.length() {
    1
  } else {
    0
  }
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
fn render_object_js_string(x : Double) -> String {
  njs_number_string(x)
}

///|
#cfg(target = "native")
fn renderer_performance_now() -> Double {
  @core.performance_now()
}

///|
#cfg(target = "native")
fn renderer_shr(value : Double, shift : Int32) -> Double {
  (value.to_int() >> (shift & 31)).to_double()
}

///|
#cfg(target = "native")
fn renderer_shr_int(value : Int32, shift : Int32) -> Int32 {
  value >> (shift & 31)
}

///|
#cfg(target = "native")
fn renderer_math_max(a : Double, b : Double) -> Double {
  pmrem_math_max(a, b)
}

///|
#cfg(target = "native")
fn renderer_compile_yield(on_done : () -> Unit) -> Unit {
  on_done()
}

///|
#cfg(target = "native")
fn renderer_promise_all_fixed(
  promises : FixedArray[@core.JsValue],
  on_done : () -> Unit,
) -> Unit {
  let all = @loaders.promise_all_value(
    @core.JsValue::ArrV(Array::from_fixed_array(promises)),
  )
  @loaders.promise_then_value(all, _ => on_done(), None)
}

///|
#cfg(target = "native")
fn renderer_progress_event(
  loaded : Int32,
  total : Int32,
) -> @core.JsValue {
  let obj : Map[String, @core.JsValue] = Map([])
  obj["type"] = @core.JsValue::StrV("progress")
  obj["loaded"] = @core.JsValue::NumV(loaded.to_double())
  obj["total"] = @core.JsValue::NumV(total.to_double())
  obj["lengthComputable"] = @core.JsValue::BoolV(total != 0)
  @core.JsValue::ObjV(obj)
}

///|
#cfg(target = "native")
fn renderer_undefined() -> XRManager {
  let camera_l = xr_manager_eye_camera()
  let camera_r = xr_manager_eye_camera()
  {
    dispatcher: @core.EventDispatcher::new(),
    enabled: false,
    is_presenting: false,
    camera_auto_update: true,
    _renderer: None,
    _camera_l: camera_l,
    _camera_r: camera_r,
    _cameras: [camera_l, camera_r],
    _camera_xr: @core.ArrayCamera::new(),
    _current_depth_near: None,
    _current_depth_far: None,
    _controllers: [],
    _controller_input_sources: [],
    _xr_render_target: None,
    _layers: [],
    _session_uses_layers: false,
    _supports_gl_binding: false,
    _supports_webgpu_binding: false,
    _gl: None,
    _current_animation_context: None,
    _current_animation_loop: None,
    _current_pixel_ratio: None,
    _current_size: @math.Vector2::new(0.0, 0.0),
    _current_camera_settings: None,
    _on_session_event: fn(_) {},
    _on_session_end: fn(_) {},
    _on_input_sources_change: fn(_) {},
    _on_animation_frame: fn(_, _) {},
    _reference_space: None,
    _reference_space_type: "local-floor",
    _custom_reference_space: None,
    _framebuffer_scale_factor: 1.0,
    _foveation: 1.0,
    _session: None,
    _gl_base_layer: None,
    _gl_binding: None,
    _webgpu_binding: None,
    _gl_proj_layer: None,
    _xr_frame: None,
    _supports_layers: false,
    _use_multiview_if_possible: false,
    _use_multiview: false,
  }
}

///|
#cfg(target = "native")
fn renderer_js_try(
  f : () -> Unit,
  on_throw : (String) -> Bool,
) -> Unit {
  try {
    f()
  } catch {
    e =>
      if !on_throw("error") {
        abort("three renderer_js_try: thrown error")
      }
  }
}

///|
#cfg(target = "native")
fn renderer_device_lost_message(info : @core.JsValue) -> String {
  let api = match info.get("api") {
    @core.JsValue::StrV(s) => s
    _ => ""
  }
  let message = match info.get("message") {
    @core.JsValue::StrV(s) => s
    _ => ""
  }
  let mut text =
    "THREE.WebGPURenderer: " + api + " Device Lost:\n\nMessage: " + message
  match info.get("reason") {
    @core.JsValue::StrV(reason) if reason != "" =>
      text = text + "\nReason: " + reason
    _ => ()
  }
  text
}

///|
#cfg(target = "native")
fn renderer_error_message(info : @core.JsValue) -> String {
  let api = match info.get("api") {
    @core.JsValue::StrV(s) => s
    _ => ""
  }
  let type_name = match info.get("type") {
    @core.JsValue::StrV(s) => s
    _ => ""
  }
  let mut text = "WebGPURenderer: Uncaptured " + api + " " + type_name
  match info.get("message") {
    @core.JsValue::StrV(message) if message != "" =>
      text = text + ": " + message
    _ => ()
  }
  text
}

///|
#cfg(target = "native")
fn renderer_js_length(array : @core.JsValue) -> Int32 {
  match array {
    @core.JsValue::ArrV(items) => items.length()
    @core.JsValue::TaV(ta) => ta.len
    @core.JsValue::StrV(s) => s.iter().count()
    _ => 0
  }
}

///|
#cfg(target = "native")
fn renderer_js_index(array : @core.JsValue, i : Int32) -> @core.JsValue {
  match array {
    @core.JsValue::ArrV(items) => items[i]
    @core.JsValue::TaV(ta) => @core.JsValue::NumV(ta.get(i))
    _ => @core.JsValue::Undefined
  }
}

///|
#cfg(target = "native")
fn renderer_js_push(array : @core.JsValue, value : @core.JsValue) -> Unit {
  match array {
    @core.JsValue::ArrV(items) => items.push(value)
    _ => abort("three renderer_js_push: not an array")
  }
}

///|
#cfg(target = "native")
fn renderer_stub_canvas() -> @core.JsValue {
  let obj : Map[String, @core.JsValue] = Map([])
  obj["style"] = @core.JsValue::ObjV(Map([]))
  obj["width"] = @core.JsValue::NumV(300.0)
  obj["height"] = @core.JsValue::NumV(150.0)
  @core.JsValue::ObjV(obj)
}

///|
#cfg(target = "native")
fn js_array_clear(array : @core.JsValue) -> Unit {
  match array {
    @core.JsValue::ArrV(items) =>
      while items.length() > 0 {
        ignore(items.pop())
      }
    _ => ()
  }
}

///|
#cfg(target = "native")
fn textures_js_get(
  object : @core.JsValue,
  key : String,
) -> @core.JsValue {
  object.get(key)
}

///|
#cfg(target = "native")
fn textures_js_or_one(object : @core.JsValue, key : String) -> Int32 {
  match object.get(key) {
    @core.JsValue::NumV(v) if v != 0.0 => v.to_int()
    _ => 1
  }
}

///|
#cfg(target = "native")
fn textures_is_video_element(_image : @core.JsValue) -> Bool {
  false
}

///|
#cfg(target = "native")
fn textures_is_video_frame(_image : @core.JsValue) -> Bool {
  false
}

///|
#cfg(target = "native")
fn textures_has_key(object : @core.JsValue, key : String) -> Bool {
  match object {
    @core.JsValue::ObjV(m) => m.contains(key)
    _ => false
  }
}

///|
#cfg(target = "native")
fn textures_canvas_prepare(
  canvas : @core.JsValue,
  image : @core.JsValue,
) -> Unit {
  match canvas {
    @core.JsValue::ObjV(m) => {
      if !m.contains("layoutsubtree") {
        m["layoutsubtree"] = @core.JsValue::StrV("true")
      }
      m["__child"] = image
    }
    _ => ()
  }
  match image {
    @core.JsValue::ObjV(m) => m["parentNode"] = canvas
    _ => ()
  }
}

///|
#cfg(target = "native")
fn textures_canvas_on_paint(
  canvas : @core.JsValue,
  f : (@core.JsValue) -> Unit,
) -> Unit {
  match canvas {
    @core.JsValue::ObjV(m) =>
      m["__onpaint"] = @core.JsValue::UnitFnV(() => f(@core.JsValue::Undefined))
    _ => ()
  }
}

///|
#cfg(target = "native")
fn textures_includes(array : @core.JsValue, value : @core.JsValue) -> Bool {
  match array {
    @core.JsValue::ArrV(items) =>
      items.any(item => item.strict_equal(value))
    _ => false
  }
}

///|
#cfg(target = "native")
fn njs_truthy(value : @core.JsValue) -> Bool {
  match value {
    @core.JsValue::Undefined | @core.JsValue::Null => false
    @core.JsValue::BoolV(b) => b
    @core.JsValue::NumV(n) => n != 0.0 && n == n
    @core.JsValue::StrV(s) => s != ""
    _ => true
  }
}

///|
#cfg(target = "native")
fn textures_js_truthy(value : @core.JsValue) -> Bool {
  njs_truthy(value)
}

///|
#cfg(target = "native")
fn textures_math_log2(x : Double) -> Double {
  @cmath.log2(x)
}

///|
#cfg(target = "native")
fn uniforms_group_strict_equal(
  a : @core.JsValue,
  b : @core.JsValue,
) -> Bool {
  a.strict_equal(b)
}

///|
#cfg(target = "native")
fn uniforms_group_set_value(
  array : @core.TypedArray,
  index : Int32,
  value : @core.JsValue,
) -> Unit {
  match value {
    @core.JsValue::NumV(v) => array.set(index, v)
    @core.JsValue::BoolV(true) => array.set(index, 1.0)
    @core.JsValue::BoolV(false) => array.set(index, 0.0)
    @core.JsValue::StrV(s) => array.set(index, node_utils_js_number(s))
    @core.JsValue::Undefined | @core.JsValue::Null => array.set(index, 0.0)
    _ => abort("three uniforms_group_set_value: non-numeric (" + value.kind_name() + ")")
  }
}

///|
#cfg(target = "native")
fn node_frame_performance_now() -> Double {
  @core.performance_now()
}

///|
#cfg(target = "native")
fn js_xor(a : Double, b : Double) -> Double {
  let ai = ((a.trunc().to_int64() & 0xFFFFFFFFL).to_int() : Int32)
  let bi = ((b.trunc().to_int64() & 0xFFFFFFFFL).to_int() : Int32)
  (ai ^ bi).to_double()
}

///|
#cfg(target = "native")
fn js_and(a : Double, b : Double) -> Double {
  let ai = ((a.trunc().to_int64() & 0xFFFFFFFFL).to_int() : Int32)
  let bi = ((b.trunc().to_int64() & 0xFFFFFFFFL).to_int() : Int32)
  (ai & bi).to_double()
}

///|
#cfg(target = "native")
fn js_ushr(a : Double, b : Int32) -> Double {
  let au = a.trunc().to_int64() & 0xFFFFFFFFL
  (au >> (b & 31)).to_double()
}

///|
#cfg(target = "native")
fn js_imul(a : Double, b : Double) -> Double {
  let r = a.to_int64() * b.to_int64()
  let truncated =
    ((r & 0xFFFFFFFFL).to_int() : Int32)
  truncated.to_double()
}

///|
#cfg(target = "native")
fn js_truthy(value : @core.JsValue) -> Bool {
  njs_truthy(value)
}

///|
#cfg(target = "native")
fn const_node_trunc(x : Double) -> Double {
  x.trunc()
}

///|
#cfg(target = "native")
fn const_node_js_is_true(value : @core.JsValue) -> Bool {
  match value {
    @core.JsValue::BoolV(true) => true
    _ => false
  }
}

///|
#cfg(target = "native")
fn input_node_js_is_array(value : @core.JsValue) -> Bool {
  match value {
    @core.JsValue::ArrV(_) => true
    _ => false
  }
}

///|
#cfg(target = "native")
fn input_node_js_type_of(value : @core.JsValue) -> String {
  match value {
    @core.JsValue::Null => "null"
    _ => reference_js_type_of(value)
  }
}

///|
#cfg(target = "native")
fn js_new_array() -> @core.JsValue {
  @core.JsValue::ArrV([])
}

///|
#cfg(target = "native")
fn js_set_index(
  array : @core.JsValue,
  index : Int32,
  value : @core.JsValue,
) -> Unit {
  match array {
    @core.JsValue::ArrV(items) => {
      while items.length() <= index {
        items.push(@core.JsValue::Undefined)
      }
      items[index] = value
    }
    @core.JsValue::ObjV(m) => m[index.to_string()] = value
    _ => abort("three js_set_index: not an array or object")
  }
}

///|
#cfg(target = "native")
fn js_is_string(value : @core.JsValue) -> Bool {
  match value {
    @core.JsValue::StrV(_) => true
    _ => false
  }
}

///|
#cfg(target = "native")
fn js_delete(object : @core.JsValue, key : String) -> Unit {
  match object {
    @core.JsValue::ObjV(m) => ignore(m.remove(key))
    _ => ()
  }
}

///|
#cfg(target = "native")
fn js_length(array : @core.JsValue) -> Int32 {
  renderer_js_length(array)
}

///|
#cfg(target = "native")
fn js_extract_from_cache(cache : @core.JsValue) -> @core.JsValue {
  let values : Array[@core.JsValue] = []
  match cache {
    @core.JsValue::ObjV(m) => {
      for _, data in m {
        match data {
          @core.JsValue::ObjV(dm) => ignore(dm.remove("metadata"))
          _ => ()
        }
        values.push(data)
      }
    }
    _ => ()
  }
  @core.JsValue::ArrV(values)
}

///|
#cfg(target = "native")
fn nvalue_number_string(value : @core.JsValue) -> String {
  match value {
    @core.JsValue::NumV(n) => njs_number_string(n)
    @core.JsValue::StrV(s) => s
    _ => ""
  }
}

///|
#cfg(target = "native")
fn _node_builder_to_float(value : @core.JsValue) -> String {
  let text = nvalue_number_string(value)
  if text.contains("e") {
    // JS: String(value).replace(/\+/g, '')
    let sb = StringBuilder()
    for c in text {
      if c != '+' {
        sb.write_char(c)
      }
    }
    sb.to_string()
  } else {
    match value {
      @core.JsValue::NumV(n) =>
        if n % 1.0 != 0.0 {
          njs_number_string(n)
        } else {
          njs_number_string(n) + ".0"
        }
      _ => text
    }
  }
}

///|
#cfg(target = "native")
fn _node_builder_trunc_string(value : @core.JsValue) -> String {
  match value {
    @core.JsValue::NumV(n) => n.trunc().to_int64().to_string()
    _ => "NaN"
  }
}

///|
#cfg(target = "native")
fn _node_builder_uint_string(value : @core.JsValue) -> String {
  match value {
    @core.JsValue::NumV(n) if n >= 0.0 =>
      n.trunc().to_int64().to_string() + "u"
    _ => "0u"
  }
}

///|
#cfg(target = "native")
fn _node_builder_truthy(value : @core.JsValue) -> Bool {
  njs_truthy(value)
}

///|
#cfg(target = "native")
fn _node_builder_trunc(value : @core.JsValue) -> Double {
  match value {
    @core.JsValue::NumV(n) => n.trunc()
    @core.JsValue::BoolV(true) => 1.0
    @core.JsValue::BoolV(false) => 0.0
    @core.JsValue::StrV(s) => {
      let text = s.trim().to_string()
      let mut value = 0.0
      let mut sign = 1.0
      let cs : Array[Char] = text.iter().collect()
      let mut idx = 0
      if idx < cs.length() && cs[idx] == '-' {
        sign = -1.0
        idx += 1
      }
      let mut any_digit = false
      while idx < cs.length() && cs[idx] >= '0' && cs[idx] <= '9' {
        value = value * 10.0 + (cs[idx].to_int() - '0'.to_int()).to_double()
        any_digit = true
        idx += 1
      }
      if idx < cs.length() && cs[idx] == '.' {
        idx += 1
        let mut scale = 0.1
        while idx < cs.length() && cs[idx] >= '0' && cs[idx] <= '9' {
          value = value + (cs[idx].to_int() - '0'.to_int()).to_double() * scale
          scale = scale / 10.0
          any_digit = true
          idx += 1
        }
      }
      if any_digit { (sign * value).trunc() } else { 0.0 / 0.0 }
    }
    _ => 0.0 / 0.0
  }
}

///|
#cfg(target = "native")
fn _node_builder_regex_test(source : String, value : String) -> Bool {
  let tokens = rx_parse(source)
  let text : Array[Char] = value.iter().collect()
  let mut result = false
  for start in 0..=text.length() {
    if rx_go(tokens, 0, text, start) {
      result = true
      break
    }
  }
  result
}

///|
enum RxToken {
  RxLit(Char)
  RxDigit
  RxClass(Array[(Char, Char)])
  RxGroup(Array[Array[RxToken]])
  RxOpt(Array[RxToken])
  RxStar(Array[RxToken], Bool)
}

///|
fn rx_parse(source : String) -> Array[RxToken] {
  let pat : Array[Char] = source.iter().collect()
  let alts = rx_split_alts(pat, 0, pat.length()).map(seg => {
    let (seq, _) = rx_parse_seq(
      rx_slice(pat, seg.0, seg.1),
      0,
      true,
    )
    seq
  })
  match alts {
    [only] => only
    many => [RxToken::RxGroup(many)]
  }
}

///|
fn rx_split_alts(
  pat : Array[Char],
  start : Int32,
  end : Int32,
) -> Array[(Int32, Int32)] {
  let parts : Array[(Int32, Int32)] = []
  let mut depth = 0
  let mut seg_start = start
  let mut i = start
  while i < end {
    match pat[i] {
      '(' => depth += 1
      ')' => depth -= 1
      '|' if depth == 0 => {
        parts.push((seg_start, i))
        seg_start = i + 1
      }
      _ => ()
    }
    i += 1
  }
  parts.push((seg_start, end))
  parts
}

///|
fn rx_parse_seq(
  pat : Array[Char],
  start : Int32,
  in_group : Bool,
) -> (Array[RxToken], Int32) {
  let tokens : Array[RxToken] = []
  let mut i = start
  while i < pat.length() {
    match pat[i] {
      ')' if in_group => return (tokens, i + 1)
      '(' => {
        // find matching close
        let mut depth = 1
        let mut j = i + 1
        while j < pat.length() && depth > 0 {
          if pat[j] == '(' {
            depth += 1
          } else if pat[j] == ')' {
            depth -= 1
          }
          j += 1
        }
        let inner_end = j - 1
        let alts = rx_split_alts(pat, i + 1, inner_end).map(seg => {
          let (seq, _) = rx_parse_seq(
            rx_slice(pat, seg.0, seg.1),
            0,
            true,
          )
          seq
        })
        tokens.push(RxToken::RxGroup(alts))
        i = j
      }
      '\\' if i + 1 < pat.length() && pat[i + 1] == 'd' => {
        tokens.push(RxToken::RxDigit)
        i += 2
      }
      '[' => {
        let mut j = i + 1
        let ranges : Array[(Char, Char)] = []
        while j < pat.length() && pat[j] != ']' {
          if j + 2 < pat.length() && pat[j + 1] == '-' && pat[j + 2] != ']' {
            ranges.push((pat[j], pat[j + 2]))
            j += 3
          } else {
            ranges.push((pat[j], pat[j]))
            j += 1
          }
        }
        tokens.push(RxToken::RxClass(ranges))
        i = j + 1
      }
      c => {
        tokens.push(RxToken::RxLit(c))
        i += 1
      }
    }
    if tokens.length() > 0 && i < pat.length() {
      match pat[i] {
        '?' => {
          let atom = tokens[tokens.length() - 1]
          ignore(tokens.pop())
          tokens.push(RxToken::RxOpt([atom]))
          i += 1
        }
        '*' => {
          let atom = tokens[tokens.length() - 1]
          ignore(tokens.pop())
          tokens.push(RxToken::RxStar([atom], false))
          i += 1
        }
        '+' => {
          let atom = tokens[tokens.length() - 1]
          ignore(tokens.pop())
          tokens.push(RxToken::RxStar([atom], true))
          i += 1
        }
        _ => ()
      }
    }
  }
  (tokens, i)
}

///|
fn rx_slice(
  pat : Array[Char],
  start : Int32,
  end : Int32,
) -> Array[Char] {
  let out : Array[Char] = []
  let mut i = start
  while i < end && i < pat.length() {
    out.push(pat[i])
    i += 1
  }
  out
}

///|
fn rx_go(
  tokens : Array[RxToken],
  index : Int32,
  text : Array[Char],
  ti : Int32,
) -> Bool {
  rx_ends(tokens, index, text, ti).length() > 0
}

///|
fn rx_ends(
  tokens : Array[RxToken],
  index : Int32,
  text : Array[Char],
  ti : Int32,
) -> Array[Int32] {
  if index >= tokens.length() {
    return [ti]
  }
  match tokens[index] {
    RxToken::RxLit(c) =>
      if ti < text.length() && text[ti] == c {
        rx_ends(tokens, index + 1, text, ti + 1)
      } else {
        []
      }
    RxToken::RxDigit =>
      if ti < text.length() && text[ti] >= '0' && text[ti] <= '9' {
        rx_ends(tokens, index + 1, text, ti + 1)
      } else {
        []
      }
    RxToken::RxClass(ranges) => {
      if ti >= text.length() {
        return []
      }
      let c = text[ti]
      let mut hit = false
      for (lo, hi) in ranges {
        if c >= lo && c <= hi {
          hit = true
        }
      }
      if hit {
        rx_ends(tokens, index + 1, text, ti + 1)
      } else {
        []
      }
    }
    RxToken::RxGroup(alts) => {
      let results : Array[Int32] = []
      for alt in alts {
        let combined : Array[RxToken] = []
        for t in alt {
          combined.push(t)
        }
        for k in (index + 1)..<tokens.length() {
          combined.push(tokens[k])
        }
        for e in rx_ends(combined, 0, text, ti) {
          results.push(e)
        }
      }
      results
    }
    RxToken::RxOpt(inner) => {
      let combined : Array[RxToken] = []
      for t in inner {
        combined.push(t)
      }
      for k in (index + 1)..<tokens.length() {
        combined.push(tokens[k])
      }
      let results = rx_ends(combined, 0, text, ti)
      for e in rx_ends(tokens, index + 1, text, ti) {
        results.push(e)
      }
      results
    }
    RxToken::RxStar(inner, require_one) => {
      let results : Array[Int32] = []
      if !require_one {
        for e in rx_ends(tokens, index + 1, text, ti) {
          results.push(e)
        }
      }
      for e in rx_ends(inner, 0, text, ti) {
        if e > ti {
          for e2 in rx_ends(tokens, index, text, e) {
            results.push(e2)
          }
        }
      }
      results
    }
  }
}

///|
#cfg(target = "native")
fn _node_builder_vec_num(type_ : String) -> Int32 {
  let cs : Array[Char] = type_.iter().collect()
  for i in 0..<cs.length() {
    if cs[i] == 'v' && i + 3 < cs.length() && cs[i + 1] == 'e' &&
      cs[i + 2] == 'c' && cs[i + 3] >= '2' && cs[i + 3] <= '4' {
      return cs[i + 3].to_int() - '0'.to_int()
    }
  }
  -1
}

///|
#cfg(target = "native")
fn _node_builder_component_type_of(type_ : String) -> String {
  let cs : Array[Char] = type_.iter().collect()
  let mut found = -1
  for i in 0..<cs.length() {
    if (cs[i] == 'v' || cs[i] == 'm') && i + 3 < cs.length() &&
      (cs[i] == 'v' && cs[i + 1] == 'e' || cs[i] == 'm' && cs[i + 1] == 'a') &&
      cs[i + 3] >= '2' && cs[i + 3] <= '4' {
      found = i
      break
    }
  }
  if found < 0 {
    return ""
  }
  let prefix = if found > 0 { cs[found - 1] } else { ' ' }
  match prefix {
    'b' => "bool"
    'i' => "int"
    'u' => "uint"
    _ => "float"
  }
}

///|
#cfg(target = "native")
fn _node_builder_replace(
  s : String,
  a : String,
  b : String,
) -> String {
  if a == "" {
    return b + s
  }
  let sc : Array[Char] = s.iter().collect()
  let ac : Array[Char] = a.iter().collect()
  let sb = StringBuilder()
  let mut i = 0
  let mut replaced = false
  while i < sc.length() {
    if !replaced && i + ac.length() <= sc.length() {
      let mut ok = true
      let mut j = 0
      while j < ac.length() {
        if sc[i + j] != ac[j] {
          ok = false
          break
        }
        j += 1
      }
      if ok {
        sb.write_string(b)
        i += ac.length()
        replaced = true
        continue
      }
    }
    sb.write_char(sc[i])
    i += 1
  }
  sb.to_string()
}

///|
#cfg(target = "native")
fn _node_builder_ends_with_semicolon(code : String) -> Bool {
  let trimmed = code.trim_end()
  trimmed.ends_with(";")
}

///|
#cfg(target = "native")
fn njoin_js_plus(a : @core.JsValue, b : @core.JsValue) -> @core.JsValue {
  match (a, b) {
    (@core.JsValue::NumV(x), @core.JsValue::NumV(y)) =>
      @core.JsValue::NumV(x + y)
    _ => {
      let text_of : (@core.JsValue) -> String = v =>
        match v {
          @core.JsValue::Null => "null"
          @core.JsValue::Undefined => "undefined"
          @core.JsValue::BoolV(true) => "true"
          @core.JsValue::BoolV(false) => "false"
          @core.JsValue::NumV(n) => njs_number_string(n)
          @core.JsValue::StrV(s) => s
          _ => "[object Object]"
        }
      @core.JsValue::StrV(text_of(a) + text_of(b))
    }
  }
}

///|
#cfg(target = "native")
fn _node_builder_js_concat3(
  a : @core.JsValue,
  b : @core.JsValue,
  c : @core.JsValue,
) -> String {
  match njoin_js_plus(njoin_js_plus(a, b), c) {
    @core.JsValue::StrV(s) => s
    @core.JsValue::NumV(n) => njs_number_string(n)
    _ => ""
  }
}

///|
#cfg(target = "native")
fn _node_builder_yield_to_main(callback : () -> Unit) -> Unit {
  callback()
}

///|
#cfg(target = "native")
fn node_library_assign_fields_fixed(
  target : @core.Material,
  source : @core.Material,
  _skip : FixedArray[String],
) -> Unit {
  // The JS original copies defined keys minus the skip list (which
  // includes "lights"), preserving the node material's own `lights`
  // flag; `Material.copy` would clobber it with the source's None and
  // silently disable lighting. Save/restore it (and env_map, the other
  // field whose absence on the source is meaningful).
  let saved_lights = target.lights
  let saved_env_map = target.env_map
  ignore(target.copy(source))
  match source.lights {
    Some(_) => ()
    None => target.lights = saved_lights
  }
  match source.env_map {
    Some(_) => ()
    None => target.env_map = saved_env_map
  }
  ignore(_skip)
}

///|
#cfg(target = "native")
fn node_utils_regex_test(pattern : String, value : String) -> Bool {
  _node_builder_regex_test(pattern, value)
}

///|
#cfg(target = "native")
fn node_utils_js_truthy(value : @core.JsValue) -> Bool {
  njs_truthy(value)
}

///|
#cfg(target = "native")
fn node_utils_js_value_type(value : @core.JsValue) -> @core.JsValue {
  let flag : (String) -> Bool = key =>
    match value.get(key) {
      @core.JsValue::BoolV(true) => true
      _ => false
    }
  if value.is_null() || value.is_undefined() {
    return @core.JsValue::Null
  }
  if flag("isNode") {
    return @core.JsValue::StrV("node")
  }
  match value {
    @core.JsValue::NumV(_) => @core.JsValue::StrV("float")
    @core.JsValue::BoolV(_) => @core.JsValue::StrV("bool")
    @core.JsValue::StrV(_) => @core.JsValue::StrV("string")
    @core.JsValue::JsonFnV(_) => @core.JsValue::StrV("shader")
    @core.JsValue::UnitFnV(_) => @core.JsValue::StrV("shader")
    @core.JsValue::TaV(_) => @core.JsValue::StrV("ArrayBuffer")
    @core.JsValue::ObjV(_) => {
      if flag("isVector2") {
        @core.JsValue::StrV("vec2")
      } else if flag("isVector3") {
        @core.JsValue::StrV("vec3")
      } else if flag("isVector4") {
        @core.JsValue::StrV("vec4")
      } else if flag("isMatrix2") {
        @core.JsValue::StrV("mat2")
      } else if flag("isMatrix3") {
        @core.JsValue::StrV("mat3")
      } else if flag("isMatrix4") {
        @core.JsValue::StrV("mat4")
      } else if flag("isColor") {
        @core.JsValue::StrV("color")
      } else {
        @core.JsValue::Null
      }
    }
    _ => @core.JsValue::Null
  }
}

///|
#cfg(target = "native")
fn node_utils_js_is_plain_object(value : @core.JsValue) -> Bool {
  match value {
    @core.JsValue::ObjV(_) => true
    _ => false
  }
}

///|
#cfg(target = "native")
fn node_utils_js_nullish(value : @core.JsValue) -> Bool {
  match value {
    @core.JsValue::Undefined | @core.JsValue::Null => true
    _ => false
  }
}

///|
#cfg(target = "native")
fn node_utils_js_number(value : String) -> Double {
  let cs : Array[Char] = value.iter().collect()
  let mut i = 0
  while i < cs.length() && (cs[i] == ' ' || cs[i] == '\t' || cs[i] == '\n') {
    i += 1
  }
  if i >= cs.length() {
    return 0.0
  }
  let mut sign = 1.0
  if cs[i] == '-' {
    sign = -1.0
    i += 1
  } else if cs[i] == '+' {
    i += 1
  }
  let mut result = 0.0
  let mut any = false
  while i < cs.length() && cs[i] >= '0' && cs[i] <= '9' {
    result = result * 10.0 + (cs[i].to_int() - '0'.to_int()).to_double()
    any = true
    i += 1
  }
  if !any {
    return 0.0 / 0.0
  }
  if i < cs.length() && cs[i] == '.' {
    i += 1
    let mut scale = 0.1
    while i < cs.length() && cs[i] >= '0' && cs[i] <= '9' {
      result = result + (cs[i].to_int() - '0'.to_int()).to_double() * scale
      scale = scale / 10.0
      i += 1
    }
  }
  if i < cs.length() && (cs[i] == 'e' || cs[i] == 'E') {
    i += 1
    let mut exp_sign = 1.0
    if i < cs.length() && cs[i] == '-' {
      exp_sign = -1.0
      i += 1
    } else if i < cs.length() && cs[i] == '+' {
      i += 1
    }
    let mut exp_value = 0.0
    while i < cs.length() && cs[i] >= '0' && cs[i] <= '9' {
      exp_value = exp_value * 10.0 + (cs[i].to_int() - '0'.to_int()).to_double()
      i += 1
    }
    result = result * @cmath.pow(10.0, exp_sign * exp_value)
  }
  sign * result
}

///|
#cfg(target = "native")
fn node_utils_hex(value : Double) -> Int32 {
  value.floor().to_int()
}

///|
#cfg(target = "native")
fn node_utils_nan() -> Double {
  0.0 / 0.0
}

///|
#cfg(target = "native")
fn nbase64_encode(bytes : Bytes) -> String {
  let alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
  let chars : Array[Char] = alphabet.iter().collect()
  let sb = StringBuilder()
  let mut i = 0
  while i < bytes.length() {
    let b0 = bytes[i].to_int()
    let b1 = if i + 1 < bytes.length() { bytes[i + 1].to_int() } else { 0 }
    let b2 = if i + 2 < bytes.length() { bytes[i + 2].to_int() } else { 0 }
    sb.write_char(chars[b0 >> 2])
    sb.write_char(chars[((b0 & 3) << 4) | (b1 >> 4)])
    if i + 1 < bytes.length() {
      sb.write_char(chars[((b1 & 15) << 2) | (b2 >> 6)])
    } else {
      sb.write_char('=')
    }
    if i + 2 < bytes.length() {
      sb.write_char(chars[b2 & 63])
    } else {
      sb.write_char('=')
    }
    i += 3
  }
  sb.to_string()
}

///|
#cfg(target = "native")
fn nbase64_decode(text : String) -> Bytes {
  let chars : Array[Char] = text.iter().collect()
  let value_of : (Char) -> Int32 = c =>
    if c >= 'A' && c <= 'Z' {
      c.to_int() - 'A'.to_int()
    } else if c >= 'a' && c <= 'z' {
      c.to_int() - 'a'.to_int() + 26
    } else if c >= '0' && c <= '9' {
      c.to_int() - '0'.to_int() + 52
    } else if c == '+' {
      62
    } else if c == '/' {
      63
    } else {
      -1
    }
  let out : Array[Byte] = []
  let mut i = 0
  while i + 3 < chars.length() {
    let v0 = value_of(chars[i])
    let v1 = value_of(chars[i + 1])
    let v2 = value_of(chars[i + 2])
    let v3 = value_of(chars[i + 3])
    if v0 < 0 || v1 < 0 {
      break
    }
    out.push(((v0 << 2) | (v1 >> 4)).to_byte())
    if chars[i + 2] != '=' && v2 >= 0 {
      out.push((((v1 & 15) << 4) | (v2 >> 2)).to_byte())
    }
    if chars[i + 3] != '=' && v2 >= 0 && v3 >= 0 {
      out.push((((v2 & 3) << 6) | v3).to_byte())
    }
    i += 4
  }
  Bytes::from_array(out)
}

///|
#cfg(target = "native")
fn node_utils_array_buffer_to_base64(buffer : @core.JsValue) -> String {
  let bytes = match buffer {
    @core.JsValue::TaV(ta) => {
      let out : Array[Byte] = []
      match ta.kind() {
        @math.Float32Array => {
          for v in ta.to_array() {
            let bits = Float::from_double(v).reinterpret_as_uint()
            out.push((bits & 0xFFU).to_byte())
            out.push(((bits >> 8) & 0xFFU).to_byte())
            out.push(((bits >> 16) & 0xFFU).to_byte())
            out.push(((bits >> 24) & 0xFFU).to_byte())
          }
        }
        @math.Uint32Array | @math.Int32Array => {
          for v in ta.to_array() {
            let bits = v.to_int().to_uint()
            out.push((bits & 0xFFU).to_byte())
            out.push(((bits >> 8) & 0xFFU).to_byte())
            out.push(((bits >> 16) & 0xFFU).to_byte())
            out.push(((bits >> 24) & 0xFFU).to_byte())
          }
        }
        @math.Uint16Array | @math.Int16Array => {
          for i in 0..<ta.len {
            let bits = ta.get_int(i).to_uint()
            out.push((bits & 0xFFU).to_byte())
            out.push(((bits >> 8) & 0xFFU).to_byte())
          }
        }
        _ => {
          for i in 0..<ta.len {
            out.push(ta.get_int(i).to_byte())
          }
        }
      }
      Bytes::from_array(out)
    }
    @core.JsValue::ArrV(items) => {
      let out : Array[Byte] = []
      for item in items {
        match item {
          @core.JsValue::NumV(v) => out.push(v.to_int().to_byte())
          _ => abort("three node_utils_array_buffer_to_base64: non-numeric element")
        }
      }
      Bytes::from_array(out)
    }
    _ => abort("three node_utils_array_buffer_to_base64: unsupported buffer value")
  }
  nbase64_encode(bytes)
}

///|
#cfg(target = "native")
fn node_utils_base64_to_array_buffer(
  base64 : String,
) -> @core.ArrayBuffer {
  let bytes = nbase64_decode(base64)
  let values = bytes.iter().map(b => b.to_double()).collect()
  @core.TypedArray::uint8(values).buffer()
}

///|
#cfg(target = "native")
fn node_material_js_string(x : Double) -> String {
  njs_number_string(x)
}

///|
#cfg(target = "native")
fn node_material_json_parse(text : String) -> @core.JsValue {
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
fn node_material_js_keys(value : @core.JsValue) -> FixedArray[String] {
  let keys : Array[String] = []
  match value {
    @core.JsValue::ObjV(m) => {
      for k, _ in m {
        keys.push(k)
      }
    }
    _ => ()
  }
  FixedArray::from_array(keys)
}

///|
#cfg(target = "native")
fn node_material_js_type_of(value : @core.JsValue) -> String {
  match value {
    @core.JsValue::Null => "null"
    @core.JsValue::Undefined => "undefined"
    @core.JsValue::BoolV(_) => "boolean"
    @core.JsValue::NumV(_) => "number"
    @core.JsValue::StrV(_) => "string"
    @core.JsValue::ArrV(_) => "array"
    @core.JsValue::JsonFnV(_) => "function"
    @core.JsValue::UnitFnV(_) => "function"
    _ => "object"
  }
}

///|
#cfg(target = "native")
fn node_material_instance_copy_properties(
  target : @core.Material,
  source : @core.Material,
) -> Unit {
  // JS copies own keys minus identity fields; preserve `lights` exactly
  // like node_library_assign_fields_fixed (see there).
  let saved_lights = target.lights
  let saved_env_map = target.env_map
  ignore(target.copy(source))
  match source.lights {
    Some(_) => ()
    None => target.lights = saved_lights
  }
  match source.env_map {
    Some(_) => ()
    None => target.env_map = saved_env_map
  }
}

///|
#cfg(target = "native")
fn node_material_instance_clone_user_data(
  user_data : @core.JsValue,
) -> @core.JsValue {
  match user_data {
    @core.JsValue::ObjV(m) => {
      let copy : Map[String, @core.JsValue] = Map([])
      for k, v in m {
        copy[k] = v
      }
      @core.JsValue::ObjV(copy)
    }
    _ => user_data
  }
}

///|
#cfg(target = "native")
fn tsl_core_js_is_primitive(value : @core.JsValue) -> Bool {
  match value {
    @core.JsValue::Null => false
    @core.JsValue::Undefined => true
    @core.JsValue::BoolV(_) => true
    @core.JsValue::NumV(_) => true
    @core.JsValue::StrV(_) => true
    _ => false
  }
}

///|
#cfg(target = "native")
fn utils_debug_node_untab(code : String) -> String {
  let sb = StringBuilder()
  let mut at_line_start = true
  for c in code {
    if at_line_start && c == '\t' {
      at_line_start = false
      continue
    }
    sb.write_char(c)
    at_line_start = c == '\n'
  }
  sb.to_string()
}

///|
#cfg(target = "native")
fn loop_node_js_number(value : String) -> Double {
  node_utils_js_number(value)
}

///|
#cfg(target = "native")
fn loop_node_strip_update(code : String) -> String {
  let sb = StringBuilder()
  for c in code {
    if c != '\t' && c != ';' {
      sb.write_char(c)
    }
  }
  sb.to_string()
}

///|
#cfg(target = "native")
fn utils_max_mip_level(
  images : @core.JsValue,
  image : @core.JsValue,
) -> @core.JsValue {
  let resolved = match images {
    @core.JsValue::ArrV(items) if items.length() > 0 => {
      let first = items[0]
      match first.get("image") {
        @core.JsValue::Undefined | @core.JsValue::Null => first
        inner => inner
      }
    }
    _ => image
  }
  match resolved.get("width") {
    @core.JsValue::NumV(w) => {
      let h = match resolved.get("height") {
        @core.JsValue::NumV(v) => v
        _ => w
      }
      let m = if w > h { w } else { h }
      @core.JsValue::NumV(@cmath.log2(m))
    }
    _ => @core.JsValue::Undefined
  }
}

///|
#cfg(target = "native")
fn reflector_math_sign(x : Double) -> Double {
  if x != x {
    return 0.0 / 0.0
  }
  if x > 0.0 {
    1.0
  } else if x < 0.0 {
    -1.0
  } else {
    x
  }
}

///|
#cfg(target = "native")
fn reflector_math_round(x : Double) -> Double {
  (x + 0.5).floor()
}

///|
#cfg(target = "native")
fn rtt_node_math_floor(x : Double) -> Double {
  x.floor()
}

///|
#cfg(target = "native")
fn packed4x8_integer_node_native() -> Bool {
  false
}

///|
#cfg(target = "native")
fn shadow_node_js_and(a : Double, b : Double) -> Double {
  let ai = ((a.trunc().to_int64() & 0xFFFFFFFFL).to_int() : Int32)
  let bi = ((b.trunc().to_int64() & 0xFFFFFFFFL).to_int() : Int32)
  (ai & bi).to_double()
}
