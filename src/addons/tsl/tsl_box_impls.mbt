// Native/JS identity boxing for this package's structs.

///|
#cfg(target = "native")
let _afterImageNode_box_store : Array[AfterImageNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for AfterImageNode with fn js_box(self : AfterImageNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_afterImageNode_box_store, self, "AfterImageNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for AfterImageNode with fn js_unbox(v : @core.JsValue) -> AfterImageNode {
  @core.jsbox_unwrap_value(_afterImageNode_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for AfterImageNode with fn js_box(self : AfterImageNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for AfterImageNode with fn js_unbox(v : @core.JsValue) -> AfterImageNode {
  v.cast()
}

///|
#cfg(target = "native")
let _afterImageNodeModule_box_store : Array[AfterImageNodeModule] = []

///|
#cfg(target = "native")
impl @core.JsBox for AfterImageNodeModule with fn js_box(self : AfterImageNodeModule) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_afterImageNodeModule_box_store, self, "AfterImageNodeModule")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for AfterImageNodeModule with fn js_unbox(v : @core.JsValue) -> AfterImageNodeModule {
  @core.jsbox_unwrap_value(_afterImageNodeModule_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for AfterImageNodeModule with fn js_box(self : AfterImageNodeModule) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for AfterImageNodeModule with fn js_unbox(v : @core.JsValue) -> AfterImageNodeModule {
  v.cast()
}

///|
#cfg(target = "native")
let _anaglyphAlgorithm_box_store : Array[AnaglyphAlgorithm] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for AnaglyphAlgorithm with fn js_box(self : AnaglyphAlgorithm) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_anaglyphAlgorithm_box_store, self, "AnaglyphAlgorithm")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for AnaglyphAlgorithm with fn js_unbox(v : @core.JsValue) -> AnaglyphAlgorithm {
  @core.jsbox_unwrap_value(_anaglyphAlgorithm_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for AnaglyphAlgorithm with fn js_box(self : AnaglyphAlgorithm) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for AnaglyphAlgorithm with fn js_unbox(v : @core.JsValue) -> AnaglyphAlgorithm {
  v.cast()
}

///|
#cfg(target = "native")
let _anaglyphColorMode_box_store : Array[AnaglyphColorMode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for AnaglyphColorMode with fn js_box(self : AnaglyphColorMode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_anaglyphColorMode_box_store, self, "AnaglyphColorMode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for AnaglyphColorMode with fn js_unbox(v : @core.JsValue) -> AnaglyphColorMode {
  @core.jsbox_unwrap_value(_anaglyphColorMode_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for AnaglyphColorMode with fn js_box(self : AnaglyphColorMode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for AnaglyphColorMode with fn js_unbox(v : @core.JsValue) -> AnaglyphColorMode {
  v.cast()
}

///|
#cfg(target = "native")
let _anaglyphPassNode_box_store : Array[AnaglyphPassNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for AnaglyphPassNode with fn js_box(self : AnaglyphPassNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_anaglyphPassNode_box_store, self, "AnaglyphPassNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for AnaglyphPassNode with fn js_unbox(v : @core.JsValue) -> AnaglyphPassNode {
  @core.jsbox_unwrap_value(_anaglyphPassNode_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for AnaglyphPassNode with fn js_box(self : AnaglyphPassNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for AnaglyphPassNode with fn js_unbox(v : @core.JsValue) -> AnaglyphPassNode {
  v.cast()
}

///|
#cfg(target = "native")
let _bilateralBlurNode_box_store : Array[BilateralBlurNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for BilateralBlurNode with fn js_box(self : BilateralBlurNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_bilateralBlurNode_box_store, self, "BilateralBlurNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for BilateralBlurNode with fn js_unbox(v : @core.JsValue) -> BilateralBlurNode {
  @core.jsbox_unwrap_value(_bilateralBlurNode_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for BilateralBlurNode with fn js_box(self : BilateralBlurNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for BilateralBlurNode with fn js_unbox(v : @core.JsValue) -> BilateralBlurNode {
  v.cast()
}

///|
#cfg(target = "native")
let _bilateralBlurNodeModule_box_store : Array[BilateralBlurNodeModule] = []

///|
#cfg(target = "native")
impl @core.JsBox for BilateralBlurNodeModule with fn js_box(self : BilateralBlurNodeModule) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_bilateralBlurNodeModule_box_store, self, "BilateralBlurNodeModule")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for BilateralBlurNodeModule with fn js_unbox(v : @core.JsValue) -> BilateralBlurNodeModule {
  @core.jsbox_unwrap_value(_bilateralBlurNodeModule_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for BilateralBlurNodeModule with fn js_box(self : BilateralBlurNodeModule) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for BilateralBlurNodeModule with fn js_unbox(v : @core.JsValue) -> BilateralBlurNodeModule {
  v.cast()
}

///|
#cfg(target = "native")
let _bleachBypassModule_box_store : Array[BleachBypassModule] = []

///|
#cfg(target = "native")
impl @core.JsBox for BleachBypassModule with fn js_box(self : BleachBypassModule) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_bleachBypassModule_box_store, self, "BleachBypassModule")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for BleachBypassModule with fn js_unbox(v : @core.JsValue) -> BleachBypassModule {
  @core.jsbox_unwrap_value(_bleachBypassModule_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for BleachBypassModule with fn js_box(self : BleachBypassModule) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for BleachBypassModule with fn js_unbox(v : @core.JsValue) -> BleachBypassModule {
  v.cast()
}

///|
#cfg(target = "native")
let _bloomSeparableBlurMaterial_box_store : Array[BloomSeparableBlurMaterial] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for BloomSeparableBlurMaterial with fn js_box(self : BloomSeparableBlurMaterial) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_bloomSeparableBlurMaterial_box_store, self, "BloomSeparableBlurMaterial")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for BloomSeparableBlurMaterial with fn js_unbox(v : @core.JsValue) -> BloomSeparableBlurMaterial {
  @core.jsbox_unwrap_value(_bloomSeparableBlurMaterial_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for BloomSeparableBlurMaterial with fn js_box(self : BloomSeparableBlurMaterial) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for BloomSeparableBlurMaterial with fn js_unbox(v : @core.JsValue) -> BloomSeparableBlurMaterial {
  v.cast()
}

///|
#cfg(target = "native")
let _bloomNode_box_store : Array[BloomNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for BloomNode with fn js_box(self : BloomNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_bloomNode_box_store, self, "BloomNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for BloomNode with fn js_unbox(v : @core.JsValue) -> BloomNode {
  @core.jsbox_unwrap_value(_bloomNode_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for BloomNode with fn js_box(self : BloomNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for BloomNode with fn js_unbox(v : @core.JsValue) -> BloomNode {
  v.cast()
}

///|
#cfg(target = "native")
let _bloomNodeModule_box_store : Array[BloomNodeModule] = []

///|
#cfg(target = "native")
impl @core.JsBox for BloomNodeModule with fn js_box(self : BloomNodeModule) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_bloomNodeModule_box_store, self, "BloomNodeModule")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for BloomNodeModule with fn js_unbox(v : @core.JsValue) -> BloomNodeModule {
  @core.jsbox_unwrap_value(_bloomNodeModule_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for BloomNodeModule with fn js_box(self : BloomNodeModule) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for BloomNodeModule with fn js_unbox(v : @core.JsValue) -> BloomNodeModule {
  v.cast()
}

///|
#cfg(target = "native")
let _boxBlurModule_box_store : Array[BoxBlurModule] = []

///|
#cfg(target = "native")
impl @core.JsBox for BoxBlurModule with fn js_box(self : BoxBlurModule) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_boxBlurModule_box_store, self, "BoxBlurModule")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for BoxBlurModule with fn js_unbox(v : @core.JsValue) -> BoxBlurModule {
  @core.jsbox_unwrap_value(_boxBlurModule_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for BoxBlurModule with fn js_box(self : BoxBlurModule) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for BoxBlurModule with fn js_unbox(v : @core.JsValue) -> BoxBlurModule {
  v.cast()
}

///|
#cfg(target = "native")
let _chromaticAberrationNode_box_store : Array[ChromaticAberrationNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for ChromaticAberrationNode with fn js_box(self : ChromaticAberrationNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_chromaticAberrationNode_box_store, self, "ChromaticAberrationNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for ChromaticAberrationNode with fn js_unbox(v : @core.JsValue) -> ChromaticAberrationNode {
  @core.jsbox_unwrap_value(_chromaticAberrationNode_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for ChromaticAberrationNode with fn js_box(self : ChromaticAberrationNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for ChromaticAberrationNode with fn js_unbox(v : @core.JsValue) -> ChromaticAberrationNode {
  v.cast()
}

///|
#cfg(target = "native")
let _cRTModule_box_store : Array[CRTModule] = []

///|
#cfg(target = "native")
impl @core.JsBox for CRTModule with fn js_box(self : CRTModule) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_cRTModule_box_store, self, "CRTModule")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for CRTModule with fn js_unbox(v : @core.JsValue) -> CRTModule {
  @core.jsbox_unwrap_value(_cRTModule_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for CRTModule with fn js_box(self : CRTModule) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for CRTModule with fn js_unbox(v : @core.JsValue) -> CRTModule {
  v.cast()
}

///|
#cfg(target = "native")
let _denoiseNode_box_store : Array[DenoiseNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for DenoiseNode with fn js_box(self : DenoiseNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_denoiseNode_box_store, self, "DenoiseNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for DenoiseNode with fn js_unbox(v : @core.JsValue) -> DenoiseNode {
  @core.jsbox_unwrap_value(_denoiseNode_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for DenoiseNode with fn js_box(self : DenoiseNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for DenoiseNode with fn js_unbox(v : @core.JsValue) -> DenoiseNode {
  v.cast()
}

///|
#cfg(target = "native")
let _depthAwareBlendModule_box_store : Array[DepthAwareBlendModule] = []

///|
#cfg(target = "native")
impl @core.JsBox for DepthAwareBlendModule with fn js_box(self : DepthAwareBlendModule) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_depthAwareBlendModule_box_store, self, "DepthAwareBlendModule")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for DepthAwareBlendModule with fn js_unbox(v : @core.JsValue) -> DepthAwareBlendModule {
  @core.jsbox_unwrap_value(_depthAwareBlendModule_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for DepthAwareBlendModule with fn js_box(self : DepthAwareBlendModule) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for DepthAwareBlendModule with fn js_unbox(v : @core.JsValue) -> DepthAwareBlendModule {
  v.cast()
}

///|
#cfg(target = "native")
let _depthAwareBlurModule_box_store : Array[DepthAwareBlurModule] = []

///|
#cfg(target = "native")
impl @core.JsBox for DepthAwareBlurModule with fn js_box(self : DepthAwareBlurModule) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_depthAwareBlurModule_box_store, self, "DepthAwareBlurModule")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for DepthAwareBlurModule with fn js_unbox(v : @core.JsValue) -> DepthAwareBlurModule {
  @core.jsbox_unwrap_value(_depthAwareBlurModule_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for DepthAwareBlurModule with fn js_box(self : DepthAwareBlurModule) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for DepthAwareBlurModule with fn js_unbox(v : @core.JsValue) -> DepthAwareBlurModule {
  v.cast()
}

///|
#cfg(target = "native")
let _depthOfFieldNode_box_store : Array[DepthOfFieldNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for DepthOfFieldNode with fn js_box(self : DepthOfFieldNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_depthOfFieldNode_box_store, self, "DepthOfFieldNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for DepthOfFieldNode with fn js_unbox(v : @core.JsValue) -> DepthOfFieldNode {
  @core.jsbox_unwrap_value(_depthOfFieldNode_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for DepthOfFieldNode with fn js_box(self : DepthOfFieldNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for DepthOfFieldNode with fn js_unbox(v : @core.JsValue) -> DepthOfFieldNode {
  v.cast()
}

///|
#cfg(target = "native")
let _depthOfFieldNodeModule_box_store : Array[DepthOfFieldNodeModule] = []

///|
#cfg(target = "native")
impl @core.JsBox for DepthOfFieldNodeModule with fn js_box(self : DepthOfFieldNodeModule) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_depthOfFieldNodeModule_box_store, self, "DepthOfFieldNodeModule")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for DepthOfFieldNodeModule with fn js_unbox(v : @core.JsValue) -> DepthOfFieldNodeModule {
  @core.jsbox_unwrap_value(_depthOfFieldNodeModule_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for DepthOfFieldNodeModule with fn js_box(self : DepthOfFieldNodeModule) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for DepthOfFieldNodeModule with fn js_unbox(v : @core.JsValue) -> DepthOfFieldNodeModule {
  v.cast()
}

///|
#cfg(target = "native")
let _dotScreenNode_box_store : Array[DotScreenNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for DotScreenNode with fn js_box(self : DotScreenNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_dotScreenNode_box_store, self, "DotScreenNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for DotScreenNode with fn js_unbox(v : @core.JsValue) -> DotScreenNode {
  @core.jsbox_unwrap_value(_dotScreenNode_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for DotScreenNode with fn js_box(self : DotScreenNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for DotScreenNode with fn js_unbox(v : @core.JsValue) -> DotScreenNode {
  v.cast()
}

///|
#cfg(target = "native")
let _filmNode_box_store : Array[FilmNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for FilmNode with fn js_box(self : FilmNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_filmNode_box_store, self, "FilmNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for FilmNode with fn js_unbox(v : @core.JsValue) -> FilmNode {
  @core.jsbox_unwrap_value(_filmNode_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for FilmNode with fn js_box(self : FilmNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for FilmNode with fn js_unbox(v : @core.JsValue) -> FilmNode {
  v.cast()
}

///|
#cfg(target = "native")
let _fSR1Node_box_store : Array[FSR1Node] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for FSR1Node with fn js_box(self : FSR1Node) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_fSR1Node_box_store, self, "FSR1Node")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for FSR1Node with fn js_unbox(v : @core.JsValue) -> FSR1Node {
  @core.jsbox_unwrap_value(_fSR1Node_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for FSR1Node with fn js_box(self : FSR1Node) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for FSR1Node with fn js_unbox(v : @core.JsValue) -> FSR1Node {
  v.cast()
}

///|
#cfg(target = "native")
let _fSR1NodeModule_box_store : Array[FSR1NodeModule] = []

///|
#cfg(target = "native")
impl @core.JsBox for FSR1NodeModule with fn js_box(self : FSR1NodeModule) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_fSR1NodeModule_box_store, self, "FSR1NodeModule")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for FSR1NodeModule with fn js_unbox(v : @core.JsValue) -> FSR1NodeModule {
  @core.jsbox_unwrap_value(_fSR1NodeModule_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for FSR1NodeModule with fn js_box(self : FSR1NodeModule) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for FSR1NodeModule with fn js_unbox(v : @core.JsValue) -> FSR1NodeModule {
  v.cast()
}

///|
#cfg(target = "native")
let _fXAANode_box_store : Array[FXAANode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for FXAANode with fn js_box(self : FXAANode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_fXAANode_box_store, self, "FXAANode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for FXAANode with fn js_unbox(v : @core.JsValue) -> FXAANode {
  @core.jsbox_unwrap_value(_fXAANode_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for FXAANode with fn js_box(self : FXAANode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for FXAANode with fn js_unbox(v : @core.JsValue) -> FXAANode {
  v.cast()
}

///|
#cfg(target = "native")
let _fXAALuminance_box_store : Array[FXAALuminance] = []

///|
#cfg(target = "native")
impl @core.JsBox for FXAALuminance with fn js_box(self : FXAALuminance) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_fXAALuminance_box_store, self, "FXAALuminance")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for FXAALuminance with fn js_unbox(v : @core.JsValue) -> FXAALuminance {
  @core.jsbox_unwrap_value(_fXAALuminance_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for FXAALuminance with fn js_box(self : FXAALuminance) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for FXAALuminance with fn js_unbox(v : @core.JsValue) -> FXAALuminance {
  v.cast()
}

///|
#cfg(target = "native")
let _fXAAEdge_box_store : Array[FXAAEdge] = []

///|
#cfg(target = "native")
impl @core.JsBox for FXAAEdge with fn js_box(self : FXAAEdge) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_fXAAEdge_box_store, self, "FXAAEdge")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for FXAAEdge with fn js_unbox(v : @core.JsValue) -> FXAAEdge {
  @core.jsbox_unwrap_value(_fXAAEdge_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for FXAAEdge with fn js_box(self : FXAAEdge) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for FXAAEdge with fn js_unbox(v : @core.JsValue) -> FXAAEdge {
  v.cast()
}

///|
#cfg(target = "native")
let _gaussianBlurNode_box_store : Array[GaussianBlurNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for GaussianBlurNode with fn js_box(self : GaussianBlurNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_gaussianBlurNode_box_store, self, "GaussianBlurNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for GaussianBlurNode with fn js_unbox(v : @core.JsValue) -> GaussianBlurNode {
  @core.jsbox_unwrap_value(_gaussianBlurNode_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for GaussianBlurNode with fn js_box(self : GaussianBlurNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for GaussianBlurNode with fn js_unbox(v : @core.JsValue) -> GaussianBlurNode {
  v.cast()
}

///|
#cfg(target = "native")
let _gaussianBlurNodeModule_box_store : Array[GaussianBlurNodeModule] = []

///|
#cfg(target = "native")
impl @core.JsBox for GaussianBlurNodeModule with fn js_box(self : GaussianBlurNodeModule) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_gaussianBlurNodeModule_box_store, self, "GaussianBlurNodeModule")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for GaussianBlurNodeModule with fn js_unbox(v : @core.JsValue) -> GaussianBlurNodeModule {
  @core.jsbox_unwrap_value(_gaussianBlurNodeModule_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for GaussianBlurNodeModule with fn js_box(self : GaussianBlurNodeModule) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for GaussianBlurNodeModule with fn js_unbox(v : @core.JsValue) -> GaussianBlurNodeModule {
  v.cast()
}

///|
#cfg(target = "native")
let _godraysNode_box_store : Array[GodraysNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for GodraysNode with fn js_box(self : GodraysNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_godraysNode_box_store, self, "GodraysNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for GodraysNode with fn js_unbox(v : @core.JsValue) -> GodraysNode {
  @core.jsbox_unwrap_value(_godraysNode_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for GodraysNode with fn js_box(self : GodraysNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for GodraysNode with fn js_unbox(v : @core.JsValue) -> GodraysNode {
  v.cast()
}

///|
#cfg(target = "native")
let _godraysNodeModule_box_store : Array[GodraysNodeModule] = []

///|
#cfg(target = "native")
impl @core.JsBox for GodraysNodeModule with fn js_box(self : GodraysNodeModule) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_godraysNodeModule_box_store, self, "GodraysNodeModule")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for GodraysNodeModule with fn js_unbox(v : @core.JsValue) -> GodraysNodeModule {
  @core.jsbox_unwrap_value(_godraysNodeModule_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for GodraysNodeModule with fn js_box(self : GodraysNodeModule) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for GodraysNodeModule with fn js_unbox(v : @core.JsValue) -> GodraysNodeModule {
  v.cast()
}

///|
#cfg(target = "native")
let _gTAONode_box_store : Array[GTAONode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for GTAONode with fn js_box(self : GTAONode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_gTAONode_box_store, self, "GTAONode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for GTAONode with fn js_unbox(v : @core.JsValue) -> GTAONode {
  @core.jsbox_unwrap_value(_gTAONode_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for GTAONode with fn js_box(self : GTAONode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for GTAONode with fn js_unbox(v : @core.JsValue) -> GTAONode {
  v.cast()
}

///|
#cfg(target = "native")
let _gTAONodeModule_box_store : Array[GTAONodeModule] = []

///|
#cfg(target = "native")
impl @core.JsBox for GTAONodeModule with fn js_box(self : GTAONodeModule) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_gTAONodeModule_box_store, self, "GTAONodeModule")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for GTAONodeModule with fn js_unbox(v : @core.JsValue) -> GTAONodeModule {
  @core.jsbox_unwrap_value(_gTAONodeModule_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for GTAONodeModule with fn js_box(self : GTAONodeModule) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for GTAONodeModule with fn js_unbox(v : @core.JsValue) -> GTAONodeModule {
  v.cast()
}

///|
#cfg(target = "native")
let _hashBlurModule_box_store : Array[HashBlurModule] = []

///|
#cfg(target = "native")
impl @core.JsBox for HashBlurModule with fn js_box(self : HashBlurModule) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_hashBlurModule_box_store, self, "HashBlurModule")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for HashBlurModule with fn js_unbox(v : @core.JsValue) -> HashBlurModule {
  @core.jsbox_unwrap_value(_hashBlurModule_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for HashBlurModule with fn js_box(self : HashBlurModule) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for HashBlurModule with fn js_unbox(v : @core.JsValue) -> HashBlurModule {
  v.cast()
}

///|
#cfg(target = "native")
let _importanceSampledEnvironment_box_store : Array[ImportanceSampledEnvironment] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for ImportanceSampledEnvironment with fn js_box(self : ImportanceSampledEnvironment) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_importanceSampledEnvironment_box_store, self, "ImportanceSampledEnvironment")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for ImportanceSampledEnvironment with fn js_unbox(v : @core.JsValue) -> ImportanceSampledEnvironment {
  @core.jsbox_unwrap_value(_importanceSampledEnvironment_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for ImportanceSampledEnvironment with fn js_box(self : ImportanceSampledEnvironment) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for ImportanceSampledEnvironment with fn js_unbox(v : @core.JsValue) -> ImportanceSampledEnvironment {
  v.cast()
}

///|
#cfg(target = "native")
let _envMapCDFGenerator_box_store : Array[EnvMapCDFGenerator] = []

///|
#cfg(target = "native")
impl @core.JsBox for EnvMapCDFGenerator with fn js_box(self : EnvMapCDFGenerator) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_envMapCDFGenerator_box_store, self, "EnvMapCDFGenerator")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for EnvMapCDFGenerator with fn js_unbox(v : @core.JsValue) -> EnvMapCDFGenerator {
  @core.jsbox_unwrap_value(_envMapCDFGenerator_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for EnvMapCDFGenerator with fn js_box(self : EnvMapCDFGenerator) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for EnvMapCDFGenerator with fn js_unbox(v : @core.JsValue) -> EnvMapCDFGenerator {
  v.cast()
}

///|
#cfg(target = "native")
let _lensDirtModule_box_store : Array[LensDirtModule] = []

///|
#cfg(target = "native")
impl @core.JsBox for LensDirtModule with fn js_box(self : LensDirtModule) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_lensDirtModule_box_store, self, "LensDirtModule")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for LensDirtModule with fn js_unbox(v : @core.JsValue) -> LensDirtModule {
  @core.jsbox_unwrap_value(_lensDirtModule_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for LensDirtModule with fn js_box(self : LensDirtModule) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for LensDirtModule with fn js_unbox(v : @core.JsValue) -> LensDirtModule {
  v.cast()
}

///|
#cfg(target = "native")
let _lensflareNode_box_store : Array[LensflareNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for LensflareNode with fn js_box(self : LensflareNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_lensflareNode_box_store, self, "LensflareNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for LensflareNode with fn js_unbox(v : @core.JsValue) -> LensflareNode {
  @core.jsbox_unwrap_value(_lensflareNode_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for LensflareNode with fn js_box(self : LensflareNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for LensflareNode with fn js_unbox(v : @core.JsValue) -> LensflareNode {
  v.cast()
}

///|
#cfg(target = "native")
let _lensflareNodeModule_box_store : Array[LensflareNodeModule] = []

///|
#cfg(target = "native")
impl @core.JsBox for LensflareNodeModule with fn js_box(self : LensflareNodeModule) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_lensflareNodeModule_box_store, self, "LensflareNodeModule")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for LensflareNodeModule with fn js_unbox(v : @core.JsValue) -> LensflareNodeModule {
  @core.jsbox_unwrap_value(_lensflareNodeModule_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for LensflareNodeModule with fn js_box(self : LensflareNodeModule) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for LensflareNodeModule with fn js_unbox(v : @core.JsValue) -> LensflareNodeModule {
  v.cast()
}

///|
#cfg(target = "native")
let _lut3DNode_box_store : Array[Lut3DNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for Lut3DNode with fn js_box(self : Lut3DNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_lut3DNode_box_store, self, "Lut3DNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for Lut3DNode with fn js_unbox(v : @core.JsValue) -> Lut3DNode {
  @core.jsbox_unwrap_value(_lut3DNode_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for Lut3DNode with fn js_box(self : Lut3DNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for Lut3DNode with fn js_unbox(v : @core.JsValue) -> Lut3DNode {
  v.cast()
}

///|
#cfg(target = "native")
let _motionBlurModule_box_store : Array[MotionBlurModule] = []

///|
#cfg(target = "native")
impl @core.JsBox for MotionBlurModule with fn js_box(self : MotionBlurModule) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_motionBlurModule_box_store, self, "MotionBlurModule")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for MotionBlurModule with fn js_unbox(v : @core.JsValue) -> MotionBlurModule {
  @core.jsbox_unwrap_value(_motionBlurModule_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for MotionBlurModule with fn js_box(self : MotionBlurModule) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for MotionBlurModule with fn js_unbox(v : @core.JsValue) -> MotionBlurModule {
  v.cast()
}

///|
#cfg(target = "native")
let _oITPassNode_box_store : Array[OITPassNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for OITPassNode with fn js_box(self : OITPassNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_oITPassNode_box_store, self, "OITPassNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for OITPassNode with fn js_unbox(v : @core.JsValue) -> OITPassNode {
  @core.jsbox_unwrap_value(_oITPassNode_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for OITPassNode with fn js_box(self : OITPassNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for OITPassNode with fn js_unbox(v : @core.JsValue) -> OITPassNode {
  v.cast()
}

///|
#cfg(target = "native")
let _outlineNode_box_store : Array[OutlineNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for OutlineNode with fn js_box(self : OutlineNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_outlineNode_box_store, self, "OutlineNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for OutlineNode with fn js_unbox(v : @core.JsValue) -> OutlineNode {
  @core.jsbox_unwrap_value(_outlineNode_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for OutlineNode with fn js_box(self : OutlineNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for OutlineNode with fn js_unbox(v : @core.JsValue) -> OutlineNode {
  v.cast()
}

///|
#cfg(target = "native")
let _outlineNodeModule_box_store : Array[OutlineNodeModule] = []

///|
#cfg(target = "native")
impl @core.JsBox for OutlineNodeModule with fn js_box(self : OutlineNodeModule) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_outlineNodeModule_box_store, self, "OutlineNodeModule")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for OutlineNodeModule with fn js_unbox(v : @core.JsValue) -> OutlineNodeModule {
  @core.jsbox_unwrap_value(_outlineNodeModule_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for OutlineNodeModule with fn js_box(self : OutlineNodeModule) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for OutlineNodeModule with fn js_unbox(v : @core.JsValue) -> OutlineNodeModule {
  v.cast()
}

///|
#cfg(target = "native")
let _parallaxBarrierPassNode_box_store : Array[ParallaxBarrierPassNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for ParallaxBarrierPassNode with fn js_box(self : ParallaxBarrierPassNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_parallaxBarrierPassNode_box_store, self, "ParallaxBarrierPassNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for ParallaxBarrierPassNode with fn js_unbox(v : @core.JsValue) -> ParallaxBarrierPassNode {
  @core.jsbox_unwrap_value(_parallaxBarrierPassNode_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for ParallaxBarrierPassNode with fn js_box(self : ParallaxBarrierPassNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for ParallaxBarrierPassNode with fn js_unbox(v : @core.JsValue) -> ParallaxBarrierPassNode {
  v.cast()
}

///|
#cfg(target = "native")
let _pixelationPassNode_box_store : Array[PixelationPassNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for PixelationPassNode with fn js_box(self : PixelationPassNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_pixelationPassNode_box_store, self, "PixelationPassNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for PixelationPassNode with fn js_unbox(v : @core.JsValue) -> PixelationPassNode {
  @core.jsbox_unwrap_value(_pixelationPassNode_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for PixelationPassNode with fn js_box(self : PixelationPassNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for PixelationPassNode with fn js_unbox(v : @core.JsValue) -> PixelationPassNode {
  v.cast()
}

///|
#cfg(target = "native")
let _radialBlurModule_box_store : Array[RadialBlurModule] = []

///|
#cfg(target = "native")
impl @core.JsBox for RadialBlurModule with fn js_box(self : RadialBlurModule) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_radialBlurModule_box_store, self, "RadialBlurModule")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for RadialBlurModule with fn js_unbox(v : @core.JsValue) -> RadialBlurModule {
  @core.jsbox_unwrap_value(_radialBlurModule_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for RadialBlurModule with fn js_box(self : RadialBlurModule) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for RadialBlurModule with fn js_unbox(v : @core.JsValue) -> RadialBlurModule {
  v.cast()
}

///|
#cfg(target = "native")
let _recurrentDenoiseNode_box_store : Array[RecurrentDenoiseNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for RecurrentDenoiseNode with fn js_box(self : RecurrentDenoiseNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_recurrentDenoiseNode_box_store, self, "RecurrentDenoiseNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for RecurrentDenoiseNode with fn js_unbox(v : @core.JsValue) -> RecurrentDenoiseNode {
  @core.jsbox_unwrap_value(_recurrentDenoiseNode_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for RecurrentDenoiseNode with fn js_box(self : RecurrentDenoiseNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for RecurrentDenoiseNode with fn js_unbox(v : @core.JsValue) -> RecurrentDenoiseNode {
  v.cast()
}

///|
#cfg(target = "native")
let _recurrentDenoiseModule_box_store : Array[RecurrentDenoiseModule] = []

///|
#cfg(target = "native")
impl @core.JsBox for RecurrentDenoiseModule with fn js_box(self : RecurrentDenoiseModule) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_recurrentDenoiseModule_box_store, self, "RecurrentDenoiseModule")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for RecurrentDenoiseModule with fn js_unbox(v : @core.JsValue) -> RecurrentDenoiseModule {
  @core.jsbox_unwrap_value(_recurrentDenoiseModule_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for RecurrentDenoiseModule with fn js_box(self : RecurrentDenoiseModule) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for RecurrentDenoiseModule with fn js_unbox(v : @core.JsValue) -> RecurrentDenoiseModule {
  v.cast()
}

///|
#cfg(target = "native")
let _retroPassNode_box_store : Array[RetroPassNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for RetroPassNode with fn js_box(self : RetroPassNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_retroPassNode_box_store, self, "RetroPassNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for RetroPassNode with fn js_unbox(v : @core.JsValue) -> RetroPassNode {
  @core.jsbox_unwrap_value(_retroPassNode_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for RetroPassNode with fn js_box(self : RetroPassNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for RetroPassNode with fn js_unbox(v : @core.JsValue) -> RetroPassNode {
  v.cast()
}

///|
#cfg(target = "native")
let _retroPassNodeModule_box_store : Array[RetroPassNodeModule] = []

///|
#cfg(target = "native")
impl @core.JsBox for RetroPassNodeModule with fn js_box(self : RetroPassNodeModule) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_retroPassNodeModule_box_store, self, "RetroPassNodeModule")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for RetroPassNodeModule with fn js_unbox(v : @core.JsValue) -> RetroPassNodeModule {
  @core.jsbox_unwrap_value(_retroPassNodeModule_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for RetroPassNodeModule with fn js_box(self : RetroPassNodeModule) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for RetroPassNodeModule with fn js_unbox(v : @core.JsValue) -> RetroPassNodeModule {
  v.cast()
}

///|
#cfg(target = "native")
let _retroPassNodeMaterialData_box_store : Array[RetroPassNodeMaterialData] = []

///|
#cfg(target = "native")
impl @core.JsBox for RetroPassNodeMaterialData with fn js_box(self : RetroPassNodeMaterialData) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_retroPassNodeMaterialData_box_store, self, "RetroPassNodeMaterialData")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for RetroPassNodeMaterialData with fn js_unbox(v : @core.JsValue) -> RetroPassNodeMaterialData {
  @core.jsbox_unwrap_value(_retroPassNodeMaterialData_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for RetroPassNodeMaterialData with fn js_box(self : RetroPassNodeMaterialData) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for RetroPassNodeMaterialData with fn js_unbox(v : @core.JsValue) -> RetroPassNodeMaterialData {
  v.cast()
}

///|
#cfg(target = "native")
let _rGBShiftNode_box_store : Array[RGBShiftNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for RGBShiftNode with fn js_box(self : RGBShiftNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_rGBShiftNode_box_store, self, "RGBShiftNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for RGBShiftNode with fn js_unbox(v : @core.JsValue) -> RGBShiftNode {
  @core.jsbox_unwrap_value(_rGBShiftNode_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for RGBShiftNode with fn js_box(self : RGBShiftNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for RGBShiftNode with fn js_unbox(v : @core.JsValue) -> RGBShiftNode {
  v.cast()
}

///|
#cfg(target = "native")
let _sepiaModule_box_store : Array[SepiaModule] = []

///|
#cfg(target = "native")
impl @core.JsBox for SepiaModule with fn js_box(self : SepiaModule) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_sepiaModule_box_store, self, "SepiaModule")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for SepiaModule with fn js_unbox(v : @core.JsValue) -> SepiaModule {
  @core.jsbox_unwrap_value(_sepiaModule_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for SepiaModule with fn js_box(self : SepiaModule) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for SepiaModule with fn js_unbox(v : @core.JsValue) -> SepiaModule {
  v.cast()
}

///|
#cfg(target = "native")
let _shapeModule_box_store : Array[ShapeModule] = []

///|
#cfg(target = "native")
impl @core.JsBox for ShapeModule with fn js_box(self : ShapeModule) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_shapeModule_box_store, self, "ShapeModule")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for ShapeModule with fn js_unbox(v : @core.JsValue) -> ShapeModule {
  @core.jsbox_unwrap_value(_shapeModule_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for ShapeModule with fn js_box(self : ShapeModule) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for ShapeModule with fn js_unbox(v : @core.JsValue) -> ShapeModule {
  v.cast()
}

///|
#cfg(target = "native")
let _sharpenNode_box_store : Array[SharpenNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for SharpenNode with fn js_box(self : SharpenNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_sharpenNode_box_store, self, "SharpenNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for SharpenNode with fn js_unbox(v : @core.JsValue) -> SharpenNode {
  @core.jsbox_unwrap_value(_sharpenNode_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for SharpenNode with fn js_box(self : SharpenNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for SharpenNode with fn js_unbox(v : @core.JsValue) -> SharpenNode {
  v.cast()
}

///|
#cfg(target = "native")
let _sharpenNodeModule_box_store : Array[SharpenNodeModule] = []

///|
#cfg(target = "native")
impl @core.JsBox for SharpenNodeModule with fn js_box(self : SharpenNodeModule) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_sharpenNodeModule_box_store, self, "SharpenNodeModule")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for SharpenNodeModule with fn js_unbox(v : @core.JsValue) -> SharpenNodeModule {
  @core.jsbox_unwrap_value(_sharpenNodeModule_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for SharpenNodeModule with fn js_box(self : SharpenNodeModule) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for SharpenNodeModule with fn js_unbox(v : @core.JsValue) -> SharpenNodeModule {
  v.cast()
}

///|
#cfg(target = "native")
let _sMAANode_box_store : Array[SMAANode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for SMAANode with fn js_box(self : SMAANode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_sMAANode_box_store, self, "SMAANode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for SMAANode with fn js_unbox(v : @core.JsValue) -> SMAANode {
  @core.jsbox_unwrap_value(_sMAANode_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for SMAANode with fn js_box(self : SMAANode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for SMAANode with fn js_unbox(v : @core.JsValue) -> SMAANode {
  v.cast()
}

///|
#cfg(target = "native")
let _sMAANodeModule_box_store : Array[SMAANodeModule] = []

///|
#cfg(target = "native")
impl @core.JsBox for SMAANodeModule with fn js_box(self : SMAANodeModule) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_sMAANodeModule_box_store, self, "SMAANodeModule")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for SMAANodeModule with fn js_unbox(v : @core.JsValue) -> SMAANodeModule {
  @core.jsbox_unwrap_value(_sMAANodeModule_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for SMAANodeModule with fn js_box(self : SMAANodeModule) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for SMAANodeModule with fn js_unbox(v : @core.JsValue) -> SMAANodeModule {
  v.cast()
}

///|
#cfg(target = "native")
let _sobelOperatorNode_box_store : Array[SobelOperatorNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for SobelOperatorNode with fn js_box(self : SobelOperatorNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_sobelOperatorNode_box_store, self, "SobelOperatorNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for SobelOperatorNode with fn js_unbox(v : @core.JsValue) -> SobelOperatorNode {
  @core.jsbox_unwrap_value(_sobelOperatorNode_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for SobelOperatorNode with fn js_box(self : SobelOperatorNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for SobelOperatorNode with fn js_unbox(v : @core.JsValue) -> SobelOperatorNode {
  v.cast()
}

///|
#cfg(target = "native")
let _sSAAPassNode_box_store : Array[SSAAPassNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for SSAAPassNode with fn js_box(self : SSAAPassNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_sSAAPassNode_box_store, self, "SSAAPassNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for SSAAPassNode with fn js_unbox(v : @core.JsValue) -> SSAAPassNode {
  @core.jsbox_unwrap_value(_sSAAPassNode_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for SSAAPassNode with fn js_box(self : SSAAPassNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for SSAAPassNode with fn js_unbox(v : @core.JsValue) -> SSAAPassNode {
  v.cast()
}

///|
#cfg(target = "native")
let _sSAONode_box_store : Array[SSAONode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for SSAONode with fn js_box(self : SSAONode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_sSAONode_box_store, self, "SSAONode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for SSAONode with fn js_unbox(v : @core.JsValue) -> SSAONode {
  @core.jsbox_unwrap_value(_sSAONode_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for SSAONode with fn js_box(self : SSAONode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for SSAONode with fn js_unbox(v : @core.JsValue) -> SSAONode {
  v.cast()
}

///|
#cfg(target = "native")
let _sSAONodeModule_box_store : Array[SSAONodeModule] = []

///|
#cfg(target = "native")
impl @core.JsBox for SSAONodeModule with fn js_box(self : SSAONodeModule) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_sSAONodeModule_box_store, self, "SSAONodeModule")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for SSAONodeModule with fn js_unbox(v : @core.JsValue) -> SSAONodeModule {
  @core.jsbox_unwrap_value(_sSAONodeModule_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for SSAONodeModule with fn js_box(self : SSAONodeModule) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for SSAONodeModule with fn js_unbox(v : @core.JsValue) -> SSAONodeModule {
  v.cast()
}

///|
#cfg(target = "native")
let _sSGINode_box_store : Array[SSGINode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for SSGINode with fn js_box(self : SSGINode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_sSGINode_box_store, self, "SSGINode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for SSGINode with fn js_unbox(v : @core.JsValue) -> SSGINode {
  @core.jsbox_unwrap_value(_sSGINode_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for SSGINode with fn js_box(self : SSGINode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for SSGINode with fn js_unbox(v : @core.JsValue) -> SSGINode {
  v.cast()
}

///|
#cfg(target = "native")
let _sSGINodeModule_box_store : Array[SSGINodeModule] = []

///|
#cfg(target = "native")
impl @core.JsBox for SSGINodeModule with fn js_box(self : SSGINodeModule) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_sSGINodeModule_box_store, self, "SSGINodeModule")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for SSGINodeModule with fn js_unbox(v : @core.JsValue) -> SSGINodeModule {
  @core.jsbox_unwrap_value(_sSGINodeModule_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for SSGINodeModule with fn js_box(self : SSGINodeModule) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for SSGINodeModule with fn js_unbox(v : @core.JsValue) -> SSGINodeModule {
  v.cast()
}

///|
#cfg(target = "native")
let _sSRNode_box_store : Array[SSRNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for SSRNode with fn js_box(self : SSRNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_sSRNode_box_store, self, "SSRNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for SSRNode with fn js_unbox(v : @core.JsValue) -> SSRNode {
  @core.jsbox_unwrap_value(_sSRNode_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for SSRNode with fn js_box(self : SSRNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for SSRNode with fn js_unbox(v : @core.JsValue) -> SSRNode {
  v.cast()
}

///|
#cfg(target = "native")
let _sSRNodeModule_box_store : Array[SSRNodeModule] = []

///|
#cfg(target = "native")
impl @core.JsBox for SSRNodeModule with fn js_box(self : SSRNodeModule) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_sSRNodeModule_box_store, self, "SSRNodeModule")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for SSRNodeModule with fn js_unbox(v : @core.JsValue) -> SSRNodeModule {
  @core.jsbox_unwrap_value(_sSRNodeModule_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for SSRNodeModule with fn js_box(self : SSRNodeModule) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for SSRNodeModule with fn js_unbox(v : @core.JsValue) -> SSRNodeModule {
  v.cast()
}

///|
#cfg(target = "native")
let _sSSNode_box_store : Array[SSSNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for SSSNode with fn js_box(self : SSSNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_sSSNode_box_store, self, "SSSNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for SSSNode with fn js_unbox(v : @core.JsValue) -> SSSNode {
  @core.jsbox_unwrap_value(_sSSNode_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for SSSNode with fn js_box(self : SSSNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for SSSNode with fn js_unbox(v : @core.JsValue) -> SSSNode {
  v.cast()
}

///|
#cfg(target = "native")
let _sSSNodeModule_box_store : Array[SSSNodeModule] = []

///|
#cfg(target = "native")
impl @core.JsBox for SSSNodeModule with fn js_box(self : SSSNodeModule) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_sSSNodeModule_box_store, self, "SSSNodeModule")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for SSSNodeModule with fn js_unbox(v : @core.JsValue) -> SSSNodeModule {
  @core.jsbox_unwrap_value(_sSSNodeModule_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for SSSNodeModule with fn js_box(self : SSSNodeModule) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for SSSNodeModule with fn js_unbox(v : @core.JsValue) -> SSSNodeModule {
  v.cast()
}

///|
#cfg(target = "native")
let _stereoCompositePassNode_box_store : Array[StereoCompositePassNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for StereoCompositePassNode with fn js_box(self : StereoCompositePassNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_stereoCompositePassNode_box_store, self, "StereoCompositePassNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for StereoCompositePassNode with fn js_unbox(v : @core.JsValue) -> StereoCompositePassNode {
  @core.jsbox_unwrap_value(_stereoCompositePassNode_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for StereoCompositePassNode with fn js_box(self : StereoCompositePassNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for StereoCompositePassNode with fn js_unbox(v : @core.JsValue) -> StereoCompositePassNode {
  v.cast()
}

///|
#cfg(target = "native")
let _stereoCompositePassNodeModule_box_store : Array[StereoCompositePassNodeModule] = []

///|
#cfg(target = "native")
impl @core.JsBox for StereoCompositePassNodeModule with fn js_box(self : StereoCompositePassNodeModule) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_stereoCompositePassNodeModule_box_store, self, "StereoCompositePassNodeModule")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for StereoCompositePassNodeModule with fn js_unbox(v : @core.JsValue) -> StereoCompositePassNodeModule {
  @core.jsbox_unwrap_value(_stereoCompositePassNodeModule_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for StereoCompositePassNodeModule with fn js_box(self : StereoCompositePassNodeModule) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for StereoCompositePassNodeModule with fn js_unbox(v : @core.JsValue) -> StereoCompositePassNodeModule {
  v.cast()
}

///|
#cfg(target = "native")
let _stereoCompositePassNodeUnset_box_store : Array[StereoCompositePassNodeUnset] = []

///|
#cfg(target = "native")
impl @core.JsBox for StereoCompositePassNodeUnset with fn js_box(self : StereoCompositePassNodeUnset) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_stereoCompositePassNodeUnset_box_store, self, "StereoCompositePassNodeUnset")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for StereoCompositePassNodeUnset with fn js_unbox(v : @core.JsValue) -> StereoCompositePassNodeUnset {
  @core.jsbox_unwrap_value(_stereoCompositePassNodeUnset_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for StereoCompositePassNodeUnset with fn js_box(self : StereoCompositePassNodeUnset) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for StereoCompositePassNodeUnset with fn js_unbox(v : @core.JsValue) -> StereoCompositePassNodeUnset {
  v.cast()
}

///|
#cfg(target = "native")
let _stereoPassNode_box_store : Array[StereoPassNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for StereoPassNode with fn js_box(self : StereoPassNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_stereoPassNode_box_store, self, "StereoPassNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for StereoPassNode with fn js_unbox(v : @core.JsValue) -> StereoPassNode {
  @core.jsbox_unwrap_value(_stereoPassNode_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for StereoPassNode with fn js_box(self : StereoPassNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for StereoPassNode with fn js_unbox(v : @core.JsValue) -> StereoPassNode {
  v.cast()
}

///|
#cfg(target = "native")
let _tAAUNode_box_store : Array[TAAUNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for TAAUNode with fn js_box(self : TAAUNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_tAAUNode_box_store, self, "TAAUNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for TAAUNode with fn js_unbox(v : @core.JsValue) -> TAAUNode {
  @core.jsbox_unwrap_value(_tAAUNode_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for TAAUNode with fn js_box(self : TAAUNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for TAAUNode with fn js_unbox(v : @core.JsValue) -> TAAUNode {
  v.cast()
}

///|
#cfg(target = "native")
let _tAAUNodeModule_box_store : Array[TAAUNodeModule] = []

///|
#cfg(target = "native")
impl @core.JsBox for TAAUNodeModule with fn js_box(self : TAAUNodeModule) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_tAAUNodeModule_box_store, self, "TAAUNodeModule")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for TAAUNodeModule with fn js_unbox(v : @core.JsValue) -> TAAUNodeModule {
  @core.jsbox_unwrap_value(_tAAUNodeModule_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for TAAUNodeModule with fn js_box(self : TAAUNodeModule) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for TAAUNodeModule with fn js_unbox(v : @core.JsValue) -> TAAUNodeModule {
  v.cast()
}

///|
#cfg(target = "native")
let _temporalReprojectCameraUniforms_box_store : Array[TemporalReprojectCameraUniforms] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for TemporalReprojectCameraUniforms with fn js_box(self : TemporalReprojectCameraUniforms) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_temporalReprojectCameraUniforms_box_store, self, "TemporalReprojectCameraUniforms")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for TemporalReprojectCameraUniforms with fn js_unbox(v : @core.JsValue) -> TemporalReprojectCameraUniforms {
  @core.jsbox_unwrap_value(_temporalReprojectCameraUniforms_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for TemporalReprojectCameraUniforms with fn js_box(self : TemporalReprojectCameraUniforms) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for TemporalReprojectCameraUniforms with fn js_unbox(v : @core.JsValue) -> TemporalReprojectCameraUniforms {
  v.cast()
}

///|
#cfg(target = "native")
let _temporalReprojectHistorySource_box_store : Array[TemporalReprojectHistorySource] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for TemporalReprojectHistorySource with fn js_box(self : TemporalReprojectHistorySource) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_temporalReprojectHistorySource_box_store, self, "TemporalReprojectHistorySource")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for TemporalReprojectHistorySource with fn js_unbox(v : @core.JsValue) -> TemporalReprojectHistorySource {
  @core.jsbox_unwrap_value(_temporalReprojectHistorySource_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for TemporalReprojectHistorySource with fn js_box(self : TemporalReprojectHistorySource) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for TemporalReprojectHistorySource with fn js_unbox(v : @core.JsValue) -> TemporalReprojectHistorySource {
  v.cast()
}

///|
#cfg(target = "native")
let _temporalReprojectNode_box_store : Array[TemporalReprojectNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for TemporalReprojectNode with fn js_box(self : TemporalReprojectNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_temporalReprojectNode_box_store, self, "TemporalReprojectNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for TemporalReprojectNode with fn js_unbox(v : @core.JsValue) -> TemporalReprojectNode {
  @core.jsbox_unwrap_value(_temporalReprojectNode_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for TemporalReprojectNode with fn js_box(self : TemporalReprojectNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for TemporalReprojectNode with fn js_unbox(v : @core.JsValue) -> TemporalReprojectNode {
  v.cast()
}

///|
#cfg(target = "native")
let _temporalReprojectModule_box_store : Array[TemporalReprojectModule] = []

///|
#cfg(target = "native")
impl @core.JsBox for TemporalReprojectModule with fn js_box(self : TemporalReprojectModule) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_temporalReprojectModule_box_store, self, "TemporalReprojectModule")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for TemporalReprojectModule with fn js_unbox(v : @core.JsValue) -> TemporalReprojectModule {
  @core.jsbox_unwrap_value(_temporalReprojectModule_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for TemporalReprojectModule with fn js_box(self : TemporalReprojectModule) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for TemporalReprojectModule with fn js_unbox(v : @core.JsValue) -> TemporalReprojectModule {
  v.cast()
}

///|
#cfg(target = "native")
let _temporalReprojectTapContext_box_store : Array[TemporalReprojectTapContext] = []

///|
#cfg(target = "native")
impl @core.JsBox for TemporalReprojectTapContext with fn js_box(self : TemporalReprojectTapContext) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_temporalReprojectTapContext_box_store, self, "TemporalReprojectTapContext")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for TemporalReprojectTapContext with fn js_unbox(v : @core.JsValue) -> TemporalReprojectTapContext {
  @core.jsbox_unwrap_value(_temporalReprojectTapContext_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for TemporalReprojectTapContext with fn js_box(self : TemporalReprojectTapContext) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for TemporalReprojectTapContext with fn js_unbox(v : @core.JsValue) -> TemporalReprojectTapContext {
  v.cast()
}

///|
#cfg(target = "native")
let _tRAANode_box_store : Array[TRAANode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for TRAANode with fn js_box(self : TRAANode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_tRAANode_box_store, self, "TRAANode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for TRAANode with fn js_unbox(v : @core.JsValue) -> TRAANode {
  @core.jsbox_unwrap_value(_tRAANode_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for TRAANode with fn js_box(self : TRAANode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for TRAANode with fn js_unbox(v : @core.JsValue) -> TRAANode {
  v.cast()
}

///|
#cfg(target = "native")
let _tRAANodeModule_box_store : Array[TRAANodeModule] = []

///|
#cfg(target = "native")
impl @core.JsBox for TRAANodeModule with fn js_box(self : TRAANodeModule) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_tRAANodeModule_box_store, self, "TRAANodeModule")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for TRAANodeModule with fn js_unbox(v : @core.JsValue) -> TRAANodeModule {
  @core.jsbox_unwrap_value(_tRAANodeModule_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for TRAANodeModule with fn js_box(self : TRAANodeModule) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for TRAANodeModule with fn js_unbox(v : @core.JsValue) -> TRAANodeModule {
  v.cast()
}

///|
#cfg(target = "native")
let _transitionNode_box_store : Array[TransitionNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for TransitionNode with fn js_box(self : TransitionNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_transitionNode_box_store, self, "TransitionNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for TransitionNode with fn js_unbox(v : @core.JsValue) -> TransitionNode {
  @core.jsbox_unwrap_value(_transitionNode_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for TransitionNode with fn js_box(self : TransitionNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for TransitionNode with fn js_unbox(v : @core.JsValue) -> TransitionNode {
  v.cast()
}

///|
#cfg(target = "native")
let _clusteredLightsNode_box_store : Array[ClusteredLightsNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for ClusteredLightsNode with fn js_box(self : ClusteredLightsNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_clusteredLightsNode_box_store, self, "ClusteredLightsNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for ClusteredLightsNode with fn js_unbox(v : @core.JsValue) -> ClusteredLightsNode {
  @core.jsbox_unwrap_value(_clusteredLightsNode_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for ClusteredLightsNode with fn js_box(self : ClusteredLightsNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for ClusteredLightsNode with fn js_unbox(v : @core.JsValue) -> ClusteredLightsNode {
  v.cast()
}

///|
#cfg(target = "native")
let _clusteredLightsNodeLightData_box_store : Array[ClusteredLightsNodeLightData] = []

///|
#cfg(target = "native")
impl @core.JsBox for ClusteredLightsNodeLightData with fn js_box(self : ClusteredLightsNodeLightData) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_clusteredLightsNodeLightData_box_store, self, "ClusteredLightsNodeLightData")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for ClusteredLightsNodeLightData with fn js_unbox(v : @core.JsValue) -> ClusteredLightsNodeLightData {
  @core.jsbox_unwrap_value(_clusteredLightsNodeLightData_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for ClusteredLightsNodeLightData with fn js_box(self : ClusteredLightsNodeLightData) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for ClusteredLightsNodeLightData with fn js_unbox(v : @core.JsValue) -> ClusteredLightsNodeLightData {
  v.cast()
}

///|
#cfg(target = "native")
let _ambientLightDataNode_box_store : Array[AmbientLightDataNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for AmbientLightDataNode with fn js_box(self : AmbientLightDataNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_ambientLightDataNode_box_store, self, "AmbientLightDataNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for AmbientLightDataNode with fn js_unbox(v : @core.JsValue) -> AmbientLightDataNode {
  @core.jsbox_unwrap_value(_ambientLightDataNode_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for AmbientLightDataNode with fn js_box(self : AmbientLightDataNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for AmbientLightDataNode with fn js_unbox(v : @core.JsValue) -> AmbientLightDataNode {
  v.cast()
}

///|
#cfg(target = "native")
let _directionalLightDataNode_box_store : Array[DirectionalLightDataNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for DirectionalLightDataNode with fn js_box(self : DirectionalLightDataNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_directionalLightDataNode_box_store, self, "DirectionalLightDataNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for DirectionalLightDataNode with fn js_unbox(v : @core.JsValue) -> DirectionalLightDataNode {
  @core.jsbox_unwrap_value(_directionalLightDataNode_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for DirectionalLightDataNode with fn js_box(self : DirectionalLightDataNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for DirectionalLightDataNode with fn js_unbox(v : @core.JsValue) -> DirectionalLightDataNode {
  v.cast()
}

///|
#cfg(target = "native")
let _hemisphereLightDataNode_box_store : Array[HemisphereLightDataNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for HemisphereLightDataNode with fn js_box(self : HemisphereLightDataNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_hemisphereLightDataNode_box_store, self, "HemisphereLightDataNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for HemisphereLightDataNode with fn js_unbox(v : @core.JsValue) -> HemisphereLightDataNode {
  @core.jsbox_unwrap_value(_hemisphereLightDataNode_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for HemisphereLightDataNode with fn js_box(self : HemisphereLightDataNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for HemisphereLightDataNode with fn js_unbox(v : @core.JsValue) -> HemisphereLightDataNode {
  v.cast()
}

///|
#cfg(target = "native")
let _pointLightDataNode_box_store : Array[PointLightDataNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for PointLightDataNode with fn js_box(self : PointLightDataNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_pointLightDataNode_box_store, self, "PointLightDataNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for PointLightDataNode with fn js_unbox(v : @core.JsValue) -> PointLightDataNode {
  @core.jsbox_unwrap_value(_pointLightDataNode_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for PointLightDataNode with fn js_box(self : PointLightDataNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for PointLightDataNode with fn js_unbox(v : @core.JsValue) -> PointLightDataNode {
  v.cast()
}

///|
#cfg(target = "native")
let _spotLightDataNode_box_store : Array[SpotLightDataNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for SpotLightDataNode with fn js_box(self : SpotLightDataNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_spotLightDataNode_box_store, self, "SpotLightDataNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for SpotLightDataNode with fn js_unbox(v : @core.JsValue) -> SpotLightDataNode {
  @core.jsbox_unwrap_value(_spotLightDataNode_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for SpotLightDataNode with fn js_box(self : SpotLightDataNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for SpotLightDataNode with fn js_unbox(v : @core.JsValue) -> SpotLightDataNode {
  v.cast()
}

///|
#cfg(target = "native")
let _dynamicLightsNode_box_store : Array[DynamicLightsNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for DynamicLightsNode with fn js_box(self : DynamicLightsNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_dynamicLightsNode_box_store, self, "DynamicLightsNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for DynamicLightsNode with fn js_unbox(v : @core.JsValue) -> DynamicLightsNode {
  @core.jsbox_unwrap_value(_dynamicLightsNode_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for DynamicLightsNode with fn js_box(self : DynamicLightsNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for DynamicLightsNode with fn js_unbox(v : @core.JsValue) -> DynamicLightsNode {
  v.cast()
}

///|
#cfg(target = "native")
let _lightProbeGridNode_box_store : Array[LightProbeGridNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for LightProbeGridNode with fn js_box(self : LightProbeGridNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_lightProbeGridNode_box_store, self, "LightProbeGridNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for LightProbeGridNode with fn js_unbox(v : @core.JsValue) -> LightProbeGridNode {
  @core.jsbox_unwrap_value(_lightProbeGridNode_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for LightProbeGridNode with fn js_box(self : LightProbeGridNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for LightProbeGridNode with fn js_unbox(v : @core.JsValue) -> LightProbeGridNode {
  v.cast()
}

///|
#cfg(target = "native")
let _bayerModule_box_store : Array[BayerModule] = []

///|
#cfg(target = "native")
impl @core.JsBox for BayerModule with fn js_box(self : BayerModule) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_bayerModule_box_store, self, "BayerModule")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for BayerModule with fn js_unbox(v : @core.JsValue) -> BayerModule {
  @core.jsbox_unwrap_value(_bayerModule_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for BayerModule with fn js_box(self : BayerModule) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for BayerModule with fn js_unbox(v : @core.JsValue) -> BayerModule {
  v.cast()
}

///|
#cfg(target = "native")
let _curlNoiseModule_box_store : Array[CurlNoiseModule] = []

///|
#cfg(target = "native")
impl @core.JsBox for CurlNoiseModule with fn js_box(self : CurlNoiseModule) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_curlNoiseModule_box_store, self, "CurlNoiseModule")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for CurlNoiseModule with fn js_unbox(v : @core.JsValue) -> CurlNoiseModule {
  @core.jsbox_unwrap_value(_curlNoiseModule_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for CurlNoiseModule with fn js_box(self : CurlNoiseModule) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for CurlNoiseModule with fn js_unbox(v : @core.JsValue) -> CurlNoiseModule {
  v.cast()
}

///|
#cfg(target = "native")
let _voronoiNoiseModule_box_store : Array[VoronoiNoiseModule] = []

///|
#cfg(target = "native")
impl @core.JsBox for VoronoiNoiseModule with fn js_box(self : VoronoiNoiseModule) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_voronoiNoiseModule_box_store, self, "VoronoiNoiseModule")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for VoronoiNoiseModule with fn js_unbox(v : @core.JsValue) -> VoronoiNoiseModule {
  @core.jsbox_unwrap_value(_voronoiNoiseModule_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for VoronoiNoiseModule with fn js_box(self : VoronoiNoiseModule) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for VoronoiNoiseModule with fn js_unbox(v : @core.JsValue) -> VoronoiNoiseModule {
  v.cast()
}

///|
#cfg(target = "native")
let _tileShadowNodeConfig_box_store : Array[TileShadowNodeConfig] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for TileShadowNodeConfig with fn js_box(self : TileShadowNodeConfig) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_tileShadowNodeConfig_box_store, self, "TileShadowNodeConfig")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for TileShadowNodeConfig with fn js_unbox(v : @core.JsValue) -> TileShadowNodeConfig {
  @core.jsbox_unwrap_value(_tileShadowNodeConfig_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for TileShadowNodeConfig with fn js_box(self : TileShadowNodeConfig) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for TileShadowNodeConfig with fn js_unbox(v : @core.JsValue) -> TileShadowNodeConfig {
  v.cast()
}

///|
#cfg(target = "native")
let _tileShadowNodeTile_box_store : Array[TileShadowNodeTile] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for TileShadowNodeTile with fn js_box(self : TileShadowNodeTile) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_tileShadowNodeTile_box_store, self, "TileShadowNodeTile")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for TileShadowNodeTile with fn js_unbox(v : @core.JsValue) -> TileShadowNodeTile {
  @core.jsbox_unwrap_value(_tileShadowNodeTile_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for TileShadowNodeTile with fn js_box(self : TileShadowNodeTile) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for TileShadowNodeTile with fn js_unbox(v : @core.JsValue) -> TileShadowNodeTile {
  v.cast()
}

///|
#cfg(target = "native")
let _tileShadowNodeShadowSize_box_store : Array[TileShadowNodeShadowSize] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for TileShadowNodeShadowSize with fn js_box(self : TileShadowNodeShadowSize) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_tileShadowNodeShadowSize_box_store, self, "TileShadowNodeShadowSize")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for TileShadowNodeShadowSize with fn js_unbox(v : @core.JsValue) -> TileShadowNodeShadowSize {
  @core.jsbox_unwrap_value(_tileShadowNodeShadowSize_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for TileShadowNodeShadowSize with fn js_box(self : TileShadowNodeShadowSize) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for TileShadowNodeShadowSize with fn js_unbox(v : @core.JsValue) -> TileShadowNodeShadowSize {
  v.cast()
}

///|
#cfg(target = "native")
let _tileShadowNode_box_store : Array[TileShadowNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for TileShadowNode with fn js_box(self : TileShadowNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_tileShadowNode_box_store, self, "TileShadowNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for TileShadowNode with fn js_unbox(v : @core.JsValue) -> TileShadowNode {
  @core.jsbox_unwrap_value(_tileShadowNode_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for TileShadowNode with fn js_box(self : TileShadowNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for TileShadowNode with fn js_unbox(v : @core.JsValue) -> TileShadowNode {
  v.cast()
}

///|
#cfg(target = "native")
let _tileShadowNodeTileShadowClass_box_store : Array[TileShadowNodeTileShadowClass] = []

///|
#cfg(target = "native")
impl @core.JsBox for TileShadowNodeTileShadowClass with fn js_box(self : TileShadowNodeTileShadowClass) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_tileShadowNodeTileShadowClass_box_store, self, "TileShadowNodeTileShadowClass")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for TileShadowNodeTileShadowClass with fn js_unbox(v : @core.JsValue) -> TileShadowNodeTileShadowClass {
  @core.jsbox_unwrap_value(_tileShadowNodeTileShadowClass_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for TileShadowNodeTileShadowClass with fn js_box(self : TileShadowNodeTileShadowClass) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for TileShadowNodeTileShadowClass with fn js_unbox(v : @core.JsValue) -> TileShadowNodeTileShadowClass {
  v.cast()
}

///|
#cfg(target = "native")
let _groundedSkyboxModule_box_store : Array[GroundedSkyboxModule] = []

///|
#cfg(target = "native")
impl @core.JsBox for GroundedSkyboxModule with fn js_box(self : GroundedSkyboxModule) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_groundedSkyboxModule_box_store, self, "GroundedSkyboxModule")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for GroundedSkyboxModule with fn js_unbox(v : @core.JsValue) -> GroundedSkyboxModule {
  @core.jsbox_unwrap_value(_groundedSkyboxModule_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for GroundedSkyboxModule with fn js_box(self : GroundedSkyboxModule) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for GroundedSkyboxModule with fn js_unbox(v : @core.JsValue) -> GroundedSkyboxModule {
  v.cast()
}

///|
#cfg(target = "native")
let _raymarchingModule_box_store : Array[RaymarchingModule] = []

///|
#cfg(target = "native")
impl @core.JsBox for RaymarchingModule with fn js_box(self : RaymarchingModule) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_raymarchingModule_box_store, self, "RaymarchingModule")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for RaymarchingModule with fn js_unbox(v : @core.JsValue) -> RaymarchingModule {
  @core.jsbox_unwrap_value(_raymarchingModule_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for RaymarchingModule with fn js_box(self : RaymarchingModule) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for RaymarchingModule with fn js_unbox(v : @core.JsValue) -> RaymarchingModule {
  v.cast()
}

///|
#cfg(target = "native")
let _softParticlesModule_box_store : Array[SoftParticlesModule] = []

///|
#cfg(target = "native")
impl @core.JsBox for SoftParticlesModule with fn js_box(self : SoftParticlesModule) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_softParticlesModule_box_store, self, "SoftParticlesModule")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for SoftParticlesModule with fn js_unbox(v : @core.JsValue) -> SoftParticlesModule {
  @core.jsbox_unwrap_value(_softParticlesModule_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for SoftParticlesModule with fn js_box(self : SoftParticlesModule) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for SoftParticlesModule with fn js_unbox(v : @core.JsValue) -> SoftParticlesModule {
  v.cast()
}

///|
#cfg(target = "native")
let _specularHelpersModule_box_store : Array[SpecularHelpersModule] = []

///|
#cfg(target = "native")
impl @core.JsBox for SpecularHelpersModule with fn js_box(self : SpecularHelpersModule) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_specularHelpersModule_box_store, self, "SpecularHelpersModule")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for SpecularHelpersModule with fn js_unbox(v : @core.JsValue) -> SpecularHelpersModule {
  @core.jsbox_unwrap_value(_specularHelpersModule_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for SpecularHelpersModule with fn js_box(self : SpecularHelpersModule) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for SpecularHelpersModule with fn js_unbox(v : @core.JsValue) -> SpecularHelpersModule {
  v.cast()
}

///|
#cfg(target = "native")
let _tAAUtilsModule_box_store : Array[TAAUtilsModule] = []

///|
#cfg(target = "native")
impl @core.JsBox for TAAUtilsModule with fn js_box(self : TAAUtilsModule) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_tAAUtilsModule_box_store, self, "TAAUtilsModule")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for TAAUtilsModule with fn js_unbox(v : @core.JsValue) -> TAAUtilsModule {
  @core.jsbox_unwrap_value(_tAAUtilsModule_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for TAAUtilsModule with fn js_box(self : TAAUtilsModule) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for TAAUtilsModule with fn js_unbox(v : @core.JsValue) -> TAAUtilsModule {
  v.cast()
}

///|
#cfg(target = "native")
let _webGLNodesHandler_box_store : Array[WebGLNodesHandler] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for WebGLNodesHandler with fn js_box(self : WebGLNodesHandler) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGLNodesHandler_box_store, self, "WebGLNodesHandler")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for WebGLNodesHandler with fn js_unbox(v : @core.JsValue) -> WebGLNodesHandler {
  @core.jsbox_unwrap_value(_webGLNodesHandler_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for WebGLNodesHandler with fn js_box(self : WebGLNodesHandler) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for WebGLNodesHandler with fn js_unbox(v : @core.JsValue) -> WebGLNodesHandler {
  v.cast()
}

///|
#cfg(target = "native")
let _webGLNodesHandlerNodeBuilder_box_store : Array[WebGLNodesHandlerNodeBuilder] = []

///|
#cfg(target = "native")
impl @core.JsBox for WebGLNodesHandlerNodeBuilder with fn js_box(self : WebGLNodesHandlerNodeBuilder) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGLNodesHandlerNodeBuilder_box_store, self, "WebGLNodesHandlerNodeBuilder")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for WebGLNodesHandlerNodeBuilder with fn js_unbox(v : @core.JsValue) -> WebGLNodesHandlerNodeBuilder {
  @core.jsbox_unwrap_value(_webGLNodesHandlerNodeBuilder_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for WebGLNodesHandlerNodeBuilder with fn js_box(self : WebGLNodesHandlerNodeBuilder) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for WebGLNodesHandlerNodeBuilder with fn js_unbox(v : @core.JsValue) -> WebGLNodesHandlerNodeBuilder {
  v.cast()
}

///|
#cfg(target = "native")
let _webGLNodesHandlerShadowClass_box_store : Array[WebGLNodesHandlerShadowClass] = []

///|
#cfg(target = "native")
impl @core.JsBox for WebGLNodesHandlerShadowClass with fn js_box(self : WebGLNodesHandlerShadowClass) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGLNodesHandlerShadowClass_box_store, self, "WebGLNodesHandlerShadowClass")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for WebGLNodesHandlerShadowClass with fn js_unbox(v : @core.JsValue) -> WebGLNodesHandlerShadowClass {
  @core.jsbox_unwrap_value(_webGLNodesHandlerShadowClass_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for WebGLNodesHandlerShadowClass with fn js_box(self : WebGLNodesHandlerShadowClass) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for WebGLNodesHandlerShadowClass with fn js_unbox(v : @core.JsValue) -> WebGLNodesHandlerShadowClass {
  v.cast()
}

///|
#cfg(target = "native")
let _webGLNodesHandlerSceneContext_box_store : Array[WebGLNodesHandlerSceneContext] = []

///|
#cfg(target = "native")
impl @core.JsBox for WebGLNodesHandlerSceneContext with fn js_box(self : WebGLNodesHandlerSceneContext) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGLNodesHandlerSceneContext_box_store, self, "WebGLNodesHandlerSceneContext")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for WebGLNodesHandlerSceneContext with fn js_unbox(v : @core.JsValue) -> WebGLNodesHandlerSceneContext {
  @core.jsbox_unwrap_value(_webGLNodesHandlerSceneContext_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for WebGLNodesHandlerSceneContext with fn js_box(self : WebGLNodesHandlerSceneContext) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for WebGLNodesHandlerSceneContext with fn js_unbox(v : @core.JsValue) -> WebGLNodesHandlerSceneContext {
  v.cast()
}

///|
#cfg(target = "native")
let _webGLNodesHandlerProgramEntry_box_store : Array[WebGLNodesHandlerProgramEntry] = []

///|
#cfg(target = "native")
impl @core.JsBox for WebGLNodesHandlerProgramEntry with fn js_box(self : WebGLNodesHandlerProgramEntry) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGLNodesHandlerProgramEntry_box_store, self, "WebGLNodesHandlerProgramEntry")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for WebGLNodesHandlerProgramEntry with fn js_unbox(v : @core.JsValue) -> WebGLNodesHandlerProgramEntry {
  @core.jsbox_unwrap_value(_webGLNodesHandlerProgramEntry_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for WebGLNodesHandlerProgramEntry with fn js_box(self : WebGLNodesHandlerProgramEntry) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for WebGLNodesHandlerProgramEntry with fn js_unbox(v : @core.JsValue) -> WebGLNodesHandlerProgramEntry {
  v.cast()
}

///|
#cfg(target = "native")
let _webGLNodesHandlerFrame_box_store : Array[WebGLNodesHandlerFrame] = []

///|
#cfg(target = "native")
impl @core.JsBox for WebGLNodesHandlerFrame with fn js_box(self : WebGLNodesHandlerFrame) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGLNodesHandlerFrame_box_store, self, "WebGLNodesHandlerFrame")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for WebGLNodesHandlerFrame with fn js_unbox(v : @core.JsValue) -> WebGLNodesHandlerFrame {
  @core.jsbox_unwrap_value(_webGLNodesHandlerFrame_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for WebGLNodesHandlerFrame with fn js_box(self : WebGLNodesHandlerFrame) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for WebGLNodesHandlerFrame with fn js_unbox(v : @core.JsValue) -> WebGLNodesHandlerFrame {
  v.cast()
}
