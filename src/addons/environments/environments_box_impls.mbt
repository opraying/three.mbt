// Native/JS identity boxing for this package's structs.

///|
#cfg(target = "native")
let _environmentResource_box_store : Array[EnvironmentResource] = []

///|
#cfg(target = "native")
impl @core.JsBox for EnvironmentResource with fn js_box(self : EnvironmentResource) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_environmentResource_box_store, self, "EnvironmentResource")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for EnvironmentResource with fn js_unbox(v : @core.JsValue) -> EnvironmentResource {
  @core.jsbox_unwrap_value(_environmentResource_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for EnvironmentResource with fn js_box(self : EnvironmentResource) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for EnvironmentResource with fn js_unbox(v : @core.JsValue) -> EnvironmentResource {
  v.cast()
}
