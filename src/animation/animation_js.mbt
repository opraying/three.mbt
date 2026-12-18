// JS helpers shared by the files of this package. Keyframe tracks keep their times and
// values in real typed arrays (`@core.TypedArray`), as upstream does, so that writes
// round to Float32. Interpolants take `Array[Double]`; their views must retain the
// typed backing storage and use MoonBit's array header (`buf`, `len`).

///|
#cfg(target="js")
priv struct AnimationTypedArrayView {
  buf : @core.TypedArray
  len : Int32
}

///|
#cfg(target="js")
fn animation_typed_array_view(view : AnimationTypedArrayView) -> Array[Double] = "%identity"

///|
/// Views a typed array as an `Array[Double]`, sharing its storage. Only indexing and
/// `length()` are valid on the result.
#cfg(target="js")
fn typed_as_array(array : @core.TypedArray) -> Array[Double] {
  animation_typed_array_view({ buf: array, len: array.length(), })
}

///|
#cfg(target="native")
fn typed_as_array(array : @core.TypedArray) -> Array[Double] {
  // Native arrays cannot alias typed-array storage; the
  // animation paths only read through views and write through
  // caller-provided result buffers, so a snapshot copy matches
  // observable behavior for those uses.
  array.to_array()
}

///|
/// `new Float32Array( size )` viewed as an `Array[Double]`.
fn float32_buffer(size : Int32) -> Array[Double] {
  typed_as_array(@core.TypedArray::float32(size))
}

///|
/// `array.constructor === Float32Array ? array : new Float32Array( array )`.
#cfg(target="js")
extern "js" fn js_to_float32(init : @core.JsValue) -> @core.TypedArray =
  #|(a) => (a instanceof Float32Array ? a : new Float32Array(a))

///|
#cfg(target="native")
fn js_to_float32(init : @core.JsValue) -> @core.TypedArray {
  @core.TypedArray::new_by_name("Float32Array", init)
}

///|
fn[A : @core.TypedArrayInit] to_float32(array : A) -> @core.TypedArray {
  js_to_float32(array.to_js_init())
}

///|
#cfg(target="js")
extern "js" fn js_convert_array(
  init : @core.JsValue,
  type_name : String,
) -> @core.TypedArray =
  #|(a, n) => (a.constructor === globalThis[n] ? a : new globalThis[n](a))

///|
#cfg(target="native")
fn js_convert_array(
  init : @core.JsValue,
  type_name : String,
) -> @core.TypedArray {
  @core.TypedArray::new_by_name(type_name, init)
}

///|
#cfg(target="js")
extern "js" fn js_is_typed_array(value : @core.JsValue) -> Bool =
  #|(v) => ArrayBuffer.isView(v) && !(v instanceof DataView)

///|
#cfg(target="native")
fn js_is_typed_array(value : @core.JsValue) -> Bool {
  match value {
    @core.JsValue::TaV(_) => true
    _ => false
  }
}

///|
#cfg(target="js")
extern "js" fn js_math_sign(x : Double) -> Double = "Math.sign"

///|
#cfg(target="native")
fn js_math_sign(x : Double) -> Double {
  if x != x {
    x
  } else if x > 0.0 {
    1.0
  } else if x < 0.0 {
    -1.0
  } else if 1.0 / x < 0.0 {
    -0.0
  } else {
    0.0
  }
}

///|
#cfg(target="js")
extern "js" fn js_math_max(a : Double, b : Double) -> Double = "Math.max"

///|
#cfg(target="native")
fn js_math_max(a : Double, b : Double) -> Double {
  @math.js_max_semantics(a, b)
}

///|
#cfg(target="js")
extern "js" fn js_math_floor(x : Double) -> Double = "Math.floor"

///|
#cfg(target="native")
fn js_math_floor(x : Double) -> Double {
  x.floor()
}

///|
#cfg(target="js")
extern "js" fn js_math_abs(x : Double) -> Double = "Math.abs"

///|
#cfg(target="native")
fn js_math_abs(x : Double) -> Double {
  x.abs()
}

///|
/// `x & 1` on a JS number.
#cfg(target="js")
extern "js" fn js_and1(x : Double) -> Int32 = "(x) => x & 1"

///|
#cfg(target="native")
fn js_and1(x : Double) -> Int32 {
  anim_to_int32(x) & 1
}

///|
#cfg(target="js")
extern "js" fn js_is_nan(x : Double) -> Bool = "(x) => isNaN(x)"

///|
#cfg(target="native")
fn js_is_nan(x : Double) -> Bool {
  x != x
}

///|
/// `Boolean( x )`.
#cfg(target="js")
extern "js" fn js_truthy(x : Double) -> Bool = "(x) => !!x"

///|
#cfg(target="native")
fn js_truthy(x : Double) -> Bool {
  x != 0.0 && x == x
}

///|
/// `String( x )`.
#cfg(target="js")
extern "js" fn js_number_to_string(x : Double) -> String = "(x) => String(x)"

///|
#cfg(target="native")
fn js_number_to_string(x : Double) -> String {
  anim_number_to_string(x)
}

///|
#cfg(target="js")
extern "js" fn js_json_stringify(value : @core.JsValue) -> String = "(v) => JSON.stringify(v)"

///|
#cfg(target="native")
fn js_json_stringify(value : @core.JsValue) -> String {
  value.to_json().stringify()
}

///|
#cfg(target="js")
extern "js" fn js_json_parse(text : String) -> @core.JsValue = "(s) => JSON.parse(s)"

///|
#cfg(target="native")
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
    abort("js_json_parse: invalid JSON")
  }
}

///|
/// `Number( value )` of a JSON value, as `new Float32Array( [ value ] )` converts it.
#cfg(target="js")
extern "js" fn js_float32_of_js(value : @core.JsValue) -> @core.TypedArray = "(a) => new Float32Array(a)"

///|
#cfg(target="native")
fn js_float32_of_js(value : @core.JsValue) -> @core.TypedArray {
  @core.TypedArray::new_by_name("Float32Array", value)
}

///|
/// `Boolean( value )`.
#cfg(target="js")
extern "js" fn js_value_truthy(value : @core.JsValue) -> Bool = "(v) => !!v"

///|
#cfg(target="native")
fn js_value_truthy(value : @core.JsValue) -> Bool {
  match value {
    @core.JsValue::Null | @core.JsValue::Undefined => false
    @core.JsValue::BoolV(b) => b
    @core.JsValue::NumV(n) => n != 0.0 && n == n
    @core.JsValue::StrV(s) => s.length() > 0
    _ => true
  }
}

///|
/// `String( value )`.
#cfg(target="js")
extern "js" fn js_value_to_string(value : @core.JsValue) -> String = "(v) => String(v)"

///|
#cfg(target="native")
fn js_value_to_string(value : @core.JsValue) -> String {
  match value {
    @core.JsValue::Null => "null"
    @core.JsValue::Undefined => "undefined"
    @core.JsValue::BoolV(true) => "true"
    @core.JsValue::BoolV(false) => "false"
    @core.JsValue::NumV(n) => anim_number_to_string(n)
    @core.JsValue::StrV(s) => s
    @core.JsValue::ArrV(a) =>
      a
      .map(v => {
        match v {
          @core.JsValue::Null | @core.JsValue::Undefined => ""
          other => js_value_to_string(other)
        }
      })
      .join(",")
    @core.JsValue::ObjV(_) => "[object Object]"
    @core.JsValue::TaV(ta) =>
      ta.to_array().map(v => anim_number_to_string(v)).join(",")
    @core.JsValue::JsonFnV(_) | @core.JsValue::UnitFnV(_) => ""
  }
}

///|
#cfg(target="js")
extern "js" fn js_last_index_of(s : String, sub : String) -> Int32 = "(s, t) => s.lastIndexOf(t)"

///|
#cfg(target="native")
fn js_last_index_of(s : String, sub : String) -> Int32 {
  anim_last_index_of(s, sub)
}

///|
#cfg(target="js")
extern "js" fn js_substring(s : String, start : Int32, end : Int32) -> String =
  #|(s, a, b) => (b < 0 ? s.substring(a) : s.substring(a, b))

///|
#cfg(target="native")
fn js_substring(s : String, start : Int32, end : Int32) -> String {
  anim_substring(s, start, end)
}

///|
/// The canonical array index a property key names, as JS reads `array[ key ]`.
fn array_index_of_key(key : String) -> Int32? {
  let n = key.length()
  if n == 0 || n > 10 {
    return None
  }
  let mut value = 0L
  for c in key {
    if c < '0' || c > '9' {
      return None
    }
    value = value * 10L + (c.to_int() - '0'.to_int()).to_int64()
  }
  if value >= 4294967295L {
    return None
  }
  // "01" is not canonical
  if n > 1 && key.has_prefix("0") {
    return None
  }
  Some(value.to_int())
}

// --- String keyframe values -------------------------------------------------------
//
// Mixer buffers are `Array[Double]`. Upstream keeps strings in a plain `Array` buffer;
// here a string is stored as its index in a table that only grows, so equal strings
// compare equal and the buffer stays numeric.

///|
let animation_string_ids : Map[String, Int32] = Map([])

///|
let animation_strings : Array[String] = []

///|
fn intern_string(s : String) -> Double {
  match animation_string_ids.get(s) {
    Some(id) => id.to_double()
    None => {
      let id = animation_strings.length()
      animation_strings.push(s)
      animation_string_ids[s] = id
      id.to_double()
    }
  }
}

///|
/// The string a buffer slot holds; a number written by a numeric track becomes
/// `String( number )`, as upstream's assignment would.
fn interned_string(id : Double) -> String {
  if id == undefined_slot_value {
    return "undefined"
  }
  let index = id.to_int()
  if index.to_double() == id && index >= 0 && index < animation_strings.length() {
    animation_strings[index]
  } else {
    js_number_to_string(id)
  }
}

///|
/// Stands for `undefined` in the boolean and string buffers of a `PropertyMixer`
/// (upstream's `new Array( n )`). Restoring a binding that was never saved writes it.
let undefined_slot_value : Double = @double.neg_infinity

// --- Expando properties ------------------------------------------------------------
//
// Upstream writes `object[ key ] = value` for keys an object does not define (for
// example `.position[w]`): the value is stored and read back, without effect. MoonBit
// structs cannot grow fields, so such values live in a side `WeakMap`.

///|
#cfg(target="js")
extern "js" fn js_new_weak_map() -> @core.JsValue = "() => new WeakMap()"

///|
#cfg(target="native")
priv struct AnimationExpandos {
  entries : Array[(@core.JsValue, Array[(String, Double)])]
}

///|
#cfg(target="native")
fn js_new_weak_map() -> AnimationExpandos {
  { entries: [], }
}

///|
#cfg(target="js")
let animation_expandos : @core.JsValue = js_new_weak_map()

///|
#cfg(target="native")
let animation_expandos : AnimationExpandos = js_new_weak_map()

///|
#cfg(target="js")
extern "js" fn js_expando_get(
  table : @core.JsValue,
  object : @core.JsValue,
  key : String,
) -> Double =
  #|(t, o, k) => { const m = t.get(o); return m === undefined || !(k in m) ? NaN : m[k]; }

///|
#cfg(target="js")
extern "js" fn js_expando_set(
  table : @core.JsValue,
  object : @core.JsValue,
  key : String,
  value : Double,
) -> Unit =
  #|(t, o, k, v) => { let m = t.get(o); if (m === undefined) { m = Object.create(null); t.set(o, m); } m[k] = v; }

///|
fn expando_get(object : @core.JsValue, key : String) -> Double {
  js_expando_get(animation_expandos, object, key)
}

///|
fn expando_set(object : @core.JsValue, key : String, value : Double) -> Unit {
  js_expando_set(animation_expandos, object, key, value)
}

///|
/// Reads `buffer[ index ]`; past the end a `Float64Array` yields `undefined`, which is NaN.
fn buffer_get(buffer : Array[Double], index : Int32) -> Double {
  if index >= 0 && index < buffer.length() {
    buffer[index]
  } else {
    @double.not_a_number
  }
}

///|
/// Writes `buffer[ index ]`; past the end a `Float64Array` ignores the write.
fn buffer_set(buffer : Array[Double], index : Int32, value : Double) -> Unit {
  if index >= 0 && index < buffer.length() {
    buffer[index] = value
  }
}

///|
/// A stable merge sort; `compare` returns a JS comparator value (NaN counts as 0).
fn[T] stable_sort(array : Array[T], compare : (T, T) -> Double) -> Unit {
  let n = array.length()
  if n < 2 {
    return
  }
  let mut src = array.copy()
  let mut dst = array.copy()
  let mut width = 1
  while width < n {
    let mut lo = 0
    while lo < n {
      let mid = if lo + width < n { lo + width } else { n }
      let hi = if lo + 2 * width < n { lo + 2 * width } else { n }
      let mut i = lo
      let mut j = mid
      let mut k = lo
      while k < hi {
        if i < mid && (j >= hi || !(compare(src[i], src[j]) > 0.0)) {
          dst[k] = src[i]
          i += 1
        } else {
          dst[k] = src[j]
          j += 1
        }
        k += 1
      }
      lo = hi
    }
    let t = src
    src = dst
    dst = t
    width *= 2
  }
  for i = 0; i < n; i = i + 1 {
    array[i] = src[i]
  }
}

///|
/// A number as `JSON.stringify` writes it: NaN and infinities become `null`.
fn json_number(x : Double) -> @json.Json {
  if x.is_nan() || x.is_inf() {
    Json::null()
  } else {
    Json::number(x)
  }
}

///|
#cfg(target="native")
fn anim_to_int32(x : Double) -> Int32 {
  if x != x || x == 1.0 / 0.0 || x == -1.0 / 0.0 {
    return 0
  }
  let t = x.trunc()
  let m = t % 4294967296.0
  let u = if m < 0.0 { m + 4294967296.0 } else { m }
  if u >= 2147483648.0 {
    (u - 4294967296.0).to_int()
  } else {
    u.to_int()
  }
}

///|
#cfg(target="native")
fn anim_number_to_string(x : Double) -> String {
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
#cfg(target="native")
fn anim_last_index_of(s : String, sub : String) -> Int32 {
  let cs : Array[Char] = s.iter().collect()
  let needle : Array[Char] = sub.iter().collect()
  if needle.is_empty() {
    return cs.length()
  }
  if needle.length() > cs.length() {
    return -1
  }
  let mut i = cs.length() - needle.length()
  while i >= 0 {
    let mut ok = true
    for j in 0..<needle.length() {
      if cs[i + j] != needle[j] {
        ok = false
      }
    }
    if ok {
      return i
    }
    i -= 1
  }
  -1
}

///|
#cfg(target="native")
fn anim_substring(s : String, start : Int32, end : Int32) -> String {
  let cs : Array[Char] = s.iter().collect()
  let len = cs.length()
  let clamp_idx = fn(v : Int32) -> Int32 {
    if v < 0 {
      0
    } else if v > len {
      len
    } else {
      v
    }
  }
  let mut lo = clamp_idx(start)
  let mut hi = if end < 0 { len } else { clamp_idx(end) }
  if lo > hi {
    let t = lo
    lo = hi
    hi = t
  }
  let b = StringBuilder()
  for i in lo..<hi {
    b.write_char(cs[i])
  }
  b.to_string()
}

///|
#cfg(target="native")
fn js_expando_get(
  table : AnimationExpandos,
  object : @core.JsValue,
  key : String,
) -> Double {
  for (obj, props) in table.entries {
    if obj.strict_equal(object) {
      for (k, v) in props {
        if k == key {
          return v
        }
      }
      return 0.0 / 0.0
    }
  }
  0.0 / 0.0
}

///|
#cfg(target="native")
fn js_expando_set(
  table : AnimationExpandos,
  object : @core.JsValue,
  key : String,
  value : Double,
) -> Unit {
  for (obj, props) in table.entries {
    if obj.strict_equal(object) {
      for i in 0..<props.length() {
        if props[i].0 == key {
          props[i] = (key, value)
          return
        }
      }
      props.push((key, value))
      return
    }
  }
  table.entries.push((object, [(key, value)]))
}
