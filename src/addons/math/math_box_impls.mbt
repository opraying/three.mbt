// Native/JS identity boxing for this package's structs.

///|
#cfg(target = "native")
let _simplexNoise_box_store : Array[SimplexNoise] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for SimplexNoise with fn js_box(self : SimplexNoise) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_simplexNoise_box_store, self, "SimplexNoise")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for SimplexNoise with fn js_unbox(v : @core.JsValue) -> SimplexNoise {
  @core.jsbox_unwrap_value(_simplexNoise_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for SimplexNoise with fn js_box(self : SimplexNoise) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for SimplexNoise with fn js_unbox(v : @core.JsValue) -> SimplexNoise {
  v.cast()
}
