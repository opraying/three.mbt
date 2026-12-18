// Native/JS identity boxing for this package's structs.

///|
#cfg(target="native")
let _nodeLoader_box_store : Array[NodeLoader] = []

///|
#cfg(target="native")
pub impl @core.JsBox for NodeLoader with fn js_box(self : NodeLoader) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_nodeLoader_box_store, self, "NodeLoader")
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for NodeLoader with fn js_unbox(v : @core.JsValue) -> NodeLoader {
  @core.jsbox_unwrap_value(_nodeLoader_box_store, v)
}

///|
#cfg(target="js")
pub impl @core.JsBox for NodeLoader with fn js_box(self : NodeLoader) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target="js")
pub impl @core.JsUnbox for NodeLoader with fn js_unbox(v : @core.JsValue) -> NodeLoader {
  v.cast()
}

///|
#cfg(target="native")
let _nodeMaterialLoader_box_store : Array[NodeMaterialLoader] = []

///|
#cfg(target="native")
pub impl @core.JsBox for NodeMaterialLoader with fn js_box(
  self : NodeMaterialLoader,
) -> @core.JsValue {
  @core.jsbox_wrap_tagged(
    _nodeMaterialLoader_box_store, self, "NodeMaterialLoader",
  )
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for NodeMaterialLoader with fn js_unbox(
  v : @core.JsValue,
) -> NodeMaterialLoader {
  @core.jsbox_unwrap_value(_nodeMaterialLoader_box_store, v)
}

///|
#cfg(target="js")
pub impl @core.JsBox for NodeMaterialLoader with fn js_box(
  self : NodeMaterialLoader,
) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target="js")
pub impl @core.JsUnbox for NodeMaterialLoader with fn js_unbox(
  v : @core.JsValue,
) -> NodeMaterialLoader {
  v.cast()
}

///|
#cfg(target="native")
let _nodeObjectLoader_box_store : Array[NodeObjectLoader] = []

///|
#cfg(target="native")
pub impl @core.JsBox for NodeObjectLoader with fn js_box(
  self : NodeObjectLoader,
) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_nodeObjectLoader_box_store, self, "NodeObjectLoader")
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for NodeObjectLoader with fn js_unbox(v : @core.JsValue) -> NodeObjectLoader {
  @core.jsbox_unwrap_value(_nodeObjectLoader_box_store, v)
}

///|
#cfg(target="js")
pub impl @core.JsBox for NodeObjectLoader with fn js_box(
  self : NodeObjectLoader,
) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target="js")
pub impl @core.JsUnbox for NodeObjectLoader with fn js_unbox(v : @core.JsValue) -> NodeObjectLoader {
  v.cast()
}
