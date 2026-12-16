// Native-target smoke tests for the HDR/RGBE loader twins: flat and
// run-length encoded scanlines decode to the same float/half values
// as upstream (scale = 2^(e-128)/255 per RGBE pixel).

///|
#cfg(target="native")
fn hdr_native_ascii(s : String) -> Array[Int32] {
  let out : Array[Int32] = []
  let cs : Array[Char] = s.iter().collect()
  for c in cs {
    out.push(c.to_int())
  }
  out
}

///|
#cfg(target="native")
fn hdr_native_concat(a : Array[Int32], b : Array[Int32]) -> Array[Int32] {
  let out : Array[Int32] = []
  for v in a {
    out.push(v)
  }
  for v in b {
    out.push(v)
  }
  out
}

///|
#cfg(target="native")
fn hdr_native_buffer(bytes : Array[Int32]) -> @core.JsValue {
  @core.JsValue::of(@core.TypedArray::uint8(bytes).buffer())
}

///|
#cfg(target="native")
fn hdr_native_f32(x : Double) -> Double {
  Float::from_double(x).to_double()
}

///|
#cfg(target="native")
test "native HDRLoader parses flat RGBE" {
  let header = "#?RADIANCE\nEXPOSURE=1.5\nGAMMA=2.2\nFORMAT=32-bit_rle_rgbe\n\n" +
    "-Y 2 +X 4\n"
  let pixels : Array[Int32] = [
    255, 0, 128, 128, 0, 255, 0, 129, 128, 64, 32, 127, 10, 20, 30, 128, 1, 2, 3,
    130, 200, 100, 50, 126, 0, 0, 0, 136, 90, 80, 70, 128,
  ]
  let bytes = hdr_native_concat(hdr_native_ascii(header), pixels)
  let float = @loaders.HDRLoader::new()
    .set_data_type(@core.FloatType)
    .parse(hdr_native_buffer(bytes))
  assert_eq(float.width, Some(4))
  assert_eq(float.height, Some(2))
  assert_eq(float.type_, Some(@core.FloatType))
  assert_eq(float.flip_y, Some(true))
  assert_eq(float.data.unwrap().to_array(), [
    hdr_native_f32(255.0 / 255.0),
    hdr_native_f32(0.0),
    hdr_native_f32(128.0 / 255.0),
    1.0,
    hdr_native_f32(0.0),
    hdr_native_f32(255.0 * 2.0 / 255.0),
    hdr_native_f32(0.0),
    1.0,
    hdr_native_f32(128.0 * 0.5 / 255.0),
    hdr_native_f32(64.0 * 0.5 / 255.0),
    hdr_native_f32(32.0 * 0.5 / 255.0),
    1.0,
    hdr_native_f32(10.0 / 255.0),
    hdr_native_f32(20.0 / 255.0),
    hdr_native_f32(30.0 / 255.0),
    1.0,
    hdr_native_f32(1.0 * 4.0 / 255.0),
    hdr_native_f32(2.0 * 4.0 / 255.0),
    hdr_native_f32(3.0 * 4.0 / 255.0),
    1.0,
    hdr_native_f32(200.0 * 0.25 / 255.0),
    hdr_native_f32(100.0 * 0.25 / 255.0),
    hdr_native_f32(50.0 * 0.25 / 255.0),
    1.0,
    hdr_native_f32(0.0),
    hdr_native_f32(0.0),
    hdr_native_f32(0.0),
    1.0,
    hdr_native_f32(90.0 / 255.0),
    hdr_native_f32(80.0 / 255.0),
    hdr_native_f32(70.0 / 255.0),
    1.0,
  ])
  let extra = float.extra.unwrap()
  assert_eq(extra.get("gamma").cast(), 2.2)
  assert_eq(extra.get("exposure").cast(), 1.5)
  assert_eq(extra.get("header").cast(), header)
  let half = @loaders.HDRLoader::new().parse(hdr_native_buffer(bytes))
  assert_eq(half.type_, Some(@core.HalfFloatType))
  assert_eq(half.data.unwrap().length(), 32)
  assert_eq(half.data.unwrap().get(0), 15360.0)
  assert_eq(half.data.unwrap().get(2), @core.to_half_float(128.0 / 255.0))
  assert_eq(half.data.unwrap().get(3), 15360.0)
}

///|
#cfg(target="native")
test "native HDRLoader decodes run-length scanlines" {
  let header = "#?RGBE\nFORMAT=32-bit_rle_rgbe\n\n-Y 1 +X 8\n"
  // One RLE scanline: red run of 8x50, green literal 1,2,3,4 then run
  // of 4x9, blue literal 0..7, exponent run of 8x130 (scale 4/255).
  let scanline : Array[Int32] = [
    2, 2, 0, 8, 136, 50, 4, 1, 2, 3, 4, 132, 9, 8, 0, 1, 2, 3, 4, 5, 6, 7, 136, 130,
  ]
  let bytes = hdr_native_concat(hdr_native_ascii(header), scanline)
  let float = @loaders.HDRLoader::new()
    .set_data_type(@core.FloatType)
    .parse(hdr_native_buffer(bytes))
  assert_eq(float.width, Some(8))
  assert_eq(float.height, Some(1))
  assert_eq(float.data.unwrap().to_array(), [
    hdr_native_f32(50.0 * 4.0 / 255.0),
    hdr_native_f32(1.0 * 4.0 / 255.0),
    hdr_native_f32(0.0),
    1.0,
    hdr_native_f32(50.0 * 4.0 / 255.0),
    hdr_native_f32(2.0 * 4.0 / 255.0),
    hdr_native_f32(1.0 * 4.0 / 255.0),
    1.0,
    hdr_native_f32(50.0 * 4.0 / 255.0),
    hdr_native_f32(3.0 * 4.0 / 255.0),
    hdr_native_f32(2.0 * 4.0 / 255.0),
    1.0,
    hdr_native_f32(50.0 * 4.0 / 255.0),
    hdr_native_f32(4.0 * 4.0 / 255.0),
    hdr_native_f32(3.0 * 4.0 / 255.0),
    1.0,
    hdr_native_f32(50.0 * 4.0 / 255.0),
    hdr_native_f32(9.0 * 4.0 / 255.0),
    hdr_native_f32(4.0 * 4.0 / 255.0),
    1.0,
    hdr_native_f32(50.0 * 4.0 / 255.0),
    hdr_native_f32(9.0 * 4.0 / 255.0),
    hdr_native_f32(5.0 * 4.0 / 255.0),
    1.0,
    hdr_native_f32(50.0 * 4.0 / 255.0),
    hdr_native_f32(9.0 * 4.0 / 255.0),
    hdr_native_f32(6.0 * 4.0 / 255.0),
    1.0,
    hdr_native_f32(50.0 * 4.0 / 255.0),
    hdr_native_f32(9.0 * 4.0 / 255.0),
    hdr_native_f32(7.0 * 4.0 / 255.0),
    1.0,
  ])
}
