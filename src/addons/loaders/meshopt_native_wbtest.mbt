// Native-target tests for the meshopt decoder twins in
// `meshopt_native_decode.mbt`. Encoded fixtures were produced with the
// `meshoptimizer` Python package (upstream C encoder, vertex/index
// versions 0 and 1) from the expected outputs asserted below; filter
// expectations come from upstream's C `decode_filter_*` (there is no
// Python filter encoder, so raw component bytes were vertex-encoded and
// the expected post-filter bytes taken from the C decoders).

// Native byte-access helper only these tests use.

///|
#cfg(target="native")
fn meshopt_test_sync(
  count : Int32,
  stride : Int32,
  source : JsValue,
  mode : String,
  filter : String?,
) -> Array[Int32] {
  let filter_v = match filter {
    Some(f) => JsValue::StrV(f)
    None => JsValue::Undefined
  }
  gltf_native_buffer_bytes(
    gltf_meshopt_decode_sync(
      JsValue::Null,
      JsValue::NumV(count.to_double()),
      JsValue::NumV(stride.to_double()),
      source,
      JsValue::StrV(mode),
      filter_v,
    ),
  )
}

///|
#cfg(target="native")
fn meshopt_test_concat(a : Array[Int32], b : Array[Int32]) -> Array[Int32] {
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
fn meshopt_test_slice(
  a : Array[Int32],
  from : Int32,
  to : Int32,
) -> Array[Int32] {
  let out : Array[Int32] = []
  let mut i = from
  while i < to {
    out.push(a[i])
    i += 1
  }
  out
}

///|
#cfg(target="native")
fn meshopt_test_source(bytes : Array[Int32]) -> JsValue {
  gltf_native_buffer_value(bytes)
}

///|
#cfg(target="native")
fn meshopt_test_f32(bytes : Array[Int32], offs : Int32) -> Double {
  let bits = (bytes[offs] |
  (bytes[offs + 1] << 8) |
  (bytes[offs + 2] << 16) |
  (bytes[offs + 3] << 24)).reinterpret_as_uint()
  gltf_dv_float32_from_bits(bits)
}

///|
#cfg(target="native")
fn meshopt_test_f32s(bytes : Array[Int32]) -> Array[Double] {
  Array::makei(bytes.length() / 4, i => meshopt_test_f32(bytes, i * 4))
}

///|
#cfg(target="native")
fn meshopt_test_u32(bytes : Array[Int32], offs : Int32) -> Int64 {
  bytes[offs].to_int64() |
  (bytes[offs + 1].to_int64() << 8) |
  (bytes[offs + 2].to_int64() << 16) |
  (bytes[offs + 3].to_int64() << 24)
}

///|
#cfg(target="native")
fn meshopt_test_u16s(bytes : Array[Int32]) -> Array[Int64] {
  Array::makei(bytes.length() / 2, i => meshopt_read_u16(bytes, i * 2))
}

///|
#cfg(target="native")
fn meshopt_test_s16s(bytes : Array[Int32]) -> Array[Int64] {
  Array::makei(bytes.length() / 2, i => meshopt_read_s16(bytes, i * 2))
}

///|
#cfg(target="native")
fn meshopt_test_core(
  count : Int32,
  stride : Int32,
  source : Array[Int32],
  mode : String,
  filter : String?,
) -> Int32 {
  let filter_v = match filter {
    Some(f) => JsValue::StrV(f)
    None => JsValue::Undefined
  }
  let (_, code) = meshopt_decode_gltf(
    JsValue::NumV(count.to_double()),
    JsValue::NumV(stride.to_double()),
    meshopt_test_source(source),
    JsValue::StrV(mode),
    filter_v,
  )
  code
}

///|
#cfg(target="native")
test "meshopt vertex v1 quad" {
  let enc : Array[Int32] = [
    161, 250, 234, 170, 0, 0, 0, 255, 0, 127, 0, 126, 0, 0, 127, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0,
  ]
  let expected = [0.0, 0.0, 0.0, 1.0, 0.0, 0.0, 1.0, 1.0, 0.0, 0.0, 1.0, 0.0]
  let decoded = meshopt_test_sync(
    4,
    12,
    meshopt_test_source(enc),
    "ATTRIBUTES",
    None,
  )
  assert_eq(decoded.length(), 48)
  assert_eq(meshopt_test_f32s(decoded), expected)
  // A viewed (offset) typed-array source decodes identically.
  let padded = meshopt_test_concat(meshopt_test_concat([9, 9, 9], enc), [7])
  let view = gltf_uint8_view(meshopt_test_source(padded), 3, enc.length())
  let decoded_view = meshopt_test_sync(4, 12, view, "ATTRIBUTES", Some("NONE"))
  assert_eq(meshopt_test_f32s(decoded_view), expected)
  // The unknown-filter fallback matches upstream's table lookup (no filter).
  let decoded_unknown = meshopt_test_sync(
    4,
    12,
    meshopt_test_source(enc),
    "ATTRIBUTES",
    Some("BOGUS"),
  )
  assert_eq(meshopt_test_f32s(decoded_unknown), expected)
}

///|
#cfg(target="native")
test "meshopt vertex v0 quad" {
  let enc : Array[Int32] = [
    160, 0, 0, 1, 51, 0, 0, 0, 255, 255, 1, 51, 0, 0, 0, 126, 125, 0, 0, 1, 12, 0,
    0, 0, 255, 1, 12, 0, 0, 0, 126, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
  ]
  let decoded = meshopt_test_sync(
    4,
    12,
    meshopt_test_source(enc),
    "ATTRIBUTES",
    None,
  )
  assert_eq(meshopt_test_f32s(decoded), [
    0.0, 0.0, 0.0, 1.0, 0.0, 0.0, 1.0, 1.0, 0.0, 0.0, 1.0, 0.0,
  ])
}

///|
#cfg(target="native")
test "meshopt vertex v1 multi-group blocks" {
  let enc20 : Array[Int32] = [
    161, 58, 90, 58, 0, 0, 0, 128, 128, 64, 64, 64, 64, 32, 32, 32, 32, 32, 32, 32,
    32, 16, 16, 16, 1, 6, 0, 127, 1, 0, 200, 100, 255, 255, 255, 255, 255, 255, 2,
    0, 255, 5, 56, 23, 224, 95, 127, 126, 127, 126, 127, 129, 0, 0, 0, 0, 0, 0, 128,
    128, 64, 64, 64, 64, 32, 32, 32, 32, 32, 32, 32, 32, 16, 16, 16, 1, 6, 0, 126,
    1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1,
  ]
  let decoded20 = meshopt_test_sync(
    20,
    12,
    meshopt_test_source(enc20),
    "ATTRIBUTES",
    None,
  )
  assert_eq(meshopt_test_f32s(decoded20), [
    0.0, 0.0, 0.0, 1.0, 1.0, 0.5, 2.0, 4.0, 1.0, 3.0, 2.0, 1.5, 4.0, 2.0, 2.0, 5.0,
    4.0, 2.5, 6.0, 1.0, 3.0, 7.0, 0.0, 3.5, 8.0, 1.0, 4.0, 9.0, 4.0, 4.5, 10.0, 2.0,
    5.0, 11.0, 2.0, 5.5, 12.0, 4.0, 6.0, 13.0, 1.0, 6.5, 14.0, 0.0, 7.0, 15.0, 1.0,
    7.5, 16.0, 4.0, 8.0, 17.0, 2.0, 8.5, 18.0, 2.0, 9.0, 19.0, 4.0, 9.5,
  ])
  let enc18 : Array[Int32] = [
    161, 58, 58, 0, 0, 0, 128, 128, 64, 64, 64, 64, 32, 32, 32, 32, 32, 32, 32, 32,
    16, 1, 6, 0, 127, 1, 0, 255, 0, 128, 128, 64, 64, 64, 64, 32, 32, 32, 32, 32,
    32, 32, 32, 16, 1, 6, 0, 128, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 1, 1,
  ]
  let decoded18 = meshopt_test_sync(
    18,
    8,
    meshopt_test_source(enc18),
    "ATTRIBUTES",
    None,
  )
  let expected18 : Array[Double] = []
  for i in 0..<18 {
    expected18.push(i.to_double())
    expected18.push(-i.to_double())
  }
  assert_eq(meshopt_test_f32s(decoded18), expected18)
}

///|
#cfg(target="native")
test "meshopt vertex v1 multi-block stride4" {
  let enc : Array[Int32] = [
    161, 26, 170, 58, 175, 170, 3, 51, 51, 51, 51, 51, 51, 51, 51, 51, 51, 51, 51,
    51, 51, 51, 51, 51, 51, 51, 51, 51, 51, 51, 51, 51, 51, 51, 55, 119, 119, 119,
    119, 119, 119, 119, 119, 119, 119, 119, 119, 119, 119, 119, 127, 255, 255, 255,
    15, 15, 15, 15, 15, 15, 15, 15, 15, 15, 15, 15, 15, 15, 15, 15, 31, 31, 31, 31,
    31, 31, 31, 255, 248, 31, 63, 63, 63, 63, 127, 127, 255, 128, 128, 64, 64, 64,
    64, 32, 32, 32, 32, 32, 32, 32, 32, 16, 16, 16, 16, 16, 16, 16, 16, 16, 16, 16,
    16, 16, 16, 16, 16, 8, 8, 8, 8, 8, 8, 8, 136, 136, 136, 136, 136, 136, 136, 136,
    136, 136, 136, 136, 132, 68, 68, 68, 68, 68, 68, 68, 68, 68, 68, 68, 68, 68,
    68, 68, 68, 68, 68, 68, 68, 68, 68, 68, 68, 68, 68, 68, 68, 68, 68, 68, 66, 34,
    34, 34, 0, 64, 0, 0, 0, 7, 131, 125, 1, 186, 2, 2, 2, 2, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 240, 193, 1,
  ]
  let decoded = meshopt_test_sync(
    260,
    4,
    meshopt_test_source(enc),
    "ATTRIBUTES",
    None,
  )
  assert_eq(decoded.length(), 1040)
  let values = meshopt_test_f32s(decoded)
  for i in 0..<260 {
    assert_eq(values[i], i.to_double() * 0.25 - 30.0)
  }
}

///|
#cfg(target="native")
test "meshopt index triangles v0 and v1" {
  let quad1 : Array[Int32] = [
    225, 240, 0, 0, 118, 135, 86, 103, 120, 169, 134, 101, 137, 104, 152, 1, 105,
    0, 0,
  ]
  let quad0 : Array[Int32] = [
    224, 240, 0, 0, 118, 135, 86, 103, 120, 169, 134, 101, 137, 104, 152, 1, 105,
    0, 0,
  ]
  let tri1 : Array[Int32] = [
    225, 240, 16, 0, 16, 0, 16, 0, 16, 0, 16, 0, 118, 135, 86, 103, 120, 169, 134,
    101, 137, 104, 152, 1, 105, 0, 0,
  ]
  let tri0 : Array[Int32] = [
    224, 240, 16, 0, 16, 0, 16, 0, 16, 0, 16, 0, 118, 135, 86, 103, 120, 169, 134,
    101, 137, 104, 152, 1, 105, 0, 0,
  ]
  for
    (enc, count, expected) in [
      (quad1, 6, [0L, 1L, 2L, 0L, 2L, 3L]),
      (quad0, 6, [0L, 1L, 2L, 0L, 2L, 3L]),
      (
        tri1,
        30,
        [
          0L, 1L, 2L, 2L, 1L, 3L, 2L, 3L, 4L, 4L, 3L, 5L, 4L, 5L, 6L, 6L, 5L, 7L,
          6L, 7L, 8L, 8L, 7L, 9L, 8L, 9L, 10L, 10L, 9L, 11L,
        ],
      ),
      (
        tri0,
        30,
        [
          0L, 1L, 2L, 2L, 1L, 3L, 2L, 3L, 4L, 4L, 3L, 5L, 4L, 5L, 6L, 6L, 5L, 7L,
          6L, 7L, 8L, 8L, 7L, 9L, 8L, 9L, 10L, 10L, 9L, 11L,
        ],
      ),
    ] {
    let dec16 = meshopt_test_sync(
      count,
      2,
      meshopt_test_source(enc),
      "TRIANGLES",
      None,
    )
    assert_eq(meshopt_test_u16s(dec16), expected)
    let dec32 = meshopt_test_sync(
      count,
      4,
      meshopt_test_source(enc),
      "TRIANGLES",
      None,
    )
    let words : Array[Int64] = Array::makei(count, i => {
      meshopt_test_u32(dec32, i * 4)
    })
    assert_eq(words, expected)
  }
}

///|
#cfg(target="native")
test "meshopt index triangles pseudo-random v0 and v1" {
  let expected : Array[Int64] = [
    10L, 92L, 78L, 52L, 51L, 103L, 10L, 83L, 24L, 11L, 63L, 117L, 88L, 91L, 86L,
    94L, 61L, 15L, 100L, 54L, 60L, 44L, 21L, 111L, 93L, 77L, 48L, 98L, 65L, 53L,
    54L, 27L, 11L, 66L, 106L, 7L, 102L, 99L, 33L, 75L, 19L, 90L, 84L, 42L, 8L, 116L,
    53L, 107L, 81L, 93L, 91L, 23L, 43L, 56L, 59L, 5L, 65L, 18L, 89L, 81L, 110L, 89L,
    43L, 116L, 49L, 39L, 108L, 44L, 9L, 56L, 95L, 22L, 55L, 15L, 82L, 57L, 39L, 27L,
    67L, 80L, 112L, 52L, 19L, 99L, 75L, 84L, 11L, 37L, 92L, 99L,
  ]
  let tail : Array[Int32] = [
    118, 135, 86, 103, 120, 169, 134, 101, 137, 104, 152, 1, 105, 0, 0,
  ]
  let body : Array[Int32] = [
    255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255,
    255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 20,
    164, 1, 27, 255, 51, 1, 104, 255, 185, 1, 146, 1, 117, 255, 25, 104, 108, 255,
    57, 6, 9, 255, 16, 65, 91, 255, 170, 1, 91, 12, 255, 31, 45, 180, 1, 255, 35,
    31, 57, 255, 100, 65, 23, 255, 2, 53, 31, 255, 110, 80, 197, 1, 255, 190, 1,
    5, 131, 1, 255, 84, 111, 142, 1, 255, 11, 83, 67, 255, 216, 1, 125, 108, 255,
    51, 24, 3, 255, 135, 1, 40, 26, 255, 6, 107, 120, 249, 93, 142, 1, 23, 42, 255,
    12, 133, 1, 19, 255, 138, 1, 127, 69, 255, 94, 78, 145, 1, 255, 66, 79, 134,
    1, 175, 49, 59, 255, 80, 26, 64, 255, 119, 65, 160, 1, 255, 47, 18, 145, 1, 244,
    52, 110, 0,
  ]
  for header_byte in [225, 224] {
    let enc = meshopt_test_concat(
      meshopt_test_concat([header_byte], body),
      tail,
    )
    let dec32 = meshopt_test_sync(
      90,
      4,
      meshopt_test_source(enc),
      "TRIANGLES",
      None,
    )
    let words : Array[Int64] = Array::makei(90, i => {
      meshopt_test_u32(dec32, i * 4)
    })
    assert_eq(words, expected)
    let dec16 = meshopt_test_sync(
      90,
      2,
      meshopt_test_source(enc),
      "TRIANGLES",
      None,
    )
    assert_eq(meshopt_test_u16s(dec16), expected)
  }
}

///|
#cfg(target="native")
test "meshopt index sequence v0 and v1" {
  let seq1 : Array[Int32] = [209, 0, 20, 0, 16, 26, 0, 20, 0, 0, 0, 0]
  let seq0 : Array[Int32] = [208, 0, 20, 0, 16, 26, 0, 20, 0, 0, 0, 0]
  for enc in [seq1, seq0] {
    let dec = meshopt_test_sync(7, 2, meshopt_test_source(enc), "INDICES", None)
    assert_eq(meshopt_test_u16s(dec), [0L, 5L, 5L, 9L, 2L, 2L, 7L])
  }
}

///|
#cfg(target="native")
test "meshopt filters exponential and color" {
  let exp_enc : Array[Int32] = [
    161, 255, 0, 72, 104, 113, 81, 0, 9, 55, 60, 135, 0, 1, 4, 1, 20, 0, 2, 252,
    255, 109, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 232, 3, 0,
    0, 0,
  ]
  let exp_dec = meshopt_test_sync(
    5,
    4,
    meshopt_test_source(exp_enc),
    "ATTRIBUTES",
    Some("EXPONENTIAL"),
  )
  let exp_words : Array[Int64] = Array::makei(5, i => {
    meshopt_test_u32(exp_dec, i * 4)
  })
  assert_eq(exp_words, [
    1148846080L, 3296329728L, 2139095040L, 1080033280L, 757845472L,
  ])
  let col_enc : Array[Int32] = [
    161, 255, 0, 144, 212, 99, 0, 19, 60, 59, 0, 40, 80, 79, 0, 125, 127, 254, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 128, 10, 236, 255, 0,
  ]
  let col_dec = meshopt_test_sync(
    4,
    4,
    meshopt_test_source(col_enc),
    "ATTRIBUTES",
    Some("COLOR"),
  )
  assert_eq(col_dec, [
    158, 108, 138, 255, 200, 200, 200, 128, 40, 90, 236, 0, 0, 0, 0, 255,
  ])
  let col8_enc : Array[Int32] = [
    161, 255, 255, 0, 127, 0, 200, 0, 48, 0, 5, 0, 95, 0, 16, 0, 2, 0, 253, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 64, 156, 232, 3, 48, 248, 255, 255, 0, 0,
  ]
  let col8_dec = meshopt_test_sync(
    2,
    8,
    meshopt_test_source(col8_enc),
    "ATTRIBUTES",
    Some("COLOR"),
  )
  assert_eq(meshopt_test_u16s(col8_dec), [
    43000L, 38000L, 41000L, 65535L, 0L, 0L, 0L, 0L,
  ])
}

///|
#cfg(target="native")
test "meshopt filters octahedral and quaternion" {
  let oct_enc : Array[Int32] = [
    161, 239, 0, 254, 130, 188, 0, 0, 64, 243, 0, 69, 15, 2, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 127, 42, 0,
  ]
  let oct_dec = meshopt_test_sync(
    4,
    4,
    meshopt_test_source(oct_enc),
    "ATTRIBUTES",
    Some("OCTAHEDRAL"),
  )
  // Signed int8 components: (152, 52, 50, 255) is (-104, 52, 50, -1).
  assert_eq(oct_dec, [
    0, 0, 127, 42, 127, 0, 0, 7, 152, 52, 50, 255, 40, 136, 9, 0,
  ])
  let quat_enc : Array[Int32] = [
    161, 255, 255, 0, 32, 95, 178, 0, 78, 235, 254, 0, 63, 96, 223, 0, 157, 236,
    104, 0, 207, 31, 208, 0, 116, 77, 117, 0, 249, 246, 1, 0, 73, 74, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 255, 127, 0, 0,
  ]
  let quat_dec = meshopt_test_sync(
    4,
    8,
    meshopt_test_source(quat_enc),
    "ATTRIBUTES",
    Some("QUATERNION"),
  )
  assert_eq(meshopt_test_s16s(quat_dec), [
    0L, 0L, 0L, 32767L, -19999L, 14999L, 18675L, 9999L, 3536L, 28481L, -14142L, 7071L,
    25930L, 8729L, 16586L, -7071L,
  ])
}

///|
#cfg(target="native")
test "meshopt error codes and async rejection" {
  let quad1 : Array[Int32] = [
    161, 250, 234, 170, 0, 0, 0, 255, 0, 127, 0, 126, 0, 0, 127, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0,
  ]
  assert_eq(meshopt_error_message(-1), "Malformed buffer data: -1")
  assert_eq(meshopt_error_message(-100), "Assertion failed")
  // Unknown mode: upstream's dispatcher assertion.
  assert_eq(meshopt_test_core(4, 12, quad1, "WIBBLE", None), -100)
  // Bad vertex header and unsupported version.
  let bad_header = meshopt_test_concat(
    [0],
    meshopt_test_slice(quad1, 1, quad1.length()),
  )
  assert_eq(meshopt_test_core(4, 12, bad_header, "ATTRIBUTES", None), -1)
  let bad_version = meshopt_test_concat(
    [162],
    meshopt_test_slice(quad1, 1, quad1.length()),
  )
  assert_eq(meshopt_test_core(4, 12, bad_version, "ATTRIBUTES", None), -1)
  // Truncated vertex buffer (shorter than header + padded tail).
  assert_eq(
    meshopt_test_core(
      4,
      12,
      meshopt_test_slice(quad1, 0, 10),
      "ATTRIBUTES",
      None,
    ),
    -2,
  )
  // Trailing garbage after a valid vertex stream.
  assert_eq(
    meshopt_test_core(
      4,
      12,
      meshopt_test_concat(quad1, [0]),
      "ATTRIBUTES",
      None,
    ),
    -3,
  )
  // Bad index header, truncated index buffer (below 1 + tris + 16), and
  // trailing garbage.
  let idx1 : Array[Int32] = [
    225, 240, 0, 0, 118, 135, 86, 103, 120, 169, 134, 101, 137, 104, 152, 1, 105,
    0, 0,
  ]
  assert_eq(
    meshopt_test_core(
      6,
      2,
      meshopt_test_concat([0], meshopt_test_slice(idx1, 1, idx1.length())),
      "TRIANGLES",
      None,
    ),
    -1,
  )
  assert_eq(
    meshopt_test_core(6, 2, meshopt_test_slice(idx1, 0, 10), "TRIANGLES", None),
    -2,
  )
  assert_eq(
    meshopt_test_core(6, 2, meshopt_test_concat(idx1, [9]), "TRIANGLES", None),
    -3,
  )
  // Index count not divisible by 3, and a bad sequence header.
  assert_eq(meshopt_test_core(5, 2, idx1, "TRIANGLES", None), -100)
  let seq_bad : Array[Int32] = [0, 0, 20, 0, 16, 26, 0, 20, 0, 0, 0, 0]
  assert_eq(meshopt_test_core(7, 2, seq_bad, "INDICES", None), -1)
  // Filter/stride assertion (octahedral needs stride 4 or 8).
  assert_eq(
    meshopt_test_core(4, 12, quad1, "ATTRIBUTES", Some("OCTAHEDRAL")),
    -100,
  )
  // The async twin rejects with upstream's error text, and `ready`
  // resolves (its value is ignored by the loader).
  let rejected : Ref[String] = Ref("")
  ignore(
    gltf_meshopt_decode_async(
      JsValue::Null,
      JsValue::NumV(4),
      JsValue::NumV(12),
      meshopt_test_source(meshopt_test_slice(quad1, 0, 10)),
      JsValue::StrV("ATTRIBUTES"),
      JsValue::Undefined,
    ).catch_(fn(e : JsValue) { rejected.val = e.get("message").cast() }),
  )
  assert_eq(rejected.val, "Malformed buffer data: -2")
  let ready_seen : Ref[Bool] = Ref(false)
  ignore(
    gltf_meshopt_ready(JsValue::Null).then_(fn(_ : JsValue) {
      ready_seen.val = true
    }),
  )
  assert_true(ready_seen.val)
  // The async twin resolves to the decoded bytes (a Uint8Array upstream).
  let resolved : Ref[Array[Int32]] = Ref([])
  ignore(
    gltf_meshopt_decode_async(
      JsValue::Null,
      JsValue::NumV(4),
      JsValue::NumV(12),
      meshopt_test_source(quad1),
      JsValue::StrV("ATTRIBUTES"),
      JsValue::Undefined,
    ).then_(fn(v : JsValue) { resolved.val = gltf_native_buffer_bytes(v) }),
  )
  assert_eq(meshopt_test_f32s(resolved.val), [
    0.0, 0.0, 0.0, 1.0, 0.0, 0.0, 1.0, 1.0, 0.0, 0.0, 1.0, 0.0,
  ])
}

///|
#cfg(target="native")
async test "meshopt-compressed glTF parses natively" {
  let vertex_enc : Array[Int32] = [
    161, 250, 234, 170, 0, 0, 0, 255, 0, 127, 0, 126, 0, 0, 127, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0,
  ]
  let index_enc : Array[Int32] = [
    225, 240, 0, 0, 118, 135, 86, 103, 120, 169, 134, 101, 137, 104, 152, 1, 105,
    0, 0,
  ]
  let bin = meshopt_test_concat(vertex_enc, index_enc)
  let json = [
    "{\"asset\":{\"version\":\"2.0\"},\"scene\":0,\"scenes\":[{\"nodes\":[0]}],",
    "\"nodes\":[{\"name\":\"quad\",\"mesh\":0}],\"meshes\":[{\"primitives\":[{",
    "\"attributes\":{\"POSITION\":0},\"indices\":1}]}],", "\"buffers\":[{\"byteLength\":59}],\"bufferViews\":[",
    "{\"buffer\":0,\"byteOffset\":0,\"byteLength\":40,\"extensions\":{", "\"EXT_meshopt_compression\":{\"buffer\":0,\"byteOffset\":0,",
    "\"byteLength\":40,\"count\":4,\"byteStride\":12,\"mode\":\"ATTRIBUTES\"}}},",
    "{\"buffer\":0,\"byteOffset\":40,\"byteLength\":19,\"extensions\":{", "\"EXT_meshopt_compression\":{\"buffer\":0,\"byteOffset\":40,",
    "\"byteLength\":19,\"count\":6,\"byteStride\":2,\"mode\":\"TRIANGLES\"}}}],",
    "\"accessors\":[{\"bufferView\":0,\"componentType\":5126,\"count\":4,", "\"type\":\"VEC3\",\"min\":[0,0,0],\"max\":[1,1,0]},",
    "{\"bufferView\":1,\"componentType\":5123,\"count\":6,\"type\":\"SCALAR\"}]}",
  ].join("")
  let glb = gltf_smoke_glb(json, bin)
  // Sync-shaped decoder: `ready` + `decodeGltfBuffer` twins.
  let sync_decoder : JsValue = {
    let obj : Map[String, JsValue] = Map([])
    obj["supported"] = JsValue::BoolV(true)
    JsValue::ObjV(obj)
  }
  // Async-shaped decoder: the `decodeGltfBufferAsync` twin.
  let async_decoder : JsValue = {
    let obj : Map[String, JsValue] = Map([])
    obj["supported"] = JsValue::BoolV(true)
    obj["decodeGltfBufferAsync"] = JsValue::BoolV(true)
    JsValue::ObjV(obj)
  }
  for decoder in [sync_decoder, async_decoder] {
    let result = @base_loaders.loader_promise(fn(resolve, reject) {
      GLTFLoader::new()
      .set_meshopt_decoder(decoder)
      .parse(glb, "", resolve, on_error=reject)
    })
    assert_eq(result.scenes.length(), 1)
    let scene = result.scene.unwrap()
    let mesh = scene.children[0]
    assert_eq(mesh.name, "quad")
    guard mesh.get_geometry() is Some(geometry) else {
      fail("expected a mesh with geometry")
    }
    guard geometry.get_attribute("position") is Some(position) else {
      fail("expected a POSITION attribute")
    }
    assert_eq(position.array().to_array(), [
      0.0, 0.0, 0.0, 1.0, 0.0, 0.0, 1.0, 1.0, 0.0, 0.0, 1.0, 0.0,
    ])
    guard geometry.get_index() is Some(index) else {
      fail("expected an index attribute")
    }
    assert_eq(index.array().to_array(), [0.0, 1.0, 2.0, 0.0, 2.0, 3.0])
  }
}

// Native byte-access helpers only these tests use.

// Native float helper only these tests use.

///|
/// The exact `Float32` value for IEEE-754 binary32 `bits`.
#cfg(target="native")
fn gltf_dv_float32_from_bits(bits : UInt32) -> Double {
  let sign = if bits >> 31 == 1U { -1.0 } else { 1.0 }
  let exp = ((bits >> 23) & 0xFFU).reinterpret_as_int()
  let mant = (bits & 0x7FFFFFU).to_int64().to_double()
  if exp == 0 {
    sign * (mant / 8388608.0) * gltf_dv_pow2(-126)
  } else if exp == 255 {
    if mant == 0.0 {
      sign * (1.0 / 0.0)
    } else {
      0.0 / 0.0
    }
  } else {
    sign * (1.0 + mant / 8388608.0) * gltf_dv_pow2(exp - 127)
  }
}

///|
#cfg(target="native")
fn gltf_dv_pow2(n : Int32) -> Double {
  let mut result = 1.0
  let mut steps = n
  while steps > 0 {
    result *= 2.0
    steps -= 1
  }
  while steps < 0 {
    result /= 2.0
    steps += 1
  }
  result
}
