// Real native twins for the KTX2 task-cache WeakMap helpers (the
// cache global initializes at package load, so these must never abort).

///|
#cfg(target = "native")
fn ktx2_key_equal(a : @core.JsValue, b : @core.JsValue) -> Bool {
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
fn ktx2_weak_entries(
  map : Ktx2WeakMap,
) -> Array[@core.JsValue] {
  match map.handle.get("__entries") {
    @core.JsValue::ArrV(items) => items
    _ => []
  }
}

///|
#cfg(target = "native")
fn ktx2_weak_map_new() -> Ktx2WeakMap {
  let obj : Map[String, @core.JsValue] = Map([])
  obj["__entries"] = @core.JsValue::ArrV([])
  { handle: @core.JsValue::ObjV(obj), }
}

///|
#cfg(target = "native")
fn ktx2_weak_map_has(map : Ktx2WeakMap, key : @core.JsValue) -> Bool {
  for entry in ktx2_weak_entries(map) {
    match entry {
      @core.JsValue::ArrV(pair) =>
        if pair.length() == 2 && ktx2_key_equal(pair[0], key) {
          return true
        }
      _ => ()
    }
  }
  false
}

///|
#cfg(target = "native")
fn ktx2_weak_map_get(
  map : Ktx2WeakMap,
  key : @core.JsValue,
) -> @core.JsValue {
  for entry in ktx2_weak_entries(map) {
    match entry {
      @core.JsValue::ArrV(pair) =>
        if pair.length() == 2 && ktx2_key_equal(pair[0], key) {
          return pair[1]
        }
      _ => ()
    }
  }
  @core.JsValue::undefined()
}

///|
#cfg(target = "native")
fn ktx2_weak_map_set(
  map : Ktx2WeakMap,
  key : @core.JsValue,
  value : @core.JsValue,
) -> Unit {
  let entries = ktx2_weak_entries(map)
  for i in 0..<entries.length() {
    match entries[i] {
      @core.JsValue::ArrV(pair) =>
        if pair.length() == 2 && ktx2_key_equal(pair[0], key) {
          entries[i] = @core.JsValue::ArrV([key, value])
          return
        }
      _ => ()
    }
  }
  entries.push(@core.JsValue::ArrV([key, value]))
}
