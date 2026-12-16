// Opaque JS values: the escape hatch for state whose type lives above `core`
// (renderers, DOM objects, nodes) and for JS objects with free-form keys.

///|
/// Any JS value. Core stores these without knowing the concrete type.
#cfg(target = "js")
#external
pub type JsValue

#cfg(target = "native")
pub(all) enum JsValue {
  Null
  Undefined
  BoolV(Bool)
  NumV(Double)
  StrV(String)
  ArrV(Array[JsValue])
  ObjV(Map[String, JsValue])
  // Native-only: lazy `() -> Json` thunks stored by
  // `GeometryParameters::set_lazy` (see buffer_geometry.mbt).
  JsonFnV(() -> Json)
  // Native-only: unit callbacks stored by `Timer` visibility
  // handlers (see timer.mbt).
  UnitFnV(() -> Unit)
}

///|
/// Wraps any MoonBit value without changing its JS representation.
#cfg(target = "js")
pub fn[T] JsValue::of(value : T) -> JsValue = "%identity"

#cfg(target = "native")
pub fn[T: JsBox] JsValue::of(value : T) -> JsValue {
  value.js_box()
}

///|
/// Copies the elements to a JavaScript Array, preserving their JS values.
#cfg(target = "js")
pub fn[T] JsValue::from_array(values : ArrayView[T]) -> JsValue {
  JsValue::of(FixedArray::makei(values.length(), i => JsValue::of(values[i])))
}

#cfg(target = "native")
pub fn[T: JsBox] JsValue::from_array(values : ArrayView[T]) -> JsValue {
  ArrV(values.map(v => v.js_box()))
}

///|
/// Reinterprets the value; the caller guarantees the type, as `JsValue::of` erased it.
#cfg(target = "js")
pub fn[T] JsValue::cast(self : JsValue) -> T = "%identity"

#cfg(target = "native")
pub fn[T: JsUnbox] JsValue::cast(self : JsValue) -> T {
  JsUnbox::js_unbox(self)
}

///|
/// Returns a new empty JS object, `{}`.
#cfg(target = "js")
pub extern "js" fn JsValue::object() -> JsValue = "() => ({})"

#cfg(target = "native")
pub fn JsValue::object() -> JsValue {
  ObjV(Map([]))
}

///|
#cfg(target = "js")
pub extern "js" fn JsValue::null() -> JsValue = "() => null"

#cfg(target = "native")
pub fn JsValue::null() -> JsValue {
  Null
}

///|
#cfg(target = "js")
pub extern "js" fn JsValue::undefined() -> JsValue = "() => undefined"

#cfg(target = "native")
pub fn JsValue::undefined() -> JsValue {
  Undefined
}

///|
#cfg(target = "js")
pub extern "js" fn JsValue::is_null(self : JsValue) -> Bool = "(v) => v === null"

#cfg(target = "native")
pub fn JsValue::is_null(self : JsValue) -> Bool {
  match self {
    Null => true
    _ => false
  }
}

///|
#cfg(target = "js")
pub extern "js" fn JsValue::is_undefined(self : JsValue) -> Bool = "(v) => v === undefined"

#cfg(target = "native")
pub fn JsValue::is_undefined(self : JsValue) -> Bool {
  match self {
    Undefined => true
    _ => false
  }
}

///|
/// Reads a property, `self[key]`.
#cfg(target = "js")
pub extern "js" fn JsValue::get(self : JsValue, key : String) -> JsValue = "(o, k) => o[k]"

#cfg(target = "native")
pub fn JsValue::get(self : JsValue, key : String) -> JsValue {
  match self {
    ObjV(m) =>
      match m.get(key) {
        Some(v) => v
        None => Undefined
      }
    ArrV(a) =>
      if key == "length" {
        NumV(a.length().to_double())
      } else {
        match parse_array_index(key, a.length()) {
          Some(i) => a[i]
          None => Undefined
        }
      }
    StrV(s) =>
      if key == "length" {
        NumV(s.length().to_double())
      } else {
        Undefined
      }
    Null | Undefined =>
      abort("JsValue::get: cannot read property '" + key + "' of " + self.kind_name())
    _ => Undefined
  }
}

///|
/// Writes a property, `self[key] = value`.
#cfg(target = "js")
pub extern "js" fn JsValue::set(
  self : JsValue,
  key : String,
  value : JsValue,
) -> Unit = "(o, k, v) => { o[k] = v; }"

#cfg(target = "native")
pub fn JsValue::set(self : JsValue, key : String, value : JsValue) -> Unit {
  match self {
    ObjV(m) => m[key] = value
    ArrV(a) =>
      match parse_array_index(key, a.length()) {
        Some(i) => a[i] = value
        None => abort("JsValue::set: invalid array index '" + key + "'")
      }
    _ => abort("JsValue::set: cannot set property on " + self.kind_name())
  }
}

///|
/// JS strict equality.
#cfg(target = "js")
pub extern "js" fn JsValue::strict_equal(
  self : JsValue,
  other : JsValue,
) -> Bool = "(a, b) => a === b"

#cfg(target = "native")
pub fn JsValue::strict_equal(self : JsValue, other : JsValue) -> Bool {
  match (self, other) {
    (Null, Null) => true
    (Undefined, Undefined) => true
    (BoolV(a), BoolV(b)) => a == b
    (NumV(a), NumV(b)) => a == b
    (StrV(a), StrV(b)) => a == b
    (ArrV(a), ArrV(b)) => physical_equal(a, b)
    (ObjV(a), ObjV(b)) => physical_equal(a, b)
    (JsonFnV(a), JsonFnV(b)) => physical_equal(a, b)
    (UnitFnV(a), UnitFnV(b)) => physical_equal(a, b)
    _ => false
  }
}

///|
/// Returns `Object.keys(self).length`.
#cfg(target = "js")
pub extern "js" fn JsValue::key_count(self : JsValue) -> Int32 = "(o) => Object.keys(o).length"

#cfg(target = "native")
pub fn JsValue::key_count(self : JsValue) -> Int32 {
  match self {
    ObjV(m) => m.length()
    ArrV(a) => a.length()
    _ => abort("JsValue::key_count: not an object")
  }
}

///|
#cfg(target = "js")
extern "js" fn js_json_stringify(value : JsValue) -> String = "(v) => JSON.stringify(v)"

///|
#cfg(target = "js")
extern "js" fn js_json_parse(text : String) -> JsValue = "(s) => JSON.parse(s)"

///|
/// `JSON.parse( JSON.stringify( self ) )`, as upstream clones `userData`.
#cfg(target = "js")
pub fn JsValue::json_clone(self : JsValue) -> JsValue {
  js_json_parse(js_json_stringify(self))
}

#cfg(target = "native")
pub fn JsValue::json_clone(self : JsValue) -> JsValue {
  match self {
    ArrV(a) => ArrV(a.map(v => v.json_clone()))
    ObjV(m) => {
      let copy : Map[String, JsValue] = Map([])
      for k, v in m {
        copy[k] = v.json_clone()
      }
      ObjV(copy)
    }
    other => other
  }
}

///|
/// Converts core `Json` to a plain JS value.
#cfg(target = "js")
pub fn JsValue::from_json(json : Json) -> JsValue {
  js_json_parse(json.stringify())
}

#cfg(target = "native")
pub fn JsValue::from_json(json : Json) -> JsValue {
  match json {
    Json::Null => Null
    Json::True => BoolV(true)
    Json::False => BoolV(false)
    Json::Number(n, ..) => NumV(n)
    Json::String(s) => StrV(s)
    Json::Array(items) => ArrV(items.map(v => JsValue::from_json(v)))
    Json::Object(m) => {
      let obj : Map[String, JsValue] = Map([])
      for k, v in m {
        obj[k] = JsValue::from_json(v)
      }
      ObjV(obj)
    }
  }
}

///|
/// Converts a JSON-serializable JS value to core `Json`.
#cfg(target = "js")
pub fn JsValue::to_json(self : JsValue) -> Json {
  @json.parse(js_json_stringify(self)) catch {
    _ => abort("JsValue::to_json: value is not JSON serializable")
  }
}

#cfg(target = "native")
pub fn JsValue::to_json(self : JsValue) -> Json {
  match self {
    Null | Undefined => Json::null()
    BoolV(b) => Json::boolean(b)
    NumV(n) => Json::number(n)
    StrV(s) => Json::string(s)
    ArrV(a) => Json::array(a.map(v => v.to_json()))
    ObjV(m) => {
      let obj : Map[String, Json] = Map([])
      for k, v in m {
        obj[k] = v.to_json()
      }
      Json::object(obj)
    }
    JsonFnV(_) | UnitFnV(_) =>
      abort("JsValue::to_json: value is not JSON serializable")
  }
}

///|
/// Native-target boxing trait behind `JsValue::of`/`cast`: each
/// concrete type that crosses the JsValue boundary on the native
/// target provides an impl. (On JS, `%identity` erased freely.)
/// Boxing contract for `JsValue::of`/`cast` on the native
/// target (on JS both are `%identity`). Extension traits bound
/// `Self: JsBox` on native so their default `payload()` can box.
pub(open) trait JsBox {
  fn js_box(Self) -> JsValue
}

///|
/// Unboxing half of the native boxing contract, kept separate
/// from `JsBox` so extension traits can bound `Self: JsBox`
/// (object-safe) while `cast` requires `T: JsUnbox`.
pub(open) trait JsUnbox {
  fn js_unbox(JsValue) -> Self
}

///|
#cfg(target = "native")
pub fn JsValue::kind_name(self : JsValue) -> String {
  match self {
    Null => "null"
    Undefined => "undefined"
    BoolV(_) => "boolean"
    NumV(_) => "number"
    StrV(_) => "string"
    ArrV(_) => "array"
    ObjV(_) => "object"
    JsonFnV(_) => "function"
    UnitFnV(_) => "function"
  }
}

///|
#cfg(target = "native")
pub impl JsBox for Bool with fn js_box(self : Bool) -> JsValue {
  BoolV(self)
}

///|
#cfg(target = "native")
pub impl JsUnbox for Bool with fn js_unbox(v : JsValue) -> Bool {
  match v {
    BoolV(b) => b
    _ => abort("JsValue cast: expected Bool, got " + v.kind_name())
  }
}

///|
#cfg(target = "native")
pub impl JsBox for Double with fn js_box(self : Double) -> JsValue {
  NumV(self)
}

///|
#cfg(target = "native")
pub impl JsUnbox for Double with fn js_unbox(v : JsValue) -> Double {
  match v {
    NumV(n) => n
    _ => abort("JsValue cast: expected number, got " + v.kind_name())
  }
}

///|
#cfg(target = "native")
pub impl JsBox for Int32 with fn js_box(self : Int32) -> JsValue {
  NumV(self.to_double())
}

///|
#cfg(target = "native")
pub impl JsUnbox for Int32 with fn js_unbox(v : JsValue) -> Int32 {
  match v {
    NumV(n) => n.to_int()
    _ => abort("JsValue cast: expected number, got " + v.kind_name())
  }
}

///|
#cfg(target = "native")
pub impl JsBox for String with fn js_box(self : String) -> JsValue {
  StrV(self)
}

///|
#cfg(target = "native")
pub impl JsUnbox for String with fn js_unbox(v : JsValue) -> String {
  match v {
    StrV(s) => s
    _ => abort("JsValue cast: expected string, got " + v.kind_name())
  }
}

///|
#cfg(target = "native")
pub impl JsBox for JsValue with fn js_box(self : JsValue) -> JsValue {
  self
}

///|
#cfg(target = "native")
pub impl JsUnbox for JsValue with fn js_unbox(v : JsValue) -> JsValue {
  v
}

///|
#cfg(target = "native")
pub impl[T: JsBox] JsBox for Array[T] with fn js_box(self : Array[T]) -> JsValue {
  ArrV(self.map(v => v.js_box()))
}

///|
#cfg(target = "native")
pub impl[T: JsUnbox] JsUnbox for Array[T] with fn js_unbox(v : JsValue) -> Array[T] {
  match v {
    ArrV(a) => a.map(e => JsUnbox::js_unbox(e))
    _ => abort("JsValue cast: expected array, got " + v.kind_name())
  }
}

///|
#cfg(target = "native")
pub impl[V: JsBox] JsBox for Map[String, V] with fn js_box(
  self : Map[String, V],
) -> JsValue {
  let obj : Map[String, JsValue] = Map([])
  for k, v in self {
    obj[k] = v.js_box()
  }
  ObjV(obj)
}

///|
#cfg(target = "native")
pub impl[V: JsUnbox] JsUnbox for Map[String, V] with fn js_unbox(
  v : JsValue,
) -> Map[String, V] {
  match v {
    ObjV(m) => {
      let out : Map[String, V] = Map([])
      for k, e in m {
        out[k] = JsUnbox::js_unbox(e)
      }
      out
    }
    _ => abort("JsValue cast: expected object, got " + v.kind_name())
  }
}

///|
#cfg(target = "native")
pub impl[T: JsBox] JsBox for FixedArray[T] with fn js_box(
  self : FixedArray[T],
) -> JsValue {
  ArrV(Array::from_fixed_array(self).map(v => v.js_box()))
}

///|
#cfg(target = "native")
pub impl[T: JsUnbox] JsUnbox for FixedArray[T] with fn js_unbox(
  v : JsValue,
) -> FixedArray[T] {
  match v {
    ArrV(a) => FixedArray::from_array(a.map(e => JsUnbox::js_unbox(e)))
    _ => abort("JsValue cast: expected array, got " + v.kind_name())
  }
}

///|
#cfg(target = "native")
pub impl JsBox for Json with fn js_box(self : Json) -> JsValue {
  JsValue::from_json(self)
}

///|
#cfg(target = "native")
pub impl JsUnbox for Json with fn js_unbox(v : JsValue) -> Json {
  v.to_json()
}

///|
#cfg(target = "native")
fn parse_array_index(key : String, len : Int32) -> Int32? {
  let cs : Array[Char] = key.iter().collect()
  if cs.is_empty() {
    return None
  }
  let mut v = 0
  for c in cs {
    if c < '0' || c > '9' {
      return None
    }
    v = v * 10 + (c.to_int() - '0'.to_int())
    if v >= len {
      return None
    }
  }
  Some(v)
}

///|
/// Shared identity-boxing helpers for native `JsBox` impls of
/// concrete struct types: find-or-add in a per-type store keyed
/// by `physical_equal`, wrapped as `{"$tb": id}`.
#cfg(target = "native")
pub fn[T] jsbox_wrap_value(store : Array[T], value : T) -> JsValue {
  for i in 0..<store.length() {
    if physical_equal(store[i], value) {
      let m : Map[String, JsValue] = Map([])
      m["$tb"] = NumV(i.to_double())
      return ObjV(m)
    }
  }
  store.push(value)
  let m : Map[String, JsValue] = Map([])
  m["$tb"] = NumV((store.length() - 1).to_double())
  ObjV(m)
}

///|
#cfg(target = "native")
pub fn[T] jsbox_unwrap_value(store : Array[T], v : JsValue) -> T {
  match v {
    ObjV(m) =>
      match m.get("$tb") {
        Some(NumV(n)) => store[n.to_int()]
        _ => abort("JsValue cast: missing $tb id")
      }
    _ => abort("JsValue cast: expected boxed object, got " + v.kind_name())
  }
}

///|
#cfg(target = "native")
pub impl JsBox for @math.Vector2 with fn js_box(self : @math.Vector2) -> JsValue {
  ArrV(self.to_array().map(v => NumV(v)))
}

///|
#cfg(target = "native")
pub impl JsUnbox for @math.Vector2 with fn js_unbox(v : JsValue) -> @math.Vector2 {
  match v {
    ArrV(a) => @math.Vector2::new(JsUnbox::js_unbox(a[0]), JsUnbox::js_unbox(a[1]))
    _ => abort("JsValue cast: expected Vector2 array, got " + v.kind_name())
  }
}

///|
#cfg(target = "native")
pub impl JsBox for @math.Vector3 with fn js_box(self : @math.Vector3) -> JsValue {
  ArrV(self.to_array().map(v => NumV(v)))
}

///|
#cfg(target = "native")
pub impl JsUnbox for @math.Vector3 with fn js_unbox(v : JsValue) -> @math.Vector3 {
  match v {
    ArrV(a) => @math.Vector3::new(JsUnbox::js_unbox(a[0]), JsUnbox::js_unbox(a[1]), JsUnbox::js_unbox(a[2]))
    _ => abort("JsValue cast: expected Vector3 array, got " + v.kind_name())
  }
}
