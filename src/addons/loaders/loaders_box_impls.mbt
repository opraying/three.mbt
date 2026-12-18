// Native/JS identity boxing for this package's structs.

///|
#cfg(target="native")
let _dRACOPathConfig_box_store : Array[DRACOPathConfig] = []

///|
#cfg(target="native")
pub impl @core.JsBox for DRACOPathConfig with fn js_box(self : DRACOPathConfig) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_dRACOPathConfig_box_store, self, "DRACOPathConfig")
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for DRACOPathConfig with fn js_unbox(v : @core.JsValue) -> DRACOPathConfig {
  @core.jsbox_unwrap_value(_dRACOPathConfig_box_store, v)
}

///|
#cfg(target="js")
pub impl @core.JsBox for DRACOPathConfig with fn js_box(self : DRACOPathConfig) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target="js")
pub impl @core.JsUnbox for DRACOPathConfig with fn js_unbox(v : @core.JsValue) -> DRACOPathConfig {
  v.cast()
}

///|
#cfg(target="native")
let _dRACODecoderPaths_box_store : Array[DRACODecoderPaths] = []

///|
#cfg(target="native")
pub impl @core.JsBox for DRACODecoderPaths with fn js_box(
  self : DRACODecoderPaths,
) -> @core.JsValue {
  @core.jsbox_wrap_tagged(
    _dRACODecoderPaths_box_store, self, "DRACODecoderPaths",
  )
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for DRACODecoderPaths with fn js_unbox(v : @core.JsValue) -> DRACODecoderPaths {
  @core.jsbox_unwrap_value(_dRACODecoderPaths_box_store, v)
}

///|
#cfg(target="js")
pub impl @core.JsBox for DRACODecoderPaths with fn js_box(
  self : DRACODecoderPaths,
) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target="js")
pub impl @core.JsUnbox for DRACODecoderPaths with fn js_unbox(v : @core.JsValue) -> DRACODecoderPaths {
  v.cast()
}

///|
#cfg(target="native")
let _dRACOLoader_box_store : Array[DRACOLoader] = []

///|
#cfg(target="native")
pub impl @core.JsBox for DRACOLoader with fn js_box(self : DRACOLoader) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_dRACOLoader_box_store, self, "DRACOLoader")
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for DRACOLoader with fn js_unbox(v : @core.JsValue) -> DRACOLoader {
  @core.jsbox_unwrap_value(_dRACOLoader_box_store, v)
}

///|
#cfg(target="js")
pub impl @core.JsBox for DRACOLoader with fn js_box(self : DRACOLoader) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target="js")
pub impl @core.JsUnbox for DRACOLoader with fn js_unbox(v : @core.JsValue) -> DRACOLoader {
  v.cast()
}

///|
#cfg(target="native")
let _dracoTaskCallbacks_box_store : Array[DracoTaskCallbacks] = []

///|
#cfg(target="native")
let _dracoWorker_box_store : Array[DracoWorker] = []

///|
#cfg(target="native")
let _eXRLoader_box_store : Array[EXRLoader] = []

///|
#cfg(target="native")
pub impl @core.JsBox for EXRLoader with fn js_box(self : EXRLoader) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_eXRLoader_box_store, self, "EXRLoader")
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for EXRLoader with fn js_unbox(v : @core.JsValue) -> EXRLoader {
  @core.jsbox_unwrap_value(_eXRLoader_box_store, v)
}

///|
#cfg(target="js")
pub impl @core.JsBox for EXRLoader with fn js_box(self : EXRLoader) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target="js")
pub impl @core.JsUnbox for EXRLoader with fn js_unbox(v : @core.JsValue) -> EXRLoader {
  v.cast()
}

///|
#cfg(target="native")
let _exrChannel_box_store : Array[ExrChannel] = []

///|
#cfg(target="native")
let _exrBox2i_box_store : Array[ExrBox2i] = []

///|
#cfg(target="native")
let _exrTiledesc_box_store : Array[ExrTiledesc] = []

///|
#cfg(target="native")
let _exrValue_box_store : Array[ExrValue] = []

///|
#cfg(target="native")
let _exrSpec_box_store : Array[ExrSpec] = []

///|
#cfg(target="native")
let _exrHeader_box_store : Array[ExrHeader] = []

///|
#cfg(target="native")
let _exrHufDec_box_store : Array[ExrHufDec] = []

///|
#cfg(target="native")
let _exrParse_box_store : Array[ExrParse] = []

///|
#cfg(target="native")
let _exrDwaChannel_box_store : Array[ExrDwaChannel] = []

///|
#cfg(target="native")
let _exrDecodeKind_box_store : Array[ExrDecodeKind] = []

///|
#cfg(target="native")
let _exrDeepChannel_box_store : Array[ExrDeepChannel] = []

///|
#cfg(target="native")
let _exrDecoder_box_store : Array[ExrDecoder] = []

///|
#cfg(target="native")
let _exrPizChannel_box_store : Array[ExrPizChannel] = []

///|
#cfg(target="native")
let _exrDwaRule_box_store : Array[ExrDwaRule] = []

///|
#cfg(target="native")
let _gLTFExtension_box_store : Array[GLTFExtension] = []

///|
#cfg(target="native")
pub impl @core.JsBox for GLTFExtension with fn js_box(self : GLTFExtension) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_gLTFExtension_box_store, self, "GLTFExtension")
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for GLTFExtension with fn js_unbox(v : @core.JsValue) -> GLTFExtension {
  @core.jsbox_unwrap_value(_gLTFExtension_box_store, v)
}

///|
#cfg(target="js")
pub impl @core.JsBox for GLTFExtension with fn js_box(self : GLTFExtension) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target="js")
pub impl @core.JsUnbox for GLTFExtension with fn js_unbox(v : @core.JsValue) -> GLTFExtension {
  v.cast()
}

///|
#cfg(target="native")
let _gLTFNodeRefCache_box_store : Array[GLTFNodeRefCache] = []

///|
#cfg(target="native")
pub impl @core.JsBox for GLTFNodeRefCache with fn js_box(
  self : GLTFNodeRefCache,
) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_gLTFNodeRefCache_box_store, self, "GLTFNodeRefCache")
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for GLTFNodeRefCache with fn js_unbox(v : @core.JsValue) -> GLTFNodeRefCache {
  @core.jsbox_unwrap_value(_gLTFNodeRefCache_box_store, v)
}

///|
#cfg(target="js")
pub impl @core.JsBox for GLTFNodeRefCache with fn js_box(
  self : GLTFNodeRefCache,
) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target="js")
pub impl @core.JsUnbox for GLTFNodeRefCache with fn js_unbox(v : @core.JsValue) -> GLTFNodeRefCache {
  v.cast()
}

///|
#cfg(target="native")
let _gLTFLightsExtension_box_store : Array[GLTFLightsExtension] = []

///|
#cfg(target="native")
pub impl @core.JsBox for GLTFLightsExtension with fn js_box(
  self : GLTFLightsExtension,
) -> @core.JsValue {
  @core.jsbox_wrap_tagged(
    _gLTFLightsExtension_box_store, self, "GLTFLightsExtension",
  )
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for GLTFLightsExtension with fn js_unbox(
  v : @core.JsValue,
) -> GLTFLightsExtension {
  @core.jsbox_unwrap_value(_gLTFLightsExtension_box_store, v)
}

///|
#cfg(target="js")
pub impl @core.JsBox for GLTFLightsExtension with fn js_box(
  self : GLTFLightsExtension,
) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target="js")
pub impl @core.JsUnbox for GLTFLightsExtension with fn js_unbox(
  v : @core.JsValue,
) -> GLTFLightsExtension {
  v.cast()
}

///|
#cfg(target="native")
let _gLTFMaterialsUnlitExtension_box_store : Array[GLTFMaterialsUnlitExtension] = []

///|
#cfg(target="native")
pub impl @core.JsBox for GLTFMaterialsUnlitExtension with fn js_box(
  self : GLTFMaterialsUnlitExtension,
) -> @core.JsValue {
  @core.jsbox_wrap_tagged(
    _gLTFMaterialsUnlitExtension_box_store, self, "GLTFMaterialsUnlitExtension",
  )
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for GLTFMaterialsUnlitExtension with fn js_unbox(
  v : @core.JsValue,
) -> GLTFMaterialsUnlitExtension {
  @core.jsbox_unwrap_value(_gLTFMaterialsUnlitExtension_box_store, v)
}

///|
#cfg(target="js")
pub impl @core.JsBox for GLTFMaterialsUnlitExtension with fn js_box(
  self : GLTFMaterialsUnlitExtension,
) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target="js")
pub impl @core.JsUnbox for GLTFMaterialsUnlitExtension with fn js_unbox(
  v : @core.JsValue,
) -> GLTFMaterialsUnlitExtension {
  v.cast()
}

///|
#cfg(target="native")
let _gLTFMaterialsEmissiveStrengthExtension_box_store : Array[
  GLTFMaterialsEmissiveStrengthExtension,
] = []

///|
#cfg(target="native")
pub impl @core.JsBox for GLTFMaterialsEmissiveStrengthExtension with fn js_box(
  self : GLTFMaterialsEmissiveStrengthExtension,
) -> @core.JsValue {
  @core.jsbox_wrap_tagged(
    _gLTFMaterialsEmissiveStrengthExtension_box_store, self, "GLTFMaterialsEmissiveStrengthExtension",
  )
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for GLTFMaterialsEmissiveStrengthExtension with fn js_unbox(
  v : @core.JsValue,
) -> GLTFMaterialsEmissiveStrengthExtension {
  @core.jsbox_unwrap_value(_gLTFMaterialsEmissiveStrengthExtension_box_store, v)
}

///|
#cfg(target="js")
pub impl @core.JsBox for GLTFMaterialsEmissiveStrengthExtension with fn js_box(
  self : GLTFMaterialsEmissiveStrengthExtension,
) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target="js")
pub impl @core.JsUnbox for GLTFMaterialsEmissiveStrengthExtension with fn js_unbox(
  v : @core.JsValue,
) -> GLTFMaterialsEmissiveStrengthExtension {
  v.cast()
}

///|
#cfg(target="native")
let _gLTFMaterialsClearcoatExtension_box_store : Array[
  GLTFMaterialsClearcoatExtension,
] = []

///|
#cfg(target="native")
pub impl @core.JsBox for GLTFMaterialsClearcoatExtension with fn js_box(
  self : GLTFMaterialsClearcoatExtension,
) -> @core.JsValue {
  @core.jsbox_wrap_tagged(
    _gLTFMaterialsClearcoatExtension_box_store, self, "GLTFMaterialsClearcoatExtension",
  )
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for GLTFMaterialsClearcoatExtension with fn js_unbox(
  v : @core.JsValue,
) -> GLTFMaterialsClearcoatExtension {
  @core.jsbox_unwrap_value(_gLTFMaterialsClearcoatExtension_box_store, v)
}

///|
#cfg(target="js")
pub impl @core.JsBox for GLTFMaterialsClearcoatExtension with fn js_box(
  self : GLTFMaterialsClearcoatExtension,
) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target="js")
pub impl @core.JsUnbox for GLTFMaterialsClearcoatExtension with fn js_unbox(
  v : @core.JsValue,
) -> GLTFMaterialsClearcoatExtension {
  v.cast()
}

///|
#cfg(target="native")
let _gLTFMaterialsDiffuseRoughnessExtension_box_store : Array[
  GLTFMaterialsDiffuseRoughnessExtension,
] = []

///|
#cfg(target="native")
pub impl @core.JsBox for GLTFMaterialsDiffuseRoughnessExtension with fn js_box(
  self : GLTFMaterialsDiffuseRoughnessExtension,
) -> @core.JsValue {
  @core.jsbox_wrap_tagged(
    _gLTFMaterialsDiffuseRoughnessExtension_box_store, self, "GLTFMaterialsDiffuseRoughnessExtension",
  )
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for GLTFMaterialsDiffuseRoughnessExtension with fn js_unbox(
  v : @core.JsValue,
) -> GLTFMaterialsDiffuseRoughnessExtension {
  @core.jsbox_unwrap_value(_gLTFMaterialsDiffuseRoughnessExtension_box_store, v)
}

///|
#cfg(target="js")
pub impl @core.JsBox for GLTFMaterialsDiffuseRoughnessExtension with fn js_box(
  self : GLTFMaterialsDiffuseRoughnessExtension,
) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target="js")
pub impl @core.JsUnbox for GLTFMaterialsDiffuseRoughnessExtension with fn js_unbox(
  v : @core.JsValue,
) -> GLTFMaterialsDiffuseRoughnessExtension {
  v.cast()
}

///|
#cfg(target="native")
let _gLTFMaterialsDispersionExtension_box_store : Array[
  GLTFMaterialsDispersionExtension,
] = []

///|
#cfg(target="native")
pub impl @core.JsBox for GLTFMaterialsDispersionExtension with fn js_box(
  self : GLTFMaterialsDispersionExtension,
) -> @core.JsValue {
  @core.jsbox_wrap_tagged(
    _gLTFMaterialsDispersionExtension_box_store, self, "GLTFMaterialsDispersionExtension",
  )
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for GLTFMaterialsDispersionExtension with fn js_unbox(
  v : @core.JsValue,
) -> GLTFMaterialsDispersionExtension {
  @core.jsbox_unwrap_value(_gLTFMaterialsDispersionExtension_box_store, v)
}

///|
#cfg(target="js")
pub impl @core.JsBox for GLTFMaterialsDispersionExtension with fn js_box(
  self : GLTFMaterialsDispersionExtension,
) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target="js")
pub impl @core.JsUnbox for GLTFMaterialsDispersionExtension with fn js_unbox(
  v : @core.JsValue,
) -> GLTFMaterialsDispersionExtension {
  v.cast()
}

///|
#cfg(target="native")
let _gLTFMaterialsIridescenceExtension_box_store : Array[
  GLTFMaterialsIridescenceExtension,
] = []

///|
#cfg(target="native")
pub impl @core.JsBox for GLTFMaterialsIridescenceExtension with fn js_box(
  self : GLTFMaterialsIridescenceExtension,
) -> @core.JsValue {
  @core.jsbox_wrap_tagged(
    _gLTFMaterialsIridescenceExtension_box_store, self, "GLTFMaterialsIridescenceExtension",
  )
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for GLTFMaterialsIridescenceExtension with fn js_unbox(
  v : @core.JsValue,
) -> GLTFMaterialsIridescenceExtension {
  @core.jsbox_unwrap_value(_gLTFMaterialsIridescenceExtension_box_store, v)
}

///|
#cfg(target="js")
pub impl @core.JsBox for GLTFMaterialsIridescenceExtension with fn js_box(
  self : GLTFMaterialsIridescenceExtension,
) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target="js")
pub impl @core.JsUnbox for GLTFMaterialsIridescenceExtension with fn js_unbox(
  v : @core.JsValue,
) -> GLTFMaterialsIridescenceExtension {
  v.cast()
}

///|
#cfg(target="native")
let _gLTFMaterialsSheenExtension_box_store : Array[GLTFMaterialsSheenExtension] = []

///|
#cfg(target="native")
pub impl @core.JsBox for GLTFMaterialsSheenExtension with fn js_box(
  self : GLTFMaterialsSheenExtension,
) -> @core.JsValue {
  @core.jsbox_wrap_tagged(
    _gLTFMaterialsSheenExtension_box_store, self, "GLTFMaterialsSheenExtension",
  )
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for GLTFMaterialsSheenExtension with fn js_unbox(
  v : @core.JsValue,
) -> GLTFMaterialsSheenExtension {
  @core.jsbox_unwrap_value(_gLTFMaterialsSheenExtension_box_store, v)
}

///|
#cfg(target="js")
pub impl @core.JsBox for GLTFMaterialsSheenExtension with fn js_box(
  self : GLTFMaterialsSheenExtension,
) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target="js")
pub impl @core.JsUnbox for GLTFMaterialsSheenExtension with fn js_unbox(
  v : @core.JsValue,
) -> GLTFMaterialsSheenExtension {
  v.cast()
}

///|
#cfg(target="native")
let _gLTFMaterialsTransmissionExtension_box_store : Array[
  GLTFMaterialsTransmissionExtension,
] = []

///|
#cfg(target="native")
pub impl @core.JsBox for GLTFMaterialsTransmissionExtension with fn js_box(
  self : GLTFMaterialsTransmissionExtension,
) -> @core.JsValue {
  @core.jsbox_wrap_tagged(
    _gLTFMaterialsTransmissionExtension_box_store, self, "GLTFMaterialsTransmissionExtension",
  )
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for GLTFMaterialsTransmissionExtension with fn js_unbox(
  v : @core.JsValue,
) -> GLTFMaterialsTransmissionExtension {
  @core.jsbox_unwrap_value(_gLTFMaterialsTransmissionExtension_box_store, v)
}

///|
#cfg(target="js")
pub impl @core.JsBox for GLTFMaterialsTransmissionExtension with fn js_box(
  self : GLTFMaterialsTransmissionExtension,
) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target="js")
pub impl @core.JsUnbox for GLTFMaterialsTransmissionExtension with fn js_unbox(
  v : @core.JsValue,
) -> GLTFMaterialsTransmissionExtension {
  v.cast()
}

///|
#cfg(target="native")
let _gLTFMaterialsVolumeExtension_box_store : Array[
  GLTFMaterialsVolumeExtension,
] = []

///|
#cfg(target="native")
pub impl @core.JsBox for GLTFMaterialsVolumeExtension with fn js_box(
  self : GLTFMaterialsVolumeExtension,
) -> @core.JsValue {
  @core.jsbox_wrap_tagged(
    _gLTFMaterialsVolumeExtension_box_store, self, "GLTFMaterialsVolumeExtension",
  )
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for GLTFMaterialsVolumeExtension with fn js_unbox(
  v : @core.JsValue,
) -> GLTFMaterialsVolumeExtension {
  @core.jsbox_unwrap_value(_gLTFMaterialsVolumeExtension_box_store, v)
}

///|
#cfg(target="js")
pub impl @core.JsBox for GLTFMaterialsVolumeExtension with fn js_box(
  self : GLTFMaterialsVolumeExtension,
) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target="js")
pub impl @core.JsUnbox for GLTFMaterialsVolumeExtension with fn js_unbox(
  v : @core.JsValue,
) -> GLTFMaterialsVolumeExtension {
  v.cast()
}

///|
#cfg(target="native")
let _gLTFMaterialsIorExtension_box_store : Array[GLTFMaterialsIorExtension] = []

///|
#cfg(target="native")
pub impl @core.JsBox for GLTFMaterialsIorExtension with fn js_box(
  self : GLTFMaterialsIorExtension,
) -> @core.JsValue {
  @core.jsbox_wrap_tagged(
    _gLTFMaterialsIorExtension_box_store, self, "GLTFMaterialsIorExtension",
  )
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for GLTFMaterialsIorExtension with fn js_unbox(
  v : @core.JsValue,
) -> GLTFMaterialsIorExtension {
  @core.jsbox_unwrap_value(_gLTFMaterialsIorExtension_box_store, v)
}

///|
#cfg(target="js")
pub impl @core.JsBox for GLTFMaterialsIorExtension with fn js_box(
  self : GLTFMaterialsIorExtension,
) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target="js")
pub impl @core.JsUnbox for GLTFMaterialsIorExtension with fn js_unbox(
  v : @core.JsValue,
) -> GLTFMaterialsIorExtension {
  v.cast()
}

///|
#cfg(target="native")
let _gLTFMaterialsSpecularExtension_box_store : Array[
  GLTFMaterialsSpecularExtension,
] = []

///|
#cfg(target="native")
pub impl @core.JsBox for GLTFMaterialsSpecularExtension with fn js_box(
  self : GLTFMaterialsSpecularExtension,
) -> @core.JsValue {
  @core.jsbox_wrap_tagged(
    _gLTFMaterialsSpecularExtension_box_store, self, "GLTFMaterialsSpecularExtension",
  )
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for GLTFMaterialsSpecularExtension with fn js_unbox(
  v : @core.JsValue,
) -> GLTFMaterialsSpecularExtension {
  @core.jsbox_unwrap_value(_gLTFMaterialsSpecularExtension_box_store, v)
}

///|
#cfg(target="js")
pub impl @core.JsBox for GLTFMaterialsSpecularExtension with fn js_box(
  self : GLTFMaterialsSpecularExtension,
) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target="js")
pub impl @core.JsUnbox for GLTFMaterialsSpecularExtension with fn js_unbox(
  v : @core.JsValue,
) -> GLTFMaterialsSpecularExtension {
  v.cast()
}

///|
#cfg(target="native")
let _gLTFMaterialsBumpExtension_box_store : Array[GLTFMaterialsBumpExtension] = []

///|
#cfg(target="native")
pub impl @core.JsBox for GLTFMaterialsBumpExtension with fn js_box(
  self : GLTFMaterialsBumpExtension,
) -> @core.JsValue {
  @core.jsbox_wrap_tagged(
    _gLTFMaterialsBumpExtension_box_store, self, "GLTFMaterialsBumpExtension",
  )
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for GLTFMaterialsBumpExtension with fn js_unbox(
  v : @core.JsValue,
) -> GLTFMaterialsBumpExtension {
  @core.jsbox_unwrap_value(_gLTFMaterialsBumpExtension_box_store, v)
}

///|
#cfg(target="js")
pub impl @core.JsBox for GLTFMaterialsBumpExtension with fn js_box(
  self : GLTFMaterialsBumpExtension,
) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target="js")
pub impl @core.JsUnbox for GLTFMaterialsBumpExtension with fn js_unbox(
  v : @core.JsValue,
) -> GLTFMaterialsBumpExtension {
  v.cast()
}

///|
#cfg(target="native")
let _gLTFMaterialsAnisotropyExtension_box_store : Array[
  GLTFMaterialsAnisotropyExtension,
] = []

///|
#cfg(target="native")
pub impl @core.JsBox for GLTFMaterialsAnisotropyExtension with fn js_box(
  self : GLTFMaterialsAnisotropyExtension,
) -> @core.JsValue {
  @core.jsbox_wrap_tagged(
    _gLTFMaterialsAnisotropyExtension_box_store, self, "GLTFMaterialsAnisotropyExtension",
  )
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for GLTFMaterialsAnisotropyExtension with fn js_unbox(
  v : @core.JsValue,
) -> GLTFMaterialsAnisotropyExtension {
  @core.jsbox_unwrap_value(_gLTFMaterialsAnisotropyExtension_box_store, v)
}

///|
#cfg(target="js")
pub impl @core.JsBox for GLTFMaterialsAnisotropyExtension with fn js_box(
  self : GLTFMaterialsAnisotropyExtension,
) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target="js")
pub impl @core.JsUnbox for GLTFMaterialsAnisotropyExtension with fn js_unbox(
  v : @core.JsValue,
) -> GLTFMaterialsAnisotropyExtension {
  v.cast()
}

///|
#cfg(target="native")
let _gLTFTextureBasisUExtension_box_store : Array[GLTFTextureBasisUExtension] = []

///|
#cfg(target="native")
pub impl @core.JsBox for GLTFTextureBasisUExtension with fn js_box(
  self : GLTFTextureBasisUExtension,
) -> @core.JsValue {
  @core.jsbox_wrap_tagged(
    _gLTFTextureBasisUExtension_box_store, self, "GLTFTextureBasisUExtension",
  )
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for GLTFTextureBasisUExtension with fn js_unbox(
  v : @core.JsValue,
) -> GLTFTextureBasisUExtension {
  @core.jsbox_unwrap_value(_gLTFTextureBasisUExtension_box_store, v)
}

///|
#cfg(target="js")
pub impl @core.JsBox for GLTFTextureBasisUExtension with fn js_box(
  self : GLTFTextureBasisUExtension,
) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target="js")
pub impl @core.JsUnbox for GLTFTextureBasisUExtension with fn js_unbox(
  v : @core.JsValue,
) -> GLTFTextureBasisUExtension {
  v.cast()
}

///|
#cfg(target="native")
let _gLTFTextureWebPExtension_box_store : Array[GLTFTextureWebPExtension] = []

///|
#cfg(target="native")
pub impl @core.JsBox for GLTFTextureWebPExtension with fn js_box(
  self : GLTFTextureWebPExtension,
) -> @core.JsValue {
  @core.jsbox_wrap_tagged(
    _gLTFTextureWebPExtension_box_store, self, "GLTFTextureWebPExtension",
  )
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for GLTFTextureWebPExtension with fn js_unbox(
  v : @core.JsValue,
) -> GLTFTextureWebPExtension {
  @core.jsbox_unwrap_value(_gLTFTextureWebPExtension_box_store, v)
}

///|
#cfg(target="js")
pub impl @core.JsBox for GLTFTextureWebPExtension with fn js_box(
  self : GLTFTextureWebPExtension,
) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target="js")
pub impl @core.JsUnbox for GLTFTextureWebPExtension with fn js_unbox(
  v : @core.JsValue,
) -> GLTFTextureWebPExtension {
  v.cast()
}

///|
#cfg(target="native")
let _gLTFTextureAVIFExtension_box_store : Array[GLTFTextureAVIFExtension] = []

///|
#cfg(target="native")
pub impl @core.JsBox for GLTFTextureAVIFExtension with fn js_box(
  self : GLTFTextureAVIFExtension,
) -> @core.JsValue {
  @core.jsbox_wrap_tagged(
    _gLTFTextureAVIFExtension_box_store, self, "GLTFTextureAVIFExtension",
  )
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for GLTFTextureAVIFExtension with fn js_unbox(
  v : @core.JsValue,
) -> GLTFTextureAVIFExtension {
  @core.jsbox_unwrap_value(_gLTFTextureAVIFExtension_box_store, v)
}

///|
#cfg(target="js")
pub impl @core.JsBox for GLTFTextureAVIFExtension with fn js_box(
  self : GLTFTextureAVIFExtension,
) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target="js")
pub impl @core.JsUnbox for GLTFTextureAVIFExtension with fn js_unbox(
  v : @core.JsValue,
) -> GLTFTextureAVIFExtension {
  v.cast()
}

///|
#cfg(target="native")
let _gLTFMeshoptCompression_box_store : Array[GLTFMeshoptCompression] = []

///|
#cfg(target="native")
pub impl @core.JsBox for GLTFMeshoptCompression with fn js_box(
  self : GLTFMeshoptCompression,
) -> @core.JsValue {
  @core.jsbox_wrap_tagged(
    _gLTFMeshoptCompression_box_store, self, "GLTFMeshoptCompression",
  )
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for GLTFMeshoptCompression with fn js_unbox(
  v : @core.JsValue,
) -> GLTFMeshoptCompression {
  @core.jsbox_unwrap_value(_gLTFMeshoptCompression_box_store, v)
}

///|
#cfg(target="js")
pub impl @core.JsBox for GLTFMeshoptCompression with fn js_box(
  self : GLTFMeshoptCompression,
) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target="js")
pub impl @core.JsUnbox for GLTFMeshoptCompression with fn js_unbox(
  v : @core.JsValue,
) -> GLTFMeshoptCompression {
  v.cast()
}

///|
#cfg(target="native")
let _gLTFMeshGpuInstancing_box_store : Array[GLTFMeshGpuInstancing] = []

///|
#cfg(target="native")
pub impl @core.JsBox for GLTFMeshGpuInstancing with fn js_box(
  self : GLTFMeshGpuInstancing,
) -> @core.JsValue {
  @core.jsbox_wrap_tagged(
    _gLTFMeshGpuInstancing_box_store, self, "GLTFMeshGpuInstancing",
  )
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for GLTFMeshGpuInstancing with fn js_unbox(
  v : @core.JsValue,
) -> GLTFMeshGpuInstancing {
  @core.jsbox_unwrap_value(_gLTFMeshGpuInstancing_box_store, v)
}

///|
#cfg(target="js")
pub impl @core.JsBox for GLTFMeshGpuInstancing with fn js_box(
  self : GLTFMeshGpuInstancing,
) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target="js")
pub impl @core.JsUnbox for GLTFMeshGpuInstancing with fn js_unbox(
  v : @core.JsValue,
) -> GLTFMeshGpuInstancing {
  v.cast()
}

///|
#cfg(target="native")
let _gLTFBinaryHeader_box_store : Array[GLTFBinaryHeader] = []

///|
#cfg(target="native")
pub impl @core.JsBox for GLTFBinaryHeader with fn js_box(
  self : GLTFBinaryHeader,
) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_gLTFBinaryHeader_box_store, self, "GLTFBinaryHeader")
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for GLTFBinaryHeader with fn js_unbox(v : @core.JsValue) -> GLTFBinaryHeader {
  @core.jsbox_unwrap_value(_gLTFBinaryHeader_box_store, v)
}

///|
#cfg(target="js")
pub impl @core.JsBox for GLTFBinaryHeader with fn js_box(
  self : GLTFBinaryHeader,
) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target="js")
pub impl @core.JsUnbox for GLTFBinaryHeader with fn js_unbox(v : @core.JsValue) -> GLTFBinaryHeader {
  v.cast()
}

///|
#cfg(target="native")
let _gLTFBinaryExtension_box_store : Array[GLTFBinaryExtension] = []

///|
#cfg(target="native")
pub impl @core.JsBox for GLTFBinaryExtension with fn js_box(
  self : GLTFBinaryExtension,
) -> @core.JsValue {
  @core.jsbox_wrap_tagged(
    _gLTFBinaryExtension_box_store, self, "GLTFBinaryExtension",
  )
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for GLTFBinaryExtension with fn js_unbox(
  v : @core.JsValue,
) -> GLTFBinaryExtension {
  @core.jsbox_unwrap_value(_gLTFBinaryExtension_box_store, v)
}

///|
#cfg(target="js")
pub impl @core.JsBox for GLTFBinaryExtension with fn js_box(
  self : GLTFBinaryExtension,
) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target="js")
pub impl @core.JsUnbox for GLTFBinaryExtension with fn js_unbox(
  v : @core.JsValue,
) -> GLTFBinaryExtension {
  v.cast()
}

///|
#cfg(target="native")
let _gLTFDracoMeshCompressionExtension_box_store : Array[
  GLTFDracoMeshCompressionExtension,
] = []

///|
#cfg(target="native")
pub impl @core.JsBox for GLTFDracoMeshCompressionExtension with fn js_box(
  self : GLTFDracoMeshCompressionExtension,
) -> @core.JsValue {
  @core.jsbox_wrap_tagged(
    _gLTFDracoMeshCompressionExtension_box_store, self, "GLTFDracoMeshCompressionExtension",
  )
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for GLTFDracoMeshCompressionExtension with fn js_unbox(
  v : @core.JsValue,
) -> GLTFDracoMeshCompressionExtension {
  @core.jsbox_unwrap_value(_gLTFDracoMeshCompressionExtension_box_store, v)
}

///|
#cfg(target="js")
pub impl @core.JsBox for GLTFDracoMeshCompressionExtension with fn js_box(
  self : GLTFDracoMeshCompressionExtension,
) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target="js")
pub impl @core.JsUnbox for GLTFDracoMeshCompressionExtension with fn js_unbox(
  v : @core.JsValue,
) -> GLTFDracoMeshCompressionExtension {
  v.cast()
}

///|
#cfg(target="native")
let _gLTFTextureTransformExtension_box_store : Array[
  GLTFTextureTransformExtension,
] = []

///|
#cfg(target="native")
pub impl @core.JsBox for GLTFTextureTransformExtension with fn js_box(
  self : GLTFTextureTransformExtension,
) -> @core.JsValue {
  @core.jsbox_wrap_tagged(
    _gLTFTextureTransformExtension_box_store, self, "GLTFTextureTransformExtension",
  )
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for GLTFTextureTransformExtension with fn js_unbox(
  v : @core.JsValue,
) -> GLTFTextureTransformExtension {
  @core.jsbox_unwrap_value(_gLTFTextureTransformExtension_box_store, v)
}

///|
#cfg(target="js")
pub impl @core.JsBox for GLTFTextureTransformExtension with fn js_box(
  self : GLTFTextureTransformExtension,
) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target="js")
pub impl @core.JsUnbox for GLTFTextureTransformExtension with fn js_unbox(
  v : @core.JsValue,
) -> GLTFTextureTransformExtension {
  v.cast()
}

///|
#cfg(target="native")
let _gLTFMeshQuantizationExtension_box_store : Array[
  GLTFMeshQuantizationExtension,
] = []

///|
#cfg(target="native")
pub impl @core.JsBox for GLTFMeshQuantizationExtension with fn js_box(
  self : GLTFMeshQuantizationExtension,
) -> @core.JsValue {
  @core.jsbox_wrap_tagged(
    _gLTFMeshQuantizationExtension_box_store, self, "GLTFMeshQuantizationExtension",
  )
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for GLTFMeshQuantizationExtension with fn js_unbox(
  v : @core.JsValue,
) -> GLTFMeshQuantizationExtension {
  @core.jsbox_unwrap_value(_gLTFMeshQuantizationExtension_box_store, v)
}

///|
#cfg(target="js")
pub impl @core.JsBox for GLTFMeshQuantizationExtension with fn js_box(
  self : GLTFMeshQuantizationExtension,
) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target="js")
pub impl @core.JsUnbox for GLTFMeshQuantizationExtension with fn js_unbox(
  v : @core.JsValue,
) -> GLTFMeshQuantizationExtension {
  v.cast()
}

///|
#cfg(target="native")
let _gltfTypedArrayView_box_store : Array[GltfTypedArrayView] = []

///|
#cfg(target="native")
let _gLTFMaterialType_box_store : Array[GLTFMaterialType] = []

///|
#cfg(target="native")
pub impl @core.JsBox for GLTFMaterialType with fn js_box(
  self : GLTFMaterialType,
) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_gLTFMaterialType_box_store, self, "GLTFMaterialType")
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for GLTFMaterialType with fn js_unbox(v : @core.JsValue) -> GLTFMaterialType {
  @core.jsbox_unwrap_value(_gLTFMaterialType_box_store, v)
}

///|
#cfg(target="js")
pub impl @core.JsBox for GLTFMaterialType with fn js_box(
  self : GLTFMaterialType,
) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target="js")
pub impl @core.JsUnbox for GLTFMaterialType with fn js_unbox(v : @core.JsValue) -> GLTFMaterialType {
  v.cast()
}

///|
#cfg(target="native")
let _gLTFResult_box_store : Array[GLTFResult] = []

///|
#cfg(target="native")
pub impl @core.JsBox for GLTFResult with fn js_box(self : GLTFResult) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_gLTFResult_box_store, self, "GLTFResult")
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for GLTFResult with fn js_unbox(v : @core.JsValue) -> GLTFResult {
  @core.jsbox_unwrap_value(_gLTFResult_box_store, v)
}

///|
#cfg(target="js")
pub impl @core.JsBox for GLTFResult with fn js_box(self : GLTFResult) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target="js")
pub impl @core.JsUnbox for GLTFResult with fn js_unbox(v : @core.JsValue) -> GLTFResult {
  v.cast()
}

///|
#cfg(target="native")
let _gLTFLoader_box_store : Array[GLTFLoader] = []

///|
#cfg(target="native")
pub impl @core.JsBox for GLTFLoader with fn js_box(self : GLTFLoader) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_gLTFLoader_box_store, self, "GLTFLoader")
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for GLTFLoader with fn js_unbox(v : @core.JsValue) -> GLTFLoader {
  @core.jsbox_unwrap_value(_gLTFLoader_box_store, v)
}

///|
#cfg(target="js")
pub impl @core.JsBox for GLTFLoader with fn js_box(self : GLTFLoader) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target="js")
pub impl @core.JsUnbox for GLTFLoader with fn js_unbox(v : @core.JsValue) -> GLTFLoader {
  v.cast()
}

///|
#cfg(target="native")
let _gLTFRegistry_box_store : Array[GLTFRegistry] = []

///|
#cfg(target="native")
pub impl @core.JsBox for GLTFRegistry with fn js_box(self : GLTFRegistry) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_gLTFRegistry_box_store, self, "GLTFRegistry")
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for GLTFRegistry with fn js_unbox(v : @core.JsValue) -> GLTFRegistry {
  @core.jsbox_unwrap_value(_gLTFRegistry_box_store, v)
}

///|
#cfg(target="js")
pub impl @core.JsBox for GLTFRegistry with fn js_box(self : GLTFRegistry) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target="js")
pub impl @core.JsUnbox for GLTFRegistry with fn js_unbox(v : @core.JsValue) -> GLTFRegistry {
  v.cast()
}

///|
#cfg(target="native")
let _gLTFReference_box_store : Array[GLTFReference] = []

///|
#cfg(target="native")
pub impl @core.JsBox for GLTFReference with fn js_box(self : GLTFReference) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_gLTFReference_box_store, self, "GLTFReference")
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for GLTFReference with fn js_unbox(v : @core.JsValue) -> GLTFReference {
  @core.jsbox_unwrap_value(_gLTFReference_box_store, v)
}

///|
#cfg(target="js")
pub impl @core.JsBox for GLTFReference with fn js_box(self : GLTFReference) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target="js")
pub impl @core.JsUnbox for GLTFReference with fn js_unbox(v : @core.JsValue) -> GLTFReference {
  v.cast()
}

///|
#cfg(target="native")
let _gLTFAssociationKey_box_store : Array[GLTFAssociationKey] = []

///|
#cfg(target="native")
pub impl @core.JsBox for GLTFAssociationKey with fn js_box(
  self : GLTFAssociationKey,
) -> @core.JsValue {
  @core.jsbox_wrap_tagged(
    _gLTFAssociationKey_box_store, self, "GLTFAssociationKey",
  )
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for GLTFAssociationKey with fn js_unbox(
  v : @core.JsValue,
) -> GLTFAssociationKey {
  @core.jsbox_unwrap_value(_gLTFAssociationKey_box_store, v)
}

///|
#cfg(target="js")
pub impl @core.JsBox for GLTFAssociationKey with fn js_box(
  self : GLTFAssociationKey,
) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target="js")
pub impl @core.JsUnbox for GLTFAssociationKey with fn js_unbox(
  v : @core.JsValue,
) -> GLTFAssociationKey {
  v.cast()
}

///|
#cfg(target="native")
let _gLTFAssociations_box_store : Array[GLTFAssociations] = []

///|
#cfg(target="native")
pub impl @core.JsBox for GLTFAssociations with fn js_box(
  self : GLTFAssociations,
) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_gLTFAssociations_box_store, self, "GLTFAssociations")
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for GLTFAssociations with fn js_unbox(v : @core.JsValue) -> GLTFAssociations {
  @core.jsbox_unwrap_value(_gLTFAssociations_box_store, v)
}

///|
#cfg(target="js")
pub impl @core.JsBox for GLTFAssociations with fn js_box(
  self : GLTFAssociations,
) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target="js")
pub impl @core.JsUnbox for GLTFAssociations with fn js_unbox(v : @core.JsValue) -> GLTFAssociations {
  v.cast()
}

///|
#cfg(target="native")
let _gltfAssociationEntry_box_store : Array[GltfAssociationEntry] = []

///|
#cfg(target="native")
impl @core.JsBox for GltfAssociationEntry with fn js_box(
  self : GltfAssociationEntry,
) -> @core.JsValue {
  @core.jsbox_wrap_tagged(
    _gltfAssociationEntry_box_store, self, "GltfAssociationEntry",
  )
}

///|
#cfg(target="native")
let _gLTFParserOptions_box_store : Array[GLTFParserOptions] = []

///|
#cfg(target="native")
pub impl @core.JsBox for GLTFParserOptions with fn js_box(
  self : GLTFParserOptions,
) -> @core.JsValue {
  @core.jsbox_wrap_tagged(
    _gLTFParserOptions_box_store, self, "GLTFParserOptions",
  )
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for GLTFParserOptions with fn js_unbox(v : @core.JsValue) -> GLTFParserOptions {
  @core.jsbox_unwrap_value(_gLTFParserOptions_box_store, v)
}

///|
#cfg(target="js")
pub impl @core.JsBox for GLTFParserOptions with fn js_box(
  self : GLTFParserOptions,
) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target="js")
pub impl @core.JsUnbox for GLTFParserOptions with fn js_unbox(v : @core.JsValue) -> GLTFParserOptions {
  v.cast()
}

///|
#cfg(target="native")
let _gLTFImageLoader_box_store : Array[GLTFImageLoader] = []

///|
#cfg(target="native")
pub impl @core.JsBox for GLTFImageLoader with fn js_box(self : GLTFImageLoader) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_gLTFImageLoader_box_store, self, "GLTFImageLoader")
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for GLTFImageLoader with fn js_unbox(v : @core.JsValue) -> GLTFImageLoader {
  @core.jsbox_unwrap_value(_gLTFImageLoader_box_store, v)
}

///|
#cfg(target="js")
pub impl @core.JsBox for GLTFImageLoader with fn js_box(self : GLTFImageLoader) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target="js")
pub impl @core.JsUnbox for GLTFImageLoader with fn js_unbox(v : @core.JsValue) -> GLTFImageLoader {
  v.cast()
}

///|
#cfg(target="native")
let _gLTFParser_box_store : Array[GLTFParser] = []

///|
#cfg(target="native")
pub impl @core.JsBox for GLTFParser with fn js_box(self : GLTFParser) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_gLTFParser_box_store, self, "GLTFParser")
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for GLTFParser with fn js_unbox(v : @core.JsValue) -> GLTFParser {
  @core.jsbox_unwrap_value(_gLTFParser_box_store, v)
}

///|
#cfg(target="js")
pub impl @core.JsBox for GLTFParser with fn js_box(self : GLTFParser) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target="js")
pub impl @core.JsUnbox for GLTFParser with fn js_unbox(v : @core.JsValue) -> GLTFParser {
  v.cast()
}

///|
#cfg(target="native")
let _gltfParserPlugin_box_store : Array[GltfParserPlugin] = []

///|
#cfg(target="native")
let _hDRCubeTextureLoader_box_store : Array[HDRCubeTextureLoader] = []

///|
#cfg(target="native")
pub impl @core.JsBox for HDRCubeTextureLoader with fn js_box(
  self : HDRCubeTextureLoader,
) -> @core.JsValue {
  @core.jsbox_wrap_tagged(
    _hDRCubeTextureLoader_box_store, self, "HDRCubeTextureLoader",
  )
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for HDRCubeTextureLoader with fn js_unbox(
  v : @core.JsValue,
) -> HDRCubeTextureLoader {
  @core.jsbox_unwrap_value(_hDRCubeTextureLoader_box_store, v)
}

///|
#cfg(target="js")
pub impl @core.JsBox for HDRCubeTextureLoader with fn js_box(
  self : HDRCubeTextureLoader,
) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target="js")
pub impl @core.JsUnbox for HDRCubeTextureLoader with fn js_unbox(
  v : @core.JsValue,
) -> HDRCubeTextureLoader {
  v.cast()
}

///|
#cfg(target="native")
let _hDRLoader_box_store : Array[HDRLoader] = []

///|
#cfg(target="native")
pub impl @core.JsBox for HDRLoader with fn js_box(self : HDRLoader) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_hDRLoader_box_store, self, "HDRLoader")
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for HDRLoader with fn js_unbox(v : @core.JsValue) -> HDRLoader {
  @core.jsbox_unwrap_value(_hDRLoader_box_store, v)
}

///|
#cfg(target="js")
pub impl @core.JsBox for HDRLoader with fn js_box(self : HDRLoader) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target="js")
pub impl @core.JsUnbox for HDRLoader with fn js_unbox(v : @core.JsValue) -> HDRLoader {
  v.cast()
}

///|
#cfg(target="native")
let _hdrByteArray_box_store : Array[HdrByteArray] = []

///|
#cfg(target="native")
let _hdrRgbeHeader_box_store : Array[HdrRgbeHeader] = []

///|
#cfg(target="native")
let _kTX2WorkerConfig_box_store : Array[KTX2WorkerConfig] = []

///|
#cfg(target="native")
pub impl @core.JsBox for KTX2WorkerConfig with fn js_box(
  self : KTX2WorkerConfig,
) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_kTX2WorkerConfig_box_store, self, "KTX2WorkerConfig")
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for KTX2WorkerConfig with fn js_unbox(v : @core.JsValue) -> KTX2WorkerConfig {
  @core.jsbox_unwrap_value(_kTX2WorkerConfig_box_store, v)
}

///|
#cfg(target="js")
pub impl @core.JsBox for KTX2WorkerConfig with fn js_box(
  self : KTX2WorkerConfig,
) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target="js")
pub impl @core.JsUnbox for KTX2WorkerConfig with fn js_unbox(v : @core.JsValue) -> KTX2WorkerConfig {
  v.cast()
}

///|
#cfg(target="native")
let _kTX2Loader_box_store : Array[KTX2Loader] = []

///|
#cfg(target="native")
pub impl @core.JsBox for KTX2Loader with fn js_box(self : KTX2Loader) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_kTX2Loader_box_store, self, "KTX2Loader")
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for KTX2Loader with fn js_unbox(v : @core.JsValue) -> KTX2Loader {
  @core.jsbox_unwrap_value(_kTX2Loader_box_store, v)
}

///|
#cfg(target="js")
pub impl @core.JsBox for KTX2Loader with fn js_box(self : KTX2Loader) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target="js")
pub impl @core.JsUnbox for KTX2Loader with fn js_unbox(v : @core.JsValue) -> KTX2Loader {
  v.cast()
}

///|
#cfg(target="native")
let _ktx2Task_box_store : Array[Ktx2Task] = []

///|
#cfg(target="native")
impl @core.JsBox for Ktx2Task with fn js_box(self : Ktx2Task) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_ktx2Task_box_store, self, "Ktx2Task")
}

///|
#cfg(target="native")
impl @core.JsUnbox for Ktx2Task with fn js_unbox(v : @core.JsValue) -> Ktx2Task {
  @core.jsbox_unwrap_value(_ktx2Task_box_store, v)
}

///|
#cfg(target="native")
let _ultraHDRLoader_box_store : Array[UltraHDRLoader] = []

///|
#cfg(target="native")
pub impl @core.JsBox for UltraHDRLoader with fn js_box(self : UltraHDRLoader) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_ultraHDRLoader_box_store, self, "UltraHDRLoader")
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for UltraHDRLoader with fn js_unbox(v : @core.JsValue) -> UltraHDRLoader {
  @core.jsbox_unwrap_value(_ultraHDRLoader_box_store, v)
}

///|
#cfg(target="js")
pub impl @core.JsBox for UltraHDRLoader with fn js_box(self : UltraHDRLoader) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target="js")
pub impl @core.JsUnbox for UltraHDRLoader with fn js_unbox(v : @core.JsValue) -> UltraHDRLoader {
  v.cast()
}

///|
#cfg(target="native")
let _uhdrMetadata_box_store : Array[UhdrMetadata] = []

///|
#cfg(target="native")
let _uhdrSection_box_store : Array[UhdrSection] = []

///|
#cfg(target="native")
pub impl @core.JsBox for RGBELoader with fn js_box(self : RGBELoader) -> @core.JsValue {
  self.handle
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for RGBELoader with fn js_unbox(v : @core.JsValue) -> RGBELoader {
  { handle: v, }
}

///|
#cfg(target="js")
pub impl @core.JsBox for RGBELoader with fn js_box(self : RGBELoader) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target="js")
pub impl @core.JsUnbox for RGBELoader with fn js_unbox(v : @core.JsValue) -> RGBELoader {
  v.cast()
}

///|
#cfg(target="native")
let _ktx2_callback_box_store : Array[Ktx2Callback] = []

///|
#cfg(target="native")
pub impl @core.JsBox for Ktx2Callback with fn js_box(self : Ktx2Callback) -> @core.JsValue {
  @core.jsbox_wrap_value(_ktx2_callback_box_store, self)
}

///|
#cfg(target="native")
pub impl @core.JsUnbox for Ktx2Callback with fn js_unbox(v : @core.JsValue) -> Ktx2Callback {
  @core.jsbox_unwrap_value(_ktx2_callback_box_store, v)
}

///|
#cfg(target="js")
pub impl @core.JsBox for Ktx2Callback with fn js_box(self : Ktx2Callback) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target="js")
pub impl @core.JsUnbox for Ktx2Callback with fn js_unbox(v : @core.JsValue) -> Ktx2Callback {
  v.cast()
}

///|
#cfg(target="native")
impl @core.JsUnbox for GltfAssociationEntry with fn js_unbox(v : @core.JsValue) -> GltfAssociationEntry {
  @core.jsbox_unwrap_value(_gltfAssociationEntry_box_store, v)
}
