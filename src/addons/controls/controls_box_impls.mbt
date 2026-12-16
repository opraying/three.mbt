// Native/JS identity boxing for this package's structs.

///|
#cfg(target = "native")
let _arcballState_box_store : Array[ArcballState] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for ArcballState with fn js_box(self : ArcballState) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_arcballState_box_store, self, "ArcballState")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for ArcballState with fn js_unbox(v : @core.JsValue) -> ArcballState {
  @core.jsbox_unwrap_value(_arcballState_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for ArcballState with fn js_box(self : ArcballState) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for ArcballState with fn js_unbox(v : @core.JsValue) -> ArcballState {
  v.cast()
}

///|
#cfg(target = "native")
let _arcballInput_box_store : Array[ArcballInput] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for ArcballInput with fn js_box(self : ArcballInput) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_arcballInput_box_store, self, "ArcballInput")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for ArcballInput with fn js_unbox(v : @core.JsValue) -> ArcballInput {
  @core.jsbox_unwrap_value(_arcballInput_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for ArcballInput with fn js_box(self : ArcballInput) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for ArcballInput with fn js_unbox(v : @core.JsValue) -> ArcballInput {
  v.cast()
}

///|
#cfg(target = "native")
let _arcballMouse_box_store : Array[ArcballMouse] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for ArcballMouse with fn js_box(self : ArcballMouse) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_arcballMouse_box_store, self, "ArcballMouse")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for ArcballMouse with fn js_unbox(v : @core.JsValue) -> ArcballMouse {
  @core.jsbox_unwrap_value(_arcballMouse_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for ArcballMouse with fn js_box(self : ArcballMouse) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for ArcballMouse with fn js_unbox(v : @core.JsValue) -> ArcballMouse {
  v.cast()
}

///|
#cfg(target = "native")
let _arcballMouseAction_box_store : Array[ArcballMouseAction] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for ArcballMouseAction with fn js_box(self : ArcballMouseAction) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_arcballMouseAction_box_store, self, "ArcballMouseAction")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for ArcballMouseAction with fn js_unbox(v : @core.JsValue) -> ArcballMouseAction {
  @core.jsbox_unwrap_value(_arcballMouseAction_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for ArcballMouseAction with fn js_box(self : ArcballMouseAction) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for ArcballMouseAction with fn js_unbox(v : @core.JsValue) -> ArcballMouseAction {
  v.cast()
}

///|
#cfg(target = "native")
let _arcballTransformation_box_store : Array[ArcballTransformation] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for ArcballTransformation with fn js_box(self : ArcballTransformation) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_arcballTransformation_box_store, self, "ArcballTransformation")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for ArcballTransformation with fn js_unbox(v : @core.JsValue) -> ArcballTransformation {
  @core.jsbox_unwrap_value(_arcballTransformation_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for ArcballTransformation with fn js_box(self : ArcballTransformation) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for ArcballTransformation with fn js_unbox(v : @core.JsValue) -> ArcballTransformation {
  v.cast()
}

///|
#cfg(target = "native")
let _arcballControls_box_store : Array[ArcballControls] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for ArcballControls with fn js_box(self : ArcballControls) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_arcballControls_box_store, self, "ArcballControls")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for ArcballControls with fn js_unbox(v : @core.JsValue) -> ArcballControls {
  @core.jsbox_unwrap_value(_arcballControls_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for ArcballControls with fn js_box(self : ArcballControls) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for ArcballControls with fn js_unbox(v : @core.JsValue) -> ArcballControls {
  v.cast()
}

///|
#cfg(target = "native")
let _arcballCenter_box_store : Array[ArcballCenter] = []

///|
#cfg(target = "native")
impl @core.JsBox for ArcballCenter with fn js_box(self : ArcballCenter) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_arcballCenter_box_store, self, "ArcballCenter")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for ArcballCenter with fn js_unbox(v : @core.JsValue) -> ArcballCenter {
  @core.jsbox_unwrap_value(_arcballCenter_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for ArcballCenter with fn js_box(self : ArcballCenter) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for ArcballCenter with fn js_unbox(v : @core.JsValue) -> ArcballCenter {
  v.cast()
}

///|
#cfg(target = "native")
let _dragControls_box_store : Array[DragControls] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for DragControls with fn js_box(self : DragControls) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_dragControls_box_store, self, "DragControls")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for DragControls with fn js_unbox(v : @core.JsValue) -> DragControls {
  @core.jsbox_unwrap_value(_dragControls_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for DragControls with fn js_box(self : DragControls) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for DragControls with fn js_unbox(v : @core.JsValue) -> DragControls {
  v.cast()
}

///|
#cfg(target = "native")
let _firstPersonControls_box_store : Array[FirstPersonControls] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for FirstPersonControls with fn js_box(self : FirstPersonControls) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_firstPersonControls_box_store, self, "FirstPersonControls")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for FirstPersonControls with fn js_unbox(v : @core.JsValue) -> FirstPersonControls {
  @core.jsbox_unwrap_value(_firstPersonControls_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for FirstPersonControls with fn js_box(self : FirstPersonControls) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for FirstPersonControls with fn js_unbox(v : @core.JsValue) -> FirstPersonControls {
  v.cast()
}

///|
#cfg(target = "native")
let _flyMoveState_box_store : Array[FlyMoveState] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for FlyMoveState with fn js_box(self : FlyMoveState) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_flyMoveState_box_store, self, "FlyMoveState")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for FlyMoveState with fn js_unbox(v : @core.JsValue) -> FlyMoveState {
  @core.jsbox_unwrap_value(_flyMoveState_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for FlyMoveState with fn js_box(self : FlyMoveState) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for FlyMoveState with fn js_unbox(v : @core.JsValue) -> FlyMoveState {
  v.cast()
}

///|
#cfg(target = "native")
let _flyControls_box_store : Array[FlyControls] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for FlyControls with fn js_box(self : FlyControls) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_flyControls_box_store, self, "FlyControls")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for FlyControls with fn js_unbox(v : @core.JsValue) -> FlyControls {
  @core.jsbox_unwrap_value(_flyControls_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for FlyControls with fn js_box(self : FlyControls) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for FlyControls with fn js_unbox(v : @core.JsValue) -> FlyControls {
  v.cast()
}

///|
#cfg(target = "native")
let _orbitControls_box_store : Array[OrbitControls] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for OrbitControls with fn js_box(self : OrbitControls) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_orbitControls_box_store, self, "OrbitControls")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for OrbitControls with fn js_unbox(v : @core.JsValue) -> OrbitControls {
  @core.jsbox_unwrap_value(_orbitControls_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for OrbitControls with fn js_box(self : OrbitControls) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for OrbitControls with fn js_unbox(v : @core.JsValue) -> OrbitControls {
  v.cast()
}

///|
#cfg(target = "native")
let _pointerLockControls_box_store : Array[PointerLockControls] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for PointerLockControls with fn js_box(self : PointerLockControls) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_pointerLockControls_box_store, self, "PointerLockControls")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for PointerLockControls with fn js_unbox(v : @core.JsValue) -> PointerLockControls {
  @core.jsbox_unwrap_value(_pointerLockControls_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for PointerLockControls with fn js_box(self : PointerLockControls) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for PointerLockControls with fn js_unbox(v : @core.JsValue) -> PointerLockControls {
  v.cast()
}

///|
#cfg(target = "native")
let _trackballScreen_box_store : Array[TrackballScreen] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for TrackballScreen with fn js_box(self : TrackballScreen) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_trackballScreen_box_store, self, "TrackballScreen")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for TrackballScreen with fn js_unbox(v : @core.JsValue) -> TrackballScreen {
  @core.jsbox_unwrap_value(_trackballScreen_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for TrackballScreen with fn js_box(self : TrackballScreen) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for TrackballScreen with fn js_unbox(v : @core.JsValue) -> TrackballScreen {
  v.cast()
}

///|
#cfg(target = "native")
let _trackballControls_box_store : Array[TrackballControls] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for TrackballControls with fn js_box(self : TrackballControls) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_trackballControls_box_store, self, "TrackballControls")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for TrackballControls with fn js_unbox(v : @core.JsValue) -> TrackballControls {
  @core.jsbox_unwrap_value(_trackballControls_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for TrackballControls with fn js_box(self : TrackballControls) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for TrackballControls with fn js_unbox(v : @core.JsValue) -> TrackballControls {
  v.cast()
}

///|
#cfg(target = "native")
let _transformControlsPointer_box_store : Array[TransformControlsPointer] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for TransformControlsPointer with fn js_box(self : TransformControlsPointer) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_transformControlsPointer_box_store, self, "TransformControlsPointer")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for TransformControlsPointer with fn js_unbox(v : @core.JsValue) -> TransformControlsPointer {
  @core.jsbox_unwrap_value(_transformControlsPointer_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for TransformControlsPointer with fn js_box(self : TransformControlsPointer) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for TransformControlsPointer with fn js_unbox(v : @core.JsValue) -> TransformControlsPointer {
  v.cast()
}

///|
#cfg(target = "native")
let _transformControls_box_store : Array[TransformControls] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for TransformControls with fn js_box(self : TransformControls) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_transformControls_box_store, self, "TransformControls")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for TransformControls with fn js_unbox(v : @core.JsValue) -> TransformControls {
  @core.jsbox_unwrap_value(_transformControls_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for TransformControls with fn js_box(self : TransformControls) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for TransformControls with fn js_unbox(v : @core.JsValue) -> TransformControls {
  v.cast()
}

///|
#cfg(target = "native")
let _transformControlsState_box_store : Array[TransformControlsState] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for TransformControlsState with fn js_box(self : TransformControlsState) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_transformControlsState_box_store, self, "TransformControlsState")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for TransformControlsState with fn js_unbox(v : @core.JsValue) -> TransformControlsState {
  @core.jsbox_unwrap_value(_transformControlsState_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for TransformControlsState with fn js_box(self : TransformControlsState) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for TransformControlsState with fn js_unbox(v : @core.JsValue) -> TransformControlsState {
  v.cast()
}

///|
#cfg(target = "native")
let _transformControlsMaterialLib_box_store : Array[TransformControlsMaterialLib] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for TransformControlsMaterialLib with fn js_box(self : TransformControlsMaterialLib) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_transformControlsMaterialLib_box_store, self, "TransformControlsMaterialLib")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for TransformControlsMaterialLib with fn js_unbox(v : @core.JsValue) -> TransformControlsMaterialLib {
  @core.jsbox_unwrap_value(_transformControlsMaterialLib_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for TransformControlsMaterialLib with fn js_box(self : TransformControlsMaterialLib) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for TransformControlsMaterialLib with fn js_unbox(v : @core.JsValue) -> TransformControlsMaterialLib {
  v.cast()
}

///|
#cfg(target = "native")
let _transformHandleDef_box_store : Array[TransformHandleDef] = []

///|
#cfg(target = "native")
impl @core.JsBox for TransformHandleDef with fn js_box(self : TransformHandleDef) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_transformHandleDef_box_store, self, "TransformHandleDef")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for TransformHandleDef with fn js_unbox(v : @core.JsValue) -> TransformHandleDef {
  @core.jsbox_unwrap_value(_transformHandleDef_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for TransformHandleDef with fn js_box(self : TransformHandleDef) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for TransformHandleDef with fn js_unbox(v : @core.JsValue) -> TransformHandleDef {
  v.cast()
}

///|
#cfg(target = "native")
pub impl @core.JsBox for MapControls with fn js_box(self : MapControls) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for MapControls with fn js_unbox(v : @core.JsValue) -> MapControls {
  { handle: v, }
}

///|
#cfg(target = "js")
pub impl @core.JsBox for MapControls with fn js_box(self : MapControls) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for MapControls with fn js_unbox(v : @core.JsValue) -> MapControls {
  v.cast()
}
