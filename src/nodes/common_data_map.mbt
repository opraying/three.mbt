// renderers/common/DataMap.js

///|
/// Per-object data keyed by identity (a JS `WeakMap`). Upstream's `{}` is the record
/// `make()` returns; the classes extending `DataMap` keep one per key kind.
pub struct DataMap[K, V] {
  mut data : @webgl.WeakMap[K, V]
  priv make : () -> V
}

///|
/// `new DataMap()`, with the constructor of the empty record.
pub fn[K, V] DataMap::new(make : () -> V) -> DataMap[K, V] {
  { data: @webgl.WeakMap::new(), make, }
}

///|
/// `get( object )`: the object's record, created on first use.
#cfg(target = "js")
pub fn[K, V] DataMap::get(self : DataMap[K, V], object : K) -> V {
  match self.data.get(object) {
    Some(map) => map
    None => {
      let map = (self.make)()
      self.data.set(object, map)
      map
    }
  }
}

///|
/// `delete( object )`: the removed record; `None` is `null`.
#cfg(target = "js")
pub fn[K, V] DataMap::delete(self : DataMap[K, V], object : K) -> V? {
  let mut map = None
  if self.data.has(object) {
    map = self.data.get(object)
    self.data.delete(object)
  }
  map
}

///|
/// `has( object )`.
#cfg(target = "js")
pub fn[K, V] DataMap::has(self : DataMap[K, V], object : K) -> Bool {
  self.data.has(object)
}

///|
/// `dispose()`.
pub fn[K, V] DataMap::dispose(self : DataMap[K, V]) -> Unit {
  self.data = @webgl.WeakMap::new()
}

///|
#cfg(target = "js")
#external
priv type RefSetHandle

#cfg(target = "native")
priv struct RefSetHandle {
  handle : @core.JsValue
}

///|
#cfg(target = "js")
extern "js" fn ref_set_new() -> RefSetHandle = "() => new Set()"

///|
#cfg(target = "js")
extern "js" fn ref_set_add(set : RefSetHandle, value : @core.JsValue) -> Unit = "(s, v) => { s.add(v); }"

///|
#cfg(target = "js")
extern "js" fn ref_set_delete(
  set : RefSetHandle,
  value : @core.JsValue,
) -> Unit = "(s, v) => { s.delete(v); }"

///|
#cfg(target = "js")
extern "js" fn ref_set_has(set : RefSetHandle, value : @core.JsValue) -> Bool = "(s, v) => s.has(v)"

///|
#cfg(target = "js")
extern "js" fn ref_set_clear(set : RefSetHandle) -> Unit = "(s) => { s.clear(); }"

///|
#cfg(target = "js")
extern "js" fn ref_set_size(set : RefSetHandle) -> Int32 = "(s) => s.size"

///|
#cfg(target = "js")
extern "js" fn ref_set_each(
  set : RefSetHandle,
  f : (@core.JsValue) -> Unit,
) -> Unit = "(s, f) => { for (const v of s) f(v); }"

///|
/// A JS `Set` of object identities in insertion order (the `_tracked` sets of weak
/// references, `bindGroups` of texture data, ...). `each` iterates live, as `for...of`
/// does: values deleted during the loop are skipped, values added are visited.
#warnings("-unused_type_variable")
pub struct RefSet[T] {
  priv set : RefSetHandle
}

///|
/// `new Set()`.
pub fn[T] RefSet::new() -> RefSet[T] {
  { set: ref_set_new(), }
}

///|
/// `set.add( value )`.
#cfg(target = "js")
pub fn[T] RefSet::add(self : RefSet[T], value : T) -> Unit {
  ref_set_add(self.set, @core.JsValue::of(value))
}

///|
/// `set.delete( value )`.
#cfg(target = "js")
pub fn[T] RefSet::delete(self : RefSet[T], value : T) -> Unit {
  ref_set_delete(self.set, @core.JsValue::of(value))
}

///|
/// `set.has( value )`.
#cfg(target = "js")
pub fn[T] RefSet::has(self : RefSet[T], value : T) -> Bool {
  ref_set_has(self.set, @core.JsValue::of(value))
}

///|
/// `set.clear()`.
pub fn[T] RefSet::clear(self : RefSet[T]) -> Unit {
  ref_set_clear(self.set)
}

///|
/// `set.size`.
pub fn[T] RefSet::size(self : RefSet[T]) -> Int32 {
  ref_set_size(self.set)
}

///|
/// `for ( const value of set ) f( value )`.
#cfg(target = "js")
pub fn[T] RefSet::each(self : RefSet[T], f : (T) -> Unit) -> Unit {
  ref_set_each(self.set, fn(v) { f(v.cast()) })
}

///|
#cfg(target = "native")
pub fn[K : @core.JsBox, V : @core.JsBox + @core.JsUnbox] DataMap::get(
  self : DataMap[K, V],
  object : K,
) -> V {
  match self.data.get(object) {
    Some(map) => map
    None => {
      let map = (self.make)()
      self.data.set(object, map)
      map
    }
  }
}

///|
#cfg(target = "native")
pub fn[K : @core.JsBox, V : @core.JsUnbox] DataMap::delete(
  self : DataMap[K, V],
  object : K,
) -> V? {
  let mut map = None
  if self.data.has(object) {
    map = self.data.get(object)
    self.data.delete(object)
  }
  map
}

///|
#cfg(target = "native")
pub fn[K : @core.JsBox, V] DataMap::has(self : DataMap[K, V], object : K) -> Bool {
  self.data.has(object)
}

///|
#cfg(target = "native")
pub fn[T : @core.JsBox] RefSet::add(self : RefSet[T], value : T) -> Unit {
  ref_set_add(self.set, @core.JsValue::of(value))
}

///|
#cfg(target = "native")
pub fn[T : @core.JsBox] RefSet::delete(self : RefSet[T], value : T) -> Unit {
  ref_set_delete(self.set, @core.JsValue::of(value))
}

///|
#cfg(target = "native")
pub fn[T : @core.JsBox] RefSet::has(self : RefSet[T], value : T) -> Bool {
  ref_set_has(self.set, @core.JsValue::of(value))
}

///|
#cfg(target = "native")
pub fn[T : @core.JsUnbox] RefSet::each(self : RefSet[T], f : (T) -> Unit) -> Unit {
  ref_set_each(self.set, fn(v) { f(v.cast()) })
}

///|
#cfg(target = "native")
fn ref_set_key_equal(a : @core.JsValue, b : @core.JsValue) -> Bool {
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
fn ref_set_items(set : RefSetHandle) -> Array[@core.JsValue] {
  match set.handle {
    @core.JsValue::ObjV(m) =>
      match m.get("$set") {
        Some(@core.JsValue::ArrV(items)) => items
        _ => []
      }
    _ => []
  }
}

///|
#cfg(target = "native")
fn ref_set_new() -> RefSetHandle {
  let obj : Map[String, @core.JsValue] = Map([])
  obj["$set"] = @core.JsValue::ArrV([])
  { handle: @core.JsValue::ObjV(obj), }
}

///|
#cfg(target = "native")
fn ref_set_add(set : RefSetHandle, value : @core.JsValue) -> Unit {
  let items = ref_set_items(set)
  for existing in items {
    if ref_set_key_equal(existing, value) {
      return
    }
  }
  items.push(value)
}

///|
#cfg(target = "native")
fn ref_set_delete(set : RefSetHandle, value : @core.JsValue) -> Unit {
  let items = ref_set_items(set)
  let mut i = 0
  while i < items.length() {
    if ref_set_key_equal(items[i], value) {
      ignore(items.remove(i))
    } else {
      i += 1
    }
  }
}

///|
#cfg(target = "native")
fn ref_set_has(set : RefSetHandle, value : @core.JsValue) -> Bool {
  for existing in ref_set_items(set) {
    if ref_set_key_equal(existing, value) {
      return true
    }
  }
  false
}

///|
#cfg(target = "native")
fn ref_set_clear(set : RefSetHandle) -> Unit {
  match set.handle {
    @core.JsValue::ObjV(m) => m["$set"] = @core.JsValue::ArrV([])
    _ => ()
  }
}

///|
#cfg(target = "native")
fn ref_set_size(set : RefSetHandle) -> Int32 {
  ref_set_items(set).length()
}

///|
#cfg(target = "native")
fn ref_set_each(set : RefSetHandle, f : (@core.JsValue) -> Unit) -> Unit {
  for v in ref_set_items(set) {
    f(v)
  }
}
