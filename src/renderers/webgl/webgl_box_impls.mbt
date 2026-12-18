// Native identity boxing for the remaining concrete WebGL-backend
// structs (see @core.jsbox_wrap_value).

///|
#cfg(target="native")
let _pMREMGenerator_box_store : Array[PMREMGenerator] = []

///|
#cfg(target="native")
pub impl @core.JsBox for PMREMGenerator with fn js_box(self : PMREMGenerator) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_pMREMGenerator_box_store, self, "PMREMGenerator")
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for PMREMGenerator with fn js_unbox(v : @core.JsValue) -> PMREMGenerator {
  @core.jsbox_unwrap_value(_pMREMGenerator_box_store, v)
}

///|
#cfg(target="native")
let _webGLAnimation_box_store : Array[WebGLAnimation] = []

///|
#cfg(target="native")
pub impl @core.JsBox for WebGLAnimation with fn js_box(self : WebGLAnimation) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGLAnimation_box_store, self, "WebGLAnimation")
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for WebGLAnimation with fn js_unbox(v : @core.JsValue) -> WebGLAnimation {
  @core.jsbox_unwrap_value(_webGLAnimation_box_store, v)
}

///|
#cfg(target="native")
let _webGLAttributeBuffer_box_store : Array[WebGLAttributeBuffer] = []

///|
#cfg(target="native")
pub impl @core.JsBox for WebGLAttributeBuffer with fn js_box(
  self : WebGLAttributeBuffer,
) -> @core.JsValue {
  @core.jsbox_wrap_tagged(
    _webGLAttributeBuffer_box_store, self, "WebGLAttributeBuffer",
  )
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for WebGLAttributeBuffer with fn js_unbox(
  v : @core.JsValue,
) -> WebGLAttributeBuffer {
  @core.jsbox_unwrap_value(_webGLAttributeBuffer_box_store, v)
}

///|
#cfg(target="native")
let _webGLAttributes_box_store : Array[WebGLAttributes] = []

///|
#cfg(target="native")
pub impl @core.JsBox for WebGLAttributes with fn js_box(self : WebGLAttributes) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGLAttributes_box_store, self, "WebGLAttributes")
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for WebGLAttributes with fn js_unbox(v : @core.JsValue) -> WebGLAttributes {
  @core.jsbox_unwrap_value(_webGLAttributes_box_store, v)
}

///|
#cfg(target="native")
let _webGLBackground_box_store : Array[WebGLBackground] = []

///|
#cfg(target="native")
pub impl @core.JsBox for WebGLBackground with fn js_box(self : WebGLBackground) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGLBackground_box_store, self, "WebGLBackground")
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for WebGLBackground with fn js_unbox(v : @core.JsValue) -> WebGLBackground {
  @core.jsbox_unwrap_value(_webGLBackground_box_store, v)
}

///|
#cfg(target="native")
let _bindingCacheEntry_box_store : Array[BindingCacheEntry] = []

///|
#cfg(target="native")
pub impl @core.JsBox for BindingCacheEntry with fn js_box(
  self : BindingCacheEntry,
) -> @core.JsValue {
  @core.jsbox_wrap_tagged(
    _bindingCacheEntry_box_store, self, "BindingCacheEntry",
  )
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for BindingCacheEntry with fn js_unbox(v : @core.JsValue) -> BindingCacheEntry {
  @core.jsbox_unwrap_value(_bindingCacheEntry_box_store, v)
}

///|
#cfg(target="native")
let _bindingState_box_store : Array[BindingState] = []

///|
#cfg(target="native")
pub impl @core.JsBox for BindingState with fn js_box(self : BindingState) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_bindingState_box_store, self, "BindingState")
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for BindingState with fn js_unbox(v : @core.JsValue) -> BindingState {
  @core.jsbox_unwrap_value(_bindingState_box_store, v)
}

///|
#cfg(target="native")
let _webGLBindingStates_box_store : Array[WebGLBindingStates] = []

///|
#cfg(target="native")
pub impl @core.JsBox for WebGLBindingStates with fn js_box(
  self : WebGLBindingStates,
) -> @core.JsValue {
  @core.jsbox_wrap_tagged(
    _webGLBindingStates_box_store, self, "WebGLBindingStates",
  )
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for WebGLBindingStates with fn js_unbox(
  v : @core.JsValue,
) -> WebGLBindingStates {
  @core.jsbox_unwrap_value(_webGLBindingStates_box_store, v)
}

///|
#cfg(target="native")
let _webGLBufferRenderer_box_store : Array[WebGLBufferRenderer] = []

///|
#cfg(target="native")
pub impl @core.JsBox for WebGLBufferRenderer with fn js_box(
  self : WebGLBufferRenderer,
) -> @core.JsValue {
  @core.jsbox_wrap_tagged(
    _webGLBufferRenderer_box_store, self, "WebGLBufferRenderer",
  )
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for WebGLBufferRenderer with fn js_unbox(
  v : @core.JsValue,
) -> WebGLBufferRenderer {
  @core.jsbox_unwrap_value(_webGLBufferRenderer_box_store, v)
}

///|
#cfg(target="native")
let _webGLCapabilitiesParameters_box_store : Array[WebGLCapabilitiesParameters] = []

///|
#cfg(target="native")
pub impl @core.JsBox for WebGLCapabilitiesParameters with fn js_box(
  self : WebGLCapabilitiesParameters,
) -> @core.JsValue {
  @core.jsbox_wrap_tagged(
    _webGLCapabilitiesParameters_box_store, self, "WebGLCapabilitiesParameters",
  )
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for WebGLCapabilitiesParameters with fn js_unbox(
  v : @core.JsValue,
) -> WebGLCapabilitiesParameters {
  @core.jsbox_unwrap_value(_webGLCapabilitiesParameters_box_store, v)
}

///|
#cfg(target="native")
let _webGLCapabilities_box_store : Array[WebGLCapabilities] = []

///|
#cfg(target="native")
pub impl @core.JsBox for WebGLCapabilities with fn js_box(
  self : WebGLCapabilities,
) -> @core.JsValue {
  @core.jsbox_wrap_tagged(
    _webGLCapabilities_box_store, self, "WebGLCapabilities",
  )
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for WebGLCapabilities with fn js_unbox(v : @core.JsValue) -> WebGLCapabilities {
  @core.jsbox_unwrap_value(_webGLCapabilities_box_store, v)
}

///|
#cfg(target="native")
let _webGLClipping_box_store : Array[WebGLClipping] = []

///|
#cfg(target="native")
pub impl @core.JsBox for WebGLClipping with fn js_box(self : WebGLClipping) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGLClipping_box_store, self, "WebGLClipping")
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for WebGLClipping with fn js_unbox(v : @core.JsValue) -> WebGLClipping {
  @core.jsbox_unwrap_value(_webGLClipping_box_store, v)
}

///|
#cfg(target="native")
let _webGLEnvironments_box_store : Array[WebGLEnvironments] = []

///|
#cfg(target="native")
pub impl @core.JsBox for WebGLEnvironments with fn js_box(
  self : WebGLEnvironments,
) -> @core.JsValue {
  @core.jsbox_wrap_tagged(
    _webGLEnvironments_box_store, self, "WebGLEnvironments",
  )
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for WebGLEnvironments with fn js_unbox(v : @core.JsValue) -> WebGLEnvironments {
  @core.jsbox_unwrap_value(_webGLEnvironments_box_store, v)
}

///|
#cfg(target="native")
let _webGLExtensions_box_store : Array[WebGLExtensions] = []

///|
#cfg(target="native")
pub impl @core.JsBox for WebGLExtensions with fn js_box(self : WebGLExtensions) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGLExtensions_box_store, self, "WebGLExtensions")
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for WebGLExtensions with fn js_unbox(v : @core.JsValue) -> WebGLExtensions {
  @core.jsbox_unwrap_value(_webGLExtensions_box_store, v)
}

///|
#cfg(target="native")
let _webGLGeometries_box_store : Array[WebGLGeometries] = []

///|
#cfg(target="native")
pub impl @core.JsBox for WebGLGeometries with fn js_box(self : WebGLGeometries) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGLGeometries_box_store, self, "WebGLGeometries")
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for WebGLGeometries with fn js_unbox(v : @core.JsValue) -> WebGLGeometries {
  @core.jsbox_unwrap_value(_webGLGeometries_box_store, v)
}

///|
#cfg(target="native")
let _uniformsLibLTC_box_store : Array[UniformsLibLTC] = []

///|
#cfg(target="native")
pub impl @core.JsBox for UniformsLibLTC with fn js_box(self : UniformsLibLTC) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_uniformsLibLTC_box_store, self, "UniformsLibLTC")
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for UniformsLibLTC with fn js_unbox(v : @core.JsValue) -> UniformsLibLTC {
  @core.jsbox_unwrap_value(_uniformsLibLTC_box_store, v)
}

///|
#cfg(target="native")
let _webGLIndexedBufferRenderer_box_store : Array[WebGLIndexedBufferRenderer] = []

///|
#cfg(target="native")
pub impl @core.JsBox for WebGLIndexedBufferRenderer with fn js_box(
  self : WebGLIndexedBufferRenderer,
) -> @core.JsValue {
  @core.jsbox_wrap_tagged(
    _webGLIndexedBufferRenderer_box_store, self, "WebGLIndexedBufferRenderer",
  )
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for WebGLIndexedBufferRenderer with fn js_unbox(
  v : @core.JsValue,
) -> WebGLIndexedBufferRenderer {
  @core.jsbox_unwrap_value(_webGLIndexedBufferRenderer_box_store, v)
}

///|
#cfg(target="native")
let _webGLInfoMemory_box_store : Array[WebGLInfoMemory] = []

///|
#cfg(target="native")
pub impl @core.JsBox for WebGLInfoMemory with fn js_box(self : WebGLInfoMemory) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGLInfoMemory_box_store, self, "WebGLInfoMemory")
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for WebGLInfoMemory with fn js_unbox(v : @core.JsValue) -> WebGLInfoMemory {
  @core.jsbox_unwrap_value(_webGLInfoMemory_box_store, v)
}

///|
#cfg(target="native")
let _webGLInfoRender_box_store : Array[WebGLInfoRender] = []

///|
#cfg(target="native")
pub impl @core.JsBox for WebGLInfoRender with fn js_box(self : WebGLInfoRender) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGLInfoRender_box_store, self, "WebGLInfoRender")
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for WebGLInfoRender with fn js_unbox(v : @core.JsValue) -> WebGLInfoRender {
  @core.jsbox_unwrap_value(_webGLInfoRender_box_store, v)
}

///|
#cfg(target="native")
let _webGLInfo_box_store : Array[WebGLInfo] = []

///|
#cfg(target="native")
pub impl @core.JsBox for WebGLInfo with fn js_box(self : WebGLInfo) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGLInfo_box_store, self, "WebGLInfo")
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for WebGLInfo with fn js_unbox(v : @core.JsValue) -> WebGLInfo {
  @core.jsbox_unwrap_value(_webGLInfo_box_store, v)
}

///|
#cfg(target="native")
let _webGLLightsHash_box_store : Array[WebGLLightsHash] = []

///|
#cfg(target="native")
pub impl @core.JsBox for WebGLLightsHash with fn js_box(self : WebGLLightsHash) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGLLightsHash_box_store, self, "WebGLLightsHash")
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for WebGLLightsHash with fn js_unbox(v : @core.JsValue) -> WebGLLightsHash {
  @core.jsbox_unwrap_value(_webGLLightsHash_box_store, v)
}

///|
#cfg(target="native")
let _webGLLightsState_box_store : Array[WebGLLightsState] = []

///|
#cfg(target="native")
pub impl @core.JsBox for WebGLLightsState with fn js_box(
  self : WebGLLightsState,
) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGLLightsState_box_store, self, "WebGLLightsState")
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for WebGLLightsState with fn js_unbox(v : @core.JsValue) -> WebGLLightsState {
  @core.jsbox_unwrap_value(_webGLLightsState_box_store, v)
}

///|
#cfg(target="native")
let _webGLLights_box_store : Array[WebGLLights] = []

///|
#cfg(target="native")
pub impl @core.JsBox for WebGLLights with fn js_box(self : WebGLLights) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGLLights_box_store, self, "WebGLLights")
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for WebGLLights with fn js_unbox(v : @core.JsValue) -> WebGLLights {
  @core.jsbox_unwrap_value(_webGLLights_box_store, v)
}

///|
#cfg(target="native")
let _webGLMaterials_box_store : Array[WebGLMaterials] = []

///|
#cfg(target="native")
pub impl @core.JsBox for WebGLMaterials with fn js_box(self : WebGLMaterials) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGLMaterials_box_store, self, "WebGLMaterials")
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for WebGLMaterials with fn js_unbox(v : @core.JsValue) -> WebGLMaterials {
  @core.jsbox_unwrap_value(_webGLMaterials_box_store, v)
}

///|
#cfg(target="native")
let _morphTextureEntry_box_store : Array[MorphTextureEntry] = []

///|
#cfg(target="native")
pub impl @core.JsBox for MorphTextureEntry with fn js_box(
  self : MorphTextureEntry,
) -> @core.JsValue {
  @core.jsbox_wrap_tagged(
    _morphTextureEntry_box_store, self, "MorphTextureEntry",
  )
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for MorphTextureEntry with fn js_unbox(v : @core.JsValue) -> MorphTextureEntry {
  @core.jsbox_unwrap_value(_morphTextureEntry_box_store, v)
}

///|
#cfg(target="native")
let _webGLMorphtargets_box_store : Array[WebGLMorphtargets] = []

///|
#cfg(target="native")
pub impl @core.JsBox for WebGLMorphtargets with fn js_box(
  self : WebGLMorphtargets,
) -> @core.JsValue {
  @core.jsbox_wrap_tagged(
    _webGLMorphtargets_box_store, self, "WebGLMorphtargets",
  )
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for WebGLMorphtargets with fn js_unbox(v : @core.JsValue) -> WebGLMorphtargets {
  @core.jsbox_unwrap_value(_webGLMorphtargets_box_store, v)
}

///|
#cfg(target="native")
let _webGLObjects_box_store : Array[WebGLObjects] = []

///|
#cfg(target="native")
pub impl @core.JsBox for WebGLObjects with fn js_box(self : WebGLObjects) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGLObjects_box_store, self, "WebGLObjects")
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for WebGLObjects with fn js_unbox(v : @core.JsValue) -> WebGLObjects {
  @core.jsbox_unwrap_value(_webGLObjects_box_store, v)
}

///|
#cfg(target="native")
let _webGLOutput_box_store : Array[WebGLOutput] = []

///|
#cfg(target="native")
pub impl @core.JsBox for WebGLOutput with fn js_box(self : WebGLOutput) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGLOutput_box_store, self, "WebGLOutput")
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for WebGLOutput with fn js_unbox(v : @core.JsValue) -> WebGLOutput {
  @core.jsbox_unwrap_value(_webGLOutput_box_store, v)
}

///|
#cfg(target="native")
let _programAttribute_box_store : Array[ProgramAttribute] = []

///|
#cfg(target="native")
pub impl @core.JsBox for ProgramAttribute with fn js_box(
  self : ProgramAttribute,
) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_programAttribute_box_store, self, "ProgramAttribute")
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for ProgramAttribute with fn js_unbox(v : @core.JsValue) -> ProgramAttribute {
  @core.jsbox_unwrap_value(_programAttribute_box_store, v)
}

///|
#cfg(target="native")
let _shaderDiagnostics_box_store : Array[ShaderDiagnostics] = []

///|
#cfg(target="native")
pub impl @core.JsBox for ShaderDiagnostics with fn js_box(
  self : ShaderDiagnostics,
) -> @core.JsValue {
  @core.jsbox_wrap_tagged(
    _shaderDiagnostics_box_store, self, "ShaderDiagnostics",
  )
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for ShaderDiagnostics with fn js_unbox(v : @core.JsValue) -> ShaderDiagnostics {
  @core.jsbox_unwrap_value(_shaderDiagnostics_box_store, v)
}

///|
#cfg(target="native")
let _webGLProgramDiagnostics_box_store : Array[WebGLProgramDiagnostics] = []

///|
#cfg(target="native")
pub impl @core.JsBox for WebGLProgramDiagnostics with fn js_box(
  self : WebGLProgramDiagnostics,
) -> @core.JsValue {
  @core.jsbox_wrap_tagged(
    _webGLProgramDiagnostics_box_store, self, "WebGLProgramDiagnostics",
  )
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for WebGLProgramDiagnostics with fn js_unbox(
  v : @core.JsValue,
) -> WebGLProgramDiagnostics {
  @core.jsbox_unwrap_value(_webGLProgramDiagnostics_box_store, v)
}

///|
#cfg(target="native")
let _webGLProgram_box_store : Array[WebGLProgram] = []

///|
#cfg(target="native")
pub impl @core.JsBox for WebGLProgram with fn js_box(self : WebGLProgram) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGLProgram_box_store, self, "WebGLProgram")
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for WebGLProgram with fn js_unbox(v : @core.JsValue) -> WebGLProgram {
  @core.jsbox_unwrap_value(_webGLProgram_box_store, v)
}

///|
#cfg(target="native")
let _webGLProgramParameters_box_store : Array[WebGLProgramParameters] = []

///|
#cfg(target="native")
pub impl @core.JsBox for WebGLProgramParameters with fn js_box(
  self : WebGLProgramParameters,
) -> @core.JsValue {
  @core.jsbox_wrap_tagged(
    _webGLProgramParameters_box_store, self, "WebGLProgramParameters",
  )
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for WebGLProgramParameters with fn js_unbox(
  v : @core.JsValue,
) -> WebGLProgramParameters {
  @core.jsbox_unwrap_value(_webGLProgramParameters_box_store, v)
}

///|
#cfg(target="native")
let _webGLPrograms_box_store : Array[WebGLPrograms] = []

///|
#cfg(target="native")
pub impl @core.JsBox for WebGLPrograms with fn js_box(self : WebGLPrograms) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGLPrograms_box_store, self, "WebGLPrograms")
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for WebGLPrograms with fn js_unbox(v : @core.JsValue) -> WebGLPrograms {
  @core.jsbox_unwrap_value(_webGLPrograms_box_store, v)
}

///|
#cfg(target="native")
let _webGLProperties_box_store : Array[WebGLProperties] = []

///|
#cfg(target="native")
pub impl @core.JsBox for WebGLProperties with fn js_box(self : WebGLProperties) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGLProperties_box_store, self, "WebGLProperties")
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for WebGLProperties with fn js_unbox(v : @core.JsValue) -> WebGLProperties {
  @core.jsbox_unwrap_value(_webGLProperties_box_store, v)
}

///|
#cfg(target="native")
let _materialProperties_box_store : Array[MaterialProperties] = []

///|
#cfg(target="native")
pub impl @core.JsBox for MaterialProperties with fn js_box(
  self : MaterialProperties,
) -> @core.JsValue {
  @core.jsbox_wrap_tagged(
    _materialProperties_box_store, self, "MaterialProperties",
  )
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for MaterialProperties with fn js_unbox(
  v : @core.JsValue,
) -> MaterialProperties {
  @core.jsbox_unwrap_value(_materialProperties_box_store, v)
}

///|
#cfg(target="native")
let _textureProperties_box_store : Array[TextureProperties] = []

///|
#cfg(target="native")
pub impl @core.JsBox for TextureProperties with fn js_box(
  self : TextureProperties,
) -> @core.JsValue {
  @core.jsbox_wrap_tagged(
    _textureProperties_box_store, self, "TextureProperties",
  )
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for TextureProperties with fn js_unbox(v : @core.JsValue) -> TextureProperties {
  @core.jsbox_unwrap_value(_textureProperties_box_store, v)
}

///|
#cfg(target="native")
let _renderTargetProperties_box_store : Array[RenderTargetProperties] = []

///|
#cfg(target="native")
pub impl @core.JsBox for RenderTargetProperties with fn js_box(
  self : RenderTargetProperties,
) -> @core.JsValue {
  @core.jsbox_wrap_tagged(
    _renderTargetProperties_box_store, self, "RenderTargetProperties",
  )
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for RenderTargetProperties with fn js_unbox(
  v : @core.JsValue,
) -> RenderTargetProperties {
  @core.jsbox_unwrap_value(_renderTargetProperties_box_store, v)
}

///|
#cfg(target="native")
let _sourceProperties_box_store : Array[SourceProperties] = []

///|
#cfg(target="native")
pub impl @core.JsBox for SourceProperties with fn js_box(
  self : SourceProperties,
) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_sourceProperties_box_store, self, "SourceProperties")
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for SourceProperties with fn js_unbox(v : @core.JsValue) -> SourceProperties {
  @core.jsbox_unwrap_value(_sourceProperties_box_store, v)
}

///|
#cfg(target="native")
let _renderItem_box_store : Array[RenderItem] = []

///|
#cfg(target="native")
pub impl @core.JsBox for RenderItem with fn js_box(self : RenderItem) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_renderItem_box_store, self, "RenderItem")
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for RenderItem with fn js_unbox(v : @core.JsValue) -> RenderItem {
  @core.jsbox_unwrap_value(_renderItem_box_store, v)
}

///|
#cfg(target="native")
let _webGLRenderList_box_store : Array[WebGLRenderList] = []

///|
#cfg(target="native")
pub impl @core.JsBox for WebGLRenderList with fn js_box(self : WebGLRenderList) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGLRenderList_box_store, self, "WebGLRenderList")
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for WebGLRenderList with fn js_unbox(v : @core.JsValue) -> WebGLRenderList {
  @core.jsbox_unwrap_value(_webGLRenderList_box_store, v)
}

///|
#cfg(target="native")
let _webGLRenderLists_box_store : Array[WebGLRenderLists] = []

///|
#cfg(target="native")
pub impl @core.JsBox for WebGLRenderLists with fn js_box(
  self : WebGLRenderLists,
) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGLRenderLists_box_store, self, "WebGLRenderLists")
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for WebGLRenderLists with fn js_unbox(v : @core.JsValue) -> WebGLRenderLists {
  @core.jsbox_unwrap_value(_webGLRenderLists_box_store, v)
}

///|
#cfg(target="native")
let _webGLRenderStateData_box_store : Array[WebGLRenderStateData] = []

///|
#cfg(target="native")
pub impl @core.JsBox for WebGLRenderStateData with fn js_box(
  self : WebGLRenderStateData,
) -> @core.JsValue {
  @core.jsbox_wrap_tagged(
    _webGLRenderStateData_box_store, self, "WebGLRenderStateData",
  )
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for WebGLRenderStateData with fn js_unbox(
  v : @core.JsValue,
) -> WebGLRenderStateData {
  @core.jsbox_unwrap_value(_webGLRenderStateData_box_store, v)
}

///|
#cfg(target="native")
let _webGLRenderState_box_store : Array[WebGLRenderState] = []

///|
#cfg(target="native")
pub impl @core.JsBox for WebGLRenderState with fn js_box(
  self : WebGLRenderState,
) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGLRenderState_box_store, self, "WebGLRenderState")
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for WebGLRenderState with fn js_unbox(v : @core.JsValue) -> WebGLRenderState {
  @core.jsbox_unwrap_value(_webGLRenderState_box_store, v)
}

///|
#cfg(target="native")
let _webGLRenderStates_box_store : Array[WebGLRenderStates] = []

///|
#cfg(target="native")
pub impl @core.JsBox for WebGLRenderStates with fn js_box(
  self : WebGLRenderStates,
) -> @core.JsValue {
  @core.jsbox_wrap_tagged(
    _webGLRenderStates_box_store, self, "WebGLRenderStates",
  )
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for WebGLRenderStates with fn js_unbox(v : @core.JsValue) -> WebGLRenderStates {
  @core.jsbox_unwrap_value(_webGLRenderStates_box_store, v)
}

///|
#cfg(target="native")
let _webGLDebugDiagnostics_box_store : Array[WebGLDebugDiagnostics] = []

///|
#cfg(target="native")
pub impl @core.JsBox for WebGLDebugDiagnostics with fn js_box(
  self : WebGLDebugDiagnostics,
) -> @core.JsValue {
  @core.jsbox_wrap_tagged(
    _webGLDebugDiagnostics_box_store, self, "WebGLDebugDiagnostics",
  )
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for WebGLDebugDiagnostics with fn js_unbox(
  v : @core.JsValue,
) -> WebGLDebugDiagnostics {
  @core.jsbox_unwrap_value(_webGLDebugDiagnostics_box_store, v)
}

///|
#cfg(target="native")
let _webGLDebug_box_store : Array[WebGLDebug] = []

///|
#cfg(target="native")
pub impl @core.JsBox for WebGLDebug with fn js_box(self : WebGLDebug) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGLDebug_box_store, self, "WebGLDebug")
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for WebGLDebug with fn js_unbox(v : @core.JsValue) -> WebGLDebug {
  @core.jsbox_unwrap_value(_webGLDebug_box_store, v)
}

///|
#cfg(target="native")
let _lightProbeGridUniforms_box_store : Array[LightProbeGridUniforms] = []

///|
#cfg(target="native")
pub impl @core.JsBox for LightProbeGridUniforms with fn js_box(
  self : LightProbeGridUniforms,
) -> @core.JsValue {
  @core.jsbox_wrap_tagged(
    _lightProbeGridUniforms_box_store, self, "LightProbeGridUniforms",
  )
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for LightProbeGridUniforms with fn js_unbox(
  v : @core.JsValue,
) -> LightProbeGridUniforms {
  @core.jsbox_unwrap_value(_lightProbeGridUniforms_box_store, v)
}

///|
#cfg(target="native")
let _webGLShaderStage_box_store : Array[WebGLShaderStage] = []

///|
#cfg(target="native")
pub impl @core.JsBox for WebGLShaderStage with fn js_box(
  self : WebGLShaderStage,
) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGLShaderStage_box_store, self, "WebGLShaderStage")
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for WebGLShaderStage with fn js_unbox(v : @core.JsValue) -> WebGLShaderStage {
  @core.jsbox_unwrap_value(_webGLShaderStage_box_store, v)
}

///|
#cfg(target="native")
let _webGLShaderCache_box_store : Array[WebGLShaderCache] = []

///|
#cfg(target="native")
pub impl @core.JsBox for WebGLShaderCache with fn js_box(
  self : WebGLShaderCache,
) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGLShaderCache_box_store, self, "WebGLShaderCache")
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for WebGLShaderCache with fn js_unbox(v : @core.JsValue) -> WebGLShaderCache {
  @core.jsbox_unwrap_value(_webGLShaderCache_box_store, v)
}

///|
#cfg(target="native")
let _webGLShadowMap_box_store : Array[WebGLShadowMap] = []

///|
#cfg(target="native")
pub impl @core.JsBox for WebGLShadowMap with fn js_box(self : WebGLShadowMap) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGLShadowMap_box_store, self, "WebGLShadowMap")
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for WebGLShadowMap with fn js_unbox(v : @core.JsValue) -> WebGLShadowMap {
  @core.jsbox_unwrap_value(_webGLShadowMap_box_store, v)
}

///|
#cfg(target="native")
let _colorBuffer_box_store : Array[ColorBuffer] = []

///|
#cfg(target="native")
pub impl @core.JsBox for ColorBuffer with fn js_box(self : ColorBuffer) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_colorBuffer_box_store, self, "ColorBuffer")
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for ColorBuffer with fn js_unbox(v : @core.JsValue) -> ColorBuffer {
  @core.jsbox_unwrap_value(_colorBuffer_box_store, v)
}

///|
#cfg(target="native")
let _depthBuffer_box_store : Array[DepthBuffer] = []

///|
#cfg(target="native")
pub impl @core.JsBox for DepthBuffer with fn js_box(self : DepthBuffer) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_depthBuffer_box_store, self, "DepthBuffer")
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for DepthBuffer with fn js_unbox(v : @core.JsValue) -> DepthBuffer {
  @core.jsbox_unwrap_value(_depthBuffer_box_store, v)
}

///|
#cfg(target="native")
let _stencilBuffer_box_store : Array[StencilBuffer] = []

///|
#cfg(target="native")
pub impl @core.JsBox for StencilBuffer with fn js_box(self : StencilBuffer) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_stencilBuffer_box_store, self, "StencilBuffer")
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for StencilBuffer with fn js_unbox(v : @core.JsValue) -> StencilBuffer {
  @core.jsbox_unwrap_value(_stencilBuffer_box_store, v)
}

///|
#cfg(target="native")
let _webGLStateBuffers_box_store : Array[WebGLStateBuffers] = []

///|
#cfg(target="native")
pub impl @core.JsBox for WebGLStateBuffers with fn js_box(
  self : WebGLStateBuffers,
) -> @core.JsValue {
  @core.jsbox_wrap_tagged(
    _webGLStateBuffers_box_store, self, "WebGLStateBuffers",
  )
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for WebGLStateBuffers with fn js_unbox(v : @core.JsValue) -> WebGLStateBuffers {
  @core.jsbox_unwrap_value(_webGLStateBuffers_box_store, v)
}

///|
#cfg(target="native")
let _boundTexture_box_store : Array[BoundTexture] = []

///|
#cfg(target="native")
pub impl @core.JsBox for BoundTexture with fn js_box(self : BoundTexture) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_boundTexture_box_store, self, "BoundTexture")
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for BoundTexture with fn js_unbox(v : @core.JsValue) -> BoundTexture {
  @core.jsbox_unwrap_value(_boundTexture_box_store, v)
}

///|
#cfg(target="native")
let _webGLState_box_store : Array[WebGLState] = []

///|
#cfg(target="native")
pub impl @core.JsBox for WebGLState with fn js_box(self : WebGLState) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGLState_box_store, self, "WebGLState")
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for WebGLState with fn js_unbox(v : @core.JsValue) -> WebGLState {
  @core.jsbox_unwrap_value(_webGLState_box_store, v)
}

///|
#cfg(target="native")
let _textureCacheEntry_box_store : Array[TextureCacheEntry] = []

///|
#cfg(target="native")
pub impl @core.JsBox for TextureCacheEntry with fn js_box(
  self : TextureCacheEntry,
) -> @core.JsValue {
  @core.jsbox_wrap_tagged(
    _textureCacheEntry_box_store, self, "TextureCacheEntry",
  )
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for TextureCacheEntry with fn js_unbox(v : @core.JsValue) -> TextureCacheEntry {
  @core.jsbox_unwrap_value(_textureCacheEntry_box_store, v)
}

///|
#cfg(target="native")
let _webGLTextures_box_store : Array[WebGLTextures] = []

///|
#cfg(target="native")
pub impl @core.JsBox for WebGLTextures with fn js_box(self : WebGLTextures) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGLTextures_box_store, self, "WebGLTextures")
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for WebGLTextures with fn js_unbox(v : @core.JsValue) -> WebGLTextures {
  @core.jsbox_unwrap_value(_webGLTextures_box_store, v)
}

///|
#cfg(target="native")
let _singleUniform_box_store : Array[SingleUniform] = []

///|
#cfg(target="native")
pub impl @core.JsBox for SingleUniform with fn js_box(self : SingleUniform) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_singleUniform_box_store, self, "SingleUniform")
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for SingleUniform with fn js_unbox(v : @core.JsValue) -> SingleUniform {
  @core.jsbox_unwrap_value(_singleUniform_box_store, v)
}

///|
#cfg(target="native")
let _pureArrayUniform_box_store : Array[PureArrayUniform] = []

///|
#cfg(target="native")
pub impl @core.JsBox for PureArrayUniform with fn js_box(
  self : PureArrayUniform,
) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_pureArrayUniform_box_store, self, "PureArrayUniform")
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for PureArrayUniform with fn js_unbox(v : @core.JsValue) -> PureArrayUniform {
  @core.jsbox_unwrap_value(_pureArrayUniform_box_store, v)
}

///|
#cfg(target="native")
let _structuredUniform_box_store : Array[StructuredUniform] = []

///|
#cfg(target="native")
pub impl @core.JsBox for StructuredUniform with fn js_box(
  self : StructuredUniform,
) -> @core.JsValue {
  @core.jsbox_wrap_tagged(
    _structuredUniform_box_store, self, "StructuredUniform",
  )
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for StructuredUniform with fn js_unbox(v : @core.JsValue) -> StructuredUniform {
  @core.jsbox_unwrap_value(_structuredUniform_box_store, v)
}

///|
#cfg(target="native")
let _webGLUniforms_box_store : Array[WebGLUniforms] = []

///|
#cfg(target="native")
pub impl @core.JsBox for WebGLUniforms with fn js_box(self : WebGLUniforms) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGLUniforms_box_store, self, "WebGLUniforms")
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for WebGLUniforms with fn js_unbox(v : @core.JsValue) -> WebGLUniforms {
  @core.jsbox_unwrap_value(_webGLUniforms_box_store, v)
}

///|
#cfg(target="native")
let _uniformsGroupLayout_box_store : Array[UniformsGroupLayout] = []

///|
#cfg(target="native")
pub impl @core.JsBox for UniformsGroupLayout with fn js_box(
  self : UniformsGroupLayout,
) -> @core.JsValue {
  @core.jsbox_wrap_tagged(
    _uniformsGroupLayout_box_store, self, "UniformsGroupLayout",
  )
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for UniformsGroupLayout with fn js_unbox(
  v : @core.JsValue,
) -> UniformsGroupLayout {
  @core.jsbox_unwrap_value(_uniformsGroupLayout_box_store, v)
}

///|
#cfg(target="native")
let _uniformBufferData_box_store : Array[UniformBufferData] = []

///|
#cfg(target="native")
pub impl @core.JsBox for UniformBufferData with fn js_box(
  self : UniformBufferData,
) -> @core.JsValue {
  @core.jsbox_wrap_tagged(
    _uniformBufferData_box_store, self, "UniformBufferData",
  )
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for UniformBufferData with fn js_unbox(v : @core.JsValue) -> UniformBufferData {
  @core.jsbox_unwrap_value(_uniformBufferData_box_store, v)
}

///|
#cfg(target="native")
let _webGLUniformsGroups_box_store : Array[WebGLUniformsGroups] = []

///|
#cfg(target="native")
pub impl @core.JsBox for WebGLUniformsGroups with fn js_box(
  self : WebGLUniformsGroups,
) -> @core.JsValue {
  @core.jsbox_wrap_tagged(
    _webGLUniformsGroups_box_store, self, "WebGLUniformsGroups",
  )
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for WebGLUniformsGroups with fn js_unbox(
  v : @core.JsValue,
) -> WebGLUniformsGroups {
  @core.jsbox_unwrap_value(_webGLUniformsGroups_box_store, v)
}

///|
#cfg(target="native")
let _webGLUtils_box_store : Array[WebGLUtils] = []

///|
#cfg(target="native")
pub impl @core.JsBox for WebGLUtils with fn js_box(self : WebGLUtils) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGLUtils_box_store, self, "WebGLUtils")
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for WebGLUtils with fn js_unbox(v : @core.JsValue) -> WebGLUtils {
  @core.jsbox_unwrap_value(_webGLUtils_box_store, v)
}

///|
#cfg(target="native")
let _xRControllerSpace_box_store : Array[XRControllerSpace] = []

///|
#cfg(target="native")
pub impl @core.JsBox for XRControllerSpace with fn js_box(
  self : XRControllerSpace,
) -> @core.JsValue {
  @core.jsbox_wrap_tagged(
    _xRControllerSpace_box_store, self, "XRControllerSpace",
  )
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for XRControllerSpace with fn js_unbox(v : @core.JsValue) -> XRControllerSpace {
  @core.jsbox_unwrap_value(_xRControllerSpace_box_store, v)
}

///|
#cfg(target="native")
let _xRHandInputState_box_store : Array[XRHandInputState] = []

///|
#cfg(target="native")
pub impl @core.JsBox for XRHandInputState with fn js_box(
  self : XRHandInputState,
) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_xRHandInputState_box_store, self, "XRHandInputState")
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for XRHandInputState with fn js_unbox(v : @core.JsValue) -> XRHandInputState {
  @core.jsbox_unwrap_value(_xRHandInputState_box_store, v)
}

///|
#cfg(target="native")
let _xRHandSpace_box_store : Array[XRHandSpace] = []

///|
#cfg(target="native")
pub impl @core.JsBox for XRHandSpace with fn js_box(self : XRHandSpace) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_xRHandSpace_box_store, self, "XRHandSpace")
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for XRHandSpace with fn js_unbox(v : @core.JsValue) -> XRHandSpace {
  @core.jsbox_unwrap_value(_xRHandSpace_box_store, v)
}

///|
#cfg(target="native")
let _webXRController_box_store : Array[WebXRController] = []

///|
#cfg(target="native")
pub impl @core.JsBox for WebXRController with fn js_box(self : WebXRController) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webXRController_box_store, self, "WebXRController")
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for WebXRController with fn js_unbox(v : @core.JsValue) -> WebXRController {
  @core.jsbox_unwrap_value(_webXRController_box_store, v)
}

///|
#cfg(target="native")
let _webXRDepthSensing_box_store : Array[WebXRDepthSensing] = []

///|
#cfg(target="native")
pub impl @core.JsBox for WebXRDepthSensing with fn js_box(
  self : WebXRDepthSensing,
) -> @core.JsValue {
  @core.jsbox_wrap_tagged(
    _webXRDepthSensing_box_store, self, "WebXRDepthSensing",
  )
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for WebXRDepthSensing with fn js_unbox(v : @core.JsValue) -> WebXRDepthSensing {
  @core.jsbox_unwrap_value(_webXRDepthSensing_box_store, v)
}

///|
#cfg(target="native")
let _tracked_ref_box_store : Array[TrackedRef] = []

///|
#cfg(target="native")
pub impl @core.JsBox for TrackedRef with fn js_box(self : TrackedRef) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_tracked_ref_box_store, self, "TrackedRef")
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for TrackedRef with fn js_unbox(v : @core.JsValue) -> TrackedRef {
  @core.jsbox_unwrap_value(_tracked_ref_box_store, v)
}
