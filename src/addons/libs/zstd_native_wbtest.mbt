// Native-target tests for the `ZSTDDecoder` twins in
// `zstd_native_decode.mbt`. Fixtures were produced with the system
// `zstd` CLI (v1.6.0, default level) from the 1024-byte patterned
// payload `byte[i] = (i * 7 + 13) % 256` asserted below; the second
// frame was encoded with `--no-content-size`.

///|
#cfg(target = "native")
let zstd_test_frame : Array[Int32] = [
    40, 181, 47, 253, 100, 0, 3, 85, 8, 0, 4, 16, 13, 20, 27, 34,
    41, 48, 55, 62, 69, 76, 83, 90, 97, 104, 111, 118, 125, 132, 139, 146,
    153, 160, 167, 174, 181, 188, 195, 202, 209, 216, 223, 230, 237, 244, 251, 2,
    9, 16, 23, 30, 37, 44, 51, 58, 65, 72, 79, 86, 93, 100, 107, 114,
    121, 128, 135, 142, 149, 156, 163, 170, 177, 184, 191, 198, 205, 212, 219, 226,
    233, 240, 247, 254, 5, 12, 19, 26, 33, 40, 47, 54, 61, 68, 75, 82,
    89, 96, 103, 110, 117, 124, 131, 138, 145, 152, 159, 166, 173, 180, 187, 194,
    201, 208, 215, 222, 229, 236, 243, 250, 1, 8, 15, 22, 29, 36, 43, 50,
    57, 64, 71, 78, 85, 92, 99, 106, 113, 120, 127, 134, 141, 148, 155, 162,
    169, 176, 183, 190, 197, 204, 211, 218, 225, 232, 239, 246, 253, 4, 11, 18,
    25, 32, 39, 46, 53, 60, 67, 74, 81, 88, 95, 102, 109, 116, 123, 130,
    137, 144, 151, 158, 165, 172, 179, 186, 193, 200, 207, 214, 221, 228, 235, 242,
    249, 0, 7, 14, 21, 28, 35, 42, 49, 56, 63, 70, 77, 84, 91, 98,
    105, 112, 119, 126, 133, 140, 147, 154, 161, 168, 175, 182, 189, 196, 203, 210,
    217, 224, 231, 238, 245, 252, 3, 10, 17, 24, 31, 38, 45, 52, 59, 66,
    73, 80, 87, 94, 101, 108, 115, 122, 129, 136, 143, 150, 157, 164, 171, 178,
    185, 192, 199, 206, 213, 220, 227, 234, 241, 248, 255, 6, 1, 0, 0, 253,
    6, 170, 53, 5, 178, 72, 192, 113
  ]

///|
#cfg(target = "native")
let zstd_test_frame_no_size : Array[Int32] = [
    40, 181, 47, 253, 4, 0, 85, 8, 0, 4, 16, 13, 20, 27, 34, 41,
    48, 55, 62, 69, 76, 83, 90, 97, 104, 111, 118, 125, 132, 139, 146, 153,
    160, 167, 174, 181, 188, 195, 202, 209, 216, 223, 230, 237, 244, 251, 2, 9,
    16, 23, 30, 37, 44, 51, 58, 65, 72, 79, 86, 93, 100, 107, 114, 121,
    128, 135, 142, 149, 156, 163, 170, 177, 184, 191, 198, 205, 212, 219, 226, 233,
    240, 247, 254, 5, 12, 19, 26, 33, 40, 47, 54, 61, 68, 75, 82, 89,
    96, 103, 110, 117, 124, 131, 138, 145, 152, 159, 166, 173, 180, 187, 194, 201,
    208, 215, 222, 229, 236, 243, 250, 1, 8, 15, 22, 29, 36, 43, 50, 57,
    64, 71, 78, 85, 92, 99, 106, 113, 120, 127, 134, 141, 148, 155, 162, 169,
    176, 183, 190, 197, 204, 211, 218, 225, 232, 239, 246, 253, 4, 11, 18, 25,
    32, 39, 46, 53, 60, 67, 74, 81, 88, 95, 102, 109, 116, 123, 130, 137,
    144, 151, 158, 165, 172, 179, 186, 193, 200, 207, 214, 221, 228, 235, 242, 249,
    0, 7, 14, 21, 28, 35, 42, 49, 56, 63, 70, 77, 84, 91, 98, 105,
    112, 119, 126, 133, 140, 147, 154, 161, 168, 175, 182, 189, 196, 203, 210, 217,
    224, 231, 238, 245, 252, 3, 10, 17, 24, 31, 38, 45, 52, 59, 66, 73,
    80, 87, 94, 101, 108, 115, 122, 129, 136, 143, 150, 157, 164, 171, 178, 185,
    192, 199, 206, 213, 220, 227, 234, 241, 248, 255, 6, 1, 0, 0, 253, 6,
    170, 53, 5, 178, 72, 192, 113
  ]

///|
#cfg(target = "native")
fn zstd_test_expected() -> Array[Double] {
  Array::makei(1024, i => ((i * 7 + 13) % 256).to_double())
}

///|
#cfg(target = "native")
test "zstd decode inflates frames" {
  let decoder = ZSTDDecoder::new()
  ignore(decoder.init())
  let expected = zstd_test_expected()
  let frame = @core.TypedArray::uint8(zstd_test_frame)
  // Content size in the header, no explicit size.
  let decoded = decoder.decode(frame)
  assert_eq(decoded.type_name(), "Uint8Array")
  assert_eq(decoded.to_array(), expected)
  // Explicit `uncompressed_size`, as `KTX2Loader` passes it.
  let decoded_sized = decoder.decode(frame, uncompressed_size=1024.0)
  assert_eq(decoded_sized.to_array(), expected)
  // No content size in the header: the buffer must grow to fit.
  let frameless = @core.TypedArray::uint8(zstd_test_frame_no_size)
  assert_eq(decoder.decode(frameless).to_array(), expected)
}

///|
// The public `decode` aborts on these failures with upstream's
// messages (an abort cannot be caught in-process on native, so the
// failure states are asserted on the checked core it delegates to:
// `zstd_decoder_initialized` gates the before-`init` abort, and
// `zstd_try_decompress` returning `None` gates the corrupt-input
// abort).
#cfg(target = "native")
test "zstd decode rejects corrupt input and uninitialized decoders" {
  let uninitialized = ZSTDDecoder::new()
  assert_eq(zstd_decoder_initialized(uninitialized), false)
  ignore(uninitialized.init())
  assert_eq(zstd_decoder_initialized(uninitialized), true)
  let corrupt = zstd_test_frame.copy()
  corrupt[0] = corrupt[0] ^ 255
  assert_eq(
    zstd_try_decompress(@core.TypedArray::uint8(corrupt), 0.0) is None,
    true,
  )
  let truncated = zstd_test_frame.copy()
  truncated.truncate(100)
  assert_eq(
    zstd_try_decompress(@core.TypedArray::uint8(truncated), 0.0) is None,
    true,
  )
  // A too-small explicit `uncompressed_size` fails rather than
  // truncating the output.
  let frame = @core.TypedArray::uint8(zstd_test_frame)
  assert_eq(zstd_try_decompress(frame, 12.0) is None, true)
}
