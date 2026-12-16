// Native/JS identity boxing for this package's structs.

///|
#cfg(target = "native")
let _dRACOPathConfig_box_store : Array[DRACOPathConfig] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for DRACOPathConfig with fn js_box(self : DRACOPathConfig) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_dRACOPathConfig_box_store, self, "DRACOPathConfig")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for DRACOPathConfig with fn js_unbox(v : @core.JsValue) -> DRACOPathConfig {
  @core.jsbox_unwrap_value(_dRACOPathConfig_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for DRACOPathConfig with fn js_box(self : DRACOPathConfig) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for DRACOPathConfig with fn js_unbox(v : @core.JsValue) -> DRACOPathConfig {
  v.cast()
}

///|
#cfg(target = "native")
let _dRACODecoderPaths_box_store : Array[DRACODecoderPaths] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for DRACODecoderPaths with fn js_box(self : DRACODecoderPaths) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_dRACODecoderPaths_box_store, self, "DRACODecoderPaths")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for DRACODecoderPaths with fn js_unbox(v : @core.JsValue) -> DRACODecoderPaths {
  @core.jsbox_unwrap_value(_dRACODecoderPaths_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for DRACODecoderPaths with fn js_box(self : DRACODecoderPaths) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for DRACODecoderPaths with fn js_unbox(v : @core.JsValue) -> DRACODecoderPaths {
  v.cast()
}

///|
#cfg(target = "native")
let _dRACOLoader_box_store : Array[DRACOLoader] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for DRACOLoader with fn js_box(self : DRACOLoader) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_dRACOLoader_box_store, self, "DRACOLoader")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for DRACOLoader with fn js_unbox(v : @core.JsValue) -> DRACOLoader {
  @core.jsbox_unwrap_value(_dRACOLoader_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for DRACOLoader with fn js_box(self : DRACOLoader) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for DRACOLoader with fn js_unbox(v : @core.JsValue) -> DRACOLoader {
  v.cast()
}

///|
#cfg(target = "native")
let _dracoTaskCallbacks_box_store : Array[DracoTaskCallbacks] = []

///|
#cfg(target = "native")
impl @core.JsBox for DracoTaskCallbacks with fn js_box(self : DracoTaskCallbacks) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_dracoTaskCallbacks_box_store, self, "DracoTaskCallbacks")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for DracoTaskCallbacks with fn js_unbox(v : @core.JsValue) -> DracoTaskCallbacks {
  @core.jsbox_unwrap_value(_dracoTaskCallbacks_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for DracoTaskCallbacks with fn js_box(self : DracoTaskCallbacks) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for DracoTaskCallbacks with fn js_unbox(v : @core.JsValue) -> DracoTaskCallbacks {
  v.cast()
}

///|
#cfg(target = "native")
let _dracoWorker_box_store : Array[DracoWorker] = []

///|
#cfg(target = "native")
impl @core.JsBox for DracoWorker with fn js_box(self : DracoWorker) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_dracoWorker_box_store, self, "DracoWorker")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for DracoWorker with fn js_unbox(v : @core.JsValue) -> DracoWorker {
  @core.jsbox_unwrap_value(_dracoWorker_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for DracoWorker with fn js_box(self : DracoWorker) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for DracoWorker with fn js_unbox(v : @core.JsValue) -> DracoWorker {
  v.cast()
}

///|
#cfg(target = "native")
let _dracoCachedTask_box_store : Array[DracoCachedTask] = []

///|
#cfg(target = "native")
impl @core.JsBox for DracoCachedTask with fn js_box(self : DracoCachedTask) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_dracoCachedTask_box_store, self, "DracoCachedTask")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for DracoCachedTask with fn js_unbox(v : @core.JsValue) -> DracoCachedTask {
  @core.jsbox_unwrap_value(_dracoCachedTask_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for DracoCachedTask with fn js_box(self : DracoCachedTask) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for DracoCachedTask with fn js_unbox(v : @core.JsValue) -> DracoCachedTask {
  v.cast()
}

///|
#cfg(target = "native")
let _eXRLoader_box_store : Array[EXRLoader] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for EXRLoader with fn js_box(self : EXRLoader) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_eXRLoader_box_store, self, "EXRLoader")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for EXRLoader with fn js_unbox(v : @core.JsValue) -> EXRLoader {
  @core.jsbox_unwrap_value(_eXRLoader_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for EXRLoader with fn js_box(self : EXRLoader) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for EXRLoader with fn js_unbox(v : @core.JsValue) -> EXRLoader {
  v.cast()
}

///|
#cfg(target = "native")
let _exrChannel_box_store : Array[ExrChannel] = []

///|
#cfg(target = "native")
impl @core.JsBox for ExrChannel with fn js_box(self : ExrChannel) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_exrChannel_box_store, self, "ExrChannel")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for ExrChannel with fn js_unbox(v : @core.JsValue) -> ExrChannel {
  @core.jsbox_unwrap_value(_exrChannel_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for ExrChannel with fn js_box(self : ExrChannel) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for ExrChannel with fn js_unbox(v : @core.JsValue) -> ExrChannel {
  v.cast()
}

///|
#cfg(target = "native")
let _exrBox2i_box_store : Array[ExrBox2i] = []

///|
#cfg(target = "native")
impl @core.JsBox for ExrBox2i with fn js_box(self : ExrBox2i) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_exrBox2i_box_store, self, "ExrBox2i")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for ExrBox2i with fn js_unbox(v : @core.JsValue) -> ExrBox2i {
  @core.jsbox_unwrap_value(_exrBox2i_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for ExrBox2i with fn js_box(self : ExrBox2i) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for ExrBox2i with fn js_unbox(v : @core.JsValue) -> ExrBox2i {
  v.cast()
}

///|
#cfg(target = "native")
let _exrTiledesc_box_store : Array[ExrTiledesc] = []

///|
#cfg(target = "native")
impl @core.JsBox for ExrTiledesc with fn js_box(self : ExrTiledesc) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_exrTiledesc_box_store, self, "ExrTiledesc")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for ExrTiledesc with fn js_unbox(v : @core.JsValue) -> ExrTiledesc {
  @core.jsbox_unwrap_value(_exrTiledesc_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for ExrTiledesc with fn js_box(self : ExrTiledesc) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for ExrTiledesc with fn js_unbox(v : @core.JsValue) -> ExrTiledesc {
  v.cast()
}

///|
#cfg(target = "native")
let _exrValue_box_store : Array[ExrValue] = []

///|
#cfg(target = "native")
impl @core.JsBox for ExrValue with fn js_box(self : ExrValue) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_exrValue_box_store, self, "ExrValue")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for ExrValue with fn js_unbox(v : @core.JsValue) -> ExrValue {
  @core.jsbox_unwrap_value(_exrValue_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for ExrValue with fn js_box(self : ExrValue) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for ExrValue with fn js_unbox(v : @core.JsValue) -> ExrValue {
  v.cast()
}

///|
#cfg(target = "native")
let _exrSpec_box_store : Array[ExrSpec] = []

///|
#cfg(target = "native")
impl @core.JsBox for ExrSpec with fn js_box(self : ExrSpec) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_exrSpec_box_store, self, "ExrSpec")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for ExrSpec with fn js_unbox(v : @core.JsValue) -> ExrSpec {
  @core.jsbox_unwrap_value(_exrSpec_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for ExrSpec with fn js_box(self : ExrSpec) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for ExrSpec with fn js_unbox(v : @core.JsValue) -> ExrSpec {
  v.cast()
}

///|
#cfg(target = "native")
let _exrHeader_box_store : Array[ExrHeader] = []

///|
#cfg(target = "native")
impl @core.JsBox for ExrHeader with fn js_box(self : ExrHeader) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_exrHeader_box_store, self, "ExrHeader")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for ExrHeader with fn js_unbox(v : @core.JsValue) -> ExrHeader {
  @core.jsbox_unwrap_value(_exrHeader_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for ExrHeader with fn js_box(self : ExrHeader) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for ExrHeader with fn js_unbox(v : @core.JsValue) -> ExrHeader {
  v.cast()
}

///|
#cfg(target = "native")
let _exrHufDec_box_store : Array[ExrHufDec] = []

///|
#cfg(target = "native")
impl @core.JsBox for ExrHufDec with fn js_box(self : ExrHufDec) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_exrHufDec_box_store, self, "ExrHufDec")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for ExrHufDec with fn js_unbox(v : @core.JsValue) -> ExrHufDec {
  @core.jsbox_unwrap_value(_exrHufDec_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for ExrHufDec with fn js_box(self : ExrHufDec) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for ExrHufDec with fn js_unbox(v : @core.JsValue) -> ExrHufDec {
  v.cast()
}

///|
#cfg(target = "native")
let _exrParse_box_store : Array[ExrParse] = []

///|
#cfg(target = "native")
impl @core.JsBox for ExrParse with fn js_box(self : ExrParse) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_exrParse_box_store, self, "ExrParse")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for ExrParse with fn js_unbox(v : @core.JsValue) -> ExrParse {
  @core.jsbox_unwrap_value(_exrParse_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for ExrParse with fn js_box(self : ExrParse) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for ExrParse with fn js_unbox(v : @core.JsValue) -> ExrParse {
  v.cast()
}

///|
#cfg(target = "native")
let _exrDwaChannel_box_store : Array[ExrDwaChannel] = []

///|
#cfg(target = "native")
impl @core.JsBox for ExrDwaChannel with fn js_box(self : ExrDwaChannel) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_exrDwaChannel_box_store, self, "ExrDwaChannel")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for ExrDwaChannel with fn js_unbox(v : @core.JsValue) -> ExrDwaChannel {
  @core.jsbox_unwrap_value(_exrDwaChannel_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for ExrDwaChannel with fn js_box(self : ExrDwaChannel) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for ExrDwaChannel with fn js_unbox(v : @core.JsValue) -> ExrDwaChannel {
  v.cast()
}

///|
#cfg(target = "native")
let _exrDecodeKind_box_store : Array[ExrDecodeKind] = []

///|
#cfg(target = "native")
impl @core.JsBox for ExrDecodeKind with fn js_box(self : ExrDecodeKind) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_exrDecodeKind_box_store, self, "ExrDecodeKind")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for ExrDecodeKind with fn js_unbox(v : @core.JsValue) -> ExrDecodeKind {
  @core.jsbox_unwrap_value(_exrDecodeKind_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for ExrDecodeKind with fn js_box(self : ExrDecodeKind) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for ExrDecodeKind with fn js_unbox(v : @core.JsValue) -> ExrDecodeKind {
  v.cast()
}

///|
#cfg(target = "native")
let _exrDeepChannel_box_store : Array[ExrDeepChannel] = []

///|
#cfg(target = "native")
impl @core.JsBox for ExrDeepChannel with fn js_box(self : ExrDeepChannel) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_exrDeepChannel_box_store, self, "ExrDeepChannel")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for ExrDeepChannel with fn js_unbox(v : @core.JsValue) -> ExrDeepChannel {
  @core.jsbox_unwrap_value(_exrDeepChannel_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for ExrDeepChannel with fn js_box(self : ExrDeepChannel) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for ExrDeepChannel with fn js_unbox(v : @core.JsValue) -> ExrDeepChannel {
  v.cast()
}

///|
#cfg(target = "native")
let _exrDecoder_box_store : Array[ExrDecoder] = []

///|
#cfg(target = "native")
impl @core.JsBox for ExrDecoder with fn js_box(self : ExrDecoder) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_exrDecoder_box_store, self, "ExrDecoder")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for ExrDecoder with fn js_unbox(v : @core.JsValue) -> ExrDecoder {
  @core.jsbox_unwrap_value(_exrDecoder_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for ExrDecoder with fn js_box(self : ExrDecoder) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for ExrDecoder with fn js_unbox(v : @core.JsValue) -> ExrDecoder {
  v.cast()
}

///|
#cfg(target = "native")
let _exrPizChannel_box_store : Array[ExrPizChannel] = []

///|
#cfg(target = "native")
impl @core.JsBox for ExrPizChannel with fn js_box(self : ExrPizChannel) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_exrPizChannel_box_store, self, "ExrPizChannel")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for ExrPizChannel with fn js_unbox(v : @core.JsValue) -> ExrPizChannel {
  @core.jsbox_unwrap_value(_exrPizChannel_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for ExrPizChannel with fn js_box(self : ExrPizChannel) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for ExrPizChannel with fn js_unbox(v : @core.JsValue) -> ExrPizChannel {
  v.cast()
}

///|
#cfg(target = "native")
let _exrDwaRule_box_store : Array[ExrDwaRule] = []

///|
#cfg(target = "native")
impl @core.JsBox for ExrDwaRule with fn js_box(self : ExrDwaRule) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_exrDwaRule_box_store, self, "ExrDwaRule")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for ExrDwaRule with fn js_unbox(v : @core.JsValue) -> ExrDwaRule {
  @core.jsbox_unwrap_value(_exrDwaRule_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for ExrDwaRule with fn js_box(self : ExrDwaRule) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for ExrDwaRule with fn js_unbox(v : @core.JsValue) -> ExrDwaRule {
  v.cast()
}

///|
#cfg(target = "native")
let _gLTFExtension_box_store : Array[GLTFExtension] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for GLTFExtension with fn js_box(self : GLTFExtension) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_gLTFExtension_box_store, self, "GLTFExtension")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for GLTFExtension with fn js_unbox(v : @core.JsValue) -> GLTFExtension {
  @core.jsbox_unwrap_value(_gLTFExtension_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for GLTFExtension with fn js_box(self : GLTFExtension) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for GLTFExtension with fn js_unbox(v : @core.JsValue) -> GLTFExtension {
  v.cast()
}

///|
#cfg(target = "native")
let _gLTFNodeRefCache_box_store : Array[GLTFNodeRefCache] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for GLTFNodeRefCache with fn js_box(self : GLTFNodeRefCache) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_gLTFNodeRefCache_box_store, self, "GLTFNodeRefCache")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for GLTFNodeRefCache with fn js_unbox(v : @core.JsValue) -> GLTFNodeRefCache {
  @core.jsbox_unwrap_value(_gLTFNodeRefCache_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for GLTFNodeRefCache with fn js_box(self : GLTFNodeRefCache) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for GLTFNodeRefCache with fn js_unbox(v : @core.JsValue) -> GLTFNodeRefCache {
  v.cast()
}

///|
#cfg(target = "native")
let _gLTFLightsExtension_box_store : Array[GLTFLightsExtension] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for GLTFLightsExtension with fn js_box(self : GLTFLightsExtension) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_gLTFLightsExtension_box_store, self, "GLTFLightsExtension")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for GLTFLightsExtension with fn js_unbox(v : @core.JsValue) -> GLTFLightsExtension {
  @core.jsbox_unwrap_value(_gLTFLightsExtension_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for GLTFLightsExtension with fn js_box(self : GLTFLightsExtension) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for GLTFLightsExtension with fn js_unbox(v : @core.JsValue) -> GLTFLightsExtension {
  v.cast()
}

///|
#cfg(target = "native")
let _gLTFMaterialsUnlitExtension_box_store : Array[GLTFMaterialsUnlitExtension] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for GLTFMaterialsUnlitExtension with fn js_box(self : GLTFMaterialsUnlitExtension) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_gLTFMaterialsUnlitExtension_box_store, self, "GLTFMaterialsUnlitExtension")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for GLTFMaterialsUnlitExtension with fn js_unbox(v : @core.JsValue) -> GLTFMaterialsUnlitExtension {
  @core.jsbox_unwrap_value(_gLTFMaterialsUnlitExtension_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for GLTFMaterialsUnlitExtension with fn js_box(self : GLTFMaterialsUnlitExtension) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for GLTFMaterialsUnlitExtension with fn js_unbox(v : @core.JsValue) -> GLTFMaterialsUnlitExtension {
  v.cast()
}

///|
#cfg(target = "native")
let _gLTFMaterialsEmissiveStrengthExtension_box_store : Array[GLTFMaterialsEmissiveStrengthExtension] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for GLTFMaterialsEmissiveStrengthExtension with fn js_box(self : GLTFMaterialsEmissiveStrengthExtension) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_gLTFMaterialsEmissiveStrengthExtension_box_store, self, "GLTFMaterialsEmissiveStrengthExtension")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for GLTFMaterialsEmissiveStrengthExtension with fn js_unbox(v : @core.JsValue) -> GLTFMaterialsEmissiveStrengthExtension {
  @core.jsbox_unwrap_value(_gLTFMaterialsEmissiveStrengthExtension_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for GLTFMaterialsEmissiveStrengthExtension with fn js_box(self : GLTFMaterialsEmissiveStrengthExtension) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for GLTFMaterialsEmissiveStrengthExtension with fn js_unbox(v : @core.JsValue) -> GLTFMaterialsEmissiveStrengthExtension {
  v.cast()
}

///|
#cfg(target = "native")
let _gLTFMaterialsClearcoatExtension_box_store : Array[GLTFMaterialsClearcoatExtension] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for GLTFMaterialsClearcoatExtension with fn js_box(self : GLTFMaterialsClearcoatExtension) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_gLTFMaterialsClearcoatExtension_box_store, self, "GLTFMaterialsClearcoatExtension")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for GLTFMaterialsClearcoatExtension with fn js_unbox(v : @core.JsValue) -> GLTFMaterialsClearcoatExtension {
  @core.jsbox_unwrap_value(_gLTFMaterialsClearcoatExtension_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for GLTFMaterialsClearcoatExtension with fn js_box(self : GLTFMaterialsClearcoatExtension) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for GLTFMaterialsClearcoatExtension with fn js_unbox(v : @core.JsValue) -> GLTFMaterialsClearcoatExtension {
  v.cast()
}

///|
#cfg(target = "native")
let _gLTFMaterialsDiffuseRoughnessExtension_box_store : Array[GLTFMaterialsDiffuseRoughnessExtension] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for GLTFMaterialsDiffuseRoughnessExtension with fn js_box(self : GLTFMaterialsDiffuseRoughnessExtension) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_gLTFMaterialsDiffuseRoughnessExtension_box_store, self, "GLTFMaterialsDiffuseRoughnessExtension")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for GLTFMaterialsDiffuseRoughnessExtension with fn js_unbox(v : @core.JsValue) -> GLTFMaterialsDiffuseRoughnessExtension {
  @core.jsbox_unwrap_value(_gLTFMaterialsDiffuseRoughnessExtension_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for GLTFMaterialsDiffuseRoughnessExtension with fn js_box(self : GLTFMaterialsDiffuseRoughnessExtension) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for GLTFMaterialsDiffuseRoughnessExtension with fn js_unbox(v : @core.JsValue) -> GLTFMaterialsDiffuseRoughnessExtension {
  v.cast()
}

///|
#cfg(target = "native")
let _gLTFMaterialsDispersionExtension_box_store : Array[GLTFMaterialsDispersionExtension] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for GLTFMaterialsDispersionExtension with fn js_box(self : GLTFMaterialsDispersionExtension) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_gLTFMaterialsDispersionExtension_box_store, self, "GLTFMaterialsDispersionExtension")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for GLTFMaterialsDispersionExtension with fn js_unbox(v : @core.JsValue) -> GLTFMaterialsDispersionExtension {
  @core.jsbox_unwrap_value(_gLTFMaterialsDispersionExtension_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for GLTFMaterialsDispersionExtension with fn js_box(self : GLTFMaterialsDispersionExtension) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for GLTFMaterialsDispersionExtension with fn js_unbox(v : @core.JsValue) -> GLTFMaterialsDispersionExtension {
  v.cast()
}

///|
#cfg(target = "native")
let _gLTFMaterialsIridescenceExtension_box_store : Array[GLTFMaterialsIridescenceExtension] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for GLTFMaterialsIridescenceExtension with fn js_box(self : GLTFMaterialsIridescenceExtension) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_gLTFMaterialsIridescenceExtension_box_store, self, "GLTFMaterialsIridescenceExtension")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for GLTFMaterialsIridescenceExtension with fn js_unbox(v : @core.JsValue) -> GLTFMaterialsIridescenceExtension {
  @core.jsbox_unwrap_value(_gLTFMaterialsIridescenceExtension_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for GLTFMaterialsIridescenceExtension with fn js_box(self : GLTFMaterialsIridescenceExtension) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for GLTFMaterialsIridescenceExtension with fn js_unbox(v : @core.JsValue) -> GLTFMaterialsIridescenceExtension {
  v.cast()
}

///|
#cfg(target = "native")
let _gLTFMaterialsSheenExtension_box_store : Array[GLTFMaterialsSheenExtension] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for GLTFMaterialsSheenExtension with fn js_box(self : GLTFMaterialsSheenExtension) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_gLTFMaterialsSheenExtension_box_store, self, "GLTFMaterialsSheenExtension")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for GLTFMaterialsSheenExtension with fn js_unbox(v : @core.JsValue) -> GLTFMaterialsSheenExtension {
  @core.jsbox_unwrap_value(_gLTFMaterialsSheenExtension_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for GLTFMaterialsSheenExtension with fn js_box(self : GLTFMaterialsSheenExtension) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for GLTFMaterialsSheenExtension with fn js_unbox(v : @core.JsValue) -> GLTFMaterialsSheenExtension {
  v.cast()
}

///|
#cfg(target = "native")
let _gLTFMaterialsTransmissionExtension_box_store : Array[GLTFMaterialsTransmissionExtension] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for GLTFMaterialsTransmissionExtension with fn js_box(self : GLTFMaterialsTransmissionExtension) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_gLTFMaterialsTransmissionExtension_box_store, self, "GLTFMaterialsTransmissionExtension")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for GLTFMaterialsTransmissionExtension with fn js_unbox(v : @core.JsValue) -> GLTFMaterialsTransmissionExtension {
  @core.jsbox_unwrap_value(_gLTFMaterialsTransmissionExtension_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for GLTFMaterialsTransmissionExtension with fn js_box(self : GLTFMaterialsTransmissionExtension) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for GLTFMaterialsTransmissionExtension with fn js_unbox(v : @core.JsValue) -> GLTFMaterialsTransmissionExtension {
  v.cast()
}

///|
#cfg(target = "native")
let _gLTFMaterialsVolumeExtension_box_store : Array[GLTFMaterialsVolumeExtension] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for GLTFMaterialsVolumeExtension with fn js_box(self : GLTFMaterialsVolumeExtension) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_gLTFMaterialsVolumeExtension_box_store, self, "GLTFMaterialsVolumeExtension")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for GLTFMaterialsVolumeExtension with fn js_unbox(v : @core.JsValue) -> GLTFMaterialsVolumeExtension {
  @core.jsbox_unwrap_value(_gLTFMaterialsVolumeExtension_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for GLTFMaterialsVolumeExtension with fn js_box(self : GLTFMaterialsVolumeExtension) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for GLTFMaterialsVolumeExtension with fn js_unbox(v : @core.JsValue) -> GLTFMaterialsVolumeExtension {
  v.cast()
}

///|
#cfg(target = "native")
let _gLTFMaterialsIorExtension_box_store : Array[GLTFMaterialsIorExtension] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for GLTFMaterialsIorExtension with fn js_box(self : GLTFMaterialsIorExtension) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_gLTFMaterialsIorExtension_box_store, self, "GLTFMaterialsIorExtension")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for GLTFMaterialsIorExtension with fn js_unbox(v : @core.JsValue) -> GLTFMaterialsIorExtension {
  @core.jsbox_unwrap_value(_gLTFMaterialsIorExtension_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for GLTFMaterialsIorExtension with fn js_box(self : GLTFMaterialsIorExtension) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for GLTFMaterialsIorExtension with fn js_unbox(v : @core.JsValue) -> GLTFMaterialsIorExtension {
  v.cast()
}

///|
#cfg(target = "native")
let _gLTFMaterialsSpecularExtension_box_store : Array[GLTFMaterialsSpecularExtension] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for GLTFMaterialsSpecularExtension with fn js_box(self : GLTFMaterialsSpecularExtension) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_gLTFMaterialsSpecularExtension_box_store, self, "GLTFMaterialsSpecularExtension")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for GLTFMaterialsSpecularExtension with fn js_unbox(v : @core.JsValue) -> GLTFMaterialsSpecularExtension {
  @core.jsbox_unwrap_value(_gLTFMaterialsSpecularExtension_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for GLTFMaterialsSpecularExtension with fn js_box(self : GLTFMaterialsSpecularExtension) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for GLTFMaterialsSpecularExtension with fn js_unbox(v : @core.JsValue) -> GLTFMaterialsSpecularExtension {
  v.cast()
}

///|
#cfg(target = "native")
let _gLTFMaterialsBumpExtension_box_store : Array[GLTFMaterialsBumpExtension] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for GLTFMaterialsBumpExtension with fn js_box(self : GLTFMaterialsBumpExtension) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_gLTFMaterialsBumpExtension_box_store, self, "GLTFMaterialsBumpExtension")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for GLTFMaterialsBumpExtension with fn js_unbox(v : @core.JsValue) -> GLTFMaterialsBumpExtension {
  @core.jsbox_unwrap_value(_gLTFMaterialsBumpExtension_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for GLTFMaterialsBumpExtension with fn js_box(self : GLTFMaterialsBumpExtension) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for GLTFMaterialsBumpExtension with fn js_unbox(v : @core.JsValue) -> GLTFMaterialsBumpExtension {
  v.cast()
}

///|
#cfg(target = "native")
let _gLTFMaterialsAnisotropyExtension_box_store : Array[GLTFMaterialsAnisotropyExtension] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for GLTFMaterialsAnisotropyExtension with fn js_box(self : GLTFMaterialsAnisotropyExtension) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_gLTFMaterialsAnisotropyExtension_box_store, self, "GLTFMaterialsAnisotropyExtension")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for GLTFMaterialsAnisotropyExtension with fn js_unbox(v : @core.JsValue) -> GLTFMaterialsAnisotropyExtension {
  @core.jsbox_unwrap_value(_gLTFMaterialsAnisotropyExtension_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for GLTFMaterialsAnisotropyExtension with fn js_box(self : GLTFMaterialsAnisotropyExtension) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for GLTFMaterialsAnisotropyExtension with fn js_unbox(v : @core.JsValue) -> GLTFMaterialsAnisotropyExtension {
  v.cast()
}

///|
#cfg(target = "native")
let _gLTFTextureBasisUExtension_box_store : Array[GLTFTextureBasisUExtension] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for GLTFTextureBasisUExtension with fn js_box(self : GLTFTextureBasisUExtension) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_gLTFTextureBasisUExtension_box_store, self, "GLTFTextureBasisUExtension")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for GLTFTextureBasisUExtension with fn js_unbox(v : @core.JsValue) -> GLTFTextureBasisUExtension {
  @core.jsbox_unwrap_value(_gLTFTextureBasisUExtension_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for GLTFTextureBasisUExtension with fn js_box(self : GLTFTextureBasisUExtension) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for GLTFTextureBasisUExtension with fn js_unbox(v : @core.JsValue) -> GLTFTextureBasisUExtension {
  v.cast()
}

///|
#cfg(target = "native")
let _gLTFTextureWebPExtension_box_store : Array[GLTFTextureWebPExtension] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for GLTFTextureWebPExtension with fn js_box(self : GLTFTextureWebPExtension) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_gLTFTextureWebPExtension_box_store, self, "GLTFTextureWebPExtension")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for GLTFTextureWebPExtension with fn js_unbox(v : @core.JsValue) -> GLTFTextureWebPExtension {
  @core.jsbox_unwrap_value(_gLTFTextureWebPExtension_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for GLTFTextureWebPExtension with fn js_box(self : GLTFTextureWebPExtension) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for GLTFTextureWebPExtension with fn js_unbox(v : @core.JsValue) -> GLTFTextureWebPExtension {
  v.cast()
}

///|
#cfg(target = "native")
let _gLTFTextureAVIFExtension_box_store : Array[GLTFTextureAVIFExtension] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for GLTFTextureAVIFExtension with fn js_box(self : GLTFTextureAVIFExtension) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_gLTFTextureAVIFExtension_box_store, self, "GLTFTextureAVIFExtension")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for GLTFTextureAVIFExtension with fn js_unbox(v : @core.JsValue) -> GLTFTextureAVIFExtension {
  @core.jsbox_unwrap_value(_gLTFTextureAVIFExtension_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for GLTFTextureAVIFExtension with fn js_box(self : GLTFTextureAVIFExtension) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for GLTFTextureAVIFExtension with fn js_unbox(v : @core.JsValue) -> GLTFTextureAVIFExtension {
  v.cast()
}

///|
#cfg(target = "native")
let _gLTFMeshoptCompression_box_store : Array[GLTFMeshoptCompression] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for GLTFMeshoptCompression with fn js_box(self : GLTFMeshoptCompression) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_gLTFMeshoptCompression_box_store, self, "GLTFMeshoptCompression")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for GLTFMeshoptCompression with fn js_unbox(v : @core.JsValue) -> GLTFMeshoptCompression {
  @core.jsbox_unwrap_value(_gLTFMeshoptCompression_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for GLTFMeshoptCompression with fn js_box(self : GLTFMeshoptCompression) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for GLTFMeshoptCompression with fn js_unbox(v : @core.JsValue) -> GLTFMeshoptCompression {
  v.cast()
}

///|
#cfg(target = "native")
let _gLTFMeshGpuInstancing_box_store : Array[GLTFMeshGpuInstancing] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for GLTFMeshGpuInstancing with fn js_box(self : GLTFMeshGpuInstancing) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_gLTFMeshGpuInstancing_box_store, self, "GLTFMeshGpuInstancing")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for GLTFMeshGpuInstancing with fn js_unbox(v : @core.JsValue) -> GLTFMeshGpuInstancing {
  @core.jsbox_unwrap_value(_gLTFMeshGpuInstancing_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for GLTFMeshGpuInstancing with fn js_box(self : GLTFMeshGpuInstancing) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for GLTFMeshGpuInstancing with fn js_unbox(v : @core.JsValue) -> GLTFMeshGpuInstancing {
  v.cast()
}

///|
#cfg(target = "native")
let _gLTFBinaryHeader_box_store : Array[GLTFBinaryHeader] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for GLTFBinaryHeader with fn js_box(self : GLTFBinaryHeader) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_gLTFBinaryHeader_box_store, self, "GLTFBinaryHeader")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for GLTFBinaryHeader with fn js_unbox(v : @core.JsValue) -> GLTFBinaryHeader {
  @core.jsbox_unwrap_value(_gLTFBinaryHeader_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for GLTFBinaryHeader with fn js_box(self : GLTFBinaryHeader) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for GLTFBinaryHeader with fn js_unbox(v : @core.JsValue) -> GLTFBinaryHeader {
  v.cast()
}

///|
#cfg(target = "native")
let _gLTFBinaryExtension_box_store : Array[GLTFBinaryExtension] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for GLTFBinaryExtension with fn js_box(self : GLTFBinaryExtension) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_gLTFBinaryExtension_box_store, self, "GLTFBinaryExtension")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for GLTFBinaryExtension with fn js_unbox(v : @core.JsValue) -> GLTFBinaryExtension {
  @core.jsbox_unwrap_value(_gLTFBinaryExtension_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for GLTFBinaryExtension with fn js_box(self : GLTFBinaryExtension) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for GLTFBinaryExtension with fn js_unbox(v : @core.JsValue) -> GLTFBinaryExtension {
  v.cast()
}

///|
#cfg(target = "native")
let _gLTFDracoMeshCompressionExtension_box_store : Array[GLTFDracoMeshCompressionExtension] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for GLTFDracoMeshCompressionExtension with fn js_box(self : GLTFDracoMeshCompressionExtension) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_gLTFDracoMeshCompressionExtension_box_store, self, "GLTFDracoMeshCompressionExtension")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for GLTFDracoMeshCompressionExtension with fn js_unbox(v : @core.JsValue) -> GLTFDracoMeshCompressionExtension {
  @core.jsbox_unwrap_value(_gLTFDracoMeshCompressionExtension_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for GLTFDracoMeshCompressionExtension with fn js_box(self : GLTFDracoMeshCompressionExtension) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for GLTFDracoMeshCompressionExtension with fn js_unbox(v : @core.JsValue) -> GLTFDracoMeshCompressionExtension {
  v.cast()
}

///|
#cfg(target = "native")
let _gLTFTextureTransformExtension_box_store : Array[GLTFTextureTransformExtension] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for GLTFTextureTransformExtension with fn js_box(self : GLTFTextureTransformExtension) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_gLTFTextureTransformExtension_box_store, self, "GLTFTextureTransformExtension")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for GLTFTextureTransformExtension with fn js_unbox(v : @core.JsValue) -> GLTFTextureTransformExtension {
  @core.jsbox_unwrap_value(_gLTFTextureTransformExtension_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for GLTFTextureTransformExtension with fn js_box(self : GLTFTextureTransformExtension) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for GLTFTextureTransformExtension with fn js_unbox(v : @core.JsValue) -> GLTFTextureTransformExtension {
  v.cast()
}

///|
#cfg(target = "native")
let _gLTFMeshQuantizationExtension_box_store : Array[GLTFMeshQuantizationExtension] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for GLTFMeshQuantizationExtension with fn js_box(self : GLTFMeshQuantizationExtension) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_gLTFMeshQuantizationExtension_box_store, self, "GLTFMeshQuantizationExtension")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for GLTFMeshQuantizationExtension with fn js_unbox(v : @core.JsValue) -> GLTFMeshQuantizationExtension {
  @core.jsbox_unwrap_value(_gLTFMeshQuantizationExtension_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for GLTFMeshQuantizationExtension with fn js_box(self : GLTFMeshQuantizationExtension) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for GLTFMeshQuantizationExtension with fn js_unbox(v : @core.JsValue) -> GLTFMeshQuantizationExtension {
  v.cast()
}

///|
#cfg(target = "native")
let _gltfTypedArrayView_box_store : Array[GltfTypedArrayView] = []

///|
#cfg(target = "native")
impl @core.JsBox for GltfTypedArrayView with fn js_box(self : GltfTypedArrayView) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_gltfTypedArrayView_box_store, self, "GltfTypedArrayView")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for GltfTypedArrayView with fn js_unbox(v : @core.JsValue) -> GltfTypedArrayView {
  @core.jsbox_unwrap_value(_gltfTypedArrayView_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for GltfTypedArrayView with fn js_box(self : GltfTypedArrayView) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for GltfTypedArrayView with fn js_unbox(v : @core.JsValue) -> GltfTypedArrayView {
  v.cast()
}

///|
#cfg(target = "native")
let _gLTFMaterialType_box_store : Array[GLTFMaterialType] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for GLTFMaterialType with fn js_box(self : GLTFMaterialType) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_gLTFMaterialType_box_store, self, "GLTFMaterialType")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for GLTFMaterialType with fn js_unbox(v : @core.JsValue) -> GLTFMaterialType {
  @core.jsbox_unwrap_value(_gLTFMaterialType_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for GLTFMaterialType with fn js_box(self : GLTFMaterialType) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for GLTFMaterialType with fn js_unbox(v : @core.JsValue) -> GLTFMaterialType {
  v.cast()
}

///|
#cfg(target = "native")
let _gLTFResult_box_store : Array[GLTFResult] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for GLTFResult with fn js_box(self : GLTFResult) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_gLTFResult_box_store, self, "GLTFResult")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for GLTFResult with fn js_unbox(v : @core.JsValue) -> GLTFResult {
  @core.jsbox_unwrap_value(_gLTFResult_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for GLTFResult with fn js_box(self : GLTFResult) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for GLTFResult with fn js_unbox(v : @core.JsValue) -> GLTFResult {
  v.cast()
}

///|
#cfg(target = "native")
let _gLTFLoader_box_store : Array[GLTFLoader] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for GLTFLoader with fn js_box(self : GLTFLoader) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_gLTFLoader_box_store, self, "GLTFLoader")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for GLTFLoader with fn js_unbox(v : @core.JsValue) -> GLTFLoader {
  @core.jsbox_unwrap_value(_gLTFLoader_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for GLTFLoader with fn js_box(self : GLTFLoader) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for GLTFLoader with fn js_unbox(v : @core.JsValue) -> GLTFLoader {
  v.cast()
}

///|
#cfg(target = "native")
let _gLTFRegistry_box_store : Array[GLTFRegistry] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for GLTFRegistry with fn js_box(self : GLTFRegistry) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_gLTFRegistry_box_store, self, "GLTFRegistry")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for GLTFRegistry with fn js_unbox(v : @core.JsValue) -> GLTFRegistry {
  @core.jsbox_unwrap_value(_gLTFRegistry_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for GLTFRegistry with fn js_box(self : GLTFRegistry) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for GLTFRegistry with fn js_unbox(v : @core.JsValue) -> GLTFRegistry {
  v.cast()
}

///|
#cfg(target = "native")
let _gLTFReference_box_store : Array[GLTFReference] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for GLTFReference with fn js_box(self : GLTFReference) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_gLTFReference_box_store, self, "GLTFReference")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for GLTFReference with fn js_unbox(v : @core.JsValue) -> GLTFReference {
  @core.jsbox_unwrap_value(_gLTFReference_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for GLTFReference with fn js_box(self : GLTFReference) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for GLTFReference with fn js_unbox(v : @core.JsValue) -> GLTFReference {
  v.cast()
}

///|
#cfg(target = "native")
let _gLTFAssociationKey_box_store : Array[GLTFAssociationKey] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for GLTFAssociationKey with fn js_box(self : GLTFAssociationKey) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_gLTFAssociationKey_box_store, self, "GLTFAssociationKey")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for GLTFAssociationKey with fn js_unbox(v : @core.JsValue) -> GLTFAssociationKey {
  @core.jsbox_unwrap_value(_gLTFAssociationKey_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for GLTFAssociationKey with fn js_box(self : GLTFAssociationKey) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for GLTFAssociationKey with fn js_unbox(v : @core.JsValue) -> GLTFAssociationKey {
  v.cast()
}

///|
#cfg(target = "native")
let _gLTFAssociations_box_store : Array[GLTFAssociations] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for GLTFAssociations with fn js_box(self : GLTFAssociations) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_gLTFAssociations_box_store, self, "GLTFAssociations")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for GLTFAssociations with fn js_unbox(v : @core.JsValue) -> GLTFAssociations {
  @core.jsbox_unwrap_value(_gLTFAssociations_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for GLTFAssociations with fn js_box(self : GLTFAssociations) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for GLTFAssociations with fn js_unbox(v : @core.JsValue) -> GLTFAssociations {
  v.cast()
}

///|
#cfg(target = "native")
let _gltfAssociationEntry_box_store : Array[GltfAssociationEntry] = []

///|
#cfg(target = "native")
impl @core.JsBox for GltfAssociationEntry with fn js_box(self : GltfAssociationEntry) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_gltfAssociationEntry_box_store, self, "GltfAssociationEntry")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for GltfAssociationEntry with fn js_unbox(v : @core.JsValue) -> GltfAssociationEntry {
  @core.jsbox_unwrap_value(_gltfAssociationEntry_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for GltfAssociationEntry with fn js_box(self : GltfAssociationEntry) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for GltfAssociationEntry with fn js_unbox(v : @core.JsValue) -> GltfAssociationEntry {
  v.cast()
}

///|
#cfg(target = "native")
let _gLTFParserOptions_box_store : Array[GLTFParserOptions] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for GLTFParserOptions with fn js_box(self : GLTFParserOptions) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_gLTFParserOptions_box_store, self, "GLTFParserOptions")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for GLTFParserOptions with fn js_unbox(v : @core.JsValue) -> GLTFParserOptions {
  @core.jsbox_unwrap_value(_gLTFParserOptions_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for GLTFParserOptions with fn js_box(self : GLTFParserOptions) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for GLTFParserOptions with fn js_unbox(v : @core.JsValue) -> GLTFParserOptions {
  v.cast()
}

///|
#cfg(target = "native")
let _gLTFImageLoader_box_store : Array[GLTFImageLoader] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for GLTFImageLoader with fn js_box(self : GLTFImageLoader) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_gLTFImageLoader_box_store, self, "GLTFImageLoader")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for GLTFImageLoader with fn js_unbox(v : @core.JsValue) -> GLTFImageLoader {
  @core.jsbox_unwrap_value(_gLTFImageLoader_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for GLTFImageLoader with fn js_box(self : GLTFImageLoader) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for GLTFImageLoader with fn js_unbox(v : @core.JsValue) -> GLTFImageLoader {
  v.cast()
}

///|
#cfg(target = "native")
let _gLTFParser_box_store : Array[GLTFParser] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for GLTFParser with fn js_box(self : GLTFParser) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_gLTFParser_box_store, self, "GLTFParser")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for GLTFParser with fn js_unbox(v : @core.JsValue) -> GLTFParser {
  @core.jsbox_unwrap_value(_gLTFParser_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for GLTFParser with fn js_box(self : GLTFParser) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for GLTFParser with fn js_unbox(v : @core.JsValue) -> GLTFParser {
  v.cast()
}

///|
#cfg(target = "native")
let _gltfParserPlugin_box_store : Array[GltfParserPlugin] = []

///|
#cfg(target = "native")
impl @core.JsBox for GltfParserPlugin with fn js_box(self : GltfParserPlugin) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_gltfParserPlugin_box_store, self, "GltfParserPlugin")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for GltfParserPlugin with fn js_unbox(v : @core.JsValue) -> GltfParserPlugin {
  @core.jsbox_unwrap_value(_gltfParserPlugin_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for GltfParserPlugin with fn js_box(self : GltfParserPlugin) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for GltfParserPlugin with fn js_unbox(v : @core.JsValue) -> GltfParserPlugin {
  v.cast()
}

///|
#cfg(target = "native")
let _hDRCubeTextureLoader_box_store : Array[HDRCubeTextureLoader] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for HDRCubeTextureLoader with fn js_box(self : HDRCubeTextureLoader) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_hDRCubeTextureLoader_box_store, self, "HDRCubeTextureLoader")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for HDRCubeTextureLoader with fn js_unbox(v : @core.JsValue) -> HDRCubeTextureLoader {
  @core.jsbox_unwrap_value(_hDRCubeTextureLoader_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for HDRCubeTextureLoader with fn js_box(self : HDRCubeTextureLoader) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for HDRCubeTextureLoader with fn js_unbox(v : @core.JsValue) -> HDRCubeTextureLoader {
  v.cast()
}

///|
#cfg(target = "native")
let _hDRLoader_box_store : Array[HDRLoader] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for HDRLoader with fn js_box(self : HDRLoader) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_hDRLoader_box_store, self, "HDRLoader")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for HDRLoader with fn js_unbox(v : @core.JsValue) -> HDRLoader {
  @core.jsbox_unwrap_value(_hDRLoader_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for HDRLoader with fn js_box(self : HDRLoader) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for HDRLoader with fn js_unbox(v : @core.JsValue) -> HDRLoader {
  v.cast()
}

///|
#cfg(target = "native")
let _hdrByteArray_box_store : Array[HdrByteArray] = []

///|
#cfg(target = "native")
impl @core.JsBox for HdrByteArray with fn js_box(self : HdrByteArray) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_hdrByteArray_box_store, self, "HdrByteArray")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for HdrByteArray with fn js_unbox(v : @core.JsValue) -> HdrByteArray {
  @core.jsbox_unwrap_value(_hdrByteArray_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for HdrByteArray with fn js_box(self : HdrByteArray) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for HdrByteArray with fn js_unbox(v : @core.JsValue) -> HdrByteArray {
  v.cast()
}

///|
#cfg(target = "native")
let _hdrRgbeHeader_box_store : Array[HdrRgbeHeader] = []

///|
#cfg(target = "native")
impl @core.JsBox for HdrRgbeHeader with fn js_box(self : HdrRgbeHeader) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_hdrRgbeHeader_box_store, self, "HdrRgbeHeader")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for HdrRgbeHeader with fn js_unbox(v : @core.JsValue) -> HdrRgbeHeader {
  @core.jsbox_unwrap_value(_hdrRgbeHeader_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for HdrRgbeHeader with fn js_box(self : HdrRgbeHeader) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for HdrRgbeHeader with fn js_unbox(v : @core.JsValue) -> HdrRgbeHeader {
  v.cast()
}

///|
#cfg(target = "native")
let _kTX2WorkerConfig_box_store : Array[KTX2WorkerConfig] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for KTX2WorkerConfig with fn js_box(self : KTX2WorkerConfig) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_kTX2WorkerConfig_box_store, self, "KTX2WorkerConfig")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for KTX2WorkerConfig with fn js_unbox(v : @core.JsValue) -> KTX2WorkerConfig {
  @core.jsbox_unwrap_value(_kTX2WorkerConfig_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for KTX2WorkerConfig with fn js_box(self : KTX2WorkerConfig) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for KTX2WorkerConfig with fn js_unbox(v : @core.JsValue) -> KTX2WorkerConfig {
  v.cast()
}

///|
#cfg(target = "native")
let _kTX2Loader_box_store : Array[KTX2Loader] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for KTX2Loader with fn js_box(self : KTX2Loader) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_kTX2Loader_box_store, self, "KTX2Loader")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for KTX2Loader with fn js_unbox(v : @core.JsValue) -> KTX2Loader {
  @core.jsbox_unwrap_value(_kTX2Loader_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for KTX2Loader with fn js_box(self : KTX2Loader) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for KTX2Loader with fn js_unbox(v : @core.JsValue) -> KTX2Loader {
  v.cast()
}

///|
#cfg(target = "native")
let _ktx2Task_box_store : Array[Ktx2Task] = []

///|
#cfg(target = "native")
impl @core.JsBox for Ktx2Task with fn js_box(self : Ktx2Task) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_ktx2Task_box_store, self, "Ktx2Task")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for Ktx2Task with fn js_unbox(v : @core.JsValue) -> Ktx2Task {
  @core.jsbox_unwrap_value(_ktx2Task_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for Ktx2Task with fn js_box(self : Ktx2Task) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for Ktx2Task with fn js_unbox(v : @core.JsValue) -> Ktx2Task {
  v.cast()
}

///|
#cfg(target = "native")
let _ultraHDRLoader_box_store : Array[UltraHDRLoader] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for UltraHDRLoader with fn js_box(self : UltraHDRLoader) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_ultraHDRLoader_box_store, self, "UltraHDRLoader")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for UltraHDRLoader with fn js_unbox(v : @core.JsValue) -> UltraHDRLoader {
  @core.jsbox_unwrap_value(_ultraHDRLoader_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for UltraHDRLoader with fn js_box(self : UltraHDRLoader) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for UltraHDRLoader with fn js_unbox(v : @core.JsValue) -> UltraHDRLoader {
  v.cast()
}

///|
#cfg(target = "native")
let _uhdrMetadata_box_store : Array[UhdrMetadata] = []

///|
#cfg(target = "native")
impl @core.JsBox for UhdrMetadata with fn js_box(self : UhdrMetadata) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_uhdrMetadata_box_store, self, "UhdrMetadata")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for UhdrMetadata with fn js_unbox(v : @core.JsValue) -> UhdrMetadata {
  @core.jsbox_unwrap_value(_uhdrMetadata_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for UhdrMetadata with fn js_box(self : UhdrMetadata) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for UhdrMetadata with fn js_unbox(v : @core.JsValue) -> UhdrMetadata {
  v.cast()
}

///|
#cfg(target = "native")
let _uhdrSection_box_store : Array[UhdrSection] = []

///|
#cfg(target = "native")
impl @core.JsBox for UhdrSection with fn js_box(self : UhdrSection) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_uhdrSection_box_store, self, "UhdrSection")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for UhdrSection with fn js_unbox(v : @core.JsValue) -> UhdrSection {
  @core.jsbox_unwrap_value(_uhdrSection_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for UhdrSection with fn js_box(self : UhdrSection) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for UhdrSection with fn js_unbox(v : @core.JsValue) -> UhdrSection {
  v.cast()
}

///|
#cfg(target = "native")
impl @core.JsBox for DracoJsWorker with fn js_box(self : DracoJsWorker) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
impl @core.JsUnbox for DracoJsWorker with fn js_unbox(v : @core.JsValue) -> DracoJsWorker {
  { handle: v, }
}

///|
#cfg(target = "js")
impl @core.JsBox for DracoJsWorker with fn js_box(self : DracoJsWorker) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for DracoJsWorker with fn js_unbox(v : @core.JsValue) -> DracoJsWorker {
  v.cast()
}

///|
#cfg(target = "native")
impl @core.JsBox for ExrDataView with fn js_box(self : ExrDataView) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
impl @core.JsUnbox for ExrDataView with fn js_unbox(v : @core.JsValue) -> ExrDataView {
  { handle: v, }
}

///|
#cfg(target = "js")
impl @core.JsBox for ExrDataView with fn js_box(self : ExrDataView) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for ExrDataView with fn js_unbox(v : @core.JsValue) -> ExrDataView {
  v.cast()
}

///|
#cfg(target = "native")
impl @core.JsBox for GltfJsMap with fn js_box(self : GltfJsMap) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
impl @core.JsUnbox for GltfJsMap with fn js_unbox(v : @core.JsValue) -> GltfJsMap {
  { handle: v, }
}

///|
#cfg(target = "js")
impl @core.JsBox for GltfJsMap with fn js_box(self : GltfJsMap) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for GltfJsMap with fn js_unbox(v : @core.JsValue) -> GltfJsMap {
  v.cast()
}

///|
#cfg(target = "native")
impl @core.JsBox for HdrRegExp with fn js_box(self : HdrRegExp) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
impl @core.JsUnbox for HdrRegExp with fn js_unbox(v : @core.JsValue) -> HdrRegExp {
  { handle: v, }
}

///|
#cfg(target = "js")
impl @core.JsBox for HdrRegExp with fn js_box(self : HdrRegExp) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for HdrRegExp with fn js_unbox(v : @core.JsValue) -> HdrRegExp {
  v.cast()
}

///|
#cfg(target = "native")
impl @core.JsBox for Ktx2WeakMap with fn js_box(self : Ktx2WeakMap) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
impl @core.JsUnbox for Ktx2WeakMap with fn js_unbox(v : @core.JsValue) -> Ktx2WeakMap {
  { handle: v, }
}

///|
#cfg(target = "js")
impl @core.JsBox for Ktx2WeakMap with fn js_box(self : Ktx2WeakMap) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for Ktx2WeakMap with fn js_unbox(v : @core.JsValue) -> Ktx2WeakMap {
  v.cast()
}

///|
#cfg(target = "native")
pub impl @core.JsBox for RGBELoader with fn js_box(self : RGBELoader) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for RGBELoader with fn js_unbox(v : @core.JsValue) -> RGBELoader {
  { handle: v, }
}

///|
#cfg(target = "js")
pub impl @core.JsBox for RGBELoader with fn js_box(self : RGBELoader) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for RGBELoader with fn js_unbox(v : @core.JsValue) -> RGBELoader {
  v.cast()
}

///|
#cfg(target = "native")
impl @core.JsBox for UhdrDataView with fn js_box(self : UhdrDataView) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
impl @core.JsUnbox for UhdrDataView with fn js_unbox(v : @core.JsValue) -> UhdrDataView {
  { handle: v, }
}

///|
#cfg(target = "js")
impl @core.JsBox for UhdrDataView with fn js_box(self : UhdrDataView) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for UhdrDataView with fn js_unbox(v : @core.JsValue) -> UhdrDataView {
  v.cast()
}

///|
#cfg(target = "native")
let _ktx2_callback_box_store : Array[Ktx2Callback] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for Ktx2Callback with fn js_box(
  self : Ktx2Callback,
) -> @core.JsValue {
  @core.jsbox_wrap_value(_ktx2_callback_box_store, self)
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for Ktx2Callback with fn js_unbox(
  v : @core.JsValue,
) -> Ktx2Callback {
  @core.jsbox_unwrap_value(_ktx2_callback_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for Ktx2Callback with fn js_box(
  self : Ktx2Callback,
) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for Ktx2Callback with fn js_unbox(
  v : @core.JsValue,
) -> Ktx2Callback {
  v.cast()
}
