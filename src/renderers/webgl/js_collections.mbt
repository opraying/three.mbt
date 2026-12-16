// JS `WeakMap`, `WeakRef` and `FinalizationRegistry`, for state upstream keys by object
// identity. Keys must be JS objects: structs, enums with payloads, closures and external
// values qualify; `Int`, `String`, `Bool` and payload-less enum constructors do not.
// Values must not be `Option`, `Unit` or anything else whose JS form can be `undefined`.

///|
#cfg(target = "js")
#external
type JsWeakMap

#cfg(target = "native")
struct JsWeakMap {
  entries : Array[(@core.JsValue, @core.JsValue)]
}

///|
#cfg(target = "js")
extern "js" fn js_weak_map_new() -> JsWeakMap = "() => new WeakMap()"

///|
#cfg(target = "js")
extern "js" fn js_weak_map_get(
  map : JsWeakMap,
  key : @core.JsValue,
) -> @core.JsValue = "(m, k) => m.get(k)"

///|
#cfg(target = "js")
extern "js" fn js_weak_map_set(
  map : JsWeakMap,
  key : @core.JsValue,
  value : @core.JsValue,
) -> Unit = "(m, k, v) => { m.set(k, v); }"

///|
#cfg(target = "js")
extern "js" fn js_weak_map_has(map : JsWeakMap, key : @core.JsValue) -> Bool = "(m, k) => m.has(k)"

///|
#cfg(target = "js")
extern "js" fn js_weak_map_delete(map : JsWeakMap, key : @core.JsValue) -> Unit = "(m, k) => { m.delete(k); }"

///|
/// A JS `WeakMap` from `K` (by identity, `JsValue::of(key)`) to `V`.
#warnings("-unused_type_variable")
pub struct WeakMap[K, V] {
  priv map : JsWeakMap
}

///|
/// `new WeakMap()`.
pub fn[K, V] WeakMap::new() -> WeakMap[K, V] {
  { map: js_weak_map_new(), }
}

///|
/// `map.get( key )`; `undefined` is `None`.
#cfg(target = "js")
pub fn[K, V] WeakMap::get(self : WeakMap[K, V], key : K) -> V? {
  let value = js_weak_map_get(self.map, @core.JsValue::of(key))
  if value.is_undefined() {
    None
  } else {
    Some(value.cast())
  }
}

///|
/// `map.set( key, value )`.
#cfg(target = "js")
pub fn[K, V] WeakMap::set(self : WeakMap[K, V], key : K, value : V) -> Unit {
  js_weak_map_set(self.map, @core.JsValue::of(key), @core.JsValue::of(value))
}

///|
/// `map.has( key )`.
#cfg(target = "js")
pub fn[K, V] WeakMap::has(self : WeakMap[K, V], key : K) -> Bool {
  js_weak_map_has(self.map, @core.JsValue::of(key))
}

///|
/// `map.delete( key )`.
#cfg(target = "js")
pub fn[K, V] WeakMap::delete(self : WeakMap[K, V], key : K) -> Unit {
  js_weak_map_delete(self.map, @core.JsValue::of(key))
}

///|
/// A JS `WeakRef` to a `T`.
#cfg(target = "js")
#external
pub type WeakRef[T]

#cfg(target = "native")
pub struct WeakRef[T] {
  handle : @core.JsValue
}

///|
#cfg(target = "js")
extern "js" fn ffi_weak_ref_new(target : @core.JsValue) -> @core.JsValue = "(t) => new WeakRef(t)"

///|
#cfg(target = "js")
extern "js" fn ffi_weak_ref_deref(ref_ : @core.JsValue) -> @core.JsValue = "(r) => r.deref()"

///|
/// `new WeakRef( target )`.
#cfg(target = "js")
pub fn[T] WeakRef::new(target : T) -> WeakRef[T] {
  ffi_weak_ref_new(@core.JsValue::of(target)).cast()
}

///|
/// `ref.deref()`; a collected target is `None`.
#cfg(target = "js")
pub fn[T] WeakRef::deref(self : WeakRef[T]) -> T? {
  let value = ffi_weak_ref_deref(@core.JsValue::of(self))
  if value.is_undefined() {
    None
  } else {
    Some(value.cast())
  }
}

///|
/// A JS `FinalizationRegistry` whose held values are `H`.
#cfg(target = "js")
#external
pub type FinalizationRegistry[H]

#cfg(target = "native")
pub struct FinalizationRegistry[H] {
  handle : @core.JsValue
}

///|
#cfg(target = "js")
extern "js" fn ffi_finalization_registry_new(
  callback : (@core.JsValue) -> Unit,
) -> @core.JsValue = "(f) => new FinalizationRegistry(f)"

///|
#cfg(target = "js")
extern "js" fn ffi_finalization_registry_register(
  registry : @core.JsValue,
  target : @core.JsValue,
  held : @core.JsValue,
  token : @core.JsValue,
) -> Unit = "(r, t, h, k) => r.register(t, h, k)"

///|
#cfg(target = "js")
extern "js" fn ffi_finalization_registry_unregister(
  registry : @core.JsValue,
  token : @core.JsValue,
) -> Unit = "(r, k) => { r.unregister(k); }"

///|
/// `new FinalizationRegistry( callback )`.
#cfg(target = "js")
pub fn[H] FinalizationRegistry::new(
  callback : (H) -> Unit,
) -> FinalizationRegistry[H] {
  ffi_finalization_registry_new(fn(held) { callback(held.cast()) }).cast()
}

///|
/// `registry.register( target, held, token )`.
#cfg(target = "js")
pub fn[H, T, K] FinalizationRegistry::register(
  self : FinalizationRegistry[H],
  target : T,
  held : H,
  token : K,
) -> Unit {
  ffi_finalization_registry_register(
    @core.JsValue::of(self),
    @core.JsValue::of(target),
    @core.JsValue::of(held),
    @core.JsValue::of(token),
  )
}

///|
/// `registry.unregister( token )`.
#cfg(target = "js")
pub fn[H, K] FinalizationRegistry::unregister(
  self : FinalizationRegistry[H],
  token : K,
) -> Unit {
  ffi_finalization_registry_unregister(
    @core.JsValue::of(self),
    @core.JsValue::of(token),
  )
}


///|
#cfg(target = "native")
fn js_key_equal(a : @core.JsValue, b : @core.JsValue) -> Bool {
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
/// Native `WeakMap` over a typed side table (identity via `strict_equal`).
#cfg(target = "native")
fn js_weak_map_new() -> JsWeakMap {
  { entries: [], }
}

///|
#cfg(target = "native")
fn js_weak_map_get(map : JsWeakMap, key : @core.JsValue) -> @core.JsValue {
  for (k2, v) in map.entries {
    if js_key_equal(k2, key) {
      return v
    }
  }
  @core.JsValue::undefined()
}

///|
#cfg(target = "native")
fn js_weak_map_set(
  map : JsWeakMap,
  key : @core.JsValue,
  value : @core.JsValue,
) -> Unit {
  for i in 0..<map.entries.length() {
    if js_key_equal(map.entries[i].0, key) {
      map.entries[i] = (key, value)
      return
    }
  }
  map.entries.push((key, value))
}

///|
#cfg(target = "native")
fn js_weak_map_has(map : JsWeakMap, key : @core.JsValue) -> Bool {
  for (k2, _) in map.entries {
    if js_key_equal(k2, key) {
      return true
    }
  }
  false
}

///|
#cfg(target = "native")
fn js_weak_map_delete(map : JsWeakMap, key : @core.JsValue) -> Unit {
  let mut i = 0
  while i < map.entries.length() {
    if js_key_equal(map.entries[i].0, key) {
      ignore(map.entries.remove(i))
    } else {
      i += 1
    }
  }
}

///|
#cfg(target = "native")
pub fn[K : @core.JsBox, V : @core.JsBox] WeakMap::set(
  self : WeakMap[K, V],
  key : K,
  value : V,
) -> Unit {
  js_weak_map_set(
    self.map, @core.JsValue::of(key), @core.JsValue::of(value),
  )
}

///|
#cfg(target = "native")
pub fn[K : @core.JsBox, V : @core.JsUnbox] WeakMap::get(
  self : WeakMap[K, V],
  key : K,
) -> V? {
  let value = js_weak_map_get(self.map, @core.JsValue::of(key))
  if value.is_undefined() {
    None
  } else {
    Some(value.cast())
  }
}

///|
#cfg(target = "native")
pub fn[K : @core.JsBox, V] WeakMap::has(self : WeakMap[K, V], key : K) -> Bool {
  js_weak_map_has(self.map, @core.JsValue::of(key))
}

///|
#cfg(target = "native")
pub fn[K : @core.JsBox, V] WeakMap::delete(
  self : WeakMap[K, V],
  key : K,
) -> Unit {
  js_weak_map_delete(self.map, @core.JsValue::of(key))
}

///|
/// Native `WeakRef` registry: targets are held strongly (no GC
/// finalization on native — documented divergence), by index.
#cfg(target = "native")
let _weak_ref_targets : Array[@core.JsValue] = []

///|
#cfg(target = "native")
fn ffi_weak_ref_new(target : @core.JsValue) -> @core.JsValue {
  _weak_ref_targets.push(target)
  let obj : Map[String, @core.JsValue] = Map([])
  obj["$weakref"] =
    @core.JsValue::NumV((_weak_ref_targets.length() - 1).to_double())
  @core.JsValue::ObjV(obj)
}

///|
#cfg(target = "native")
fn ffi_weak_ref_deref(ref_ : @core.JsValue) -> @core.JsValue {
  match ref_ {
    @core.JsValue::ObjV(m) =>
      match m.get("$weakref") {
        Some(@core.JsValue::NumV(n)) => _weak_ref_targets[n.to_int()]
        _ => @core.JsValue::undefined()
      }
    _ => @core.JsValue::undefined()
  }
}

///|
#cfg(target = "native")
pub impl[T] @core.JsBox for WeakRef[T] with fn js_box(
  self : WeakRef[T],
) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub impl[T] @core.JsUnbox for WeakRef[T] with fn js_unbox(
  v : @core.JsValue,
) -> WeakRef[T] {
  { handle: v, }
}

///|
#cfg(target = "native")
pub fn[T : @core.JsBox] WeakRef::new(target : T) -> WeakRef[T] {
  { handle: ffi_weak_ref_new(@core.JsValue::of(target)), }
}

///|
#cfg(target = "native")
pub fn[T : @core.JsUnbox] WeakRef::deref(self : WeakRef[T]) -> T? {
  let value = ffi_weak_ref_deref(self.handle)
  if value.is_undefined() {
    None
  } else {
    Some(value.cast())
  }
}

///|
/// Native `FinalizationRegistry`: entries are recorded but the
/// callback never fires (no GC finalization on native).
#cfg(target = "native")
let _fin_callbacks : Array[(@core.JsValue) -> Unit] = []

///|
#cfg(target = "native")
let _fin_entries : Array[(Int32, @core.JsValue)] = []

///|
#cfg(target = "native")
fn ffi_finalization_registry_new(
  callback : (@core.JsValue) -> Unit,
) -> @core.JsValue {
  _fin_callbacks.push(callback)
  let obj : Map[String, @core.JsValue] = Map([])
  obj["$finreg"] =
    @core.JsValue::NumV((_fin_callbacks.length() - 1).to_double())
  @core.JsValue::ObjV(obj)
}

///|
#cfg(target = "native")
fn ffi_fin_reg_id(registry : @core.JsValue) -> Int32 {
  match registry {
    @core.JsValue::ObjV(m) =>
      match m.get("$finreg") {
        Some(@core.JsValue::NumV(n)) => n.to_int()
        _ => -1
      }
    _ => -1
  }
}

///|
#cfg(target = "native")
fn ffi_finalization_registry_register(
  registry : @core.JsValue,
  _target : @core.JsValue,
  _held : @core.JsValue,
  token : @core.JsValue,
) -> Unit {
  _fin_entries.push((ffi_fin_reg_id(registry), token))
}

///|
#cfg(target = "native")
fn ffi_finalization_registry_unregister(
  registry : @core.JsValue,
  token : @core.JsValue,
) -> Unit {
  let reg = ffi_fin_reg_id(registry)
  let mut i = 0
  while i < _fin_entries.length() {
    let (r, t) = _fin_entries[i]
    if r == reg && t.strict_equal(token) {
      ignore(_fin_entries.remove(i))
    } else {
      i += 1
    }
  }
}

///|
#cfg(target = "native")
pub impl[H] @core.JsBox for FinalizationRegistry[H] with fn js_box(
  self : FinalizationRegistry[H],
) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub impl[H] @core.JsUnbox for FinalizationRegistry[H] with fn js_unbox(
  v : @core.JsValue,
) -> FinalizationRegistry[H] {
  { handle: v, }
}

///|
#cfg(target = "native")
pub fn[H : @core.JsUnbox] FinalizationRegistry::new(
  callback : (H) -> Unit,
) -> FinalizationRegistry[H] {
  {
    handle: ffi_finalization_registry_new(held => callback(held.cast())),
  }
}

///|
#cfg(target = "native")
pub fn[H : @core.JsBox, T : @core.JsBox, K : @core.JsBox] FinalizationRegistry::register(
  self : FinalizationRegistry[H],
  target : T,
  held : H,
  token : K,
) -> Unit {
  ffi_finalization_registry_register(
    self.handle,
    @core.JsValue::of(target),
    @core.JsValue::of(held),
    @core.JsValue::of(token),
  )
}

///|
#cfg(target = "native")
pub fn[H, K : @core.JsBox] FinalizationRegistry::unregister(
  self : FinalizationRegistry[H],
  token : K,
) -> Unit {
  ffi_finalization_registry_unregister(self.handle, @core.JsValue::of(token))
}

///|
/// A `WeakMap` value boxed whole (its entry pairs, already boxed).
#cfg(target = "native")
pub impl[K, V] @core.JsBox for WeakMap[K, V] with fn js_box(
  self : WeakMap[K, V],
) -> @core.JsValue {
  @core.JsValue::ArrV(
    self.map.entries.map(e => @core.JsValue::ArrV([e.0, e.1])),
  )
}

///|
#cfg(target = "native")
pub impl[K, V] @core.JsUnbox for WeakMap[K, V] with fn js_unbox(
  v : @core.JsValue,
) -> WeakMap[K, V] {
  match v {
    @core.JsValue::ArrV(entries) => {
      let pairs : Array[(@core.JsValue, @core.JsValue)] = []
      for e in entries {
        match e {
          @core.JsValue::ArrV(pair) =>
            match pair {
              [k, val] => pairs.push((k, val))
              _ => abort("WeakMap unbox: bad entry")
            }
          _ => abort("WeakMap unbox: bad entry")
        }
      }
      { map: { entries: pairs, }, }
    }
    _ => abort("WeakMap unbox: expected array")
  }
}
