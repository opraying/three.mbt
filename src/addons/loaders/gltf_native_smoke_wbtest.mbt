// Native-target smoke test for the GLTFLoader parser twins in gltf_js.mbt:
// a hand-built `.glb` (JSON chunk + BIN chunk with one triangle) parsed
// end-to-end through `GLTFLoader::parse`, plus direct checks of the
// DataView/text/JSON helper twins. Native only; the JS twins are covered by
// gltf_loader_wbtest.mbt.

///|
#cfg(target="native")
fn gltf_smoke_push_u32(bytes : Array[Int32], value : Int32) -> Unit {
  let mut shift = 0
  while shift < 32 {
    bytes.push((value >> shift) & 0xFF)
    shift += 8
  }
}

///|
/// Builds a minimal `.glb` from `json` text and raw BIN-chunk bytes (both
/// chunks padded to a 4-byte boundary, as the format requires).
#cfg(target="native")
fn gltf_smoke_glb(json : String, bin : Array[Int32]) -> JsValue {
  let text = gltf_utf8_encode_string(json)
  let json_len = (text.length() + 3) / 4 * 4
  let bin_len = (bin.length() + 3) / 4 * 4
  let total = 12 + 8 + json_len + 8 + bin_len
  let bytes : Array[Int32] = []
  for b in [0x67, 0x6C, 0x54, 0x46] {
    bytes.push(b)
  }
  gltf_smoke_push_u32(bytes, 2)
  gltf_smoke_push_u32(bytes, total)
  gltf_smoke_push_u32(bytes, json_len)
  gltf_smoke_push_u32(bytes, 0x4E4F534A)
  for b in text {
    bytes.push(b)
  }
  while bytes.length() < 12 + 8 + json_len {
    bytes.push(0x20)
  }
  gltf_smoke_push_u32(bytes, bin_len)
  gltf_smoke_push_u32(bytes, 0x004E4942)
  for b in bin {
    bytes.push(b)
  }
  while bytes.length() < total {
    bytes.push(0)
  }
  gltf_native_buffer_value(bytes)
}

///|
#cfg(target="native")
async test "GLTFLoader parses a binary glTF natively" {
  // BIN: three Float32 VEC3 positions ((0,0,0), (1,0,0), (0,1,0)) then
  // three Uint16 indices (0, 1, 2). Float32 1.0 little-endian is
  // 00 00 80 3F; 0.0 is four zero bytes.
  let bin : Array[Int32] = [
    // vertex 0: (0, 0, 0)
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    // vertex 1: (1, 0, 0)
     0, 0, 0x80, 0x3F, 0, 0, 0, 0, 0, 0, 0, 0,
    // vertex 2: (0, 1, 0)
     0, 0, 0, 0, 0, 0, 0x80, 0x3F, 0, 0, 0, 0,
    // indices
     0, 0, 1, 0, 2, 0,
  ]
  let json = [
    "{\"asset\":{\"version\":\"2.0\"},\"scene\":0,\"scenes\":[{\"nodes\":[0]}],",
    "\"nodes\":[{\"name\":\"triangle\",\"mesh\":0}],", "\"meshes\":[{\"primitives\":[{\"attributes\":{\"POSITION\":0},",
    "\"indices\":1,\"material\":0}]}],", "\"materials\":[{\"pbrMetallicRoughness\":{\"baseColorFactor\":",
    "[1,0,0,1],\"metallicFactor\":0,\"roughnessFactor\":1}}],", "\"buffers\":[{\"byteLength\":42}],",
    "\"bufferViews\":[", "{\"buffer\":0,\"byteOffset\":0,\"byteLength\":36},", "{\"buffer\":0,\"byteOffset\":36,\"byteLength\":6}],",
    "\"accessors\":[", "{\"bufferView\":0,\"componentType\":5126,\"count\":3,\"type\":\"VEC3\",",
    "\"min\":[0,0,0],\"max\":[1,1,0]},", "{\"bufferView\":1,\"componentType\":5123,\"count\":3,\"type\":\"SCALAR\"}]}",
  ].join("")
  let glb = gltf_smoke_glb(json, bin)
  let result = @base_loaders.loader_promise(fn(resolve, reject) {
    GLTFLoader::new().parse(glb, "", resolve, on_error=reject)
  })
  assert_eq(result.scenes.length(), 1)
  assert_eq(result.animations.length(), 0)
  let scene = result.scene.unwrap()
  assert_eq(scene.children.length(), 1)
  let mesh = scene.children[0]
  match mesh.kind {
    Mesh(_) => ()
    _ => fail("expected a Mesh node")
  }
  assert_eq(mesh.name, "triangle")
  guard mesh.get_geometry() is Some(geometry) else {
    fail("expected a mesh with geometry")
  }
  guard geometry.get_attribute("position") is Some(position) else {
    fail("expected a POSITION attribute")
  }
  assert_eq(position.item_size(), 3)
  assert_eq(position.array().length(), 9)
  assert_eq(position.array().to_array(), [0.0, 0, 0, 1, 0, 0, 0, 1, 0])
  guard geometry.get_index() is Some(index) else {
    fail("expected an index attribute")
  }
  assert_eq(index.array().to_array(), [0.0, 1, 2])
  match mesh.get_material() {
    Some(Single(material)) => assert_true(material.is_mesh_standard_material())
    _ => fail("expected a single MeshStandardMaterial")
  }
}

///|
#cfg(target="native")
test "native GLTF DataView, text and JSON helpers" {
  // Little-endian 0x12345678 followed by the Float32 1.0 bit pattern.
  let buf = gltf_native_buffer_value([
    0x78, 0x56, 0x34, 0x12, 0x00, 0x00, 0x80, 0x3F,
  ])
  assert_eq(gltf_get_uint8(buf, 0), 0x78)
  assert_eq(gltf_get_uint16(buf, 0, true), 0x5678)
  assert_eq(gltf_get_uint16(buf, 0, false), 0x7856)
  assert_eq(gltf_get_uint32(buf, 0, 0), 305419896.0)
  assert_eq(gltf_get_uint32_le(buf, 0, true), 305419896.0)
  assert_eq(gltf_get_float32(buf, 4, true), 1.0)
  // Float64 1.0, little- then big-endian.
  let f64le = gltf_native_buffer_value([0, 0, 0, 0, 0, 0, 0xF0, 0x3F])
  assert_eq(gltf_get_float64(f64le, 0, true), 1.0)
  let f64be = gltf_native_buffer_value([0x3F, 0xF0, 0, 0, 0, 0, 0, 0])
  assert_eq(gltf_get_float64(f64be, 0, false), 1.0)
  // Magic / BOM handling / replacement characters.
  let magic_buf = gltf_native_buffer_value([0x67, 0x6C, 0x54, 0x46, 2, 0, 0, 0])
  assert_eq(gltf_decode_magic(magic_buf), "glTF")
  let bom_buf = gltf_native_buffer_value([0xEF, 0xBB, 0xBF, 0x7B, 0x7D])
  assert_eq(gltf_decode_all(bom_buf), "{}")
  let bad_buf = gltf_native_buffer_value([0xFF])
  let bad_chars : Array[Char] = gltf_decode_all(bad_buf).iter().collect()
  assert_eq(bad_chars, [(0xFFFD).unsafe_to_char()])
  // Slicing copies and clamps like ArrayBuffer.prototype.slice.
  let sliced = gltf_slice(buf, 4, 8)
  assert_eq(gltf_byte_length(sliced), 4)
  assert_eq(gltf_get_uint32(sliced, 0, 0), 1065353216.0)
  // JSON.parse semantics, including the unsupported-asset check.
  let supported = gltf_json_parse(
    gltf_js_string("{\"asset\":{\"version\":\"2.0\"}}"),
  )
  assert_false(gltf_unsupported_asset(supported))
  let legacy = gltf_json_parse(
    gltf_js_string("{\"asset\":{\"version\":\"1.0\"}}"),
  )
  assert_true(gltf_unsupported_asset(legacy))
  // JS truthiness / coercion corners of the value helpers.
  assert_false(gltf_truthy(JsValue::StrV("")))
  assert_true(gltf_truthy(JsValue::StrV("false")))
  assert_eq(gltf_string(JsValue::NumV(2.0)), "2")
  assert_eq(
    gltf_string(
      JsValue::ArrV([JsValue::NumV(1), JsValue::Null, JsValue::BoolV(true)]),
    ),
    "1,,true",
  )
  assert_true(
    gltf_equals_number(gltf_at(JsValue::from_json(@json.parse("[3]")), 0), 3.0),
  )
}

///|
/// A `bufferView` image goes through `gltf_create_object_url` into
/// the loaders blob registry and loads end-to-end (TextureLoader ->
/// ImageLoader -> native fetch) as the material's base-color texture.
#cfg(target="native")
async test "GLTFLoader loads a bufferView PNG image natively" {
  // Same triangle BIN prefix as the geometry smoke above, followed
  // by a 1x1 gray+alpha PNG (68 bytes).
  let bin : Array[Int32] = [
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0x80, 0x3F, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0x80, 0x3F, 0, 0, 0, 0, 0, 0, 1, 0, 2, 0, 0x89, 0x50, 0x4E,
    0x47, 0x0D, 0x0A, 0x1A, 0x0A, 0, 0, 0, 13, 0x49, 0x48, 0x44, 0x52, 0, 0, 0, 1,
    0, 0, 0, 1, 8, 4, 0, 0, 0, 0xB5, 0x1C, 0x0C, 2, 0, 0, 0, 11, 0x49, 0x44, 0x41,
    0x54, 0x78, 0xDA, 0x63, 0xFC, 0x5F, 0x0F, 0, 3, 3, 2, 0, 0xEF, 0xA2, 0xA7, 0x5B,
    0, 0, 0, 0, 0x49, 0x45, 0x4E, 0x44, 0xAE, 0x42, 0x60, 0x82,
  ]
  let json = [
    "{\"asset\":{\"version\":\"2.0\"},\"scene\":0,\"scenes\":[{\"nodes\":[0]}],",
    "\"nodes\":[{\"name\":\"triangle\",\"mesh\":0}],", "\"meshes\":[{\"primitives\":[{\"attributes\":{\"POSITION\":0},",
    "\"indices\":1,\"material\":0}]}],", "\"materials\":[{\"pbrMetallicRoughness\":{\"baseColorTexture\":{\"index\":0},\"metallicFactor\":0,\"roughnessFactor\":1}}],",
    "\"buffers\":[{\"byteLength\":110}],", "\"images\":[{\"mimeType\":\"image/png\",\"bufferView\":2}],",
    "\"textures\":[{\"source\":0}],", "\"bufferViews\":[", "{\"buffer\":0,\"byteOffset\":0,\"byteLength\":36},",
    "{\"buffer\":0,\"byteOffset\":36,\"byteLength\":6},", "{\"buffer\":0,\"byteOffset\":42,\"byteLength\":68}],",
    "\"accessors\":[", "{\"bufferView\":0,\"componentType\":5126,\"count\":3,\"type\":\"VEC3\",",
    "\"min\":[0,0,0],\"max\":[1,1,0]},", "{\"bufferView\":1,\"componentType\":5123,\"count\":3,\"type\":\"SCALAR\"}]}",
  ].join("")
  let glb = gltf_smoke_glb(json, bin)
  let result = @base_loaders.loader_promise(fn(resolve, reject) {
    GLTFLoader::new().parse(glb, "", resolve, on_error=reject)
  })
  let scene = result.scene.unwrap()
  let mesh = scene.children[0]
  match mesh.get_material() {
    Some(Single(material)) => {
      guard material.map is Some(texture) else {
        fail("expected a base color texture from the bufferView image")
      }
      assert_eq(texture.width(), 1.0)
      assert_eq(texture.height(), 1.0)
      assert_eq(texture.image().width(), 1.0)
      assert_eq(texture.image().height(), 1.0)
    }
    _ => fail("expected a single material with a base color texture")
  }
}

// Native byte-access helpers only these tests use.

///|
/// UTF-8 encoding, for building test fixtures natively.
#cfg(target="native")
fn gltf_utf8_encode_string(s : String) -> Array[Int32] {
  let out : Array[Int32] = []
  for c in s {
    let cp = c.to_int()
    if cp < 0x80 {
      out.push(cp)
    } else if cp < 0x800 {
      out.push(0xC0 | (cp >> 6))
      out.push(0x80 | (cp & 0x3F))
    } else if cp < 0x10000 {
      out.push(0xE0 | (cp >> 12))
      out.push(0x80 | ((cp >> 6) & 0x3F))
      out.push(0x80 | (cp & 0x3F))
    } else {
      out.push(0xF0 | (cp >> 18))
      out.push(0x80 | ((cp >> 12) & 0x3F))
      out.push(0x80 | ((cp >> 6) & 0x3F))
      out.push(0x80 | (cp & 0x3F))
    }
  }
  out
}

///|
#cfg(target="native")
fn gltf_get_uint8(buffer : JsValue, index : Int32) -> Int32 {
  let bytes = gltf_native_buffer_bytes(buffer)
  gltf_dv_read_uint(bytes, index, 1, true).to_int()
}

///|
#cfg(target="native")
fn gltf_get_uint16(
  buffer : JsValue,
  index : Int32,
  little_endian : Bool,
) -> Int32 {
  let bytes = gltf_native_buffer_bytes(buffer)
  gltf_dv_read_uint(bytes, index, 2, little_endian).to_int()
}

///|
#cfg(target="native")
fn gltf_get_uint32_le(
  buffer : JsValue,
  index : Int32,
  little_endian : Bool,
) -> Double {
  let bytes = gltf_native_buffer_bytes(buffer)
  gltf_dv_read_uint(bytes, index, 4, little_endian).to_double()
}

///|
#cfg(target="native")
fn gltf_get_float32(
  buffer : JsValue,
  index : Int32,
  little_endian : Bool,
) -> Double {
  let bytes = gltf_native_buffer_bytes(buffer)
  let bits = gltf_dv_read_uint(bytes, index, 4, little_endian).to_uint()
  gltf_dv_float32_from_bits(bits)
}

///|
#cfg(target="native")
fn gltf_get_float64(
  buffer : JsValue,
  index : Int32,
  little_endian : Bool,
) -> Double {
  let bytes = gltf_native_buffer_bytes(buffer)
  let bits = gltf_dv_read_uint(bytes, index, 8, little_endian)
  bits.reinterpret_as_int64().reinterpret_as_double()
}

///|
/// `buffer.byteLength`.
#cfg(target="native")
fn gltf_byte_length(buffer : JsValue) -> Int32 {
  gltf_native_buffer_bytes(buffer).length()
}
