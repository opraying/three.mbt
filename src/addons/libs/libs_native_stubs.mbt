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

// The ktx-parse twins (`ktx_parse_data_view` etc.) live in
// `ktx_parse_native_decode.mbt`, over the native typed-array buffer.

// The ZSTDDecoder twins (`zstd_evaluate_module` / `zstd_new` /
// `zstd_init` / `zstd_decode`) live in `zstd_native_decode.mbt`,
// backed by the vendored `zstddeclib.c`.
