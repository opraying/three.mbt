// Native/JS identity boxing for this package's structs.

///|
#cfg(target = "native")
let _gLSLUniformGPU_box_store : Array[GLSLUniformGPU] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for GLSLUniformGPU with fn js_box(self : GLSLUniformGPU) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_gLSLUniformGPU_box_store, self, "GLSLUniformGPU")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for GLSLUniformGPU with fn js_unbox(v : @core.JsValue) -> GLSLUniformGPU {
  @core.jsbox_unwrap_value(_gLSLUniformGPU_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for GLSLUniformGPU with fn js_box(self : GLSLUniformGPU) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for GLSLUniformGPU with fn js_unbox(v : @core.JsValue) -> GLSLUniformGPU {
  v.cast()
}

///|
#cfg(target = "native")
let _gLSLExtension_box_store : Array[GLSLExtension] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for GLSLExtension with fn js_box(self : GLSLExtension) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_gLSLExtension_box_store, self, "GLSLExtension")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for GLSLExtension with fn js_unbox(v : @core.JsValue) -> GLSLExtension {
  @core.jsbox_unwrap_value(_gLSLExtension_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for GLSLExtension with fn js_box(self : GLSLExtension) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for GLSLExtension with fn js_unbox(v : @core.JsValue) -> GLSLExtension {
  v.cast()
}

///|
#cfg(target = "native")
let _gLSLNodeBuilder_box_store : Array[GLSLNodeBuilder] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for GLSLNodeBuilder with fn js_box(self : GLSLNodeBuilder) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_gLSLNodeBuilder_box_store, self, "GLSLNodeBuilder")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for GLSLNodeBuilder with fn js_unbox(v : @core.JsValue) -> GLSLNodeBuilder {
  @core.jsbox_unwrap_value(_gLSLNodeBuilder_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for GLSLNodeBuilder with fn js_box(self : GLSLNodeBuilder) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for GLSLNodeBuilder with fn js_unbox(v : @core.JsValue) -> GLSLNodeBuilder {
  v.cast()
}

///|
#cfg(target = "native")
let _gLSLAttributePBO_box_store : Array[GLSLAttributePBO] = []

///|
#cfg(target = "native")
impl @core.JsBox for GLSLAttributePBO with fn js_box(self : GLSLAttributePBO) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_gLSLAttributePBO_box_store, self, "GLSLAttributePBO")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for GLSLAttributePBO with fn js_unbox(v : @core.JsValue) -> GLSLAttributePBO {
  @core.jsbox_unwrap_value(_gLSLAttributePBO_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for GLSLAttributePBO with fn js_box(self : GLSLAttributePBO) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for GLSLAttributePBO with fn js_unbox(v : @core.JsValue) -> GLSLAttributePBO {
  v.cast()
}

///|
#cfg(target = "native")
let _gLSLStageData_box_store : Array[GLSLStageData] = []

///|
#cfg(target = "native")
impl @core.JsBox for GLSLStageData with fn js_box(self : GLSLStageData) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_gLSLStageData_box_store, self, "GLSLStageData")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for GLSLStageData with fn js_unbox(v : @core.JsValue) -> GLSLStageData {
  @core.jsbox_unwrap_value(_gLSLStageData_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for GLSLStageData with fn js_box(self : GLSLStageData) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for GLSLStageData with fn js_unbox(v : @core.JsValue) -> GLSLStageData {
  v.cast()
}

///|
#cfg(target = "native")
let _webGLAttributeUtils_box_store : Array[WebGLAttributeUtils] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for WebGLAttributeUtils with fn js_box(self : WebGLAttributeUtils) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGLAttributeUtils_box_store, self, "WebGLAttributeUtils")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for WebGLAttributeUtils with fn js_unbox(v : @core.JsValue) -> WebGLAttributeUtils {
  @core.jsbox_unwrap_value(_webGLAttributeUtils_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for WebGLAttributeUtils with fn js_box(self : WebGLAttributeUtils) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for WebGLAttributeUtils with fn js_unbox(v : @core.JsValue) -> WebGLAttributeUtils {
  v.cast()
}

///|
#cfg(target = "native")
let _webGLCapabilities_box_store : Array[WebGLCapabilities] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for WebGLCapabilities with fn js_box(self : WebGLCapabilities) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGLCapabilities_box_store, self, "WebGLCapabilities")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for WebGLCapabilities with fn js_unbox(v : @core.JsValue) -> WebGLCapabilities {
  @core.jsbox_unwrap_value(_webGLCapabilities_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for WebGLCapabilities with fn js_box(self : WebGLCapabilities) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for WebGLCapabilities with fn js_unbox(v : @core.JsValue) -> WebGLCapabilities {
  v.cast()
}

///|
#cfg(target = "native")
let _webGLExtensions_box_store : Array[WebGLExtensions] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for WebGLExtensions with fn js_box(self : WebGLExtensions) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGLExtensions_box_store, self, "WebGLExtensions")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for WebGLExtensions with fn js_unbox(v : @core.JsValue) -> WebGLExtensions {
  @core.jsbox_unwrap_value(_webGLExtensions_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for WebGLExtensions with fn js_box(self : WebGLExtensions) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for WebGLExtensions with fn js_unbox(v : @core.JsValue) -> WebGLExtensions {
  v.cast()
}

///|
#cfg(target = "native")
let _webGLState_box_store : Array[WebGLState] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for WebGLState with fn js_box(self : WebGLState) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGLState_box_store, self, "WebGLState")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for WebGLState with fn js_unbox(v : @core.JsValue) -> WebGLState {
  @core.jsbox_unwrap_value(_webGLState_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for WebGLState with fn js_box(self : WebGLState) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for WebGLState with fn js_unbox(v : @core.JsValue) -> WebGLState {
  v.cast()
}

///|
#cfg(target = "native")
let _webGLStateBoundTexture_box_store : Array[WebGLStateBoundTexture] = []

///|
#cfg(target = "native")
impl @core.JsBox for WebGLStateBoundTexture with fn js_box(self : WebGLStateBoundTexture) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGLStateBoundTexture_box_store, self, "WebGLStateBoundTexture")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for WebGLStateBoundTexture with fn js_unbox(v : @core.JsValue) -> WebGLStateBoundTexture {
  @core.jsbox_unwrap_value(_webGLStateBoundTexture_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for WebGLStateBoundTexture with fn js_box(self : WebGLStateBoundTexture) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for WebGLStateBoundTexture with fn js_unbox(v : @core.JsValue) -> WebGLStateBoundTexture {
  v.cast()
}

///|
#cfg(target = "native")
let _webGLStateBlending_box_store : Array[WebGLStateBlending] = []

///|
#cfg(target = "native")
impl @core.JsBox for WebGLStateBlending with fn js_box(self : WebGLStateBlending) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGLStateBlending_box_store, self, "WebGLStateBlending")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for WebGLStateBlending with fn js_unbox(v : @core.JsValue) -> WebGLStateBlending {
  @core.jsbox_unwrap_value(_webGLStateBlending_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for WebGLStateBlending with fn js_box(self : WebGLStateBlending) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for WebGLStateBlending with fn js_unbox(v : @core.JsValue) -> WebGLStateBlending {
  v.cast()
}

///|
#cfg(target = "native")
let _webGLTextureUtils_box_store : Array[WebGLTextureUtils] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for WebGLTextureUtils with fn js_box(self : WebGLTextureUtils) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGLTextureUtils_box_store, self, "WebGLTextureUtils")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for WebGLTextureUtils with fn js_unbox(v : @core.JsValue) -> WebGLTextureUtils {
  @core.jsbox_unwrap_value(_webGLTextureUtils_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for WebGLTextureUtils with fn js_box(self : WebGLTextureUtils) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for WebGLTextureUtils with fn js_unbox(v : @core.JsValue) -> WebGLTextureUtils {
  v.cast()
}

///|
#cfg(target = "native")
let _webGLQueryState_box_store : Array[WebGLQueryState] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for WebGLQueryState with fn js_box(self : WebGLQueryState) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGLQueryState_box_store, self, "WebGLQueryState")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for WebGLQueryState with fn js_unbox(v : @core.JsValue) -> WebGLQueryState {
  @core.jsbox_unwrap_value(_webGLQueryState_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for WebGLQueryState with fn js_box(self : WebGLQueryState) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for WebGLQueryState with fn js_unbox(v : @core.JsValue) -> WebGLQueryState {
  v.cast()
}

///|
#cfg(target = "native")
let _webGLTimestampQueryPool_box_store : Array[WebGLTimestampQueryPool] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for WebGLTimestampQueryPool with fn js_box(self : WebGLTimestampQueryPool) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGLTimestampQueryPool_box_store, self, "WebGLTimestampQueryPool")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for WebGLTimestampQueryPool with fn js_unbox(v : @core.JsValue) -> WebGLTimestampQueryPool {
  @core.jsbox_unwrap_value(_webGLTimestampQueryPool_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for WebGLTimestampQueryPool with fn js_box(self : WebGLTimestampQueryPool) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for WebGLTimestampQueryPool with fn js_unbox(v : @core.JsValue) -> WebGLTimestampQueryPool {
  v.cast()
}

///|
#cfg(target = "native")
let _webGLTimestampQueryPoolUnset_box_store : Array[WebGLTimestampQueryPoolUnset] = []

///|
#cfg(target = "native")
impl @core.JsBox for WebGLTimestampQueryPoolUnset with fn js_box(self : WebGLTimestampQueryPoolUnset) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGLTimestampQueryPoolUnset_box_store, self, "WebGLTimestampQueryPoolUnset")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for WebGLTimestampQueryPoolUnset with fn js_unbox(v : @core.JsValue) -> WebGLTimestampQueryPoolUnset {
  @core.jsbox_unwrap_value(_webGLTimestampQueryPoolUnset_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for WebGLTimestampQueryPoolUnset with fn js_box(self : WebGLTimestampQueryPoolUnset) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for WebGLTimestampQueryPoolUnset with fn js_unbox(v : @core.JsValue) -> WebGLTimestampQueryPoolUnset {
  v.cast()
}

///|
#cfg(target = "native")
let _webGLQueryFuture_box_store : Array[WebGLQueryFuture] = []

///|
#cfg(target = "native")
impl @core.JsBox for WebGLQueryFuture with fn js_box(self : WebGLQueryFuture) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGLQueryFuture_box_store, self, "WebGLQueryFuture")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for WebGLQueryFuture with fn js_unbox(v : @core.JsValue) -> WebGLQueryFuture {
  @core.jsbox_unwrap_value(_webGLQueryFuture_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for WebGLQueryFuture with fn js_box(self : WebGLQueryFuture) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for WebGLQueryFuture with fn js_unbox(v : @core.JsValue) -> WebGLQueryFuture {
  v.cast()
}

///|
#cfg(target = "native")
let _webGLUtils_box_store : Array[WebGLUtils] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for WebGLUtils with fn js_box(self : WebGLUtils) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGLUtils_box_store, self, "WebGLUtils")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for WebGLUtils with fn js_unbox(v : @core.JsValue) -> WebGLUtils {
  @core.jsbox_unwrap_value(_webGLUtils_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for WebGLUtils with fn js_box(self : WebGLUtils) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for WebGLUtils with fn js_unbox(v : @core.JsValue) -> WebGLUtils {
  v.cast()
}

///|
#cfg(target = "native")
let _webGLVAOEntry_box_store : Array[WebGLVAOEntry] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for WebGLVAOEntry with fn js_box(self : WebGLVAOEntry) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGLVAOEntry_box_store, self, "WebGLVAOEntry")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for WebGLVAOEntry with fn js_unbox(v : @core.JsValue) -> WebGLVAOEntry {
  @core.jsbox_unwrap_value(_webGLVAOEntry_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for WebGLVAOEntry with fn js_box(self : WebGLVAOEntry) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for WebGLVAOEntry with fn js_unbox(v : @core.JsValue) -> WebGLVAOEntry {
  v.cast()
}

///|
#cfg(target = "native")
let _webGLVertexArrayUtils_box_store : Array[WebGLVertexArrayUtils] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for WebGLVertexArrayUtils with fn js_box(self : WebGLVertexArrayUtils) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGLVertexArrayUtils_box_store, self, "WebGLVertexArrayUtils")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for WebGLVertexArrayUtils with fn js_unbox(v : @core.JsValue) -> WebGLVertexArrayUtils {
  @core.jsbox_unwrap_value(_webGLVertexArrayUtils_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for WebGLVertexArrayUtils with fn js_box(self : WebGLVertexArrayUtils) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for WebGLVertexArrayUtils with fn js_unbox(v : @core.JsValue) -> WebGLVertexArrayUtils {
  v.cast()
}

///|
#cfg(target = "native")
let _webGLBackend_box_store : Array[WebGLBackend] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for WebGLBackend with fn js_box(self : WebGLBackend) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGLBackend_box_store, self, "WebGLBackend")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for WebGLBackend with fn js_unbox(v : @core.JsValue) -> WebGLBackend {
  @core.jsbox_unwrap_value(_webGLBackend_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for WebGLBackend with fn js_box(self : WebGLBackend) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for WebGLBackend with fn js_unbox(v : @core.JsValue) -> WebGLBackend {
  v.cast()
}

///|
#cfg(target = "native")
let _webGLBackendUnset_box_store : Array[WebGLBackendUnset] = []

///|
#cfg(target = "native")
impl @core.JsBox for WebGLBackendUnset with fn js_box(self : WebGLBackendUnset) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGLBackendUnset_box_store, self, "WebGLBackendUnset")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for WebGLBackendUnset with fn js_unbox(v : @core.JsValue) -> WebGLBackendUnset {
  @core.jsbox_unwrap_value(_webGLBackendUnset_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for WebGLBackendUnset with fn js_box(self : WebGLBackendUnset) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for WebGLBackendUnset with fn js_unbox(v : @core.JsValue) -> WebGLBackendUnset {
  v.cast()
}

///|
#cfg(target = "native")
let _webGLComputeFragmentProgram_box_store : Array[WebGLComputeFragmentProgram] = []

///|
#cfg(target = "native")
impl @core.JsBox for WebGLComputeFragmentProgram with fn js_box(self : WebGLComputeFragmentProgram) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGLComputeFragmentProgram_box_store, self, "WebGLComputeFragmentProgram")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for WebGLComputeFragmentProgram with fn js_unbox(v : @core.JsValue) -> WebGLComputeFragmentProgram {
  @core.jsbox_unwrap_value(_webGLComputeFragmentProgram_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for WebGLComputeFragmentProgram with fn js_box(self : WebGLComputeFragmentProgram) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for WebGLComputeFragmentProgram with fn js_unbox(v : @core.JsValue) -> WebGLComputeFragmentProgram {
  v.cast()
}

///|
#cfg(target = "native")
let _webGLFramebufferDescriptor_box_store : Array[WebGLFramebufferDescriptor] = []

///|
#cfg(target = "native")
impl @core.JsBox for WebGLFramebufferDescriptor with fn js_box(self : WebGLFramebufferDescriptor) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGLFramebufferDescriptor_box_store, self, "WebGLFramebufferDescriptor")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for WebGLFramebufferDescriptor with fn js_unbox(v : @core.JsValue) -> WebGLFramebufferDescriptor {
  @core.jsbox_unwrap_value(_webGLFramebufferDescriptor_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for WebGLFramebufferDescriptor with fn js_box(self : WebGLFramebufferDescriptor) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for WebGLFramebufferDescriptor with fn js_unbox(v : @core.JsValue) -> WebGLFramebufferDescriptor {
  v.cast()
}

///|
#cfg(target = "native")
let _webGLBufferRenderer_box_store : Array[WebGLBufferRenderer] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for WebGLBufferRenderer with fn js_box(self : WebGLBufferRenderer) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGLBufferRenderer_box_store, self, "WebGLBufferRenderer")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for WebGLBufferRenderer with fn js_unbox(v : @core.JsValue) -> WebGLBufferRenderer {
  @core.jsbox_unwrap_value(_webGLBufferRenderer_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for WebGLBufferRenderer with fn js_box(self : WebGLBufferRenderer) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for WebGLBufferRenderer with fn js_unbox(v : @core.JsValue) -> WebGLBufferRenderer {
  v.cast()
}

///|
#cfg(target = "native")
pub impl @core.JsBox for DualAttributeData with fn js_box(self : DualAttributeData) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for DualAttributeData with fn js_unbox(v : @core.JsValue) -> DualAttributeData {
  { handle: v, }
}

///|
#cfg(target = "js")
pub impl @core.JsBox for DualAttributeData with fn js_box(self : DualAttributeData) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for DualAttributeData with fn js_unbox(v : @core.JsValue) -> DualAttributeData {
  v.cast()
}
