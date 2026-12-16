// Native/JS identity boxing for this package's structs.

///|
#cfg(target = "native")
let _morphedAttributes_box_store : Array[MorphedAttributes] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for MorphedAttributes with fn js_box(self : MorphedAttributes) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_morphedAttributes_box_store, self, "MorphedAttributes")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for MorphedAttributes with fn js_unbox(v : @core.JsValue) -> MorphedAttributes {
  @core.jsbox_unwrap_value(_morphedAttributes_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for MorphedAttributes with fn js_box(self : MorphedAttributes) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for MorphedAttributes with fn js_unbox(v : @core.JsValue) -> MorphedAttributes {
  v.cast()
}

///|
#cfg(target = "native")
let _remapBuffers_box_store : Array[RemapBuffers] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for RemapBuffers with fn js_box(self : RemapBuffers) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_remapBuffers_box_store, self, "RemapBuffers")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for RemapBuffers with fn js_unbox(v : @core.JsValue) -> RemapBuffers {
  @core.jsbox_unwrap_value(_remapBuffers_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for RemapBuffers with fn js_box(self : RemapBuffers) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for RemapBuffers with fn js_unbox(v : @core.JsValue) -> RemapBuffers {
  v.cast()
}

///|
#cfg(target = "native")
let _bguMorphScratch_box_store : Array[BguMorphScratch] = []

///|
#cfg(target = "native")
impl @core.JsBox for BguMorphScratch with fn js_box(self : BguMorphScratch) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_bguMorphScratch_box_store, self, "BguMorphScratch")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for BguMorphScratch with fn js_unbox(v : @core.JsValue) -> BguMorphScratch {
  @core.jsbox_unwrap_value(_bguMorphScratch_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for BguMorphScratch with fn js_box(self : BguMorphScratch) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for BguMorphScratch with fn js_unbox(v : @core.JsValue) -> BguMorphScratch {
  v.cast()
}

///|
#cfg(target = "native")
let _sceneUtilsFrame_box_store : Array[SceneUtilsFrame] = []

///|
#cfg(target = "native")
impl @core.JsBox for SceneUtilsFrame with fn js_box(self : SceneUtilsFrame) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_sceneUtilsFrame_box_store, self, "SceneUtilsFrame")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for SceneUtilsFrame with fn js_unbox(v : @core.JsValue) -> SceneUtilsFrame {
  @core.jsbox_unwrap_value(_sceneUtilsFrame_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for SceneUtilsFrame with fn js_box(self : SceneUtilsFrame) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for SceneUtilsFrame with fn js_unbox(v : @core.JsValue) -> SceneUtilsFrame {
  v.cast()
}

///|
#cfg(target = "native")
let _skeletonRef_box_store : Array[SkeletonRef] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for SkeletonRef with fn js_box(self : SkeletonRef) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_skeletonRef_box_store, self, "SkeletonRef")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for SkeletonRef with fn js_unbox(v : @core.JsValue) -> SkeletonRef {
  @core.jsbox_unwrap_value(_skeletonRef_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for SkeletonRef with fn js_box(self : SkeletonRef) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for SkeletonRef with fn js_unbox(v : @core.JsValue) -> SkeletonRef {
  v.cast()
}

///|
#cfg(target = "native")
let _retargetOptions_box_store : Array[RetargetOptions] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for RetargetOptions with fn js_box(self : RetargetOptions) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_retargetOptions_box_store, self, "RetargetOptions")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for RetargetOptions with fn js_unbox(v : @core.JsValue) -> RetargetOptions {
  @core.jsbox_unwrap_value(_retargetOptions_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for RetargetOptions with fn js_box(self : RetargetOptions) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for RetargetOptions with fn js_unbox(v : @core.JsValue) -> RetargetOptions {
  v.cast()
}

///|
#cfg(target = "native")
let _skuTrackData_box_store : Array[SkuTrackData] = []

///|
#cfg(target = "native")
impl @core.JsBox for SkuTrackData with fn js_box(self : SkuTrackData) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_skuTrackData_box_store, self, "SkuTrackData")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for SkuTrackData with fn js_unbox(v : @core.JsValue) -> SkuTrackData {
  @core.jsbox_unwrap_value(_skuTrackData_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for SkuTrackData with fn js_box(self : SkuTrackData) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for SkuTrackData with fn js_unbox(v : @core.JsValue) -> SkuTrackData {
  v.cast()
}

///|
#cfg(target = "native")
let _skuBoneData_box_store : Array[SkuBoneData] = []

///|
#cfg(target = "native")
impl @core.JsBox for SkuBoneData with fn js_box(self : SkuBoneData) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_skuBoneData_box_store, self, "SkuBoneData")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for SkuBoneData with fn js_unbox(v : @core.JsValue) -> SkuBoneData {
  @core.jsbox_unwrap_value(_skuBoneData_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for SkuBoneData with fn js_box(self : SkuBoneData) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for SkuBoneData with fn js_unbox(v : @core.JsValue) -> SkuBoneData {
  v.cast()
}

///|
#cfg(target = "native")
let _webGPUTextureUtilsRenderer_box_store : Array[WebGPUTextureUtilsRenderer] = []

///|
#cfg(target = "native")
impl @core.JsBox for WebGPUTextureUtilsRenderer with fn js_box(self : WebGPUTextureUtilsRenderer) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGPUTextureUtilsRenderer_box_store, self, "WebGPUTextureUtilsRenderer")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for WebGPUTextureUtilsRenderer with fn js_unbox(v : @core.JsValue) -> WebGPUTextureUtilsRenderer {
  @core.jsbox_unwrap_value(_webGPUTextureUtilsRenderer_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for WebGPUTextureUtilsRenderer with fn js_box(self : WebGPUTextureUtilsRenderer) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for WebGPUTextureUtilsRenderer with fn js_unbox(v : @core.JsValue) -> WebGPUTextureUtilsRenderer {
  v.cast()
}

///|
#cfg(target = "native")
let _workerPoolMessage_box_store : Array[WorkerPoolMessage] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for WorkerPoolMessage with fn js_box(self : WorkerPoolMessage) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_workerPoolMessage_box_store, self, "WorkerPoolMessage")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for WorkerPoolMessage with fn js_unbox(v : @core.JsValue) -> WorkerPoolMessage {
  @core.jsbox_unwrap_value(_workerPoolMessage_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for WorkerPoolMessage with fn js_box(self : WorkerPoolMessage) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for WorkerPoolMessage with fn js_unbox(v : @core.JsValue) -> WorkerPoolMessage {
  v.cast()
}

///|
#cfg(target = "native")
let _workerPool_box_store : Array[WorkerPool] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for WorkerPool with fn js_box(self : WorkerPool) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_workerPool_box_store, self, "WorkerPool")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for WorkerPool with fn js_unbox(v : @core.JsValue) -> WorkerPool {
  @core.jsbox_unwrap_value(_workerPool_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for WorkerPool with fn js_box(self : WorkerPool) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for WorkerPool with fn js_unbox(v : @core.JsValue) -> WorkerPool {
  v.cast()
}

///|
#cfg(target = "native")
pub impl @core.JsBox for AddonPromise with fn js_box(self : AddonPromise) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for AddonPromise with fn js_unbox(v : @core.JsValue) -> AddonPromise {
  { handle: v, }
}

///|
#cfg(target = "js")
pub impl @core.JsBox for AddonPromise with fn js_box(self : AddonPromise) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for AddonPromise with fn js_unbox(v : @core.JsValue) -> AddonPromise {
  v.cast()
}

///|
#cfg(target = "native")
pub impl @core.JsBox for BufferGeometryUtils with fn js_box(self : BufferGeometryUtils) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for BufferGeometryUtils with fn js_unbox(v : @core.JsValue) -> BufferGeometryUtils {
  { handle: v, }
}

///|
#cfg(target = "js")
pub impl @core.JsBox for BufferGeometryUtils with fn js_box(self : BufferGeometryUtils) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for BufferGeometryUtils with fn js_unbox(v : @core.JsValue) -> BufferGeometryUtils {
  v.cast()
}

///|
#cfg(target = "native")
pub impl @core.JsBox for SkeletonUtils with fn js_box(self : SkeletonUtils) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for SkeletonUtils with fn js_unbox(v : @core.JsValue) -> SkeletonUtils {
  { handle: v, }
}

///|
#cfg(target = "js")
pub impl @core.JsBox for SkeletonUtils with fn js_box(self : SkeletonUtils) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for SkeletonUtils with fn js_unbox(v : @core.JsValue) -> SkeletonUtils {
  v.cast()
}

///|
#cfg(target = "native")
pub impl @core.JsBox for Worker with fn js_box(self : Worker) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for Worker with fn js_unbox(v : @core.JsValue) -> Worker {
  { handle: v, }
}

///|
#cfg(target = "js")
pub impl @core.JsBox for Worker with fn js_box(self : Worker) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for Worker with fn js_unbox(v : @core.JsValue) -> Worker {
  v.cast()
}
