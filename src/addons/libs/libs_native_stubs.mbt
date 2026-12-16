// Native-target aborting twins for JS externs in this package.

///|
#cfg(target = "native")
fn fflate_throw_error( message : @core.JsValue, code : Int32, ) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn fflate_test_try(f : () -> Unit) -> String {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn fflate_test_text(a : @core.TypedArray) -> String {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn ktx_parse_data_view( t : @core.TypedArray, byte_offset : Double, byte_length : Double, ) -> KtxParseDataView {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn ktx_parse_get_uint8(dv : KtxParseDataView, o : Int32) -> Int32 {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn ktx_parse_get_uint16( dv : KtxParseDataView, o : Int32, le : Bool, ) -> Int32 {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn ktx_parse_get_uint32_number( dv : KtxParseDataView, o : Int32, le : Bool, ) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn ktx_parse_get_int32( dv : KtxParseDataView, o : Int32, le : Bool, ) -> Int32 {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn ktx_parse_view_bytes( dv : KtxParseDataView, offset : Int32, length : Int32, ) -> @core.TypedArray {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn ktx_parse_sub_bytes( t : @core.TypedArray, offset : Double, length : Double, ) -> @core.TypedArray {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn ktx_parse_double_to_int(x : Double) -> Int32 {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn ktx_parse_si(t : @core.TypedArray) -> String {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn ktx_parse_is_ktx_key(key : String) -> Bool {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn ktx_parse_strip_nul(t : String) -> String {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn ktx_parse_throw_error(message : String) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn zstd_evaluate_module() -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn zstd_new(cls : @core.JsValue) -> ZSTDDecoder {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn zstd_init(decoder : ZSTDDecoder) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn zstd_decode( decoder : ZSTDDecoder, array : @core.TypedArray, uncompressed_size : Double, ) -> @core.TypedArray {
  abort("three: this JS-interop helper has no native twin yet")
}
