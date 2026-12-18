// Native-target Draco decoder: a MoonBit port of Google Draco's sequential
// bitstream decoders (Apache 2.0), following
// `compression/decode.cc`, `point_cloud/point_cloud_sequential_decoder.cc`,
// `mesh/mesh_sequential_decoder.cc`,
// `attributes/sequential_attribute_decoders_controller.cc` (and the
// generic/integer/quantization/normal sequential decoders),
// `entropy/symbol_decoding.cc` + `entropy/rans_symbol_decoder.h` + `ans.h`
// (rANS), and the prediction-scheme transforms Draco uses on the sequential
// path (wrap-around delta, normal octahedron, canonicalized variant).
//
// Covered bitstreams: POINT_CLOUD_SEQUENTIAL_ENCODING point clouds and
// MESH_SEQUENTIAL_ENCODING meshes (both raw-index connectivity and
// entropy-coded difference connectivity), bitstream versions 2.0-2.3
// (point cloud) / 2.0-2.2 (mesh) with the pre-2.2 / pre-2.0 field variants
// those versions imply. Draco has no triangle-strip encoding method; the
// sequential mesh path emits faces as index triples, which is what covers
// triangle-soup/stripped inputs after the encoder's own conversion.
//
// Not covered (upstream-style failures, see `draco_decode_geometry`):
// Edgebreaker mesh connectivity (MESH_EDGEBREAKER_ENCODING), the predictive
// and valence edgebreaker variants behind it, POINT_CLOUD_KD_TREE_ENCODING,
// and KD-tree/traversal attribute encoders. Those need the corner-table
// traversal machinery and are rejected with a Decoding-failed error instead
// of the JS worker's WASM module.
//
// Attribute handling mirrors the JS worker (`DRACOLoader`'s
// `decodeGeometry`/`decodeAttribute`): quantization and octahedral
// transforms are inverted here (the raw Draco decode level), values are
// then converted elementwise to the TypedArray type the task config asks
// for, with the worker's 4-byte-aligned stride padding for interleaved
// attributes. Failures reject with
// `THREE.DRACOLoader: Decoding failed: <upstream status message>`.

///|
/// JS truthiness for the values `create_geometry` inspects.
#cfg(target="native")
fn draco_truthy(value : JsValue) -> Bool {
  match value {
    JsValue::Undefined | JsValue::Null => false
    JsValue::BoolV(b) => b
    JsValue::NumV(n) => n != 0.0 && n == n
    JsValue::StrV(s) => !s.is_empty()
    _ => true
  }
}

///|
#cfg(target="native")
fn draco_is_float32_array(array : JsValue) -> Bool {
  match array {
    JsValue::TaV(ta) => ta.type_name() == "Float32Array"
    _ => false
  }
}

///|
#cfg(target="native")
fn draco_console_warn(message : String) -> Unit {
  eprintln(message)
}

///|
#cfg(target="native")
fn draco_console_log(message : String, value : JsValue) -> Unit {
  eprintln(message + " " + gltf_string(value))
}

///|
#cfg(target="native")
fn draco_worker_terminate(worker : DracoJsWorker) -> Unit {
  ignore(worker)
}

///|
#cfg(target="native")
fn draco_revoke_object_url(url : String) -> Unit {
  ignore(url)
}

///|
#cfg(target="native")
fn draco_task_config(
  attribute_ids : JsValue,
  attribute_types : JsValue,
  use_unique_ids : Bool,
  vertex_color_space : String,
) -> JsValue {
  let obj : Map[String, JsValue] = Map([])
  obj["attributeIDs"] = attribute_ids
  obj["attributeTypes"] = attribute_types
  obj["useUniqueIDs"] = JsValue::BoolV(use_unique_ids)
  obj["vertexColorSpace"] = JsValue::StrV(vertex_color_space)
  JsValue::ObjV(obj)
}

///|
/// The native decoder needs no library download or worker: the init
/// promise is already resolved.
#cfg(target="native")
fn DRACOLoader::init_decoder(self : DRACOLoader) -> @utils.AddonPromise {
  ignore(self)
  @utils.AddonPromise::resolve_undefined()
}

///|
/// Native `decodeGeometry`: decode in-process and resolve with the same
/// `{ geometry }` message shape the JS worker posts, so the shared
/// `create_geometry` conversion applies unchanged.
#cfg(target="native")
fn DRACOLoader::decode_geometry(
  self : DRACOLoader,
  buffer : JsValue,
  task_config : JsValue,
) -> @utils.AddonPromise {
  let bytes = gltf_native_buffer_bytes(buffer)
  let fail = fn(msg : String) -> @utils.AddonPromise {
    @utils.AddonPromise::reject(
      @utils.addon_new_error("THREE.DRACOLoader: Decoding failed: " + msg),
    )
  }
  match draco_decode_geometry(bytes) {
    Err(msg) => fail(msg)
    Ok(decoded) =>
      match draco_build_geometry_value(decoded, task_config) {
        Err(msg) => fail(msg)
        Ok(geometry_data) => {
          let message : Map[String, JsValue] = Map([])
          message["geometry"] = geometry_data
          @utils.AddonPromise::resolve(JsValue::ObjV(message)).then_((
            m : JsValue,
          ) => self.create_geometry(m.get("geometry")))
        }
      }
  }
}

// ---------------------------------------------------------------------------
// Byte reader (upstream `DecoderBuffer`: little-endian fixed fields,
// LEB128 varints, and LSB-first bit segments for tagged symbol coding).

///|
#cfg(target="native")
priv struct DracoRd {
  data : Array[Int32]
  mut pos : Int32
  mut ver_major : Int32
  mut ver_minor : Int32
  mut err : String
}

///|
#cfg(target="native")
fn DracoRd::remaining(self : DracoRd) -> Int32 {
  self.data.length() - self.pos
}

///|
#cfg(target="native")
fn DracoRd::fail(self : DracoRd, msg : String) -> Unit {
  self.err = msg
}

///|
#cfg(target="native")
fn DracoRd::version_at_least(
  self : DracoRd,
  major : Int32,
  minor : Int32,
) -> Bool {
  self.ver_major > major || (self.ver_major == major && self.ver_minor >= minor)
}

///|
#cfg(target="native")
fn DracoRd::read_byte(self : DracoRd) -> Int32? {
  if self.pos < 0 || self.pos >= self.data.length() {
    self.fail("Failed to parse Draco header.")
    return None
  }
  let b = self.data[self.pos]
  self.pos += 1
  Some(b & 255)
}

///|
#cfg(target="native")
fn DracoRd::read_bytes(self : DracoRd, count : Int32) -> Array[Int32]? {
  if count < 0 || self.pos + count > self.data.length() {
    self.fail("Failed to parse Draco header.")
    return None
  }
  let out : Array[Int32] = Array::make(count, 0)
  let mut i = 0
  while i < count {
    out[i] = self.data[self.pos + i] & 255
    i += 1
  }
  self.pos += count
  Some(out)
}

///|
#cfg(target="native")
fn DracoRd::read_u16(self : DracoRd) -> Int32? {
  match self.read_bytes(2) {
    Some(b) => Some(b[0] | (b[1] << 8))
    None => None
  }
}

///|
#cfg(target="native")
fn DracoRd::read_u32(self : DracoRd) -> Int64? {
  match self.read_bytes(4) {
    Some(b) =>
      Some(
        b[0].to_int64() |
        (b[1].to_int64() << 8) |
        (b[2].to_int64() << 16) |
        (b[3].to_int64() << 24),
      )
    None => None
  }
}

///|
#cfg(target="native")
fn DracoRd::read_i32(self : DracoRd) -> Int64? {
  match self.read_u32() {
    Some(v) => Some(draco_sign32(v))
    None => None
  }
}

///|
#cfg(target="native")
fn DracoRd::read_u64(self : DracoRd) -> Int64? {
  match self.read_bytes(8) {
    Some(b) => {
      let mut v = 0L
      let mut i = 7
      while i >= 0 {
        v = (v << 8) | b[i].to_int64()
        i -= 1
      }
      Some(v)
    }
    None => None
  }
}

///|
/// LEB128 varint (upstream `DecodeVarintUnsigned`): least significant
/// 7-bit group first, continuation bit 0x80, at most `max_bytes` bytes.
#cfg(target="native")
fn DracoRd::read_varint(self : DracoRd, max_bytes : Int32) -> Int64? {
  let mut result = 0L
  let mut shift = 0
  let mut count = 0
  while true {
    match self.read_byte() {
      Some(b) => {
        result = result | ((b & 127).to_int64() << shift)
        count += 1
        if (b & 128) == 0 {
          return Some(result)
        }
        if count >= max_bytes {
          self.fail("Failed to decode geometry data.")
          return None
        }
        shift += 7
      }
      None => return None
    }
  }
  None
}

///|
#cfg(target="native")
fn DracoRd::read_varint32(self : DracoRd) -> Int64? {
  match self.read_varint(5) {
    Some(v) => Some(v & 4294967295L)
    None => None
  }
}

///|
#cfg(target="native")
fn DracoRd::read_varint64(self : DracoRd) -> Int64? {
  self.read_varint(10)
}

///|
/// Wrap an unsigned 32-bit pattern into the signed `Int32` range.
#cfg(target="native")
fn draco_sign32(v : Int64) -> Int64 {
  let m = v & 4294967295L
  if m >= 2147483648L {
    m - 4294967296L
  } else {
    m
  }
}

///|
#cfg(target="native")
fn draco_mask32(v : Int64) -> Int64 {
  v & 4294967295L
}

///|
/// Exact power of two as a double (arguments here stay within +-1074).
#cfg(target="native")
fn draco_pow2(e : Int32) -> Double {
  let mut value = 1.0
  let mut k = if e < 0 { -e } else { e }
  while k > 0 {
    value = if e < 0 { value / 2.0 } else { value * 2.0 }
    k -= 1
  }
  value
}

///|
/// Float32 bits (as an unsigned 32-bit pattern in `Int64`) to double.
#cfg(target="native")
fn draco_f32_from_bits(bits : Int64) -> Double {
  let sign = if (bits & 2147483648L) != 0L { -1.0 } else { 1.0 }
  let exp = ((bits >> 23) & 255L).to_int()
  let frac = (bits & 8388607L).to_double()
  if exp == 255 {
    if frac == 0.0 {
      sign * (1.0 / 0.0)
    } else {
      0.0 / 0.0
    }
  } else if exp == 0 {
    sign * frac * draco_pow2(-149)
  } else {
    sign * (1.0 + frac / 8388608.0) * draco_pow2(exp - 127)
  }
}

///|
/// Round a double to float32 precision (upstream computes in `float`).
#cfg(target="native")
fn draco_f32(x : Double) -> Double {
  Float::from_double(x).to_double()
}

///|
#cfg(target="native")
fn DracoRd::read_f32(self : DracoRd) -> Double? {
  match self.read_u32() {
    Some(bits) => Some(draco_f32_from_bits(bits))
    None => None
  }
}

///|
#cfg(target="native")
fn DracoRd::read_f64(self : DracoRd) -> Double? {
  match self.read_bytes(8) {
    Some(b) => {
      let mut u = 0L
      let mut i = 7
      while i >= 0 {
        u = (u << 8) | b[i].to_int64()
        i -= 1
      }
      Some(u.reinterpret_as_double())
    }
    None => None
  }
}

// ---------------------------------------------------------------------------
// rANS symbol decoding (upstream `ans.h` `RAnsDecoder` +
// `rans_symbol_decoder.h`). The stream is read backwards from its tail:
// frequency tables are normalised to `rans_precision` (clamped formula in
// `rans_symbol_coding.h`), and the state is renormalised byte by byte.

///|
#cfg(target="native")
priv struct DracoRans {
  lut : Array[Int32]
  probs : Array[Int64]
  cum : Array[Int64]
  mut seg : Array[Int32]
  mut state : Int64
  mut buf_off : Int32
  precision : Int64
  l_base : Int64
}

///|
#cfg(target="native")
fn draco_rans_precision_bits(symbols_bit_length : Int32) -> Int32 {
  let unclamped = 3 * symbols_bit_length / 2
  if unclamped < 12 {
    12
  } else if unclamped > 20 {
    20
  } else {
    unclamped
  }
}

///|
/// Read the probability table (`RAnsSymbolDecoder::Create`). Returns
/// `None` on malformed input, mirroring upstream's `false`.
#cfg(target="native")
fn draco_rans_create(rd : DracoRd, symbols_bit_length : Int32) -> DracoRans? {
  let num_symbols_v = if rd.version_at_least(2, 0) {
    rd.read_varint32()
  } else {
    rd.read_u32()
  }
  let num_symbols = match num_symbols_v {
    Some(v) => v
    None => return None
  }
  if num_symbols / 64 > rd.remaining().to_int64() {
    rd.fail("Failed to decode geometry data.")
    return None
  }
  if num_symbols > 268435456L {
    rd.fail("Failed to decode geometry data.")
    return None
  }
  let n = num_symbols.to_int()
  let probs : Array[Int64] = Array::make(n, 0L)
  let precision_bits = draco_rans_precision_bits(symbols_bit_length)
  let precision = (1 << precision_bits).to_int64()
  if n > 0 {
    let mut i = 0
    while i < n {
      let prob_data = match rd.read_byte() {
        Some(b) => b
        None => return None
      }
      let token = prob_data & 3
      if token == 3 {
        let offset = prob_data >> 2
        if i + offset >= n {
          rd.fail("Failed to decode geometry data.")
          return None
        }
        let mut j = 0
        while j <= offset {
          probs[i + j] = 0L
          j += 1
        }
        i += offset
      } else {
        let mut prob = (prob_data >> 2).to_int64()
        let mut b = 0
        while b < token {
          let eb = match rd.read_byte() {
            Some(v) => v
            None => return None
          }
          prob = prob | (eb.to_int64() << (8 * (b + 1) - 2))
          b += 1
        }
        probs[i] = prob
      }
      i += 1
    }
  }
  // Build the lookup table; frequencies must sum to the precision.
  let lut : Array[Int32] = Array::make(precision.to_int(), 0)
  let cum : Array[Int64] = Array::make(n, 0L)
  let mut cum_prob = 0L
  let mut act_prob = 0L
  let mut i = 0
  while i < n {
    cum[i] = cum_prob
    cum_prob += probs[i]
    if cum_prob > precision {
      rd.fail("Failed to decode geometry data.")
      return None
    }
    let mut j = act_prob
    while j < cum_prob {
      lut[j.to_int()] = i
      j += 1L
    }
    act_prob = cum_prob
    i += 1
  }
  if cum_prob != precision {
    rd.fail("Failed to decode geometry data.")
    return None
  }
  Some({
    lut,
    probs,
    cum,
    seg: [],
    state: 0L,
    buf_off: 0,
    precision,
    l_base: precision * 4L,
  })
}

///|
/// `RAnsSymbolDecoder::StartDecoding`: consume the varint byte count,
/// advance the reader past the rANS segment, and initialise the state
/// from the segment tail.
#cfg(target="native")
fn draco_rans_start(rd : DracoRd, dec : DracoRans) -> Bool {
  let bytes_encoded_v = if rd.version_at_least(2, 0) {
    rd.read_varint64()
  } else {
    rd.read_u64()
  }
  let bytes_encoded = match bytes_encoded_v {
    Some(v) => v
    None => return false
  }
  if bytes_encoded < 0L || bytes_encoded > rd.remaining().to_int64() {
    rd.fail("Failed to decode geometry data.")
    return false
  }
  let count = bytes_encoded.to_int()
  let seg = match rd.read_bytes(count) {
    Some(s) => s
    None => return false
  }
  dec.seg = seg
  if count < 1 {
    rd.fail("Failed to decode geometry data.")
    return false
  }
  let x = seg[count - 1] >> 6
  let (state0, off0) = if x == 0 {
    (seg[count - 1].to_int64() & 63L, count - 1)
  } else if x == 1 {
    if count < 2 {
      rd.fail("Failed to decode geometry data.")
      return false
    }
    (
      (seg[count - 2].to_int64() | (seg[count - 1].to_int64() << 8)) & 16383L,
      count - 2,
    )
  } else if x == 2 {
    if count < 3 {
      rd.fail("Failed to decode geometry data.")
      return false
    }
    (
      (
        seg[count - 3].to_int64() |
        (seg[count - 2].to_int64() << 8) |
        (seg[count - 1].to_int64() << 16)
      ) &
      4194303L,
      count - 3,
    )
  } else {
    if count < 4 {
      rd.fail("Failed to decode geometry data.")
      return false
    }
    (
      (
        seg[count - 4].to_int64() |
        (seg[count - 3].to_int64() << 8) |
        (seg[count - 2].to_int64() << 16) |
        (seg[count - 1].to_int64() << 24)
      ) &
      1073741823L,
      count - 4,
    )
  }
  let state = state0 + dec.l_base
  if state >= dec.l_base * 256L {
    rd.fail("Failed to decode geometry data.")
    return false
  }
  dec.state = state
  dec.buf_off = off0
  true
}

///|
/// One rANS symbol (`RAnsDecoder::rans_read`).
#cfg(target="native")
fn draco_rans_read(dec : DracoRans) -> Int64 {
  while dec.state < dec.l_base && dec.buf_off > 0 {
    dec.buf_off -= 1
    dec.state = dec.state * 256L + dec.seg[dec.buf_off].to_int64()
  }
  let quo = dec.state / dec.precision
  let rem = dec.state % dec.precision
  let sym = dec.lut[rem.to_int()]
  dec.state = quo * dec.probs[sym] + rem - dec.cum[sym]
  sym.to_int64()
}

///|
/// LSB-first bit reader over the reader's remaining bytes (upstream
/// `DecoderBuffer::BitDecoder`); bits past the end read as zero, as
/// upstream does.
#cfg(target="native")
fn draco_get_bits(
  data : Array[Int32],
  seg_start : Int32,
  bit_off : Ref[Int32],
  nbits : Int32,
) -> Int64 {
  let mut value = 0L
  let mut i = 0
  while i < nbits {
    let off = bit_off.val + i
    let byte_idx = seg_start + (off >> 3)
    if byte_idx >= seg_start && byte_idx < data.length() {
      let bit = (data[byte_idx] >> (off & 7)) & 1
      value = value | (bit.to_int64() << i)
    }
    i += 1
  }
  bit_off.val += nbits
  value
}

///|
/// `DecodeSymbols` (upstream `symbol_decoding.cc`): scheme byte 0 =
/// tagged (rANS bit-length tags + direct bits), 1 = raw rANS symbols.
#cfg(target="native")
fn draco_decode_symbols(
  rd : DracoRd,
  num_values : Int32,
  num_components : Int32,
) -> Array[Int64]? {
  if num_values == 0 {
    return Some([])
  }
  if num_components <= 0 {
    rd.fail("Failed to decode geometry data.")
    return None
  }
  let scheme = match rd.read_byte() {
    Some(b) => b
    None => return None
  }
  if scheme == 0 {
    // Tagged symbols.
    let tag_dec = match draco_rans_create(rd, 5) {
      Some(d) => d
      None => return None
    }
    if !draco_rans_start(rd, tag_dec) {
      return None
    }
    let out : Array[Int64] = Array::make(num_values, 0L)
    let seg_start = rd.pos
    let bit_off : Ref[Int32] = Ref(0)
    let mut value_id = 0
    let mut i = 0
    while i < num_values {
      let bit_length = draco_rans_read(tag_dec).to_int()
      if bit_length > 32 {
        rd.fail("Failed to decode geometry data.")
        return None
      }
      let mut j = 0
      while j < num_components {
        if value_id >= num_values {
          rd.fail("Failed to decode geometry data.")
          return None
        }
        out[value_id] = draco_get_bits(rd.data, seg_start, bit_off, bit_length)
        value_id += 1
        j += 1
      }
      i += num_components
    }
    rd.pos = seg_start + (bit_off.val + 7) / 8
    Some(out)
  } else if scheme == 1 {
    let max_bit_length = match rd.read_byte() {
      Some(b) => b
      None => return None
    }
    if max_bit_length < 1 || max_bit_length > 18 {
      rd.fail("Failed to decode geometry data.")
      return None
    }
    let dec = match draco_rans_create(rd, max_bit_length) {
      Some(d) => d
      None => return None
    }
    if dec.probs.length() == 0 {
      rd.fail("Failed to decode geometry data.")
      return None
    }
    if !draco_rans_start(rd, dec) {
      return None
    }
    let out : Array[Int64] = Array::make(num_values, 0L)
    let mut i = 0
    while i < num_values {
      out[i] = draco_rans_read(dec)
      i += 1
    }
    Some(out)
  } else {
    rd.fail("Failed to decode geometry data.")
    None
  }
}

// ---------------------------------------------------------------------------
// Prediction-scheme transforms on the sequential path. Upstream's
// sequential decoders have no corner table / attribute encoding data, so
// every mesh prediction method falls back to delta prediction
// (`CreatePredictionSchemeForDecoder`); only the transform varies:
// wrap-around delta for integer/quantization attributes, and the normal
// octahedron (canonicalized) transform for normals.

///|
/// Scheme kinds after creation: 0 = none, 1 = wrap delta,
/// 2 = normal octahedron, 3 = normal octahedron canonicalized.
#cfg(target="native")
#warnings("-unused_field")
priv struct DracoAttrState {
  attr_type : Int32
  data_type : Int32
  num_components : Int32
  normalized : Bool
  unique_id : Int64
  mut decoder_type : Int32
  mut portable : Array[Int64]
  mut scheme_kind : Int32
  mut wrap_min : Int64
  mut wrap_max : Int64
  mut wrap_max_dif : Int64
  mut octa_center : Int64
  mut octa_maxq : Int64
  mut quant_min : Array[Double]
  mut quant_range : Double
  mut quant_bits : Int32
  mut octa_bits : Int32
  mut floats : Array[Double]
  mut ints : Array[Int64]
  mut is_float : Bool
}

///|
#cfg(target="native")
fn draco_new_attr_state(
  attr_type : Int32,
  data_type : Int32,
  num_components : Int32,
  normalized : Bool,
  unique_id : Int64,
) -> DracoAttrState {
  {
    attr_type,
    data_type,
    num_components,
    normalized,
    unique_id,
    decoder_type: 0,
    portable: [],
    scheme_kind: 0,
    wrap_min: 0L,
    wrap_max: 0L,
    wrap_max_dif: 0L,
    octa_center: 0L,
    octa_maxq: 0L,
    quant_min: [],
    quant_range: 0.0,
    quant_bits: 0,
    octa_bits: 0,
    floats: [],
    ints: [],
    is_float: false,
  }
}

///|
/// Symbol (sign in LSB) back to signed integer.
#cfg(target="native")
fn draco_symbol_to_signed(v : Int64) -> Int64 {
  let mag = v >> 1
  if (v & 1L) == 1L {
    -mag - 1L
  } else {
    mag
  }
}

///|
#cfg(target="native")
fn draco_msb32(v : Int64) -> Int32 {
  let mut x = v & 4294967295L
  let mut msb = -1
  while x != 0L {
    x = x >> 1
    msb += 1
  }
  msb
}

///|
/// `OctahedronToolBox::SetQuantizationBits` parameters derived from a
/// `max_quantized_value` (2^b - 1): returns (bits, center, max_value).
#cfg(target="native")
fn draco_octa_params(maxq : Int64) -> (Int32, Int64, Int64)? {
  if (maxq & 1L) == 0L {
    return None
  }
  let q = draco_msb32(maxq) + 1
  if q < 2 || q > 30 {
    return None
  }
  let max_value = maxq - 1L
  Some((q, max_value / 2L, max_value))
}

///|
#cfg(target="native")
fn draco_clamp_wrap(
  att : DracoAttrState,
  pred : ArrayView[Int64],
  corr : ArrayView[Int64],
  out_off : Int32,
  out : Array[Int64],
) -> Unit {
  let mut i = 0
  while i < att.num_components {
    let mut p = pred[i]
    if p > att.wrap_max {
      p = att.wrap_max
    } else if p < att.wrap_min {
      p = att.wrap_min
    }
    let mut v = p + corr[i]
    if v > att.wrap_max {
      v = v - att.wrap_max_dif
    } else if v < att.wrap_min {
      v = v + att.wrap_max_dif
    }
    out[out_off + i] = v
    i += 1
  }
}

///|
#cfg(target="native")
fn draco_is_in_diamond(s : Int64, t : Int64, center : Int64) -> Bool {
  let a = if s < 0L { -s } else { s }
  let b = if t < 0L { -t } else { t }
  a + b <= center
}

///|
/// `OctahedronToolBox::InvertDiamond` with upstream's unsigned arithmetic.
#cfg(target="native")
fn draco_invert_diamond(
  s0 : Int64,
  t0 : Int64,
  center : Int64,
) -> (Int64, Int64) {
  let (sign_s, sign_t) = if s0 >= 0L && t0 >= 0L {
    (1L, 1L)
  } else if s0 <= 0L && t0 <= 0L {
    (-1L, -1L)
  } else {
    (if s0 > 0L { 1L } else { -1L }, if t0 > 0L { 1L } else { -1L })
  }
  let corner_s = draco_mask32(sign_s * center)
  let corner_t = draco_mask32(sign_t * center)
  let mut us = draco_mask32(draco_mask32(s0) + draco_mask32(s0) - corner_s)
  let mut ut = draco_mask32(draco_mask32(t0) + draco_mask32(t0) - corner_t)
  if sign_s * sign_t >= 0L {
    let tmp = us
    us = draco_mask32(-ut)
    ut = draco_mask32(-tmp)
  } else {
    let tmp = us
    us = ut
    ut = tmp
  }
  us = draco_mask32(us + corner_s)
  ut = draco_mask32(ut + corner_t)
  (draco_sign32(us) / 2L, draco_sign32(ut) / 2L)
}

///|
#cfg(target="native")
fn draco_mod_max(x : Int64, center : Int64, maxq : Int64) -> Int64 {
  if x > center {
    x - maxq
  } else if x < -center {
    x + maxq
  } else {
    x
  }
}

///|
#cfg(target="native")
fn draco_add_unsigned(a : Int64, b : Int64) -> Int64 {
  draco_sign32(draco_mask32(draco_mask32(a) + draco_mask32(b)))
}

///|
#cfg(target="native")
fn draco_octa_rotation_count(x : Int64, y : Int64) -> Int32 {
  if x == 0L {
    if y == 0L {
      0
    } else if y > 0L {
      3
    } else {
      1
    }
  } else if x > 0L {
    if y >= 0L {
      2
    } else {
      1
    }
  } else if y <= 0L {
    0
  } else {
    3
  }
}

///|
#cfg(target="native")
fn draco_octa_rotate(x : Int64, y : Int64, count : Int32) -> (Int64, Int64) {
  match count {
    1 => (y, -x)
    2 => (-x, -y)
    3 => (-y, x)
    _ => (x, y)
  }
}

///|
/// One `ComputeOriginalValue` step of the normal octahedron transforms
/// (delta prediction over the 2-component octahedral coordinates).
#cfg(target="native")
fn draco_octa_compute(
  att : DracoAttrState,
  pred_s : Int64,
  pred_t : Int64,
  corr_s : Int64,
  corr_t : Int64,
) -> (Int64, Int64) {
  let center = att.octa_center
  let maxq = att.octa_maxq
  let mut ps = pred_s - center
  let mut pt = pred_t - center
  let in_diamond = draco_is_in_diamond(ps, pt, center)
  if !in_diamond {
    let (s, t) = draco_invert_diamond(ps, pt, center)
    ps = s
    pt = t
  }
  let (os, ot) = if att.scheme_kind == 3 {
    let bottom_left = (ps == 0L && pt == 0L) || (ps < 0L && pt <= 0L)
    let rot = draco_octa_rotation_count(ps, pt)
    let (rs, rt) = if bottom_left {
      (ps, pt)
    } else {
      draco_octa_rotate(ps, pt, rot)
    }
    let mut o_s = draco_mod_max(draco_add_unsigned(rs, corr_s), center, maxq)
    let mut o_t = draco_mod_max(draco_add_unsigned(rt, corr_t), center, maxq)
    if !bottom_left {
      let (s, t) = draco_octa_rotate(o_s, o_t, (4 - rot) % 4)
      o_s = s
      o_t = t
    }
    (o_s, o_t)
  } else {
    (
      draco_mod_max(draco_add_unsigned(ps, corr_s), center, maxq),
      draco_mod_max(draco_add_unsigned(pt, corr_t), center, maxq),
    )
  }
  let (fs, ft) = if !in_diamond {
    draco_invert_diamond(os, ot, center)
  } else {
    (os, ot)
  }
  (fs + center, ft + center)
}

///|
/// Convert portable (already fully reconstructed) integer values to the
/// attribute's stored type: upstream `StoreTypedValues` static casts.
#cfg(target="native")
fn draco_store_typed_ints(att : DracoAttrState) -> Array[Int64] {
  let out : Array[Int64] = Array::make(att.portable.length(), 0L)
  let mut i = 0
  while i < att.portable.length() {
    let v = att.portable[i]
    out[i] = match att.data_type {
      1 => draco_sign_extend(v & 255L, 8) // INT8
      2 => v & 255L // UINT8
      3 => draco_sign_extend(v & 65535L, 16) // INT16
      4 => v & 65535L // UINT16
      5 => draco_sign32(v) // INT32
      6 => draco_mask32(v) // UINT32
      _ => v
    }
    i += 1
  }
  out
}

///|
#cfg(target="native")
fn draco_sign_extend(v : Int64, bits : Int32) -> Int64 {
  let limit = 1L << (bits - 1)
  if v >= limit {
    v - (1L << bits)
  } else {
    v
  }
}

///|
/// `AttributeQuantizationTransform::InverseTransformAttribute`.
#cfg(target="native")
fn draco_dequantize(att : DracoAttrState) -> Array[Double] {
  let maxq = ((1 << att.quant_bits) - 1).to_int64()
  let delta = draco_f32(att.quant_range / maxq.to_double())
  let out : Array[Double] = Array::make(att.portable.length(), 0.0)
  let comps = att.num_components
  let mut idx = 0
  while idx < att.portable.length() {
    let c = idx % comps
    let prod = draco_f32(att.portable[idx].to_double() * delta)
    out[idx] = draco_f32(prod + att.quant_min[c])
    idx += 1
  }
  out
}

///|
/// `AttributeOctahedronTransform::InverseTransformAttribute`.
#cfg(target="native")
fn draco_octa_to_unit(att : DracoAttrState) -> Array[Double] {
  let q = att.octa_bits
  let maxq = (1 << q) - 1
  let max_value = (maxq - 1).to_int64()
  let scale = draco_f32(2.0 / max_value.to_double())
  let out : Array[Double] = Array::make(att.portable.length() / 2 * 3, 0.0)
  let mut i = 0
  let mut o = 0
  while i + 1 < att.portable.length() {
    let ss = draco_f32(draco_f32(att.portable[i].to_double() * scale) - 1.0)
    let tt = draco_f32(draco_f32(att.portable[i + 1].to_double() * scale) - 1.0)
    // OctahedralCoordsToUnitVector (float arithmetic upstream).
    let mut y = ss
    let mut z = tt
    let x = draco_f32(draco_f32(1.0 - y.abs()) - z.abs())
    let mut xo = draco_f32(-x)
    if xo < 0.0 {
      xo = 0.0
    }
    y = if y < 0.0 { draco_f32(y + xo) } else { draco_f32(y - xo) }
    z = if z < 0.0 { draco_f32(z + xo) } else { draco_f32(z - xo) }
    let ns = draco_f32(
      draco_f32(draco_f32(x * x) + draco_f32(y * y)) + draco_f32(z * z),
    )
    if ns < 1.0e-6 {
      out[o] = 0.0
      out[o + 1] = 0.0
      out[o + 2] = 0.0
    } else {
      let d = draco_f32(1.0 / ns.sqrt())
      out[o] = draco_f32(x * d)
      out[o + 1] = draco_f32(y * d)
      out[o + 2] = draco_f32(z * d)
    }
    i += 2
    o += 3
  }
  out
}

// ---------------------------------------------------------------------------
// Sequential attribute decoding (one attributes-decoder controller).

///|
#cfg(target="native")
fn draco_data_type_length(dt : Int32) -> Int32 {
  match dt {
    1 | 2 | 11 => 1
    3 | 4 => 2
    5 | 6 | 9 => 4
    7 | 8 | 10 => 8
    _ => 0
  }
}

///|
/// Signed little-endian integer of `nbytes` (1..8) from raw bytes.
#cfg(target="native")
fn draco_read_int_bytes(data : Array[Int32], signed : Bool) -> Int64 {
  let mut v = 0L
  let mut i = data.length() - 1
  while i > 0 {
    v = (v << 8) | (data[i].to_int64() & 255L)
    i -= 1
  }
  v = (v << 8) | (data[0].to_int64() & 255L)
  if signed && data.length() < 8 {
    let bits = data.length() * 8
    let limit = 1L << (bits - 1)
    if v >= limit {
      v - (1L << bits)
    } else {
      v
    }
  } else {
    v
  }
}

///|
/// Generic sequential decoder: raw stored values in point order.
#cfg(target="native")
fn draco_decode_generic_values(
  rd : DracoRd,
  att : DracoAttrState,
  num_points : Int32,
) -> Bool {
  let entry_size = draco_data_type_length(att.data_type) * att.num_components
  if entry_size <= 0 {
    rd.fail("Failed to decode point attributes.")
    return false
  }
  let is_float = att.data_type == 9 || att.data_type == 10
  att.is_float = is_float
  if num_points < 0 ||
    num_points.to_int64() * att.num_components.to_int64() > 268435456L {
    rd.fail("Failed to decode point attributes.")
    return false
  }
  let total = num_points * att.num_components
  if is_float {
    let floats : Array[Double] = Array::make(total, 0.0)
    let mut i = 0
    while i < num_points {
      let mut c = 0
      while c < att.num_components {
        if att.data_type == 9 {
          match rd.read_f32() {
            Some(v) => floats[i * att.num_components + c] = v
            None => {
              rd.fail("Failed to decode point attributes.")
              return false
            }
          }
        } else {
          match rd.read_f64() {
            Some(v) => floats[i * att.num_components + c] = v
            None => {
              rd.fail("Failed to decode point attributes.")
              return false
            }
          }
        }
        c += 1
      }
      i += 1
    }
    att.floats = floats
  } else {
    let signed = att.data_type == 1 ||
      att.data_type == 3 ||
      att.data_type == 5 ||
      att.data_type == 7
    let ints : Array[Int64] = Array::make(total, 0L)
    let mut i = 0
    while i < num_points {
      let mut c = 0
      while c < att.num_components {
        match rd.read_bytes(draco_data_type_length(att.data_type)) {
          Some(b) =>
            ints[i * att.num_components + c] = draco_read_int_bytes(b, signed)
          None => {
            rd.fail("Failed to decode point attributes.")
            return false
          }
        }
        c += 1
      }
      i += 1
    }
    att.ints = ints
  }
  true
}

///|
/// Integer-family portable attribute decode (upstream
/// `SequentialIntegerAttributeDecoder::DecodeValues` +
/// `DecodeIntegerValues`, with the sequential-path delta fallback).
/// Returns false (with `rd.err` set) on malformed input.
#cfg(target="native")
fn draco_decode_integer_values(
  rd : DracoRd,
  att : DracoAttrState,
  num_points : Int32,
) -> Bool {
  let method_byte = match rd.read_byte() {
    Some(b) => b
    None => {
      rd.fail("Failed to decode point attributes.")
      return false
    }
  }
  let scheme_method = if method_byte >= 128 {
    method_byte - 256
  } else {
    method_byte
  }
  if scheme_method < -2 || scheme_method >= 7 {
    rd.fail("Failed to decode point attributes.")
    return false
  }
  // Determine the scheme from the transform byte, as upstream creation
  // does (integer decoders accept only the wrap transform; the normal
  // decoder accepts only the octahedron transforms).
  let mut kind = 0
  if scheme_method != -2 {
    let tr_byte = match rd.read_byte() {
      Some(b) => b
      None => {
        rd.fail("Failed to decode point attributes.")
        return false
      }
    }
    let transform = if tr_byte >= 128 { tr_byte - 256 } else { tr_byte }
    if transform < -1 || transform >= 4 {
      rd.fail("Failed to decode point attributes.")
      return false
    }
    kind = if att.decoder_type == 3 {
      match transform {
        2 => 2
        3 => 3
        _ => 0
      }
    } else if transform == 1 {
      1
    } else {
      0
    }
  }
  att.scheme_kind = kind
  let value_components = if att.decoder_type == 3 {
    2
  } else {
    att.num_components
  }
  let num_values = num_points * value_components
  if num_points < 0 ||
    num_points.to_int64() * value_components.to_int64() > 268435456L {
    rd.fail("Failed to decode point attributes.")
    return false
  }
  if num_values < 0 {
    rd.fail("Failed to decode point attributes.")
    return false
  }
  let compressed = match rd.read_byte() {
    Some(b) => b
    None => {
      rd.fail("Failed to decode point attributes.")
      return false
    }
  }
  let mut values : Array[Int64] = Array::make(num_values, 0L)
  if compressed > 0 {
    match draco_decode_symbols(rd, num_values, value_components) {
      Some(v) => values = v
      None => {
        rd.fail("Failed to decode point attributes.")
        return false
      }
    }
  } else {
    let num_bytes = match rd.read_byte() {
      Some(b) => b
      None => {
        rd.fail("Failed to decode point attributes.")
        return false
      }
    }
    if num_bytes == 4 {
      let mut i = 0
      while i < num_values {
        match rd.read_u32() {
          Some(v) => values[i] = v
          None => {
            rd.fail("Failed to decode point attributes.")
            return false
          }
        }
        i += 1
      }
    } else {
      if num_bytes <= 0 || num_bytes > 8 {
        rd.fail("Failed to decode point attributes.")
        return false
      }
      let mut i = 0
      while i < num_values {
        match rd.read_bytes(num_bytes) {
          Some(b) => values[i] = draco_read_int_bytes(b, false)
          None => {
            rd.fail("Failed to decode point attributes.")
            return false
          }
        }
        i += 1
      }
    }
  }
  // Octahedron transforms keep corrections positive; every other scheme
  // (including no scheme) converts symbols back to signed integers.
  if kind == 0 || kind == 1 {
    let mut i = 0
    while i < num_values {
      values[i] = draco_symbol_to_signed(values[i])
      i += 1
    }
  }
  if kind != 0 {
    // DecodePredictionData: transform-specific parameters follow the
    // corrections in the stream.
    if kind == 1 {
      let mn = match rd.read_i32() {
        Some(v) => v
        None => {
          rd.fail("Failed to decode point attributes.")
          return false
        }
      }
      let mx = match rd.read_i32() {
        Some(v) => v
        None => {
          rd.fail("Failed to decode point attributes.")
          return false
        }
      }
      if mn > mx {
        rd.fail("Failed to decode point attributes.")
        return false
      }
      let dif = mx - mn
      if dif < 0L || dif >= 2147483647L {
        rd.fail("Failed to decode point attributes.")
        return false
      }
      att.wrap_min = mn
      att.wrap_max = mx
      att.wrap_max_dif = dif + 1L
    } else {
      let maxq = match rd.read_i32() {
        Some(v) => v
        None => {
          rd.fail("Failed to decode point attributes.")
          return false
        }
      }
      if kind == 3 || !rd.version_at_least(2, 2) {
        match rd.read_i32() {
          Some(_) => ()
          None => {
            rd.fail("Failed to decode point attributes.")
            return false
          }
        }
      }
      match draco_octa_params(maxq) {
        Some((_, center, _)) => {
          att.octa_maxq = maxq
          att.octa_center = center
        }
        None => {
          rd.fail("Failed to decode point attributes.")
          return false
        }
      }
    }
    // ComputeOriginalValues with delta prediction.
    let out : Array[Int64] = Array::make(num_values, 0L)
    if kind == 1 {
      let pred0 : Array[Int64] = Array::make(value_components, 0L)
      draco_clamp_wrap(
        att,
        pred0[0:value_components],
        values[0:value_components],
        0,
        out,
      )
      let mut i = value_components
      while i < num_values {
        let pred = out[i - value_components:i]
        draco_clamp_wrap(att, pred, values[i:i + value_components], i, out)
        i += value_components
      }
    } else {
      let mut prev_s = 0L
      let mut prev_t = 0L
      let mut i = 0
      while i < num_values {
        let (s, t) = draco_octa_compute(
          att,
          prev_s,
          prev_t,
          values[i],
          values[i + 1],
        )
        out[i] = s
        out[i + 1] = t
        prev_s = s
        prev_t = t
        i += 2
      }
    }
    values = out
  }
  att.portable = values
  true
}

///|
/// Phase C for one attribute: portable -> original format.
#cfg(target="native")
fn draco_transform_attribute(att : DracoAttrState) -> Bool {
  match att.decoder_type {
    0 => true
    1 => {
      att.is_float = false
      att.ints = draco_store_typed_ints(att)
      true
    }
    2 => {
      att.is_float = true
      att.floats = draco_dequantize(att)
      true
    }
    3 => {
      att.is_float = true
      att.floats = draco_octa_to_unit(att)
      true
    }
    _ => false
  }
}

///|
/// Decode one sequential attributes controller: descriptors and decoder
/// types were already read by the caller into `attrs`; this runs the
/// portable / transform-data / transform phases in stream order.
#cfg(target="native")
fn draco_decode_controller_attrs(
  rd : DracoRd,
  attrs : Array[DracoAttrState],
  num_points : Int32,
) -> Bool {
  // DecodePortableAttributes.
  for att in attrs {
    let ok = if att.decoder_type == 0 {
      draco_decode_generic_values(rd, att, num_points)
    } else {
      draco_decode_integer_values(rd, att, num_points)
    }
    if !ok {
      return false
    }
  }
  // DecodeDataNeededByPortableTransforms.
  for att in attrs {
    if att.decoder_type == 2 {
      let mins : Array[Double] = Array::make(att.num_components, 0.0)
      let mut c = 0
      while c < att.num_components {
        match rd.read_f32() {
          Some(v) => mins[c] = v
          None => {
            rd.fail("Failed to decode point attributes.")
            return false
          }
        }
        c += 1
      }
      let range = match rd.read_f32() {
        Some(v) => v
        None => {
          rd.fail("Failed to decode point attributes.")
          return false
        }
      }
      let bits = match rd.read_byte() {
        Some(b) => b
        None => {
          rd.fail("Failed to decode point attributes.")
          return false
        }
      }
      if bits < 1 || bits > 30 {
        rd.fail("Failed to decode point attributes.")
        return false
      }
      att.quant_min = mins
      att.quant_range = range
      att.quant_bits = bits
    } else if att.decoder_type == 3 {
      let bits = match rd.read_byte() {
        Some(b) => b
        None => {
          rd.fail("Failed to decode point attributes.")
          return false
        }
      }
      if bits < 2 || bits > 30 {
        rd.fail("Failed to decode point attributes.")
        return false
      }
      att.octa_bits = bits
    }
  }
  // TransformAttributesToOriginalFormat.
  for att in attrs {
    if !draco_transform_attribute(att) {
      rd.fail("Failed to decode point attributes.")
      return false
    }
  }
  true
}

// ---------------------------------------------------------------------------
// Geometry-level decode (upstream `PointCloudDecoder::Decode` orchestration
// for the sequential paths).

///|
#cfg(target="native")
#warnings("-unused_field")
priv struct DracoDecodedAttr {
  attr_type : Int32
  data_type : Int32
  num_components : Int32
  unique_id : Int64
  is_float : Bool
  floats : Array[Double]
  ints : Array[Int64]
}

///|
#cfg(target="native")
priv struct DracoDecodedGeometry {
  is_mesh : Bool
  num_points : Int32
  faces : Array[Int32]
  attrs : Array[DracoDecodedAttr]
}

///|
#cfg(target="native")
fn draco_skip_name(rd : DracoRd) -> Bool {
  match rd.read_byte() {
    Some(len) =>
      match rd.read_bytes(len) {
        Some(_) => true
        None => false
      }
    None => false
  }
}

///|
#cfg(target="native")
fn draco_skip_metadata_block(rd : DracoRd, depth : Int32) -> Bool {
  if depth > 1000 {
    return false
  }
  let num_entries = match rd.read_varint32() {
    Some(v) => v.to_int()
    None => return false
  }
  let mut i = 0
  while i < num_entries {
    if !draco_skip_name(rd) {
      return false
    }
    let size = match rd.read_varint32() {
      Some(v) => v
      None => return false
    }
    if size == 0L || size > rd.remaining().to_int64() {
      return false
    }
    match rd.read_bytes(size.to_int()) {
      Some(_) => ()
      None => return false
    }
    i += 1
  }
  let num_sub = match rd.read_varint32() {
    Some(v) => v
    None => return false
  }
  if num_sub > rd.remaining().to_int64() {
    return false
  }
  let mut j = 0L
  while j < num_sub {
    if !draco_skip_name(rd) {
      return false
    }
    if !draco_skip_metadata_block(rd, depth + 1) {
      return false
    }
    j += 1L
  }
  true
}

///|
/// Skip the metadata section (`MetadataDecoder::DecodeGeometryMetadata`
/// with the payload discarded; structure is order-identical, see the
/// encoder).
#cfg(target="native")
fn draco_skip_metadata(rd : DracoRd) -> Bool {
  let num_att = match rd.read_varint32() {
    Some(v) => v
    None => return false
  }
  let mut i = 0L
  while i < num_att {
    match rd.read_varint32() {
      Some(_) => ()
      None => return false
    }
    if !draco_skip_metadata_block(rd, 0) {
      return false
    }
    i += 1L
  }
  draco_skip_metadata_block(rd, 0)
}

///|
#cfg(target="native")
fn draco_decode_geometry(
  data : Array[Int32],
) -> Result[DracoDecodedGeometry, String] {
  let rd : DracoRd = { data, pos: 0, ver_major: 0, ver_minor: 0, err: "", }
  // Header.
  let magic = match rd.read_bytes(5) {
    Some(b) => b
    None => return Err("Failed to parse Draco header.")
  }
  if !(magic[0] == 68 &&
    magic[1] == 82 &&
    magic[2] == 65 &&
    magic[3] == 67 &&
    magic[4] == 79) {
    return Err("Not a Draco file.")
  }
  let vmaj = match rd.read_byte() {
    Some(b) => b
    None => return Err("Failed to parse Draco header.")
  }
  let vmin = match rd.read_byte() {
    Some(b) => b
    None => return Err("Failed to parse Draco header.")
  }
  rd.ver_major = vmaj
  rd.ver_minor = vmin
  let encoder_type = match rd.read_byte() {
    Some(b) => b
    None => return Err("Failed to parse Draco header.")
  }
  let encoder_method = match rd.read_byte() {
    Some(b) => b
    None => return Err("Failed to parse Draco header.")
  }
  let flags = match rd.read_u16() {
    Some(v) => v
    None => return Err("Failed to parse Draco header.")
  }
  if encoder_type > 1 {
    return Err("Unsupported geometry type.")
  }
  let is_mesh = encoder_type == 1
  if vmaj != 2 {
    return Err("Unknown major version.")
  }
  let max_minor = if is_mesh { 2 } else { 3 }
  if vmin > max_minor {
    return Err("Unknown minor version.")
  }
  if rd.version_at_least(1, 3) && (flags & 32768) != 0 {
    if !draco_skip_metadata(rd) {
      return Err("Failed to decode metadata.")
    }
  }
  // Geometry type / method dispatch.
  if !is_mesh && encoder_method != 0 {
    return Err(
      "POINT_CLOUD_KD_TREE_ENCODING point-cloud decoding is not supported by the native Draco decoder.",
    )
  }
  if is_mesh && encoder_method != 0 {
    return Err(
      "MESH_EDGEBREAKER_ENCODING connectivity decoding is not supported by the native Draco decoder.",
    )
  }
  // Geometry data.
  let mut num_points = 0
  let mut faces : Array[Int32] = []
  if is_mesh {
    let (nf, np) = if rd.version_at_least(2, 2) {
      let nf = match rd.read_varint32() {
        Some(v) => v
        None => return Err("Failed to decode geometry data.")
      }
      let np = match rd.read_varint32() {
        Some(v) => v
        None => return Err("Failed to decode geometry data.")
      }
      (nf, np)
    } else {
      let nf = match rd.read_u32() {
        Some(v) => v
        None => return Err("Failed to decode geometry data.")
      }
      let np = match rd.read_u32() {
        Some(v) => v
        None => return Err("Failed to decode geometry data.")
      }
      (nf, np)
    }
    if nf > 4294967295L / 3L {
      return Err("Failed to decode geometry data.")
    }
    if nf > rd.remaining().to_int64() / 3L {
      return Err("Failed to decode geometry data.")
    }
    if np > 2147483647L {
      return Err("Failed to decode geometry data.")
    }
    num_points = np.to_int()
    let conn_method = match rd.read_byte() {
      Some(b) => b
      None => return Err("Failed to decode geometry data.")
    }
    let num_faces = nf.to_int()
    faces = Array::make(num_faces * 3, 0)
    if conn_method == 0 {
      match draco_decode_symbols(rd, num_faces * 3, 1) {
        Some(diffs) => {
          let mut last = 0L
          let mut vi = 0
          let mut f = 0
          while f < num_faces {
            let mut j = 0
            while j < 3 {
              let encoded = diffs[vi]
              vi += 1
              let mut diff = encoded >> 1
              if (encoded & 1L) == 1L {
                if diff > last {
                  return Err("Failed to decode geometry data.")
                }
                diff = -diff
              }
              let idx = diff + last
              if idx < 0L || idx >= np {
                return Err("Failed to decode geometry data.")
              }
              faces[f * 3 + j] = idx.to_int()
              last = idx
              j += 1
            }
            f += 1
          }
        }
        None => return Err("Failed to decode geometry data.")
      }
    } else if np < 256L {
      let mut i = 0
      while i < faces.length() {
        match rd.read_byte() {
          Some(v) => {
            if v.to_int64() >= np {
              return Err("Failed to decode geometry data.")
            }
            faces[i] = v
          }
          None => return Err("Failed to decode geometry data.")
        }
        i += 1
      }
    } else if np < 65536L {
      let mut i = 0
      while i < faces.length() {
        match rd.read_u16() {
          Some(v) => {
            if v.to_int64() >= np {
              return Err("Failed to decode geometry data.")
            }
            faces[i] = v
          }
          None => return Err("Failed to decode geometry data.")
        }
        i += 1
      }
    } else if np < 2097152L && rd.version_at_least(2, 2) {
      let mut i = 0
      while i < faces.length() {
        match rd.read_varint32() {
          Some(v) => {
            if v >= np {
              return Err("Failed to decode geometry data.")
            }
            faces[i] = v.to_int()
          }
          None => return Err("Failed to decode geometry data.")
        }
        i += 1
      }
    } else {
      let mut i = 0
      while i < faces.length() {
        match rd.read_u32() {
          Some(v) => {
            if v >= np {
              return Err("Failed to decode geometry data.")
            }
            faces[i] = v.to_int()
          }
          None => return Err("Failed to decode geometry data.")
        }
        i += 1
      }
    }
  } else {
    match rd.read_i32() {
      Some(v) => {
        if v < 0L {
          return Err("Failed to decode geometry data.")
        }
        num_points = v.to_int()
      }
      None => return Err("Failed to decode geometry data.")
    }
  }
  // Point attributes.
  let num_decoders = match rd.read_byte() {
    Some(b) => b
    None => return Err("Failed to decode point attributes.")
  }
  let all_attrs : Array[DracoDecodedAttr] = []
  let mut d = 0
  while d < num_decoders {
    // AttributesDecoder::DecodeAttributesDecoderData.
    let num_attrs_v = if rd.version_at_least(2, 0) {
      rd.read_varint32()
    } else {
      rd.read_u32()
    }
    let num_attrs = match num_attrs_v {
      Some(v) => v
      None => return Err("Failed to decode point attributes.")
    }
    if num_attrs == 0L || num_attrs > 5L * rd.remaining().to_int64() {
      return Err("Failed to decode point attributes.")
    }
    let n = num_attrs.to_int()
    let states : Array[DracoAttrState] = []
    let mut a = 0
    while a < n {
      let att_type = match rd.read_byte() {
        Some(b) => b
        None => return Err("Failed to decode point attributes.")
      }
      let data_type = match rd.read_byte() {
        Some(b) => b
        None => return Err("Failed to decode point attributes.")
      }
      let num_components = match rd.read_byte() {
        Some(b) => b
        None => return Err("Failed to decode point attributes.")
      }
      let normalized_byte = match rd.read_byte() {
        Some(b) => b
        None => return Err("Failed to decode point attributes.")
      }
      if att_type >= 9 ||
        data_type == 0 ||
        data_type >= 12 ||
        num_components == 0 {
        return Err("Failed to decode point attributes.")
      }
      let unique_id = if rd.version_at_least(1, 3) {
        match rd.read_varint32() {
          Some(v) => v
          None => return Err("Failed to decode point attributes.")
        }
      } else {
        match rd.read_u16() {
          Some(v) => v.to_int64()
          None => return Err("Failed to decode point attributes.")
        }
      }
      states.push(
        draco_new_attr_state(
          att_type,
          data_type,
          num_components,
          normalized_byte > 0,
          unique_id,
        ),
      )
      a += 1
    }
    // Sequential decoder types, one byte per attribute.
    let mut a2 = 0
    while a2 < n {
      let dtype = match rd.read_byte() {
        Some(b) => b
        None => return Err("Failed to decode point attributes.")
      }
      if dtype > 3 {
        return Err("Failed to decode point attributes.")
      }
      let att = states[a2]
      att.decoder_type = dtype
      // Upstream Init checks.
      if dtype == 2 && att.data_type != 9 {
        return Err("Failed to decode point attributes.")
      }
      if dtype == 3 && (att.num_components != 3 || att.data_type != 9) {
        return Err("Failed to decode point attributes.")
      }
      a2 += 1
    }
    if !draco_decode_controller_attrs(rd, states, num_points) {
      let msg = if rd.err == "" {
        "Failed to decode point attributes."
      } else {
        rd.err
      }
      return Err(msg)
    }
    for att in states {
      all_attrs.push({
        attr_type: att.attr_type,
        data_type: att.data_type,
        num_components: att.num_components,
        unique_id: att.unique_id,
        is_float: att.is_float,
        floats: att.floats,
        ints: att.ints,
      })
    }
    d += 1
  }
  Ok({ is_mesh, num_points, faces, attrs: all_attrs, })
}

// ---------------------------------------------------------------------------
// Worker-level geometry building (upstream `decodeGeometry` /
// `decodeAttribute` / `decodeIndex` in the embedded worker body).

///|
#cfg(target="native")
fn draco_typed_array_bpe(name : String) -> Int32 {
  match name {
    "Float32Array" | "Int32Array" | "Uint32Array" => 4
    "Int16Array" | "Uint16Array" => 2
    "Int8Array" | "Uint8Array" | "Uint8ClampedArray" => 1
    _ => 4
  }
}

///|
#cfg(target="native")
fn draco_named_attr_type(name : String) -> Int32 {
  match name {
    "POSITION" => 0
    "NORMAL" => 1
    "COLOR" => 2
    "TEX_COORD" => 3
    "GENERIC" => 4
    _ => -1
  }
}

///|
#cfg(target="native")
fn draco_build_one_attribute(
  decoded : DracoDecodedGeometry,
  name : String,
  id_value : JsValue,
  type_name : String,
  use_unique : Bool,
  vcs : String,
) -> Result[JsValue?, String] {
  let found : DracoDecodedAttr? = if use_unique {
    let wanted = match id_value {
      JsValue::NumV(n) => n.to_int64()
      _ => -1L
    }
    let mut hit : DracoDecodedAttr? = None
    for att in decoded.attrs {
      if att.unique_id == wanted {
        hit = Some(att)
      }
    }
    hit
  } else {
    let wanted = match id_value {
      JsValue::StrV(s) => draco_named_attr_type(s)
      _ => -1
    }
    let mut hit : DracoDecodedAttr? = None
    if wanted >= 0 {
      for att in decoded.attrs {
        if hit is None && att.attr_type == wanted {
          hit = Some(att)
        }
      }
    }
    hit
  }
  let att = match found {
    Some(a) => a
    None =>
      if use_unique {
        return Err("THREE.DRACOLoader: Attribute not found for unique id.")
      } else {
        return Ok(None)
      }
  }
  let bpe = draco_typed_array_bpe(type_name)
  let item_size = att.num_components
  let src_stride_bytes = item_size * bpe
  let dst_stride_bytes = (src_stride_bytes + 3) / 4 * 4
  let dst_stride = dst_stride_bytes / bpe
  let interleaved = dst_stride != item_size
  let total = decoded.num_points *
    (if interleaved { dst_stride } else { item_size })
  let array = @core.TypedArray::new_by_name(type_name, total)
  let mut p = 0
  while p < decoded.num_points {
    let base = if interleaved { p * dst_stride } else { p * item_size }
    let mut c = 0
    while c < item_size {
      let src_idx = p * item_size + c
      let value = if att.is_float {
        att.floats[src_idx]
      } else {
        att.ints[src_idx].to_double()
      }
      array[base + c] = value
      c += 1
    }
    p += 1
  }
  let entry : Map[String, JsValue] = Map([])
  entry["name"] = JsValue::StrV(name)
  entry["itemSize"] = JsValue::NumV(item_size.to_double())
  entry["stride"] = JsValue::NumV(dst_stride.to_double())
  entry["array"] = JsValue::TaV(array)
  if name == "color" {
    entry["vertexColorSpace"] = JsValue::StrV(vcs)
  }
  Ok(Some(JsValue::ObjV(entry)))
}

///|
#cfg(target="native")
fn draco_build_geometry_value(
  decoded : DracoDecodedGeometry,
  task_config : JsValue,
) -> Result[JsValue, String] {
  let ids_map = match task_config.get("attributeIDs") {
    JsValue::ObjV(m) => m
    _ => Map([])
  }
  let types_map = match task_config.get("attributeTypes") {
    JsValue::ObjV(m) => m
    _ => Map([])
  }
  let use_unique = match task_config.get("useUniqueIDs") {
    JsValue::BoolV(b) => b
    _ => false
  }
  let vcs = match task_config.get("vertexColorSpace") {
    JsValue::StrV(s) => s
    _ => ""
  }
  let attributes : Array[JsValue] = []
  for name, id_value in ids_map {
    let type_name = match types_map.get(name) {
      Some(JsValue::StrV(s)) => s
      _ => "Float32Array"
    }
    match
      draco_build_one_attribute(
        decoded, name, id_value, type_name, use_unique, vcs,
      ) {
      Ok(Some(entry)) => attributes.push(entry)
      Ok(None) => ()
      Err(msg) => return Err(msg)
    }
  }
  let geometry : Map[String, JsValue] = Map([])
  if decoded.is_mesh {
    let index_array = @core.TypedArray::new_by_name(
      "Uint32Array",
      decoded.faces.length(),
    )
    let mut i = 0
    while i < decoded.faces.length() {
      index_array[i] = decoded.faces[i].to_double()
      i += 1
    }
    let index_obj : Map[String, JsValue] = Map([])
    index_obj["array"] = JsValue::TaV(index_array)
    index_obj["itemSize"] = JsValue::NumV(1.0)
    geometry["index"] = JsValue::ObjV(index_obj)
  } else {
    geometry["index"] = JsValue::Null
  }
  geometry["attributes"] = JsValue::ArrV(attributes)
  Ok(JsValue::ObjV(geometry))
}
