// Native-target smoke tests for the EXR loader twins. The fixture is a
// hand-built minimal uncompressed EXR: magic 20000630, version 2, one
// scanline block (NO_COMPRESSION), channels B/G/R as half floats, 2x1.
// Scanline payload is planar in channel-list order:
//   B = [0.25, 0.0], G = [0.5, -1.0], R = [1.0, 2.0]
// (generated with python `struct`, half floats via `<e`).

///|
#cfg(target = "native")
fn exr_native_buffer(bytes : Array[Int32]) -> @core.JsValue {
  @core.JsValue::of(@core.TypedArray::uint8(bytes).buffer())
}

///|
#cfg(target = "native")
let exr_native_tiny : Array[Int32] = [
  118, 47, 49, 1, 2, 0, 0, 0, 99, 104, 97, 110, 110, 101, 108, 115, 0, 99, 104, 108,
  105, 115, 116, 0, 55, 0, 0, 0, 66, 0, 1, 0, 0, 0, 0, 0, 0, 0, 1, 0,
  0, 0, 1, 0, 0, 0, 71, 0, 1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0,
  1, 0, 0, 0, 82, 0, 1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0,
  0, 0, 0, 99, 111, 109, 112, 114, 101, 115, 115, 105, 111, 110, 0, 99, 111, 109, 112, 114,
  101, 115, 115, 105, 111, 110, 0, 1, 0, 0, 0, 0, 100, 97, 116, 97, 87, 105, 110, 100,
  111, 119, 0, 98, 111, 120, 50, 105, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
  0, 1, 0, 0, 0, 0, 0, 0, 0, 100, 105, 115, 112, 108, 97, 121, 87, 105, 110, 100,
  111, 119, 0, 98, 111, 120, 50, 105, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
  0, 1, 0, 0, 0, 0, 0, 0, 0, 108, 105, 110, 101, 79, 114, 100, 101, 114, 0, 108,
  105, 110, 101, 79, 114, 100, 101, 114, 0, 1, 0, 0, 0, 0, 112, 105, 120, 101, 108, 65,
  115, 112, 101, 99, 116, 0, 102, 108, 111, 97, 116, 0, 4, 0, 0, 0, 0, 0, 128, 63,
  0, 249, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 52, 0,
  0, 0, 56, 0, 188, 0, 60, 0, 64,
]

///|
#cfg(target = "native")
test "native EXRLoader parses uncompressed EXR as half floats" {
  let half = EXRLoader::new().parse(exr_native_buffer(exr_native_tiny))
  assert_eq(half.width, Some(2))
  assert_eq(half.height, Some(1))
  assert_eq(half.format, Some(@core.RGBAFormat))
  assert_eq(half.type_, Some(@core.HalfFloatType))
  assert_eq(half.flip_y, Some(false))
  assert_eq(half.data.unwrap().type_name(), "Uint16Array")
  // RGBA half bits: (1.0, 0.5, 0.25, fill-alpha 1.0), (2.0, -1.0, 0.0, 1.0).
  assert_eq(half.data.unwrap().to_array(), [
    15360.0, 14336.0, 13312.0, 15360.0, 16384.0, 48128.0, 0.0, 15360.0,
  ])
  let header = half.extra.unwrap().get("header")
  assert_eq(header.get("compression").cast(), "NO_COMPRESSION")
  let x_max : Int32 = header.get("dataWindow").get("xMax").cast()
  assert_eq(x_max, 1)
}

///|
#cfg(target = "native")
test "native EXRLoader converts half floats to float RG" {
  let rg = EXRLoader::new()
    .set_data_type(@core.FloatType)
    .set_output_format(@core.RGFormat)
    .parse(exr_native_buffer(exr_native_tiny))
  assert_eq(rg.width, Some(2))
  assert_eq(rg.height, Some(1))
  assert_eq(rg.format, Some(@core.RGFormat))
  assert_eq(rg.type_, Some(@core.FloatType))
  assert_eq(rg.data.unwrap().type_name(), "Float32Array")
  assert_eq(rg.data.unwrap().to_array(), [1.0, 0.5, 2.0, -1.0])
}

///|
// The throw twins abort like the HDR twin (`hdr_throw_error`), which native
// `try` cannot catch, so upstream's error cases stay JS-only (see
// `exr_loader_wbtest.mbt`). This test instead exercises the DataView twins
// the NONE path does not reach: writes aliasing the underlying buffer,
// float32/int64 reads, and big-endian access.
#cfg(target = "native")
test "native ExrDataView twins round-trip over the shared buffer" {
  let backing = @core.TypedArray::uint8(16)
  let view = ExrDataView::of_buffer(backing.buffer())
  view.set_float32(0, 1.5, true)
  assert_eq(view.get_float32(0, true), 1.5)
  assert_eq(
    @core.TypedArray::view_by_name("Float32Array", backing.buffer()).get(0),
    1.5,
  )
  view.set_uint16(4, 4660.0, true)
  assert_eq(view.get_uint16(4, true), 4660)
  assert_eq(backing.get(4), 0x34)
  assert_eq(backing.get(5), 0x12)
  view.set_uint32(8, 4000000000.0, false)
  assert_eq(view.get_uint32(8, false), 4000000000.0)
  assert_eq(backing.get(8), 238)
  assert_eq(view.get_int32(4, true), 4660)
  for i in 0..<8 {
    backing.set(i, 255)
  }
  backing.set(0, 254)
  assert_eq(view.get_big_int64_number(0, true), -2.0)
  assert_eq(view.get_int8(1), -1)
}
