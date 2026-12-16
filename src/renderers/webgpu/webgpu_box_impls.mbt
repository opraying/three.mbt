// Native/JS identity boxing for this package's structs.

///|
#cfg(target = "native")
let _wGSLBuiltin_box_store : Array[WGSLBuiltin] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for WGSLBuiltin with fn js_box(self : WGSLBuiltin) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_wGSLBuiltin_box_store, self, "WGSLBuiltin")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for WGSLBuiltin with fn js_unbox(v : @core.JsValue) -> WGSLBuiltin {
  @core.jsbox_unwrap_value(_wGSLBuiltin_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for WGSLBuiltin with fn js_box(self : WGSLBuiltin) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for WGSLBuiltin with fn js_unbox(v : @core.JsValue) -> WGSLBuiltin {
  v.cast()
}

///|
#cfg(target = "native")
let _wGSLScopedArray_box_store : Array[WGSLScopedArray] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for WGSLScopedArray with fn js_box(self : WGSLScopedArray) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_wGSLScopedArray_box_store, self, "WGSLScopedArray")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for WGSLScopedArray with fn js_unbox(v : @core.JsValue) -> WGSLScopedArray {
  @core.jsbox_unwrap_value(_wGSLScopedArray_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for WGSLScopedArray with fn js_box(self : WGSLScopedArray) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for WGSLScopedArray with fn js_unbox(v : @core.JsValue) -> WGSLScopedArray {
  v.cast()
}

///|
#cfg(target = "native")
let _wGSLTextureData_box_store : Array[WGSLTextureData] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for WGSLTextureData with fn js_box(self : WGSLTextureData) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_wGSLTextureData_box_store, self, "WGSLTextureData")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for WGSLTextureData with fn js_unbox(v : @core.JsValue) -> WGSLTextureData {
  @core.jsbox_unwrap_value(_wGSLTextureData_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for WGSLTextureData with fn js_box(self : WGSLTextureData) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for WGSLTextureData with fn js_unbox(v : @core.JsValue) -> WGSLTextureData {
  v.cast()
}

///|
#cfg(target = "native")
let _wGSLUniformGPU_box_store : Array[WGSLUniformGPU] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for WGSLUniformGPU with fn js_box(self : WGSLUniformGPU) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_wGSLUniformGPU_box_store, self, "WGSLUniformGPU")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for WGSLUniformGPU with fn js_unbox(v : @core.JsValue) -> WGSLUniformGPU {
  @core.jsbox_unwrap_value(_wGSLUniformGPU_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for WGSLUniformGPU with fn js_box(self : WGSLUniformGPU) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for WGSLUniformGPU with fn js_unbox(v : @core.JsValue) -> WGSLUniformGPU {
  v.cast()
}

///|
#cfg(target = "native")
let _wGSLNodeBuilder_box_store : Array[WGSLNodeBuilder] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for WGSLNodeBuilder with fn js_box(self : WGSLNodeBuilder) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_wGSLNodeBuilder_box_store, self, "WGSLNodeBuilder")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for WGSLNodeBuilder with fn js_unbox(v : @core.JsValue) -> WGSLNodeBuilder {
  @core.jsbox_unwrap_value(_wGSLNodeBuilder_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for WGSLNodeBuilder with fn js_box(self : WGSLNodeBuilder) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for WGSLNodeBuilder with fn js_unbox(v : @core.JsValue) -> WGSLNodeBuilder {
  v.cast()
}

///|
#cfg(target = "native")
let _wGSLBackendState_box_store : Array[WGSLBackendState] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for WGSLBackendState with fn js_box(self : WGSLBackendState) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_wGSLBackendState_box_store, self, "WGSLBackendState")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for WGSLBackendState with fn js_unbox(v : @core.JsValue) -> WGSLBackendState {
  @core.jsbox_unwrap_value(_wGSLBackendState_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for WGSLBackendState with fn js_box(self : WGSLBackendState) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for WGSLBackendState with fn js_unbox(v : @core.JsValue) -> WGSLBackendState {
  v.cast()
}

///|
#cfg(target = "native")
let _wGSLTextureSampleData_box_store : Array[WGSLTextureSampleData] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for WGSLTextureSampleData with fn js_box(self : WGSLTextureSampleData) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_wGSLTextureSampleData_box_store, self, "WGSLTextureSampleData")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for WGSLTextureSampleData with fn js_unbox(v : @core.JsValue) -> WGSLTextureSampleData {
  @core.jsbox_unwrap_value(_wGSLTextureSampleData_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for WGSLTextureSampleData with fn js_box(self : WGSLTextureSampleData) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for WGSLTextureSampleData with fn js_unbox(v : @core.JsValue) -> WGSLTextureSampleData {
  v.cast()
}

///|
#cfg(target = "native")
let _wGSLStageData_box_store : Array[WGSLStageData] = []

///|
#cfg(target = "native")
impl @core.JsBox for WGSLStageData with fn js_box(self : WGSLStageData) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_wGSLStageData_box_store, self, "WGSLStageData")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for WGSLStageData with fn js_unbox(v : @core.JsValue) -> WGSLStageData {
  @core.jsbox_unwrap_value(_wGSLStageData_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for WGSLStageData with fn js_box(self : WGSLStageData) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for WGSLStageData with fn js_unbox(v : @core.JsValue) -> WGSLStageData {
  v.cast()
}

///|
#cfg(target = "native")
let _wGSLNodeFunction_box_store : Array[WGSLNodeFunction] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for WGSLNodeFunction with fn js_box(self : WGSLNodeFunction) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_wGSLNodeFunction_box_store, self, "WGSLNodeFunction")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for WGSLNodeFunction with fn js_unbox(v : @core.JsValue) -> WGSLNodeFunction {
  @core.jsbox_unwrap_value(_wGSLNodeFunction_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for WGSLNodeFunction with fn js_box(self : WGSLNodeFunction) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for WGSLNodeFunction with fn js_unbox(v : @core.JsValue) -> WGSLNodeFunction {
  v.cast()
}

///|
#cfg(target = "native")
let _webGPUAttributeUtils_box_store : Array[WebGPUAttributeUtils] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for WebGPUAttributeUtils with fn js_box(self : WebGPUAttributeUtils) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGPUAttributeUtils_box_store, self, "WebGPUAttributeUtils")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for WebGPUAttributeUtils with fn js_unbox(v : @core.JsValue) -> WebGPUAttributeUtils {
  @core.jsbox_unwrap_value(_webGPUAttributeUtils_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for WebGPUAttributeUtils with fn js_box(self : WebGPUAttributeUtils) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for WebGPUAttributeUtils with fn js_unbox(v : @core.JsValue) -> WebGPUAttributeUtils {
  v.cast()
}

///|
#cfg(target = "native")
let _webGPUBindGroupLayout_box_store : Array[WebGPUBindGroupLayout] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for WebGPUBindGroupLayout with fn js_box(self : WebGPUBindGroupLayout) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGPUBindGroupLayout_box_store, self, "WebGPUBindGroupLayout")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for WebGPUBindGroupLayout with fn js_unbox(v : @core.JsValue) -> WebGPUBindGroupLayout {
  @core.jsbox_unwrap_value(_webGPUBindGroupLayout_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for WebGPUBindGroupLayout with fn js_box(self : WebGPUBindGroupLayout) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for WebGPUBindGroupLayout with fn js_unbox(v : @core.JsValue) -> WebGPUBindGroupLayout {
  v.cast()
}

///|
#cfg(target = "native")
let _webGPUBindingUtils_box_store : Array[WebGPUBindingUtils] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for WebGPUBindingUtils with fn js_box(self : WebGPUBindingUtils) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGPUBindingUtils_box_store, self, "WebGPUBindingUtils")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for WebGPUBindingUtils with fn js_unbox(v : @core.JsValue) -> WebGPUBindingUtils {
  @core.jsbox_unwrap_value(_webGPUBindingUtils_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for WebGPUBindingUtils with fn js_box(self : WebGPUBindingUtils) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for WebGPUBindingUtils with fn js_unbox(v : @core.JsValue) -> WebGPUBindingUtils {
  v.cast()
}

///|
#cfg(target = "native")
let _webGPUCapabilities_box_store : Array[WebGPUCapabilities] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for WebGPUCapabilities with fn js_box(self : WebGPUCapabilities) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGPUCapabilities_box_store, self, "WebGPUCapabilities")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for WebGPUCapabilities with fn js_unbox(v : @core.JsValue) -> WebGPUCapabilities {
  @core.jsbox_unwrap_value(_webGPUCapabilities_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for WebGPUCapabilities with fn js_box(self : WebGPUCapabilities) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for WebGPUCapabilities with fn js_unbox(v : @core.JsValue) -> WebGPUCapabilities {
  v.cast()
}

///|
#cfg(target = "native")
let _webGPUPipelineUtils_box_store : Array[WebGPUPipelineUtils] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for WebGPUPipelineUtils with fn js_box(self : WebGPUPipelineUtils) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGPUPipelineUtils_box_store, self, "WebGPUPipelineUtils")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for WebGPUPipelineUtils with fn js_unbox(v : @core.JsValue) -> WebGPUPipelineUtils {
  @core.jsbox_unwrap_value(_webGPUPipelineUtils_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for WebGPUPipelineUtils with fn js_box(self : WebGPUPipelineUtils) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for WebGPUPipelineUtils with fn js_unbox(v : @core.JsValue) -> WebGPUPipelineUtils {
  v.cast()
}

///|
#cfg(target = "native")
let _webGPUBlendSource_box_store : Array[WebGPUBlendSource] = []

///|
#cfg(target = "native")
impl @core.JsBox for WebGPUBlendSource with fn js_box(self : WebGPUBlendSource) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGPUBlendSource_box_store, self, "WebGPUBlendSource")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for WebGPUBlendSource with fn js_unbox(v : @core.JsValue) -> WebGPUBlendSource {
  @core.jsbox_unwrap_value(_webGPUBlendSource_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for WebGPUBlendSource with fn js_box(self : WebGPUBlendSource) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for WebGPUBlendSource with fn js_unbox(v : @core.JsValue) -> WebGPUBlendSource {
  v.cast()
}

///|
#cfg(target = "native")
let _webGPUShaderStageInfo_box_store : Array[WebGPUShaderStageInfo] = []

///|
#cfg(target = "native")
impl @core.JsBox for WebGPUShaderStageInfo with fn js_box(self : WebGPUShaderStageInfo) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGPUShaderStageInfo_box_store, self, "WebGPUShaderStageInfo")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for WebGPUShaderStageInfo with fn js_unbox(v : @core.JsValue) -> WebGPUShaderStageInfo {
  @core.jsbox_unwrap_value(_webGPUShaderStageInfo_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for WebGPUShaderStageInfo with fn js_box(self : WebGPUShaderStageInfo) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for WebGPUShaderStageInfo with fn js_unbox(v : @core.JsValue) -> WebGPUShaderStageInfo {
  v.cast()
}

///|
#cfg(target = "native")
let _webGPUTexturePassUtils_box_store : Array[WebGPUTexturePassUtils] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for WebGPUTexturePassUtils with fn js_box(self : WebGPUTexturePassUtils) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGPUTexturePassUtils_box_store, self, "WebGPUTexturePassUtils")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for WebGPUTexturePassUtils with fn js_unbox(v : @core.JsValue) -> WebGPUTexturePassUtils {
  @core.jsbox_unwrap_value(_webGPUTexturePassUtils_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for WebGPUTexturePassUtils with fn js_box(self : WebGPUTexturePassUtils) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for WebGPUTexturePassUtils with fn js_unbox(v : @core.JsValue) -> WebGPUTexturePassUtils {
  v.cast()
}

///|
#cfg(target = "native")
let _webGPUMipmapPass_box_store : Array[WebGPUMipmapPass] = []

///|
#cfg(target = "native")
impl @core.JsBox for WebGPUMipmapPass with fn js_box(self : WebGPUMipmapPass) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGPUMipmapPass_box_store, self, "WebGPUMipmapPass")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for WebGPUMipmapPass with fn js_unbox(v : @core.JsValue) -> WebGPUMipmapPass {
  @core.jsbox_unwrap_value(_webGPUMipmapPass_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for WebGPUMipmapPass with fn js_box(self : WebGPUMipmapPass) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for WebGPUMipmapPass with fn js_unbox(v : @core.JsValue) -> WebGPUMipmapPass {
  v.cast()
}

///|
#cfg(target = "native")
let _webGPUTexturePassData_box_store : Array[WebGPUTexturePassData] = []

///|
#cfg(target = "native")
impl @core.JsBox for WebGPUTexturePassData with fn js_box(self : WebGPUTexturePassData) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGPUTexturePassData_box_store, self, "WebGPUTexturePassData")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for WebGPUTexturePassData with fn js_unbox(v : @core.JsValue) -> WebGPUTexturePassData {
  @core.jsbox_unwrap_value(_webGPUTexturePassData_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for WebGPUTexturePassData with fn js_box(self : WebGPUTexturePassData) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for WebGPUTexturePassData with fn js_unbox(v : @core.JsValue) -> WebGPUTexturePassData {
  v.cast()
}

///|
#cfg(target = "native")
let _webGPUTextureUtils_box_store : Array[WebGPUTextureUtils] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for WebGPUTextureUtils with fn js_box(self : WebGPUTextureUtils) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGPUTextureUtils_box_store, self, "WebGPUTextureUtils")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for WebGPUTextureUtils with fn js_unbox(v : @core.JsValue) -> WebGPUTextureUtils {
  @core.jsbox_unwrap_value(_webGPUTextureUtils_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for WebGPUTextureUtils with fn js_box(self : WebGPUTextureUtils) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for WebGPUTextureUtils with fn js_unbox(v : @core.JsValue) -> WebGPUTextureUtils {
  v.cast()
}

///|
#cfg(target = "native")
let _webGPUSamplerData_box_store : Array[WebGPUSamplerData] = []

///|
#cfg(target = "native")
impl @core.JsBox for WebGPUSamplerData with fn js_box(self : WebGPUSamplerData) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGPUSamplerData_box_store, self, "WebGPUSamplerData")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for WebGPUSamplerData with fn js_unbox(v : @core.JsValue) -> WebGPUSamplerData {
  @core.jsbox_unwrap_value(_webGPUSamplerData_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for WebGPUSamplerData with fn js_box(self : WebGPUSamplerData) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for WebGPUSamplerData with fn js_unbox(v : @core.JsValue) -> WebGPUSamplerData {
  v.cast()
}

///|
#cfg(target = "native")
let _webGPUBlockData_box_store : Array[WebGPUBlockData] = []

///|
#cfg(target = "native")
impl @core.JsBox for WebGPUBlockData with fn js_box(self : WebGPUBlockData) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGPUBlockData_box_store, self, "WebGPUBlockData")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for WebGPUBlockData with fn js_unbox(v : @core.JsValue) -> WebGPUBlockData {
  @core.jsbox_unwrap_value(_webGPUBlockData_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for WebGPUBlockData with fn js_box(self : WebGPUBlockData) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for WebGPUBlockData with fn js_unbox(v : @core.JsValue) -> WebGPUBlockData {
  v.cast()
}

///|
#cfg(target = "native")
let _webGPUTimestampQueryPool_box_store : Array[WebGPUTimestampQueryPool] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for WebGPUTimestampQueryPool with fn js_box(self : WebGPUTimestampQueryPool) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGPUTimestampQueryPool_box_store, self, "WebGPUTimestampQueryPool")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for WebGPUTimestampQueryPool with fn js_unbox(v : @core.JsValue) -> WebGPUTimestampQueryPool {
  @core.jsbox_unwrap_value(_webGPUTimestampQueryPool_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for WebGPUTimestampQueryPool with fn js_box(self : WebGPUTimestampQueryPool) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for WebGPUTimestampQueryPool with fn js_unbox(v : @core.JsValue) -> WebGPUTimestampQueryPool {
  v.cast()
}

///|
#cfg(target = "native")
let _webGPUUtils_box_store : Array[WebGPUUtils] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for WebGPUUtils with fn js_box(self : WebGPUUtils) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGPUUtils_box_store, self, "WebGPUUtils")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for WebGPUUtils with fn js_unbox(v : @core.JsValue) -> WebGPUUtils {
  @core.jsbox_unwrap_value(_webGPUUtils_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for WebGPUUtils with fn js_box(self : WebGPUUtils) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for WebGPUUtils with fn js_unbox(v : @core.JsValue) -> WebGPUUtils {
  v.cast()
}

///|
#cfg(target = "native")
let _webGPUTextureSampleData_box_store : Array[WebGPUTextureSampleData] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for WebGPUTextureSampleData with fn js_box(self : WebGPUTextureSampleData) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGPUTextureSampleData_box_store, self, "WebGPUTextureSampleData")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for WebGPUTextureSampleData with fn js_unbox(v : @core.JsValue) -> WebGPUTextureSampleData {
  @core.jsbox_unwrap_value(_webGPUTextureSampleData_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for WebGPUTextureSampleData with fn js_box(self : WebGPUTextureSampleData) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for WebGPUTextureSampleData with fn js_unbox(v : @core.JsValue) -> WebGPUTextureSampleData {
  v.cast()
}

///|
#cfg(target = "native")
let _webGPUPassEncoder_box_store : Array[WebGPUPassEncoder] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for WebGPUPassEncoder with fn js_box(self : WebGPUPassEncoder) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGPUPassEncoder_box_store, self, "WebGPUPassEncoder")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for WebGPUPassEncoder with fn js_unbox(v : @core.JsValue) -> WebGPUPassEncoder {
  @core.jsbox_unwrap_value(_webGPUPassEncoder_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for WebGPUPassEncoder with fn js_box(self : WebGPUPassEncoder) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for WebGPUPassEncoder with fn js_unbox(v : @core.JsValue) -> WebGPUPassEncoder {
  v.cast()
}

///|
#cfg(target = "native")
let _webGPUCurrentSets_box_store : Array[WebGPUCurrentSets] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for WebGPUCurrentSets with fn js_box(self : WebGPUCurrentSets) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGPUCurrentSets_box_store, self, "WebGPUCurrentSets")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for WebGPUCurrentSets with fn js_unbox(v : @core.JsValue) -> WebGPUCurrentSets {
  @core.jsbox_unwrap_value(_webGPUCurrentSets_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for WebGPUCurrentSets with fn js_box(self : WebGPUCurrentSets) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for WebGPUCurrentSets with fn js_unbox(v : @core.JsValue) -> WebGPUCurrentSets {
  v.cast()
}

///|
#cfg(target = "native")
let _webGPUProgramModule_box_store : Array[WebGPUProgramModule] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for WebGPUProgramModule with fn js_box(self : WebGPUProgramModule) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGPUProgramModule_box_store, self, "WebGPUProgramModule")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for WebGPUProgramModule with fn js_unbox(v : @core.JsValue) -> WebGPUProgramModule {
  @core.jsbox_unwrap_value(_webGPUProgramModule_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for WebGPUProgramModule with fn js_box(self : WebGPUProgramModule) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for WebGPUProgramModule with fn js_unbox(v : @core.JsValue) -> WebGPUProgramModule {
  v.cast()
}

///|
#cfg(target = "native")
let _webGPUBackend_box_store : Array[WebGPUBackend] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for WebGPUBackend with fn js_box(self : WebGPUBackend) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGPUBackend_box_store, self, "WebGPUBackend")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for WebGPUBackend with fn js_unbox(v : @core.JsValue) -> WebGPUBackend {
  @core.jsbox_unwrap_value(_webGPUBackend_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for WebGPUBackend with fn js_box(self : WebGPUBackend) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for WebGPUBackend with fn js_unbox(v : @core.JsValue) -> WebGPUBackend {
  v.cast()
}

///|
#cfg(target = "native")
let _webGPUTextureViewInfo_box_store : Array[WebGPUTextureViewInfo] = []

///|
#cfg(target = "native")
impl @core.JsBox for WebGPUTextureViewInfo with fn js_box(self : WebGPUTextureViewInfo) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGPUTextureViewInfo_box_store, self, "WebGPUTextureViewInfo")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for WebGPUTextureViewInfo with fn js_unbox(v : @core.JsValue) -> WebGPUTextureViewInfo {
  @core.jsbox_unwrap_value(_webGPUTextureViewInfo_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for WebGPUTextureViewInfo with fn js_box(self : WebGPUTextureViewInfo) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for WebGPUTextureViewInfo with fn js_unbox(v : @core.JsValue) -> WebGPUTextureViewInfo {
  v.cast()
}

///|
#cfg(target = "native")
let _webGPUDescriptorBase_box_store : Array[WebGPUDescriptorBase] = []

///|
#cfg(target = "native")
impl @core.JsBox for WebGPUDescriptorBase with fn js_box(self : WebGPUDescriptorBase) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGPUDescriptorBase_box_store, self, "WebGPUDescriptorBase")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for WebGPUDescriptorBase with fn js_unbox(v : @core.JsValue) -> WebGPUDescriptorBase {
  @core.jsbox_unwrap_value(_webGPUDescriptorBase_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for WebGPUDescriptorBase with fn js_box(self : WebGPUDescriptorBase) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for WebGPUDescriptorBase with fn js_unbox(v : @core.JsValue) -> WebGPUDescriptorBase {
  v.cast()
}

///|
#cfg(target = "native")
let _webGPUColorAttachmentsConfig_box_store : Array[WebGPUColorAttachmentsConfig] = []

///|
#cfg(target = "native")
impl @core.JsBox for WebGPUColorAttachmentsConfig with fn js_box(self : WebGPUColorAttachmentsConfig) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGPUColorAttachmentsConfig_box_store, self, "WebGPUColorAttachmentsConfig")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for WebGPUColorAttachmentsConfig with fn js_unbox(v : @core.JsValue) -> WebGPUColorAttachmentsConfig {
  @core.jsbox_unwrap_value(_webGPUColorAttachmentsConfig_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for WebGPUColorAttachmentsConfig with fn js_box(self : WebGPUColorAttachmentsConfig) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for WebGPUColorAttachmentsConfig with fn js_unbox(v : @core.JsValue) -> WebGPUColorAttachmentsConfig {
  v.cast()
}

///|
#cfg(target = "native")
let _webGPUFramebufferCopy_box_store : Array[WebGPUFramebufferCopy] = []

///|
#cfg(target = "native")
impl @core.JsBox for WebGPUFramebufferCopy with fn js_box(self : WebGPUFramebufferCopy) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGPUFramebufferCopy_box_store, self, "WebGPUFramebufferCopy")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for WebGPUFramebufferCopy with fn js_unbox(v : @core.JsValue) -> WebGPUFramebufferCopy {
  @core.jsbox_unwrap_value(_webGPUFramebufferCopy_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for WebGPUFramebufferCopy with fn js_box(self : WebGPUFramebufferCopy) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for WebGPUFramebufferCopy with fn js_unbox(v : @core.JsValue) -> WebGPUFramebufferCopy {
  v.cast()
}

///|
#cfg(target = "native")
let _webGPURenderStage_box_store : Array[WebGPURenderStage] = []

///|
#cfg(target = "native")
impl @core.JsBox for WebGPURenderStage with fn js_box(self : WebGPURenderStage) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGPURenderStage_box_store, self, "WebGPURenderStage")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for WebGPURenderStage with fn js_unbox(v : @core.JsValue) -> WebGPURenderStage {
  @core.jsbox_unwrap_value(_webGPURenderStage_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for WebGPURenderStage with fn js_box(self : WebGPURenderStage) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for WebGPURenderStage with fn js_unbox(v : @core.JsValue) -> WebGPURenderStage {
  v.cast()
}

///|
#cfg(target = "native")
let _webGPURenderTargetDescriptors_box_store : Array[WebGPURenderTargetDescriptors] = []

///|
#cfg(target = "native")
impl @core.JsBox for WebGPURenderTargetDescriptors with fn js_box(self : WebGPURenderTargetDescriptors) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGPURenderTargetDescriptors_box_store, self, "WebGPURenderTargetDescriptors")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for WebGPURenderTargetDescriptors with fn js_unbox(v : @core.JsValue) -> WebGPURenderTargetDescriptors {
  @core.jsbox_unwrap_value(_webGPURenderTargetDescriptors_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for WebGPURenderTargetDescriptors with fn js_box(self : WebGPURenderTargetDescriptors) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for WebGPURenderTargetDescriptors with fn js_unbox(v : @core.JsValue) -> WebGPURenderTargetDescriptors {
  v.cast()
}

///|
#cfg(target = "native")
pub impl @core.JsBox for BasicNodeLibrary with fn js_box(self : BasicNodeLibrary) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for BasicNodeLibrary with fn js_unbox(v : @core.JsValue) -> BasicNodeLibrary {
  { handle: v, }
}

///|
#cfg(target = "js")
pub impl @core.JsBox for BasicNodeLibrary with fn js_box(self : BasicNodeLibrary) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for BasicNodeLibrary with fn js_unbox(v : @core.JsValue) -> BasicNodeLibrary {
  v.cast()
}

///|
#cfg(target = "native")
pub impl @core.JsBox for StandardNodeLibrary with fn js_box(self : StandardNodeLibrary) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for StandardNodeLibrary with fn js_unbox(v : @core.JsValue) -> StandardNodeLibrary {
  { handle: v, }
}

///|
#cfg(target = "js")
pub impl @core.JsBox for StandardNodeLibrary with fn js_box(self : StandardNodeLibrary) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for StandardNodeLibrary with fn js_unbox(v : @core.JsValue) -> StandardNodeLibrary {
  v.cast()
}

///|
#cfg(target = "native")
pub impl @core.JsBox for WGSLNodeParser with fn js_box(self : WGSLNodeParser) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for WGSLNodeParser with fn js_unbox(v : @core.JsValue) -> WGSLNodeParser {
  { handle: v, }
}

///|
#cfg(target = "js")
pub impl @core.JsBox for WGSLNodeParser with fn js_box(self : WGSLNodeParser) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for WGSLNodeParser with fn js_unbox(v : @core.JsValue) -> WGSLNodeParser {
  v.cast()
}

///|
#cfg(target = "native")
pub impl @core.JsBox for WebGPURenderer with fn js_box(self : WebGPURenderer) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for WebGPURenderer with fn js_unbox(v : @core.JsValue) -> WebGPURenderer {
  { handle: v, }
}

///|
#cfg(target = "js")
pub impl @core.JsBox for WebGPURenderer with fn js_box(self : WebGPURenderer) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for WebGPURenderer with fn js_unbox(v : @core.JsValue) -> WebGPURenderer {
  v.cast()
}

///|
#cfg(target = "native")
pub impl @core.JsBox for WebGPURendererNodes with fn js_box(self : WebGPURendererNodes) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for WebGPURendererNodes with fn js_unbox(v : @core.JsValue) -> WebGPURendererNodes {
  { handle: v, }
}

///|
#cfg(target = "js")
pub impl @core.JsBox for WebGPURendererNodes with fn js_box(self : WebGPURendererNodes) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for WebGPURendererNodes with fn js_unbox(v : @core.JsValue) -> WebGPURendererNodes {
  v.cast()
}
