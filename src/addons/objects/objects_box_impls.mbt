// Native/JS identity boxing for this package's structs.

///|
#cfg(target = "native")
let _lensflareElement_box_store : Array[LensflareElement] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for LensflareElement with fn js_box(self : LensflareElement) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_lensflareElement_box_store, self, "LensflareElement")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for LensflareElement with fn js_unbox(v : @core.JsValue) -> LensflareElement {
  @core.jsbox_unwrap_value(_lensflareElement_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for LensflareElement with fn js_box(self : LensflareElement) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for LensflareElement with fn js_unbox(v : @core.JsValue) -> LensflareElement {
  v.cast()
}

///|
#cfg(target = "native")
let _lensflareMeshSharedValues_box_store : Array[LensflareMeshSharedValues] = []

///|
#cfg(target = "native")
impl @core.JsBox for LensflareMeshSharedValues with fn js_box(self : LensflareMeshSharedValues) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_lensflareMeshSharedValues_box_store, self, "LensflareMeshSharedValues")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for LensflareMeshSharedValues with fn js_unbox(v : @core.JsValue) -> LensflareMeshSharedValues {
  @core.jsbox_unwrap_value(_lensflareMeshSharedValues_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for LensflareMeshSharedValues with fn js_box(self : LensflareMeshSharedValues) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for LensflareMeshSharedValues with fn js_unbox(v : @core.JsValue) -> LensflareMeshSharedValues {
  v.cast()
}

///|
#cfg(target = "native")
let _marchingCubesColor_box_store : Array[MarchingCubesColor] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for MarchingCubesColor with fn js_box(self : MarchingCubesColor) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_marchingCubesColor_box_store, self, "MarchingCubesColor")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for MarchingCubesColor with fn js_unbox(v : @core.JsValue) -> MarchingCubesColor {
  @core.jsbox_unwrap_value(_marchingCubesColor_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for MarchingCubesColor with fn js_box(self : MarchingCubesColor) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for MarchingCubesColor with fn js_unbox(v : @core.JsValue) -> MarchingCubesColor {
  v.cast()
}

///|
#cfg(target = "native")
let _shaderDefinition_box_store : Array[ShaderDefinition] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for ShaderDefinition with fn js_box(self : ShaderDefinition) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_shaderDefinition_box_store, self, "ShaderDefinition")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for ShaderDefinition with fn js_unbox(v : @core.JsValue) -> ShaderDefinition {
  @core.jsbox_unwrap_value(_shaderDefinition_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for ShaderDefinition with fn js_box(self : ShaderDefinition) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for ShaderDefinition with fn js_unbox(v : @core.JsValue) -> ShaderDefinition {
  v.cast()
}

///|
#cfg(target = "native")
let _waterNode_box_store : Array[WaterNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for WaterNode with fn js_box(self : WaterNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_waterNode_box_store, self, "WaterNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for WaterNode with fn js_unbox(v : @core.JsValue) -> WaterNode {
  @core.jsbox_unwrap_value(_waterNode_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for WaterNode with fn js_box(self : WaterNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for WaterNode with fn js_unbox(v : @core.JsValue) -> WaterNode {
  v.cast()
}

///|
#cfg(target = "native")
pub impl @core.JsBox for GroundedSkybox with fn js_box(self : GroundedSkybox) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for GroundedSkybox with fn js_unbox(v : @core.JsValue) -> GroundedSkybox {
  { handle: v, }
}

///|
#cfg(target = "js")
pub impl @core.JsBox for GroundedSkybox with fn js_box(self : GroundedSkybox) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for GroundedSkybox with fn js_unbox(v : @core.JsValue) -> GroundedSkybox {
  v.cast()
}
