// Native/JS identity boxing for this package's structs.

///|
#cfg(target = "native")
let _fflateInflateState_box_store : Array[FflateInflateState] = []

///|
#cfg(target = "native")
impl @core.JsBox for FflateInflateState with fn js_box(self : FflateInflateState) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_fflateInflateState_box_store, self, "FflateInflateState")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for FflateInflateState with fn js_unbox(v : @core.JsValue) -> FflateInflateState {
  @core.jsbox_unwrap_value(_fflateInflateState_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for FflateInflateState with fn js_box(self : FflateInflateState) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for FflateInflateState with fn js_unbox(v : @core.JsValue) -> FflateInflateState {
  v.cast()
}

///|
#cfg(target = "native")
let _kTX2Level_box_store : Array[KTX2Level] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for KTX2Level with fn js_box(self : KTX2Level) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_kTX2Level_box_store, self, "KTX2Level")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for KTX2Level with fn js_unbox(v : @core.JsValue) -> KTX2Level {
  @core.jsbox_unwrap_value(_kTX2Level_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for KTX2Level with fn js_box(self : KTX2Level) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for KTX2Level with fn js_unbox(v : @core.JsValue) -> KTX2Level {
  v.cast()
}

///|
#cfg(target = "native")
let _kTX2BasicFormatSample_box_store : Array[KTX2BasicFormatSample] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for KTX2BasicFormatSample with fn js_box(self : KTX2BasicFormatSample) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_kTX2BasicFormatSample_box_store, self, "KTX2BasicFormatSample")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for KTX2BasicFormatSample with fn js_unbox(v : @core.JsValue) -> KTX2BasicFormatSample {
  @core.jsbox_unwrap_value(_kTX2BasicFormatSample_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for KTX2BasicFormatSample with fn js_box(self : KTX2BasicFormatSample) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for KTX2BasicFormatSample with fn js_unbox(v : @core.JsValue) -> KTX2BasicFormatSample {
  v.cast()
}

///|
#cfg(target = "native")
let _kTX2DataFormatDescriptorBasicFormat_box_store : Array[KTX2DataFormatDescriptorBasicFormat] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for KTX2DataFormatDescriptorBasicFormat with fn js_box(self : KTX2DataFormatDescriptorBasicFormat) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_kTX2DataFormatDescriptorBasicFormat_box_store, self, "KTX2DataFormatDescriptorBasicFormat")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for KTX2DataFormatDescriptorBasicFormat with fn js_unbox(v : @core.JsValue) -> KTX2DataFormatDescriptorBasicFormat {
  @core.jsbox_unwrap_value(_kTX2DataFormatDescriptorBasicFormat_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for KTX2DataFormatDescriptorBasicFormat with fn js_box(self : KTX2DataFormatDescriptorBasicFormat) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for KTX2DataFormatDescriptorBasicFormat with fn js_unbox(v : @core.JsValue) -> KTX2DataFormatDescriptorBasicFormat {
  v.cast()
}

///|
#cfg(target = "native")
let _kTX2KeyValue_box_store : Array[KTX2KeyValue] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for KTX2KeyValue with fn js_box(self : KTX2KeyValue) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_kTX2KeyValue_box_store, self, "KTX2KeyValue")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for KTX2KeyValue with fn js_unbox(v : @core.JsValue) -> KTX2KeyValue {
  @core.jsbox_unwrap_value(_kTX2KeyValue_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for KTX2KeyValue with fn js_box(self : KTX2KeyValue) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for KTX2KeyValue with fn js_unbox(v : @core.JsValue) -> KTX2KeyValue {
  v.cast()
}

///|
#cfg(target = "native")
let _kTX2BasisLZImageDesc_box_store : Array[KTX2BasisLZImageDesc] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for KTX2BasisLZImageDesc with fn js_box(self : KTX2BasisLZImageDesc) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_kTX2BasisLZImageDesc_box_store, self, "KTX2BasisLZImageDesc")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for KTX2BasisLZImageDesc with fn js_unbox(v : @core.JsValue) -> KTX2BasisLZImageDesc {
  @core.jsbox_unwrap_value(_kTX2BasisLZImageDesc_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for KTX2BasisLZImageDesc with fn js_box(self : KTX2BasisLZImageDesc) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for KTX2BasisLZImageDesc with fn js_unbox(v : @core.JsValue) -> KTX2BasisLZImageDesc {
  v.cast()
}

///|
#cfg(target = "native")
let _kTX2GlobalDataBasisLZ_box_store : Array[KTX2GlobalDataBasisLZ] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for KTX2GlobalDataBasisLZ with fn js_box(self : KTX2GlobalDataBasisLZ) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_kTX2GlobalDataBasisLZ_box_store, self, "KTX2GlobalDataBasisLZ")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for KTX2GlobalDataBasisLZ with fn js_unbox(v : @core.JsValue) -> KTX2GlobalDataBasisLZ {
  @core.jsbox_unwrap_value(_kTX2GlobalDataBasisLZ_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for KTX2GlobalDataBasisLZ with fn js_box(self : KTX2GlobalDataBasisLZ) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for KTX2GlobalDataBasisLZ with fn js_unbox(v : @core.JsValue) -> KTX2GlobalDataBasisLZ {
  v.cast()
}

///|
#cfg(target = "native")
let _kTX2Container_box_store : Array[KTX2Container] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for KTX2Container with fn js_box(self : KTX2Container) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_kTX2Container_box_store, self, "KTX2Container")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for KTX2Container with fn js_unbox(v : @core.JsValue) -> KTX2Container {
  @core.jsbox_unwrap_value(_kTX2Container_box_store, v)
}

///|
#cfg(target = "js")
pub impl @core.JsBox for KTX2Container with fn js_box(self : KTX2Container) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for KTX2Container with fn js_unbox(v : @core.JsValue) -> KTX2Container {
  v.cast()
}

///|
#cfg(target = "native")
let _ktxParseBufferReader_box_store : Array[KtxParseBufferReader] = []

///|
#cfg(target = "native")
impl @core.JsBox for KtxParseBufferReader with fn js_box(self : KtxParseBufferReader) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_ktxParseBufferReader_box_store, self, "KtxParseBufferReader")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for KtxParseBufferReader with fn js_unbox(v : @core.JsValue) -> KtxParseBufferReader {
  @core.jsbox_unwrap_value(_ktxParseBufferReader_box_store, v)
}

///|
#cfg(target = "js")
impl @core.JsBox for KtxParseBufferReader with fn js_box(self : KtxParseBufferReader) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for KtxParseBufferReader with fn js_unbox(v : @core.JsValue) -> KtxParseBufferReader {
  v.cast()
}

///|
#cfg(target = "native")
impl @core.JsBox for KtxParseDataView with fn js_box(self : KtxParseDataView) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
impl @core.JsUnbox for KtxParseDataView with fn js_unbox(v : @core.JsValue) -> KtxParseDataView {
  { handle: v, }
}

///|
#cfg(target = "js")
impl @core.JsBox for KtxParseDataView with fn js_box(self : KtxParseDataView) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for KtxParseDataView with fn js_unbox(v : @core.JsValue) -> KtxParseDataView {
  v.cast()
}

///|
#cfg(target = "native")
pub impl @core.JsBox for ZSTDDecoder with fn js_box(self : ZSTDDecoder) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for ZSTDDecoder with fn js_unbox(v : @core.JsValue) -> ZSTDDecoder {
  { handle: v, }
}

///|
#cfg(target = "js")
pub impl @core.JsBox for ZSTDDecoder with fn js_box(self : ZSTDDecoder) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for ZSTDDecoder with fn js_unbox(v : @core.JsValue) -> ZSTDDecoder {
  v.cast()
}
