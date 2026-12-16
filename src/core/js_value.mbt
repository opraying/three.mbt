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
  // Native-only: typed arrays keep identity (see typed_array.mbt).
  TaV(TypedArray)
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
    (TaV(a), TaV(b)) => physical_equal(a, b)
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
    TaV(ta) => Json::array(ta.to_array().map(v => Json::number(v)))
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
    TaV(_) => "object"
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
    // JS casts coerce `undefined` to NaN in numeric contexts (e.g. the
    // animation loop's initial timestamp); mirror that here.
    Undefined => 0.0 / 0.0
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
pub impl[K : JsBox + Eq + Hash, V : JsBox] JsBox for Map[K, V] with fn js_box(
  self : Map[K, V],
) -> JsValue {
  // Pair-list representation (native-only): keys keep their boxed form so
  // non-String keys (Int, Double, ...) round-trip exactly.
  let entries : Array[JsValue] = []
  for k, v in self {
    entries.push(ArrV([k.js_box(), v.js_box()]))
  }
  ArrV(entries)
}

///|
#cfg(target = "native")
pub impl[K : JsUnbox + Eq + Hash, V : JsUnbox] JsUnbox for Map[K, V] with fn js_unbox(
  v : JsValue,
) -> Map[K, V] {
  match v {
    ArrV(entries) => {
      let out : Map[K, V] = Map([])
      for e in entries {
        match e {
          ArrV(pair) =>
            match pair {
              [k, val] => out[JsUnbox::js_unbox(k)] = JsUnbox::js_unbox(val)
              _ => abort("JsValue cast: bad Map entry")
            }
          _ => abort("JsValue cast: bad Map entry")
        }
      }
      out
    }
    _ => abort("JsValue cast: expected array, got " + v.kind_name())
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
/// As `jsbox_wrap_value`, with a type tag so id-keyed equality checks can
/// tell stores of different types apart (`$tb` ids restart per store).
#cfg(target = "native")
pub fn[T] jsbox_wrap_tagged(
  store : Array[T],
  value : T,
  tag : String,
) -> JsValue {
  for i in 0..<store.length() {
    if physical_equal(store[i], value) {
      let m : Map[String, JsValue] = Map([])
      m["$tb"] = NumV(i.to_double())
      m["$tt"] = StrV(tag)
      return ObjV(m)
    }
  }
  store.push(value)
  let m : Map[String, JsValue] = Map([])
  m["$tb"] = NumV((store.length() - 1).to_double())
  m["$tt"] = StrV(tag)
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

///|
/// Native identity boxing for the core handle types by their
/// three.js `id`: the registry holds the most recently boxed
/// copy, so `cast()` after `of()` round-trips the current value.
/// (JS identity is by object reference; MoonBit structs are
/// values, so aliasing through a boxed copy is approximate —
/// documented divergence for graph-mutation paths.)
#cfg(target = "native")
let _object3d_box_store : Map[Int32, Object3D] = Map([])

///|
#cfg(target = "native")
pub impl JsBox for Object3D with fn js_box(self : Object3D) -> JsValue {
  _object3d_box_store[self.id] = self
  let obj : Map[String, JsValue] = Map([])
  obj["$oid"] = NumV(self.id.to_double())
  ObjV(obj)
}

///|
#cfg(target = "native")
pub impl JsUnbox for Object3D with fn js_unbox(v : JsValue) -> Object3D {
  match v {
    ObjV(m) =>
      match m.get("$oid") {
        Some(NumV(n)) =>
          match _object3d_box_store.get(n.to_int()) {
            Some(o) => o
            None => abort("JsValue cast: unknown Object3D id")
          }
        _ => abort("JsValue cast: expected Object3D box")
      }
    _ => abort("JsValue cast: expected Object3D box, got " + v.kind_name())
  }
}

///|
#cfg(target = "native")
let _material_box_store : Map[Int32, Material] = Map([])

///|
#cfg(target = "native")
pub impl JsBox for Material with fn js_box(self : Material) -> JsValue {
  _material_box_store[self.id] = self
  let obj : Map[String, JsValue] = Map([])
  obj["$oid"] = NumV(self.id.to_double())
  ObjV(obj)
}

///|
#cfg(target = "native")
pub impl JsUnbox for Material with fn js_unbox(v : JsValue) -> Material {
  match v {
    ObjV(m) =>
      match m.get("$oid") {
        Some(NumV(n)) =>
          match _material_box_store.get(n.to_int()) {
            Some(o) => o
            None => abort("JsValue cast: unknown Material id")
          }
        _ => abort("JsValue cast: expected Material box")
      }
    _ => abort("JsValue cast: expected Material box, got " + v.kind_name())
  }
}

///|
#cfg(target = "native")
let _texture_box_store : Map[Int32, Texture] = Map([])

///|
#cfg(target = "native")
pub impl JsBox for Texture with fn js_box(self : Texture) -> JsValue {
  _texture_box_store[self.id] = self
  let obj : Map[String, JsValue] = Map([])
  obj["$oid"] = NumV(self.id.to_double())
  ObjV(obj)
}

///|
#cfg(target = "native")
pub impl JsUnbox for Texture with fn js_unbox(v : JsValue) -> Texture {
  match v {
    ObjV(m) =>
      match m.get("$oid") {
        Some(NumV(n)) =>
          match _texture_box_store.get(n.to_int()) {
            Some(o) => o
            None => abort("JsValue cast: unknown Texture id")
          }
        _ => abort("JsValue cast: expected Texture box")
      }
    _ => abort("JsValue cast: expected Texture box, got " + v.kind_name())
  }
}

///|
#cfg(target = "native")
let _vector4_box_store : Array[@math.Vector4] = []

///|
#cfg(target = "native")
pub impl JsBox for @math.Vector4 with fn js_box(self : @math.Vector4) -> JsValue {
  jsbox_wrap_value(_vector4_box_store, self)
}

///|
#cfg(target = "native")
pub impl JsUnbox for @math.Vector4 with fn js_unbox(v : JsValue) -> @math.Vector4 {
  jsbox_unwrap_value(_vector4_box_store, v)
}

///|
#cfg(target = "native")
let _quaternion_box_store : Array[@math.Quaternion] = []

///|
#cfg(target = "native")
pub impl JsBox for @math.Quaternion with fn js_box(self : @math.Quaternion) -> JsValue {
  jsbox_wrap_value(_quaternion_box_store, self)
}

///|
#cfg(target = "native")
pub impl JsUnbox for @math.Quaternion with fn js_unbox(v : JsValue) -> @math.Quaternion {
  jsbox_unwrap_value(_quaternion_box_store, v)
}

///|
#cfg(target = "native")
let _euler_box_store : Array[@math.Euler] = []

///|
#cfg(target = "native")
pub impl JsBox for @math.Euler with fn js_box(self : @math.Euler) -> JsValue {
  jsbox_wrap_value(_euler_box_store, self)
}

///|
#cfg(target = "native")
pub impl JsUnbox for @math.Euler with fn js_unbox(v : JsValue) -> @math.Euler {
  jsbox_unwrap_value(_euler_box_store, v)
}

///|
#cfg(target = "native")
let _color_box_store : Array[@math.Color] = []

///|
#cfg(target = "native")
pub impl JsBox for @math.Color with fn js_box(self : @math.Color) -> JsValue {
  jsbox_wrap_value(_color_box_store, self)
}

///|
#cfg(target = "native")
pub impl JsUnbox for @math.Color with fn js_unbox(v : JsValue) -> @math.Color {
  jsbox_unwrap_value(_color_box_store, v)
}

///|
#cfg(target = "native")
let _scene_fog_box_store : Array[SceneFog] = []

///|
#cfg(target = "native")
pub impl JsBox for SceneFog with fn js_box(self : SceneFog) -> JsValue {
  jsbox_wrap_tagged(_scene_fog_box_store, self, "SceneFog")
}

///|
#cfg(target = "native")
pub impl JsUnbox for SceneFog with fn js_unbox(v : JsValue) -> SceneFog {
  jsbox_unwrap_value(_scene_fog_box_store, v)
}

///|
#cfg(target = "native")
let _light_shadow_box_store : Array[LightShadow] = []

///|
#cfg(target = "native")
pub impl JsBox for LightShadow with fn js_box(self : LightShadow) -> JsValue {
  jsbox_wrap_tagged(_light_shadow_box_store, self, "LightShadow")
}

///|
#cfg(target = "native")
pub impl JsUnbox for LightShadow with fn js_unbox(v : JsValue) -> LightShadow {
  jsbox_unwrap_value(_light_shadow_box_store, v)
}

///|
#cfg(target = "native")
let _matrix3_box_store : Array[@math.Matrix3] = []

///|
#cfg(target = "native")
pub impl JsBox for @math.Matrix3 with fn js_box(self : @math.Matrix3) -> JsValue {
  jsbox_wrap_value(_matrix3_box_store, self)
}

///|
#cfg(target = "native")
pub impl JsUnbox for @math.Matrix3 with fn js_unbox(v : JsValue) -> @math.Matrix3 {
  jsbox_unwrap_value(_matrix3_box_store, v)
}

///|
#cfg(target = "native")
let _matrix4_box_store : Array[@math.Matrix4] = []

///|
#cfg(target = "native")
pub impl JsBox for @math.Matrix4 with fn js_box(self : @math.Matrix4) -> JsValue {
  jsbox_wrap_value(_matrix4_box_store, self)
}

///|
#cfg(target = "native")
pub impl JsUnbox for @math.Matrix4 with fn js_unbox(v : JsValue) -> @math.Matrix4 {
  jsbox_unwrap_value(_matrix4_box_store, v)
}

///|
#cfg(target = "native")
let _spherical_harmonics3_box_store : Array[@math.SphericalHarmonics3] = []

///|
#cfg(target = "native")
pub impl JsBox for @math.SphericalHarmonics3 with fn js_box(
  self : @math.SphericalHarmonics3,
) -> JsValue {
  jsbox_wrap_value(_spherical_harmonics3_box_store, self)
}

///|
#cfg(target = "native")
pub impl JsUnbox for @math.SphericalHarmonics3 with fn js_unbox(
  v : JsValue,
) -> @math.SphericalHarmonics3 {
  jsbox_unwrap_value(_spherical_harmonics3_box_store, v)
}

///|
/// Native identity boxing for core attribute/uniform types (see jsbox_wrap_value).
///|
#cfg(target = "native")
let _bufferattribute_box_store : Array[BufferAttribute] = []

///|
#cfg(target = "native")
pub impl JsBox for BufferAttribute with fn js_box(self : BufferAttribute) -> JsValue {
  jsbox_wrap_tagged(_bufferattribute_box_store, self, "BufferAttribute")
}

///|
#cfg(target = "native")
pub impl JsUnbox for BufferAttribute with fn js_unbox(v : JsValue) -> BufferAttribute {
  jsbox_unwrap_value(_bufferattribute_box_store, v)
}

///|
#cfg(target = "native")
let _glbufferattribute_box_store : Array[GLBufferAttribute] = []

///|
#cfg(target = "native")
pub impl JsBox for GLBufferAttribute with fn js_box(self : GLBufferAttribute) -> JsValue {
  jsbox_wrap_tagged(_glbufferattribute_box_store, self, "GLBufferAttribute")
}

///|
#cfg(target = "native")
pub impl JsUnbox for GLBufferAttribute with fn js_unbox(v : JsValue) -> GLBufferAttribute {
  jsbox_unwrap_value(_glbufferattribute_box_store, v)
}

///|
#cfg(target = "native")
let _interleavedbuffer_box_store : Array[InterleavedBuffer] = []

///|
#cfg(target = "native")
pub impl JsBox for InterleavedBuffer with fn js_box(self : InterleavedBuffer) -> JsValue {
  jsbox_wrap_tagged(_interleavedbuffer_box_store, self, "InterleavedBuffer")
}

///|
#cfg(target = "native")
pub impl JsUnbox for InterleavedBuffer with fn js_unbox(v : JsValue) -> InterleavedBuffer {
  jsbox_unwrap_value(_interleavedbuffer_box_store, v)
}

///|
#cfg(target = "native")
let _interleavedbufferattribute_box_store : Array[InterleavedBufferAttribute] = []

///|
#cfg(target = "native")
pub impl JsBox for InterleavedBufferAttribute with fn js_box(self : InterleavedBufferAttribute) -> JsValue {
  jsbox_wrap_tagged(_interleavedbufferattribute_box_store, self, "InterleavedBufferAttribute")
}

///|
#cfg(target = "native")
pub impl JsUnbox for InterleavedBufferAttribute with fn js_unbox(v : JsValue) -> InterleavedBufferAttribute {
  jsbox_unwrap_value(_interleavedbufferattribute_box_store, v)
}

///|
#cfg(target = "native")
let _uniformvalue_box_store : Array[UniformValue] = []

///|
#cfg(target = "native")
pub impl JsBox for UniformValue with fn js_box(self : UniformValue) -> JsValue {
  jsbox_wrap_tagged(_uniformvalue_box_store, self, "UniformValue")
}

///|
#cfg(target = "native")
pub impl JsUnbox for UniformValue with fn js_unbox(v : JsValue) -> UniformValue {
  jsbox_unwrap_value(_uniformvalue_box_store, v)
}

///|
/// Native identity boxing for geometry/texture-source/uniform types.
///|
#cfg(target = "native")
let _bufferGeometry_box_store : Array[BufferGeometry] = []

///|
#cfg(target = "native")
pub impl JsBox for BufferGeometry with fn js_box(self : BufferGeometry) -> JsValue {
  jsbox_wrap_tagged(_bufferGeometry_box_store, self, "BufferGeometry")
}

///|
#cfg(target = "native")
pub impl JsUnbox for BufferGeometry with fn js_unbox(v : JsValue) -> BufferGeometry {
  jsbox_unwrap_value(_bufferGeometry_box_store, v)
}

///|
#cfg(target = "native")
let _textureSource_box_store : Array[TextureSource] = []

///|
#cfg(target = "native")
pub impl JsBox for TextureSource with fn js_box(self : TextureSource) -> JsValue {
  jsbox_wrap_tagged(_textureSource_box_store, self, "TextureSource")
}

///|
#cfg(target = "native")
pub impl JsUnbox for TextureSource with fn js_unbox(v : JsValue) -> TextureSource {
  jsbox_unwrap_value(_textureSource_box_store, v)
}

///|
#cfg(target = "native")
let _uniform_box_store : Array[Uniform] = []

///|
#cfg(target = "native")
pub impl JsBox for Uniform with fn js_box(self : Uniform) -> JsValue {
  jsbox_wrap_tagged(_uniform_box_store, self, "Uniform")
}

///|
#cfg(target = "native")
pub impl JsUnbox for Uniform with fn js_unbox(v : JsValue) -> Uniform {
  jsbox_unwrap_value(_uniform_box_store, v)
}

///|
#cfg(target = "native")
let _uniformsGroup_box_store : Array[UniformsGroup] = []

///|
#cfg(target = "native")
pub impl JsBox for UniformsGroup with fn js_box(self : UniformsGroup) -> JsValue {
  jsbox_wrap_tagged(_uniformsGroup_box_store, self, "UniformsGroup")
}

///|
#cfg(target = "native")
pub impl JsUnbox for UniformsGroup with fn js_unbox(v : JsValue) -> UniformsGroup {
  jsbox_unwrap_value(_uniformsGroup_box_store, v)
}

///|
/// Native identity boxing for RenderTarget.
///|
#cfg(target = "native")
let _renderTarget_box_store : Array[RenderTarget] = []

///|
#cfg(target = "native")
pub impl JsBox for RenderTarget with fn js_box(self : RenderTarget) -> JsValue {
  jsbox_wrap_tagged(_renderTarget_box_store, self, "RenderTarget")
}

///|
#cfg(target = "native")
pub impl JsUnbox for RenderTarget with fn js_unbox(v : JsValue) -> RenderTarget {
  jsbox_unwrap_value(_renderTarget_box_store, v)
}

///|
#cfg(target = "native")
let _skeleton_box_store : Array[Skeleton] = []

///|
#cfg(target = "native")
pub impl JsBox for Skeleton with fn js_box(self : Skeleton) -> JsValue {
  jsbox_wrap_tagged(_skeleton_box_store, self, "Skeleton")
}

///|
#cfg(target = "native")
pub impl JsUnbox for Skeleton with fn js_unbox(v : JsValue) -> Skeleton {
  jsbox_unwrap_value(_skeleton_box_store, v)
}

///|
#cfg(target = "native")
pub impl[T : JsBox] JsBox for T? with fn js_box(self : T?) -> JsValue {
  match self {
    Some(v) => v.js_box()
    None => JsValue::Null
  }
}

///|
#cfg(target = "native")
pub impl[T : JsUnbox] JsUnbox for T? with fn js_unbox(v : JsValue) -> T? {
  match v {
    JsValue::Null | JsValue::Undefined => None
    other => Some(JsUnbox::js_unbox(other))
  }
}

///|
#cfg(target = "native")
let _matrix2_box_store : Array[@math.Matrix2] = []

///|
#cfg(target = "native")
pub impl JsBox for @math.Matrix2 with fn js_box(self : @math.Matrix2) -> JsValue {
  jsbox_wrap_value(_matrix2_box_store, self)
}

///|
#cfg(target = "native")
pub impl JsUnbox for @math.Matrix2 with fn js_unbox(v : JsValue) -> @math.Matrix2 {
  jsbox_unwrap_value(_matrix2_box_store, v)
}

///|
/// Native identity boxing for Fog/FogExp2.
///|
#cfg(target = "native")
let _fog_box_store : Array[Fog] = []

///|
#cfg(target = "native")
pub impl JsBox for Fog with fn js_box(self : Fog) -> JsValue {
  jsbox_wrap_tagged(_fog_box_store, self, "Fog")
}

///|
#cfg(target = "native")
pub impl JsUnbox for Fog with fn js_unbox(v : JsValue) -> Fog {
  jsbox_unwrap_value(_fog_box_store, v)
}

///|
#cfg(target = "native")
let _fogExp2_box_store : Array[FogExp2] = []

///|
#cfg(target = "native")
pub impl JsBox for FogExp2 with fn js_box(self : FogExp2) -> JsValue {
  jsbox_wrap_tagged(_fogExp2_box_store, self, "FogExp2")
}

///|
#cfg(target = "native")
pub impl JsUnbox for FogExp2 with fn js_unbox(v : JsValue) -> FogExp2 {
  jsbox_unwrap_value(_fogExp2_box_store, v)
}


///|
#cfg(target = "native")
pub impl[A : JsBox, B : JsBox] JsBox for (A, B) with fn js_box(
  self : (A, B),
) -> JsValue {
  ArrV([self.0.js_box(), self.1.js_box()])
}

///|
#cfg(target = "native")
pub impl[A : JsUnbox, B : JsUnbox] JsUnbox for (A, B) with fn js_unbox(
  v : JsValue,
) -> (A, B) {
  match v {
    ArrV(pair) =>
      match pair {
        [a, b] => (JsUnbox::js_unbox(a), JsUnbox::js_unbox(b))
        _ => abort("JsValue cast: bad tuple pair")
      }
    _ => abort("JsValue cast: expected tuple array, got " + v.kind_name())
  }
}

///|
#cfg(target = "native")
pub impl JsBox for Unit with fn js_box(self : Unit) -> JsValue {
  JsValue::Undefined
}

///|
#cfg(target = "native")
pub impl JsUnbox for Unit with fn js_unbox(v : JsValue) -> Unit {
  ()
}

///|
#cfg(target = "native")
let _geometry_attribute_box_store : Array[GeometryAttribute] = []

///|
#cfg(target = "native")
pub impl JsBox for GeometryAttribute with fn js_box(
  self : GeometryAttribute,
) -> JsValue {
  jsbox_wrap_value(_geometry_attribute_box_store, self)
}

///|
#cfg(target = "native")
pub impl JsUnbox for GeometryAttribute with fn js_unbox(
  v : JsValue,
) -> GeometryAttribute {
  jsbox_unwrap_value(_geometry_attribute_box_store, v)
}
