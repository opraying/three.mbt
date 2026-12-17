// Native-target smoke tests for the KTX2Loader path short of Basis
// transcoding: container parse (in `@libs`), uncompressed level
// bytes, and ZSTD-supercompressed level decode end-to-end through
// `KTX2Loader::parse`. Fixtures are hand-built below: a 2x2 RGBA8
// (`VK_FORMAT_R8G8B8A8_SRGB`) texture whose level-0 pixels are
//   (255,0,0,255) (0,255,0,128) (0,0,255,64) (1,2,3,4)
// The zstd frame was produced with the system `zstd` CLI (v1.6.0)
// from those 16 bytes during development and is embedded verbatim.

///|
#cfg(target = "native")
let ktx2_test_pixels : Array[Int32] = [
  255, 0, 0, 255, 0, 255, 0, 128, 0, 0, 255, 64, 1, 2, 3, 4,
]

///|
#cfg(target = "native")
let ktx2_test_zstd_frame : Array[Int32] = [
  40, 181, 47, 253, 36, 16, 129, 0, 0, 255, 0, 0, 255, 0, 255, 0, 128, 0, 0,
  255, 64, 1, 2, 3, 4, 225, 229, 169, 35,
]

///|
#cfg(target = "native")
fn ktx2_test_push_u32(bytes : Array[Int32], v : Int32) -> Unit {
  bytes.push(v & 255)
  bytes.push((v >> 8) & 255)
  bytes.push((v >> 16) & 255)
  bytes.push((v >> 24) & 255)
}

///|
#cfg(target = "native")
fn ktx2_test_push_u64(bytes : Array[Int32], v : Int32) -> Unit {
  ktx2_test_push_u32(bytes, v)
  ktx2_test_push_u32(bytes, 0)
}

///|
#cfg(target = "native")
fn ktx2_test_push_u16(bytes : Array[Int32], v : Int32) -> Unit {
  bytes.push(v & 255)
  bytes.push((v >> 8) & 255)
}

///|
/// Minimal KTX2 file: identifier, 17-word header, one level-index
/// entry, a 4-sample RGBSDA DFD (BT709 primaries, sRGB transfer),
/// one `ktxTest` key/value entry, then the level bytes. Layout
/// offsets are fixed: header ends at 80, level index is 24 bytes,
/// DFD at 104 (92 bytes), KV at 196 (16 bytes), level at 212.
#cfg(target = "native")
fn ktx2_test_build(
  level_data : Array[Int32],
  scheme : Int32,
  uncompressed_len : Int32,
) -> Array[Int32] {
  let bytes : Array[Int32] = []
  for b in [171, 75, 84, 88, 32, 50, 48, 187, 13, 10, 26, 10] {
    bytes.push(b)
  }
  ktx2_test_push_u32(bytes, 43)
  ktx2_test_push_u32(bytes, 1)
  ktx2_test_push_u32(bytes, 2)
  ktx2_test_push_u32(bytes, 2)
  ktx2_test_push_u32(bytes, 0)
  ktx2_test_push_u32(bytes, 0)
  ktx2_test_push_u32(bytes, 1)
  ktx2_test_push_u32(bytes, 1)
  ktx2_test_push_u32(bytes, scheme)
  ktx2_test_push_u32(bytes, 104)
  ktx2_test_push_u32(bytes, 92)
  ktx2_test_push_u32(bytes, 196)
  ktx2_test_push_u32(bytes, 16)
  ktx2_test_push_u64(bytes, 0)
  ktx2_test_push_u64(bytes, 0)
  ktx2_test_push_u64(bytes, 212)
  ktx2_test_push_u64(bytes, level_data.length())
  ktx2_test_push_u64(bytes, uncompressed_len)
  ktx2_test_push_u32(bytes, 92)
  ktx2_test_push_u16(bytes, 0)
  ktx2_test_push_u16(bytes, 0)
  ktx2_test_push_u16(bytes, 2)
  ktx2_test_push_u16(bytes, 88)
  bytes.push(0)
  bytes.push(1)
  bytes.push(2)
  bytes.push(0)
  for b in [0, 0, 0, 0] {
    bytes.push(b)
  }
  for b in [4, 0, 0, 0, 0, 0, 0, 0] {
    bytes.push(b)
  }
  for channel in 0..<4 {
    ktx2_test_push_u16(bytes, channel * 8)
    bytes.push(7)
    bytes.push(if channel == 3 { 15 } else { channel })
    for _pos in 0..<4 {
      bytes.push(0)
    }
    ktx2_test_push_u32(bytes, 0)
    ktx2_test_push_u32(bytes, 255)
  }
  ktx2_test_push_u32(bytes, 11)
  for b in [107, 116, 120, 84, 101, 115, 116, 0, 104, 105, 0, 0] {
    bytes.push(b)
  }
  for b in level_data {
    bytes.push(b)
  }
  bytes
}

///|
#cfg(target = "native")
fn ktx2_test_buffer(bytes : Array[Int32]) -> @core.JsValue {
  @core.JsValue::of(@core.TypedArray::uint8(bytes).buffer())
}

///|
#cfg(target = "native")
fn ktx2_test_assert_container(
  container : @libs.KTX2Container,
  scheme : Int32,
  level_len : Int32,
) -> Unit raise {
  assert_eq(container.vk_format, @libs.VK_FORMAT_R8G8B8A8_SRGB)
  assert_eq(container.pixel_width, 2)
  assert_eq(container.pixel_height, 2)
  assert_eq(container.pixel_depth, 0)
  assert_eq(container.face_count, 1)
  assert_eq(container.level_count, 1)
  assert_eq(container.supercompression_scheme, scheme)
  assert_eq(container.levels.length(), 1)
  assert_eq(container.levels[0].level_data.byte_length(), level_len)
  assert_eq(container.levels[0].level_data.type_name(), "Uint8Array")
  assert_eq(container.levels[0].uncompressed_byte_length, 16.0)
  let dfd = container.data_format_descriptor[0]
  assert_eq(dfd.color_model, 0)
  assert_eq(dfd.color_primaries, @libs.KHR_DF_PRIMARIES_BT709)
  assert_eq(dfd.transfer_function, @libs.KHR_DF_TRANSFER_SRGB)
  assert_eq(dfd.samples.length(), 4)
  assert_eq(dfd.samples[3].channel_type, 15)
  assert_eq(dfd.samples[3].sample_upper, 255.0)
  match container.key_value.get("ktxTest") {
    Some(@libs.KTX2KeyValue::Text(value)) => assert_eq(value, "hi")
    _ => assert_eq(true, false)
  }
  assert_eq(container.global_data is None, true)
}

///|
#cfg(target = "native")
fn ktx2_test_assert_texture(texture : @core.Texture) -> Unit raise {
  assert_eq(texture.format, @core.RGBAFormat)
  assert_eq(texture.type_, @core.UnsignedByteType)
  assert_eq(texture.color_space, @core.SRGBColorSpace)
  assert_eq(texture.width(), 2.0)
  assert_eq(texture.height(), 2.0)
  assert_eq(texture.version, 1)
  assert_eq(texture.mipmaps.length(), 1)
  match texture.image() {
    @core.TextureImage::DataImage(image) => {
      assert_eq(image.width, 2)
      assert_eq(image.height, 2)
      let data = image.data.unwrap()
      assert_eq(data.type_name(), "Uint8Array")
      assert_eq(
        data.to_array(),
        [
          255.0, 0.0, 0.0, 255.0, 0.0, 255.0, 0.0, 128.0, 0.0, 0.0, 255.0,
          64.0, 1.0, 2.0, 3.0, 4.0,
        ],
      )
    }
    _ => assert_eq(true, false)
  }
}

///|
/// `KTX2Loader::parse` with a config that needs no transcoder
/// detection; the native promise model settles synchronously.
#cfg(target = "native")
fn ktx2_test_parse(
  bytes : Array[Int32],
) -> (@core.Texture?, @core.JsValue?) {
  let loader = KTX2Loader::new()
  loader.worker_config = Some({
    astc_supported: false,
    astc_hdr_supported: false,
    etc1_supported: false,
    etc2_supported: false,
    dxt_supported: false,
    bptc_supported: false,
    pvrtc_supported: false,
  })
  let loaded : Ref[@core.Texture?] = Ref(None)
  let failed : Ref[@core.JsValue?] = Ref(None)
  loader.parse(
    ktx2_test_buffer(bytes),
    Some(fn(texture : @core.Texture) { loaded.val = Some(texture) }),
    Some(fn(error : @core.JsValue) { failed.val = Some(error) }),
  )
  (loaded.val, failed.val)
}

///|
#cfg(target = "native")
test "native KTX2Loader parses uncompressed RGBA8" {
  let bytes = ktx2_test_build(
    ktx2_test_pixels,
    @libs.KHR_SUPERCOMPRESSION_NONE,
    16,
  )
  let container = @libs.read(
    ktx2_new_uint8_array(ktx2_test_buffer(bytes)),
  )
  ktx2_test_assert_container(
    container,
    @libs.KHR_SUPERCOMPRESSION_NONE,
    16,
  )
  assert_eq(
    container.levels[0].level_data.to_array(),
    ktx2_test_pixels.map(b => b.to_double()),
  )
  let (texture, error) = ktx2_test_parse(bytes)
  assert_eq(error is None, true)
  ktx2_test_assert_texture(texture.unwrap())
}

///|
#cfg(target = "native")
test "native KTX2Loader parses zstd-supercompressed RGBA8" {
  let bytes = ktx2_test_build(
    ktx2_test_zstd_frame,
    @libs.KHR_SUPERCOMPRESSION_ZSTD,
    16,
  )
  let container = @libs.read(
    ktx2_new_uint8_array(ktx2_test_buffer(bytes)),
  )
  ktx2_test_assert_container(
    container,
    @libs.KHR_SUPERCOMPRESSION_ZSTD,
    ktx2_test_zstd_frame.length(),
  )
  let (texture, error) = ktx2_test_parse(bytes)
  assert_eq(error is None, true)
  ktx2_test_assert_texture(texture.unwrap())
}
