// Native-target tests for the Draco decoder in `draco_native_decode.mbt`.
// Fixtures were encoded with Google's `draco_encoder` (C++, via CMake in
// scratchpad) and a small ExpertEncoder harness for TEX_COORD/GENERIC/
// raw-float/compressed-connectivity variants the PLY tool cannot emit;
// expected values come from a C++ dumper linked against the same Draco
// build (values printed at float32 round-trip precision).

///|
#cfg(target = "native")
fn draco_test_buffer(bytes : Array[Int32]) -> JsValue {
  JsValue::ArrV(bytes.map(b => JsValue::NumV(b.to_double())))
}

///|
#cfg(target = "native")
fn draco_test_decode(bytes : Array[Int32]) -> DracoDecodedGeometry {
  match draco_decode_geometry(bytes) {
    Ok(g) => g
    Err(msg) => abort("draco test decode failed: " + msg)
  }
}

///|
#cfg(target = "native")
fn draco_test_f32s(actual : Array[Double], expected : Array[Double]) -> Unit raise {
  assert_eq(actual.length(), expected.length())
  let mut i = 0
  while i < expected.length() {
    assert_eq(actual[i], draco_f32(expected[i]))
    i += 1
  }
}

///|
#cfg(target = "native")
fn draco_test_f32s_tol(
  actual : Array[Double],
  expected : Array[Double],
  tol : Double,
) -> Unit raise {
  assert_eq(actual.length(), expected.length())
  let mut i = 0
  while i < expected.length() {
    let a = actual[i]
    let e = draco_f32(expected[i])
    if !((a - e).abs() <= tol) {
      fail(
        "float mismatch at " + i.to_string() + ": " + a.to_string() +
        " vs " + e.to_string(),
      )
    }
    i += 1
  }
}

///|
#cfg(target = "native")
fn draco_test_ints(actual : Array[Int64], expected : Array[Int64]) -> Unit raise {
  assert_eq(actual, expected)
}


///|
#cfg(target = "native")
let draco_fixture_pc_pos_seq : Array[Int32] = [
    68, 82, 65, 67, 79, 2, 3, 0, 0, 0, 0, 5, 0, 0, 0, 1,
    1, 0, 9, 3, 0, 0, 2, 0, 1, 1, 0, 12, 43, 1, 64, 1,
    0, 170, 178, 10, 85, 1, 168, 138, 169, 2, 80, 149, 170, 182, 106, 213,
    0, 84, 245, 169, 81, 29, 0, 0, 0, 0, 255, 7, 0, 0, 0, 0,
    128, 191, 0, 0, 0, 191, 0, 0, 0, 192, 0, 0, 192, 64, 11,
  ]


///|
#cfg(target = "native")
let draco_fixture_pc_seq : Array[Int32] = [
    68, 82, 65, 67, 79, 2, 3, 0, 0, 0, 0, 5, 0, 0, 0, 1,
    3, 0, 9, 3, 0, 0, 1, 9, 3, 0, 1, 2, 2, 3, 1, 2,
    2, 3, 1, 0, 1, 1, 0, 12, 43, 1, 64, 1, 0, 170, 178, 10,
    85, 1, 168, 138, 169, 2, 80, 149, 170, 182, 106, 213, 0, 84, 245, 169,
    81, 29, 0, 0, 0, 0, 255, 7, 0, 0, 0, 3, 1, 0, 9, 27,
    105, 38, 153, 25, 3, 92, 73, 135, 128, 63, 85, 165, 186, 242, 7, 172,
    170, 2, 255, 0, 0, 0, 127, 0, 0, 0, 0, 1, 1, 0, 9, 27,
    205, 12, 53, 51, 3, 242, 223, 130, 1, 0, 255, 22, 40, 195, 147, 20,
    145, 86, 148, 161, 54, 180, 17, 0, 0, 0, 0, 255, 0, 0, 0, 0,
    0, 128, 191, 0, 0, 0, 191, 0, 0, 0, 192, 0, 0, 192, 64, 11,
    8,
  ]


///|
#cfg(target = "native")
let draco_fixture_mesh_seq : Array[Int32] = [
    68, 82, 65, 67, 79, 2, 2, 1, 0, 0, 0, 6, 7, 1, 0, 1,
    4, 1, 2, 4, 2, 3, 4, 3, 0, 4, 0, 5, 1, 2, 6, 4,
    1, 3, 0, 9, 3, 0, 0, 1, 9, 3, 0, 1, 2, 2, 3, 1,
    2, 2, 3, 1, 0, 1, 1, 0, 12, 43, 1, 64, 1, 0, 84, 85,
    21, 85, 173, 10, 0, 0, 0, 192, 170, 0, 168, 42, 0, 0, 192, 170,
    85, 253, 255, 255, 83, 77, 117, 0, 168, 154, 106, 0, 0, 0, 0, 255,
    7, 0, 0, 0, 3, 1, 0, 9, 3, 73, 18, 19, 73, 18, 113, 27,
    4, 76, 228, 152, 129, 128, 63, 16, 240, 11, 0, 212, 128, 169, 127, 255,
    0, 0, 0, 127, 0, 0, 0, 0, 1, 1, 0, 9, 23, 37, 9, 3,
    221, 54, 3, 80, 75, 132, 1, 255, 0, 2, 254, 128, 64, 130, 64, 65,
    129, 193, 150, 234, 15, 130, 162, 200, 13, 119, 1, 0, 0, 0, 0, 255,
    0, 0, 0, 0, 0, 128, 191, 0, 0, 0, 191, 0, 0, 128, 191, 0,
    0, 64, 64, 11, 8,
  ]


///|
#cfg(target = "native")
let draco_fixture_mesh_seq_q3 : Array[Int32] = [
    68, 82, 65, 67, 79, 2, 2, 1, 0, 0, 0, 6, 7, 1, 0, 1,
    4, 1, 2, 4, 2, 3, 4, 3, 0, 4, 0, 5, 1, 2, 6, 4,
    1, 3, 0, 9, 3, 0, 0, 1, 9, 3, 0, 1, 2, 2, 3, 1,
    2, 2, 3, 1, 0, 1, 1, 0, 4, 11, 1, 64, 1, 0, 20, 13,
    192, 40, 192, 253, 107, 88, 0, 0, 0, 0, 7, 0, 0, 0, 0, 3,
    1, 0, 5, 3, 73, 18, 3, 73, 18, 113, 27, 4, 76, 228, 152, 129,
    56, 177, 0, 140, 121, 15, 0, 0, 0, 7, 0, 0, 0, 0, 1, 1,
    0, 9, 23, 37, 9, 3, 221, 54, 3, 80, 75, 132, 1, 255, 0, 2,
    254, 128, 64, 130, 64, 65, 129, 193, 150, 234, 15, 130, 162, 200, 13, 119,
    1, 0, 0, 0, 0, 255, 0, 0, 0, 0, 0, 128, 191, 0, 0, 0,
    191, 0, 0, 128, 191, 0, 0, 64, 64, 3, 4,
  ]


///|
#cfg(target = "native")
let draco_fixture_tri_seq : Array[Int32] = [
    68, 82, 65, 67, 79, 2, 2, 1, 0, 0, 0, 1, 3, 1, 0, 1,
    2, 1, 1, 0, 9, 3, 0, 0, 2, 0, 1, 1, 0, 3, 3, 173,
    42, 85, 21, 3, 160, 122, 129, 136, 1, 0, 0, 0, 0, 255, 7, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 128,
    63, 11,
  ]


///|
#cfg(target = "native")
let draco_fixture_mesh_full : Array[Int32] = [
    68, 82, 65, 67, 79, 2, 2, 1, 0, 0, 0, 4, 5, 1, 0, 1,
    4, 1, 2, 4, 2, 3, 4, 3, 0, 4, 1, 6, 0, 9, 3, 0,
    0, 1, 9, 3, 0, 1, 3, 9, 2, 0, 2, 2, 2, 3, 1, 3,
    4, 4, 1, 0, 4, 4, 9, 2, 0, 5, 2, 3, 2, 1, 1, 0,
    0, 1, 1, 0, 12, 3, 205, 12, 35, 53, 51, 3, 4, 224, 130, 168,
    42, 0, 0, 0, 128, 170, 2, 192, 170, 0, 0, 0, 85, 171, 26, 0,
    0, 0, 0, 0, 255, 7, 0, 0, 0, 3, 1, 1, 1, 192, 1, 253,
    31, 251, 105, 6, 247, 53, 19, 251, 105, 6, 4, 61, 9, 99, 117, 255,
    0, 0, 0, 127, 0, 0, 0, 0, 1, 1, 0, 11, 3, 105, 38, 205,
    12, 27, 205, 12, 3, 5, 245, 157, 164, 252, 47, 32, 0, 0, 0, 0,
    255, 3, 0, 0, 0, 1, 1, 0, 9, 23, 205, 12, 3, 53, 51, 3,
    77, 214, 130, 1, 255, 0, 2, 254, 128, 64, 130, 64, 65, 129, 193, 150,
    234, 3, 0, 0, 0, 0, 255, 0, 0, 0, 0, 1, 1, 0, 12, 3,
    205, 12, 19, 205, 12, 7, 205, 12, 157, 25, 4, 203, 150, 129, 128, 160,
    31, 125, 43, 129, 0, 0, 0, 0, 255, 255, 0, 0, 0, 0, 0, 63,
    0, 0, 160, 191, 0, 0, 112, 64, 0, 0, 0, 0, 111, 18, 131, 186,
    0, 0, 247, 66, 0, 0, 0, 64, 0, 0, 0, 64, 0, 0, 224, 192,
    0, 0, 20, 65, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 192, 63, 11, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    128, 63, 10,
  ]


///|
#cfg(target = "native")
let draco_fixture_mesh_cc : Array[Int32] = [
    68, 82, 65, 67, 79, 2, 2, 1, 0, 0, 0, 4, 5, 0, 0, 5,
    3, 85, 5, 173, 26, 173, 26, 85, 5, 5, 169, 58, 62, 0, 131, 244,
    101, 245, 35, 1, 6, 0, 9, 3, 0, 0, 1, 9, 3, 0, 1, 3,
    9, 2, 0, 2, 2, 2, 3, 1, 3, 4, 4, 1, 0, 4, 4, 9,
    2, 0, 5, 2, 3, 2, 1, 1, 0, 0, 1, 1, 0, 12, 3, 205,
    12, 35, 53, 51, 3, 4, 224, 130, 168, 42, 0, 0, 0, 128, 170, 2,
    192, 170, 0, 0, 0, 85, 171, 26, 0, 0, 0, 0, 0, 255, 7, 0,
    0, 0, 3, 1, 1, 1, 192, 1, 253, 31, 251, 105, 6, 247, 53, 19,
    251, 105, 6, 4, 61, 9, 99, 117, 255, 0, 0, 0, 127, 0, 0, 0,
    0, 1, 1, 0, 11, 3, 105, 38, 205, 12, 27, 205, 12, 3, 5, 245,
    157, 164, 252, 47, 32, 0, 0, 0, 0, 255, 3, 0, 0, 0, 1, 1,
    0, 9, 23, 205, 12, 3, 53, 51, 3, 77, 214, 130, 1, 255, 0, 2,
    254, 128, 64, 130, 64, 65, 129, 193, 150, 234, 3, 0, 0, 0, 0, 255,
    0, 0, 0, 0, 1, 1, 0, 12, 3, 205, 12, 19, 205, 12, 7, 205,
    12, 157, 25, 4, 203, 150, 129, 128, 160, 31, 125, 43, 129, 0, 0, 0,
    0, 255, 255, 0, 0, 0, 0, 0, 63, 0, 0, 160, 191, 0, 0, 112,
    64, 0, 0, 0, 0, 111, 18, 131, 186, 0, 0, 247, 66, 0, 0, 0,
    64, 0, 0, 0, 64, 0, 0, 224, 192, 0, 0, 20, 65, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 192, 63, 11, 8, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 128, 63, 10,
  ]


///|
#cfg(target = "native")
let draco_fixture_pc_raw : Array[Int32] = [
    68, 82, 65, 67, 79, 2, 3, 0, 0, 0, 0, 3, 0, 0, 0, 1,
    2, 0, 9, 3, 0, 0, 4, 5, 1, 0, 1, 0, 1, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 192, 63, 0, 0, 128,
    62, 0, 0, 0, 192, 0, 0, 64, 64, 0, 0, 0, 64, 0, 0, 0,
    63, 0, 1, 1, 0, 5, 15, 1, 64, 1, 0, 169, 11, 251, 255, 255,
    255, 64, 226, 1, 0,
  ]


///|
#cfg(target = "native")
let draco_fixture_mesh_edgebreaker : Array[Int32] = [
    68, 82, 65, 67, 79, 2, 2, 1, 1, 0, 0, 0, 9, 6, 2, 6,
    0, 0, 2, 127, 171, 255, 1, 34, 255, 2, 85, 64, 255, 2, 85, 64,
    3, 255, 0, 0, 0, 0, 0, 1, 0, 0, 1, 0, 9, 3, 0, 0,
    2, 1, 1, 9, 3, 0, 1, 3, 1, 2, 2, 3, 1, 2, 1, 1,
    1, 1, 0, 12, 43, 1, 64, 1, 0, 1, 160, 42, 0, 250, 15, 128,
    85, 169, 138, 85, 255, 79, 213, 170, 254, 191, 42, 86, 253, 31, 0, 85,
    5, 128, 170, 84, 245, 255, 254, 3, 64, 213, 171, 98, 213, 255, 1, 0,
    0, 0, 0, 255, 7, 0, 0, 0, 0, 128, 191, 0, 0, 0, 191, 0,
    0, 128, 191, 0, 0, 64, 64, 11, 6, 3, 1, 0, 9, 3, 29, 7,
    15, 29, 7, 3, 201, 49, 3, 30, 50, 115, 106, 168, 18, 170, 18, 202,
    75, 168, 107, 137, 123, 137, 42, 192, 75, 40, 255, 0, 0, 0, 127, 0,
    0, 0, 142, 3, 18, 32, 78, 8, 1, 1, 1, 0, 9, 11, 29, 7,
    7, 57, 14, 3, 173, 42, 4, 40, 91, 208, 129, 162, 37, 210, 102, 193,
    34, 92, 185, 26, 172, 210, 30, 160, 95, 96, 34, 0, 48, 75, 25, 4,
    168, 148, 0, 0, 0, 0, 0, 255, 0, 0, 0,
  ]


///|
#cfg(target = "native")
let draco_fixture_pc_kdtree : Array[Int32] = [
    68, 82, 65, 67, 79, 2, 3, 0, 1, 0, 0, 5, 0, 0, 0, 1,
    3, 0, 9, 3, 0, 0, 1, 9, 3, 0, 1, 2, 2, 3, 1, 2,
    6, 11, 0, 0, 0, 5, 0, 0, 0, 171, 3, 236, 91, 128, 255, 1,
    17, 1, 1, 0, 1, 1, 0, 1, 1, 0, 1, 1, 0, 1, 1, 0,
    1, 1, 0, 1, 1, 0, 1, 1, 0, 1, 1, 0, 1, 1, 0, 1,
    1, 0, 1, 1, 0, 1, 1, 0, 1, 1, 0, 1, 1, 0, 1, 1,
    0, 1, 1, 0, 1, 1, 0, 1, 1, 0, 1, 1, 0, 1, 1, 0,
    1, 1, 0, 1, 1, 0, 1, 1, 0, 1, 1, 0, 1, 1, 0, 1,
    1, 0, 1, 1, 0, 1, 1, 0, 1, 1, 0, 1, 1, 0, 64, 0,
    0, 0, 46, 84, 173, 106, 0, 186, 240, 143, 85, 64, 248, 7, 0, 255,
    7, 64, 15, 0, 0, 0, 197, 63, 254, 241, 66, 23, 254, 81, 1, 10,
    90, 232, 133, 106, 0, 24, 71, 23, 186, 80, 2, 0, 255, 248, 234, 42,
    85, 1, 197, 46, 118, 161, 128, 2, 10, 216, 0, 64, 85, 123, 0, 0,
    0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 128, 191, 0, 0, 0, 191, 0, 0, 0, 192, 0, 0,
    192, 64, 11, 58, 205, 19, 191, 58, 205, 19, 191, 58, 205, 19, 191, 157,
    230, 201, 63, 8,
  ]


///|
#cfg(target = "native")
test "draco native decode pc_pos_seq" {
  let geo = draco_test_decode(draco_fixture_pc_pos_seq)
  assert_eq(geo.is_mesh, false)
  assert_eq(geo.num_points, 5)
  assert_eq(geo.faces, [])
  assert_eq(geo.attrs.length(), 1)

  assert_eq(geo.attrs[0].attr_type, 0)
  assert_eq(geo.attrs[0].data_type, 9)
  assert_eq(geo.attrs[0].num_components, 3)
  assert_eq(geo.attrs[0].unique_id, 0L)
  assert_true(geo.attrs[0].is_float)
  draco_test_f32s(geo.attrs[0].floats, [-0.000488519669, 0.00122129917, -0.000977039337, 1.50024414, 0.25036639, -2, 3.00097704, 2.00024414, 0.500244141, -1, 0.748656511, 1.25061059, 2.25061059, -0.5, 4])
}


///|
#cfg(target = "native")
test "draco native decode pc_seq" {
  let geo = draco_test_decode(draco_fixture_pc_seq)
  assert_eq(geo.is_mesh, false)
  assert_eq(geo.num_points, 5)
  assert_eq(geo.faces, [])
  assert_eq(geo.attrs.length(), 3)

  assert_eq(geo.attrs[0].attr_type, 0)
  assert_eq(geo.attrs[0].data_type, 9)
  assert_eq(geo.attrs[0].num_components, 3)
  assert_eq(geo.attrs[0].unique_id, 0L)
  assert_true(geo.attrs[0].is_float)
  draco_test_f32s(geo.attrs[0].floats, [-0.000488519669, 0.00122129917, -0.000977039337, 1.50024414, 0.25036639, -2, 3.00097704, 2.00024414, 0.500244141, -1, 0.748656511, 1.25061059, 2.25061059, -0.5, 4])
  assert_eq(geo.attrs[1].attr_type, 1)
  assert_eq(geo.attrs[1].data_type, 9)
  assert_eq(geo.attrs[1].num_components, 3)
  assert_eq(geo.attrs[1].unique_id, 1L)
  assert_true(geo.attrs[1].is_float)
  draco_test_f32s_tol(geo.attrs[1].floats, [0, -3.7252903e-09, 1, 0.572768748, 0.572768629, 0.586405993, -3.7252903e-09, 1, 0, 1, -3.7252903e-09, -3.7252903e-09, -0.572768629, -0.572768688, -0.586406052], 2.0e-6)
  assert_eq(geo.attrs[2].attr_type, 2)
  assert_eq(geo.attrs[2].data_type, 2)
  assert_eq(geo.attrs[2].num_components, 3)
  assert_eq(geo.attrs[2].unique_id, 2L)
  assert_eq(geo.attrs[2].is_float, false)
  draco_test_ints(geo.attrs[2].ints, [255L, 0L, 128L, 10L, 20L, 30L, 0L, 255L, 64L, 90L, 80L, 70L, 255L, 255L, 255L])
}


///|
#cfg(target = "native")
test "draco native decode mesh_seq" {
  let geo = draco_test_decode(draco_fixture_mesh_seq)
  assert_eq(geo.is_mesh, true)
  assert_eq(geo.num_points, 7)
  assert_eq(geo.faces, [0, 1, 4, 1, 2, 4, 2, 3, 4, 3, 0, 4, 0, 5, 1, 2, 6, 4])
  assert_eq(geo.attrs.length(), 3)

  assert_eq(geo.attrs[0].attr_type, 0)
  assert_eq(geo.attrs[0].data_type, 9)
  assert_eq(geo.attrs[0].num_components, 3)
  assert_eq(geo.attrs[0].unique_id, 0L)
  assert_true(geo.attrs[0].is_float)
  draco_test_f32s(geo.attrs[0].floats, [-0.000488519669, -0.000244259834, -0.000488519669, 1.00048852, -0.000244259834, -0.000488519669, 1.00048852, 1.00073278, -0.000488519669, -0.000488519669, 1.00073278, -0.000488519669, 0.50073278, 0.49951148, 1.50024414, -1, -0.5, 0.25012207, 2, 0.49951148, -1])
  assert_eq(geo.attrs[1].attr_type, 1)
  assert_eq(geo.attrs[1].data_type, 9)
  assert_eq(geo.attrs[1].num_components, 3)
  assert_eq(geo.attrs[1].unique_id, 1L)
  assert_true(geo.attrs[1].is_float)
  draco_test_f32s_tol(geo.attrs[1].floats, [0, -3.7252903e-09, 1, 0.712652445, -5.26819255e-09, 0.701517224, 0, -3.7252903e-09, 1, 0, -3.7252903e-09, 1, 0, -3.7252903e-09, 1, -0.896526694, -0.442989707, 0, 1, -3.7252903e-09, -3.7252903e-09], 2.0e-6)
  assert_eq(geo.attrs[2].attr_type, 2)
  assert_eq(geo.attrs[2].data_type, 2)
  assert_eq(geo.attrs[2].num_components, 3)
  assert_eq(geo.attrs[2].unique_id, 2L)
  assert_eq(geo.attrs[2].is_float, false)
  draco_test_ints(geo.attrs[2].ints, [255L, 128L, 0L, 0L, 255L, 64L, 32L, 64L, 96L, 255L, 255L, 255L, 10L, 20L, 30L, 200L, 100L, 50L, 1L, 2L, 3L])
}


///|
#cfg(target = "native")
test "draco native decode mesh_seq_q3" {
  let geo = draco_test_decode(draco_fixture_mesh_seq_q3)
  assert_eq(geo.is_mesh, true)
  assert_eq(geo.num_points, 7)
  assert_eq(geo.faces, [0, 1, 4, 1, 2, 4, 2, 3, 4, 3, 0, 4, 0, 5, 1, 2, 6, 4])
  assert_eq(geo.attrs.length(), 3)

  assert_eq(geo.attrs[0].attr_type, 0)
  assert_eq(geo.attrs[0].data_type, 9)
  assert_eq(geo.attrs[0].num_components, 3)
  assert_eq(geo.attrs[0].unique_id, 0L)
  assert_true(geo.attrs[0].is_float)
  draco_test_f32s(geo.attrs[0].floats, [-0.142857134, -0.0714285672, -0.142857134, 1.14285707, -0.0714285672, -0.142857134, 1.14285707, 1.21428573, -0.142857134, -0.142857134, 1.21428573, -0.142857134, 0.714285731, 0.357142866, 1.57142854, -1, -0.5, 0.285714269, 2, 0.357142866, -1])
  assert_eq(geo.attrs[1].attr_type, 1)
  assert_eq(geo.attrs[1].data_type, 9)
  assert_eq(geo.attrs[1].num_components, 3)
  assert_eq(geo.attrs[1].unique_id, 1L)
  assert_true(geo.attrs[1].is_float)
  draco_test_f32s_tol(geo.attrs[1].floats, [-1.78813963e-07, -1.34110465e-07, 1, 0.799999893, 6.25848884e-08, 0.600000203, -1.78813963e-07, -1.34110465e-07, 1, -1.78813963e-07, -1.34110465e-07, 1, -1.78813963e-07, -1.34110465e-07, 1, -0.928476632, -0.371390641, 0, 1, 4.47034907e-08, 4.47034907e-08], 2.0e-6)
  assert_eq(geo.attrs[2].attr_type, 2)
  assert_eq(geo.attrs[2].data_type, 2)
  assert_eq(geo.attrs[2].num_components, 3)
  assert_eq(geo.attrs[2].unique_id, 2L)
  assert_eq(geo.attrs[2].is_float, false)
  draco_test_ints(geo.attrs[2].ints, [255L, 128L, 0L, 0L, 255L, 64L, 32L, 64L, 96L, 255L, 255L, 255L, 10L, 20L, 30L, 200L, 100L, 50L, 1L, 2L, 3L])
}


///|
#cfg(target = "native")
test "draco native decode tri_seq" {
  let geo = draco_test_decode(draco_fixture_tri_seq)
  assert_eq(geo.is_mesh, true)
  assert_eq(geo.num_points, 3)
  assert_eq(geo.faces, [0, 1, 2])
  assert_eq(geo.attrs.length(), 1)

  assert_eq(geo.attrs[0].attr_type, 0)
  assert_eq(geo.attrs[0].data_type, 9)
  assert_eq(geo.attrs[0].num_components, 3)
  assert_eq(geo.attrs[0].unique_id, 0L)
  assert_true(geo.attrs[0].is_float)
  draco_test_f32s(geo.attrs[0].floats, [0, 0, 0, 1, 0, 0, 0, 1, 0])
}


///|
#cfg(target = "native")
test "draco native decode mesh_full" {
  let geo = draco_test_decode(draco_fixture_mesh_full)
  assert_eq(geo.is_mesh, true)
  assert_eq(geo.num_points, 5)
  assert_eq(geo.faces, [0, 1, 4, 1, 2, 4, 2, 3, 4, 3, 0, 4])
  assert_eq(geo.attrs.length(), 6)

  assert_eq(geo.attrs[0].attr_type, 0)
  assert_eq(geo.attrs[0].data_type, 9)
  assert_eq(geo.attrs[0].num_components, 3)
  assert_eq(geo.attrs[0].unique_id, 0L)
  assert_true(geo.attrs[0].is_float)
  draco_test_f32s(geo.attrs[0].floats, [0, 0, 0, 1.00024426, 0, 0, 1.00024426, 1.00024426, 0, 0, 1.00024426, 0, 0.49975574, 0.49975574, 1.5])
  assert_eq(geo.attrs[1].attr_type, 1)
  assert_eq(geo.attrs[1].data_type, 9)
  assert_eq(geo.attrs[1].num_components, 3)
  assert_eq(geo.attrs[1].unique_id, 1L)
  assert_true(geo.attrs[1].is_float)
  draco_test_f32s_tol(geo.attrs[1].floats, [0, -3.7252903e-09, 1, 0.712652445, -5.26819255e-09, 0.701517224, 0, -3.7252903e-09, 1, 0, -3.7252903e-09, 1, -3.7252903e-09, 1, 0], 2.0e-6)
  assert_eq(geo.attrs[2].attr_type, 3)
  assert_eq(geo.attrs[2].data_type, 9)
  assert_eq(geo.attrs[2].num_components, 2)
  assert_eq(geo.attrs[2].unique_id, 2L)
  assert_true(geo.attrs[2].is_float)
  draco_test_f32s(geo.attrs[2].floats, [0, 0, 1, 0, 1, 1, 0, 1, 0.500488758, 0.250244379])
  assert_eq(geo.attrs[3].attr_type, 2)
  assert_eq(geo.attrs[3].data_type, 2)
  assert_eq(geo.attrs[3].num_components, 3)
  assert_eq(geo.attrs[3].unique_id, 3L)
  assert_eq(geo.attrs[3].is_float, false)
  draco_test_ints(geo.attrs[3].ints, [255L, 128L, 0L, 0L, 255L, 64L, 32L, 64L, 96L, 255L, 255L, 255L, 10L, 20L, 30L])
  assert_eq(geo.attrs[4].attr_type, 4)
  assert_eq(geo.attrs[4].data_type, 4)
  assert_eq(geo.attrs[4].num_components, 1)
  assert_eq(geo.attrs[4].unique_id, 4L)
  assert_eq(geo.attrs[4].is_float, false)
  draco_test_ints(geo.attrs[4].ints, [0L, 1000L, 65535L, 42L, 300L])
  assert_eq(geo.attrs[5].attr_type, 4)
  assert_eq(geo.attrs[5].data_type, 9)
  assert_eq(geo.attrs[5].num_components, 2)
  assert_eq(geo.attrs[5].unique_id, 5L)
  assert_true(geo.attrs[5].is_float)
  draco_test_f32s(geo.attrs[5].floats, [0.5, -1.25, 3.75, 0, -0.00100000005, 123.5, 2, 2, -7, 9.25])
}


///|
#cfg(target = "native")
test "draco native decode mesh_cc" {
  let geo = draco_test_decode(draco_fixture_mesh_cc)
  assert_eq(geo.is_mesh, true)
  assert_eq(geo.num_points, 5)
  assert_eq(geo.faces, [0, 1, 4, 1, 2, 4, 2, 3, 4, 3, 0, 4])
  assert_eq(geo.attrs.length(), 6)

  assert_eq(geo.attrs[0].attr_type, 0)
  assert_eq(geo.attrs[0].data_type, 9)
  assert_eq(geo.attrs[0].num_components, 3)
  assert_eq(geo.attrs[0].unique_id, 0L)
  assert_true(geo.attrs[0].is_float)
  draco_test_f32s(geo.attrs[0].floats, [0, 0, 0, 1.00024426, 0, 0, 1.00024426, 1.00024426, 0, 0, 1.00024426, 0, 0.49975574, 0.49975574, 1.5])
  assert_eq(geo.attrs[1].attr_type, 1)
  assert_eq(geo.attrs[1].data_type, 9)
  assert_eq(geo.attrs[1].num_components, 3)
  assert_eq(geo.attrs[1].unique_id, 1L)
  assert_true(geo.attrs[1].is_float)
  draco_test_f32s_tol(geo.attrs[1].floats, [0, -3.7252903e-09, 1, 0.712652445, -5.26819255e-09, 0.701517224, 0, -3.7252903e-09, 1, 0, -3.7252903e-09, 1, -3.7252903e-09, 1, 0], 2.0e-6)
  assert_eq(geo.attrs[2].attr_type, 3)
  assert_eq(geo.attrs[2].data_type, 9)
  assert_eq(geo.attrs[2].num_components, 2)
  assert_eq(geo.attrs[2].unique_id, 2L)
  assert_true(geo.attrs[2].is_float)
  draco_test_f32s(geo.attrs[2].floats, [0, 0, 1, 0, 1, 1, 0, 1, 0.500488758, 0.250244379])
  assert_eq(geo.attrs[3].attr_type, 2)
  assert_eq(geo.attrs[3].data_type, 2)
  assert_eq(geo.attrs[3].num_components, 3)
  assert_eq(geo.attrs[3].unique_id, 3L)
  assert_eq(geo.attrs[3].is_float, false)
  draco_test_ints(geo.attrs[3].ints, [255L, 128L, 0L, 0L, 255L, 64L, 32L, 64L, 96L, 255L, 255L, 255L, 10L, 20L, 30L])
  assert_eq(geo.attrs[4].attr_type, 4)
  assert_eq(geo.attrs[4].data_type, 4)
  assert_eq(geo.attrs[4].num_components, 1)
  assert_eq(geo.attrs[4].unique_id, 4L)
  assert_eq(geo.attrs[4].is_float, false)
  draco_test_ints(geo.attrs[4].ints, [0L, 1000L, 65535L, 42L, 300L])
  assert_eq(geo.attrs[5].attr_type, 4)
  assert_eq(geo.attrs[5].data_type, 9)
  assert_eq(geo.attrs[5].num_components, 2)
  assert_eq(geo.attrs[5].unique_id, 5L)
  assert_true(geo.attrs[5].is_float)
  draco_test_f32s(geo.attrs[5].floats, [0.5, -1.25, 3.75, 0, -0.00100000005, 123.5, 2, 2, -7, 9.25])
}


///|
#cfg(target = "native")
test "draco native decode pc_raw" {
  let geo = draco_test_decode(draco_fixture_pc_raw)
  assert_eq(geo.is_mesh, false)
  assert_eq(geo.num_points, 3)
  assert_eq(geo.faces, [])
  assert_eq(geo.attrs.length(), 2)

  assert_eq(geo.attrs[0].attr_type, 0)
  assert_eq(geo.attrs[0].data_type, 9)
  assert_eq(geo.attrs[0].num_components, 3)
  assert_eq(geo.attrs[0].unique_id, 0L)
  assert_true(geo.attrs[0].is_float)
  draco_test_f32s(geo.attrs[0].floats, [0, 0, 0, 1.5, 0.25, -2, 3, 2, 0.5])
  assert_eq(geo.attrs[1].attr_type, 4)
  assert_eq(geo.attrs[1].data_type, 5)
  assert_eq(geo.attrs[1].num_components, 1)
  assert_eq(geo.attrs[1].unique_id, 1L)
  assert_eq(geo.attrs[1].is_float, false)
  draco_test_ints(geo.attrs[1].ints, [-5L, 0L, 123456L])
}


///|
#cfg(target = "native")
test "draco native decode errors" {
  // Edgebreaker connectivity: unsupported on the native path by design.
  match draco_decode_geometry(draco_fixture_mesh_edgebreaker) {
    Err(msg) =>
      assert_eq(
        msg,
        "MESH_EDGEBREAKER_ENCODING connectivity decoding is not supported by the native Draco decoder.",
      )
    Ok(_) => fail("edgebreaker fixture unexpectedly decoded")
  }
  match draco_decode_geometry(draco_fixture_pc_kdtree) {
    Err(msg) =>
      assert_eq(
        msg,
        "POINT_CLOUD_KD_TREE_ENCODING point-cloud decoding is not supported by the native Draco decoder.",
      )
    Ok(_) => fail("kd-tree fixture unexpectedly decoded")
  }
  // Bad magic.
  let bad : Array[Int32] = [88, 82, 65, 67, 79, 2, 2, 1, 0, 0, 0]
  match draco_decode_geometry(bad) {
    Err(msg) => assert_eq(msg, "Not a Draco file.")
    Ok(_) => fail("bad-magic buffer unexpectedly decoded")
  }
  // Truncated mesh fixture.
  let truncated : Array[Int32] = Array::make(20, 0)
  let mut ti = 0
  while ti < 20 {
    truncated[ti] = draco_fixture_mesh_seq[ti]
    ti += 1
  }
  match draco_decode_geometry(truncated) {
    Err(_) => ()
    Ok(_) => fail("truncated buffer unexpectedly decoded")
  }
}

///|
#cfg(target = "native")
test "draco native loader named attributes" {
  let loader = DRACOLoader::new()
  let got : Ref[@core.BufferGeometry?] = Ref(None)
  let err : Ref[String] = Ref("")
  loader
  .decode_draco_file(
    draco_test_buffer(draco_fixture_mesh_seq),
    fn(g) { got.val = Some(g) },
    on_error=fn(e : JsValue) { err.val = e.get("message").cast() },
  )
  |> ignore
  assert_eq(err.val, "")
  guard got.val is Some(geometry) else {
    fail("expected decoded geometry")
  }
  guard geometry.get_index() is Some(index) else {
    fail("expected index")
  }
  assert_eq(
    index.array().to_array(),
    [
      0.0, 1.0, 4.0, 1.0, 2.0, 4.0, 2.0, 3.0, 4.0, 3.0, 0.0, 4.0, 0.0, 5.0,
      1.0, 2.0, 6.0, 4.0,
    ],
  )
  guard geometry.get_attribute("position") is Some(position) else {
    fail("expected position")
  }
  draco_test_f32s(
    position.array().to_array(),
    [
      -0.000488519669, -0.000244259834, -0.000488519669, 1.00048852,
      -0.000244259834, -0.000488519669, 1.00048852, 1.00073278,
      -0.000488519669, -0.000488519669, 1.00073278, -0.000488519669,
      0.50073278, 0.49951148, 1.50024414, -1.0, -0.5, 0.25012207, 2.0,
      0.49951148, -1.0,
    ],
  )
  // Color requested as Float32Array (loader default): uint8 values widen.
  guard geometry.get_attribute("color") is Some(color) else {
    fail("expected color")
  }
  assert_eq(
    color.array().to_array(),
    [
      255.0, 128.0, 0.0, 0.0, 255.0, 64.0, 32.0, 64.0, 96.0, 255.0, 255.0,
      255.0, 10.0, 20.0, 30.0, 200.0, 100.0, 50.0, 1.0, 2.0, 3.0,
    ],
  )
}

///|
#cfg(target = "native")
test "draco native loader glTF unique ids and types" {
  let loader = DRACOLoader::new()
  let got : Ref[@core.BufferGeometry?] = Ref(None)
  let err : Ref[String] = Ref("")
  let ids : Map[String, Int32] = Map([])
  ids["position"] = 0
  ids["uv"] = 2
  ids["label"] = 4
  ids["raw"] = 5
  let types : Map[String, String] = Map([])
  types["position"] = "Float32Array"
  types["uv"] = "Float32Array"
  types["label"] = "Uint16Array"
  // "raw" deliberately has no requested type beyond the default map read:
  // give it Float32Array explicitly.
  types["raw"] = "Float32Array"
  loader
  .decode_draco_file(
    draco_test_buffer(draco_fixture_mesh_full),
    fn(g) { got.val = Some(g) },
    attribute_ids=ids,
    attribute_types=types,
    on_error=fn(e : JsValue) { err.val = e.get("message").cast() },
  )
  |> ignore
  assert_eq(err.val, "")
  guard got.val is Some(geometry) else {
    fail("expected decoded geometry")
  }
  guard geometry.get_attribute("uv") is Some(uv) else {
    fail("expected uv")
  }
  draco_test_f32s(
    uv.array().to_array(),
    [0.0, 0.0, 1.0, 0.0, 1.0, 1.0, 0.0, 1.0, 0.500488758, 0.250244379],
  )
  guard geometry.get_attribute("label") is Some(label) else {
    fail("expected label")
  }
  assert_eq(
    label.array().to_array(),
    [0.0, 0.0, 1000.0, 0.0, 65535.0, 0.0, 42.0, 0.0, 300.0, 0.0],
  )
  guard geometry.get_attribute("raw") is Some(raw) else {
    fail("expected raw")
  }
  draco_test_f32s(
    raw.array().to_array(),
    [
      0.5, -1.25, 3.75, 0.0, -0.00100000005, 123.5, 2.0, 2.0, -7.0, 9.25,
    ],
  )
}

///|
#cfg(target = "native")
test "draco native interleaved stride for uint8 color" {
  let decoded = draco_test_decode(draco_fixture_mesh_seq)
  let ids : Map[String, JsValue] = Map([])
  ids["color"] = JsValue::NumV(2.0)
  let types : Map[String, JsValue] = Map([])
  types["color"] = JsValue::StrV("Uint8Array")
  let config = draco_task_config(
    JsValue::ObjV(ids),
    JsValue::ObjV(types),
    true,
    "linear",
  )
  let value = match draco_build_geometry_value(decoded, config) {
    Ok(v) => v
    Err(msg) => abort(msg)
  }
  let attrs = value.get("attributes")
  let first = match attrs {
    JsValue::ArrV(a) => a[0]
    _ => abort("attributes not an array")
  }
  // 3 uint8 components pad to a 4-byte stride (worker alignment rule).
  let stride_v : Double = first.get("stride").cast()
  assert_eq(stride_v, 4.0)
  match first.get("array") {
    JsValue::TaV(ta) => {
      assert_eq(ta.length(), 28)
      assert_eq(ta.get(0), 255.0)
      assert_eq(ta.get(3), 0.0)
      assert_eq(ta.get(4), 0.0)
      assert_eq(ta.get(5), 255.0)
    }
    _ => fail("expected typed array")
  }
}

///|
#cfg(target = "native")
test "draco native loader rejects edgebreaker" {
  let loader = DRACOLoader::new()
  let err : Ref[String] = Ref("")
  loader
  .decode_draco_file(
    draco_test_buffer(draco_fixture_mesh_edgebreaker),
    fn(_) { () },
    on_error=fn(e : JsValue) { err.val = e.get("message").cast() },
  )
  |> ignore
  assert_eq(
    err.val,
    "THREE.DRACOLoader: Decoding failed: MESH_EDGEBREAKER_ENCODING connectivity decoding is not supported by the native Draco decoder.",
  )
}
