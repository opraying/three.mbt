///|
/// Host image decoder hook: when a host registers a decoder, the
/// native decode entry falls back to it for non-PNG data (the
/// ImageIO-on-macOS path in the embedding app); without one, unknown
/// formats stay undecodable (sniff-only placeholders upstream).
#cfg(target = "native")
test "native_decode_rgba falls back to the registered host decoder" {
  let jpeg_magic : Array[Double] = [255.0, 216.0, 255.0, 224.0, 0.0, 16.0]
  // No decoder registered (or a previous test left one): unknown
  // magic must not decode as PNG. Register the fake host decoder:
  register_host_image_decoder(bytes => {
    if bytes.length() >= 2 &&
      bytes[0].to_int() == 0xFF &&
      bytes[1].to_int() == 0xD8 {
      Some((2, 1, [255.0, 0.0, 0.0, 255.0, 0.0, 255.0, 0.0, 255.0]))
    } else {
      None
    }
  })
  match native_decode_rgba(jpeg_magic) {
    Some((w, h, rgba)) => {
      assert_eq(w, 2)
      assert_eq(h, 1)
      assert_eq(rgba[0], 255.0)
      assert_eq(rgba[5], 255.0)
    }
    None => assert_true(false)
  }
  assert_true(
    native_decode_rgba([0.0, 1.0, 2.0, 3.0]) is None,
  )
}
