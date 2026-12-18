// Real JS typed arrays. Reads and writes go through the JS object, so Float32
// rounding, Uint8 clamping and integer wrapping all behave as in upstream, and the
// value can be handed to `gl.bufferData` directly.

///|
/// A JS typed array (`Float32Array`, `Uint16Array`, ...).
#cfg(target="js")
#external
pub type TypedArray

///|
#cfg(target="native")
pub struct TypedArray {
  name : String
  buffer : ArrayBuffer
  byte_offset : Int32
  len : Int32
}

///|
/// A JS `ArrayBuffer`.
#cfg(target="js")
#external
pub type ArrayBuffer

///|
#cfg(target="native")
pub struct ArrayBuffer {
  bytes : Ref[FixedArray[Byte]]
  uuid_cache : Ref[String?]
}

///|
/// What `new Float32Array( init )` accepts: a length, an array or another typed array.
pub(open) trait TypedArrayInit {
  fn to_js_init(Self) -> JsValue
}

///|
#cfg(target="js")
pub impl TypedArrayInit for Int32 with fn to_js_init(self) {
  JsValue::of(self)
}

///|
#cfg(target="native")
pub impl TypedArrayInit for Int32 with fn to_js_init(self) {
  JsValue::NumV(self.to_double())
}

///|
/// `T` is a number type: `Array[Double]` or `Array[Int]`.
#cfg(target="js")
pub impl[T] TypedArrayInit for Array[T] with fn to_js_init(self) {
  JsValue::of(FixedArray::from_array(self[:]))
}

///|
#cfg(target="native")
pub impl[T : JsBox] TypedArrayInit for Array[T] with fn to_js_init(self) {
  JsValue::ArrV(self.map(v => v.js_box()))
}

///|
#cfg(target="js")
pub impl TypedArrayInit for TypedArray with fn to_js_init(self) {
  JsValue::of(self)
}

///|
#cfg(target="native")
pub impl TypedArrayInit for TypedArray with fn to_js_init(self) {
  JsValue::TaV(self)
}

///|
pub extend TypedArray with TypedArrayInit::{to_js_init}

///|
#cfg(target="js")
extern "js" fn typed_array_new_by_name(
  name : String,
  init : JsValue,
) -> TypedArray = "(n, i) => new globalThis[n](i)"

///|
#cfg(target="js")
extern "js" fn typed_array_view_by_name(
  name : String,
  buffer : ArrayBuffer,
  byte_offset : Int32,
  length : Int32,
) -> TypedArray =
  #|(n, b, o, l) => l < 0 ? new globalThis[n](b, o) : new globalThis[n](b, o, l)

///|
fn typed_array_kind_name(kind : @math.TypedArrayKind) -> String {
  match kind {
    Float32Array => "Float32Array"
    Uint32Array => "Uint32Array"
    Uint16Array => "Uint16Array"
    Uint8Array => "Uint8Array"
    Uint8ClampedArray => "Uint8ClampedArray"
    Int32Array => "Int32Array"
    Int16Array => "Int16Array"
    Int8Array => "Int8Array"
    Other => abort("TypedArray: TypedArrayKind.Other has no constructor")
  }
}

///|
/// `new Kind( init )`.
pub fn[A : TypedArrayInit] TypedArray::new(
  kind : @math.TypedArrayKind,
  init : A,
) -> TypedArray {
  typed_array_new_by_name(typed_array_kind_name(kind), init.to_js_init())
}

///|
/// `new globalThis[ name ]( init )`; reaches kinds `TypedArrayKind` lacks, such as
/// `Float64Array`.
pub fn[A : TypedArrayInit] TypedArray::new_by_name(
  name : String,
  init : A,
) -> TypedArray {
  typed_array_new_by_name(name, init.to_js_init())
}

///|
/// `new globalThis[ name ]( buffer, byte_offset, length )`.
pub fn TypedArray::view_by_name(
  name : String,
  buffer : ArrayBuffer,
  byte_offset~ : Int32 = 0,
  length? : Int32,
) -> TypedArray {
  typed_array_view_by_name(name, buffer, byte_offset, length.unwrap_or(-1))
}

///|
/// `new Float32Array( init )`.
pub fn[A : TypedArrayInit] TypedArray::float32(init : A) -> TypedArray {
  TypedArray::new(Float32Array, init)
}

///|
pub fn[A : TypedArrayInit] TypedArray::float64(init : A) -> TypedArray {
  TypedArray::new_by_name("Float64Array", init)
}

///|
pub fn[A : TypedArrayInit] TypedArray::uint32(init : A) -> TypedArray {
  TypedArray::new(Uint32Array, init)
}

///|
pub fn[A : TypedArrayInit] TypedArray::uint16(init : A) -> TypedArray {
  TypedArray::new(Uint16Array, init)
}

///|
pub fn[A : TypedArrayInit] TypedArray::uint8(init : A) -> TypedArray {
  TypedArray::new(Uint8Array, init)
}

///|
pub fn[A : TypedArrayInit] TypedArray::uint8_clamped(init : A) -> TypedArray {
  TypedArray::new(Uint8ClampedArray, init)
}

///|
pub fn[A : TypedArrayInit] TypedArray::int32(init : A) -> TypedArray {
  TypedArray::new(Int32Array, init)
}

///|
pub fn[A : TypedArrayInit] TypedArray::int16(init : A) -> TypedArray {
  TypedArray::new(Int16Array, init)
}

///|
pub fn[A : TypedArrayInit] TypedArray::int8(init : A) -> TypedArray {
  TypedArray::new(Int8Array, init)
}

///|
/// `array.constructor.name`.
#cfg(target="js")
pub extern "js" fn TypedArray::type_name(self : TypedArray) -> String = "(a) => a.constructor.name"

///|
#cfg(target="native")
pub fn TypedArray::type_name(self : TypedArray) -> String {
  self.name
}

///|
/// Stands in for `array.constructor`; kinds `TypedArrayKind` lacks map to `Other`.
pub fn TypedArray::kind(self : TypedArray) -> @math.TypedArrayKind {
  match self.type_name() {
    "Float32Array" => Float32Array
    "Uint32Array" => Uint32Array
    "Uint16Array" => Uint16Array
    "Uint8Array" => Uint8Array
    "Uint8ClampedArray" => Uint8ClampedArray
    "Int32Array" => Int32Array
    "Int16Array" => Int16Array
    "Int8Array" => Int8Array
    _ => Other
  }
}

///|
#cfg(target="js")
pub extern "js" fn TypedArray::length(self : TypedArray) -> Int32 = "(a) => a.length"

///|
#cfg(target="native")
pub fn TypedArray::length(self : TypedArray) -> Int32 {
  self.len
}

///|
#alias("_[_]")
#cfg(target="js")
pub extern "js" fn TypedArray::get(self : TypedArray, index : Int32) -> Double = "(a, i) => a[i]"

///|
#cfg(target="native")
#alias("_[_]")
pub fn TypedArray::get(self : TypedArray, index : Int32) -> Double {
  if index < 0 || index >= self.len {
    return 0.0 / 0.0
  }
  ta_decode(
    self.name,
    self.buffer.bytes.val,
    self.byte_offset + index * ta_bpe(self.name),
  )
}

///|
#alias("_[_]=_")
#cfg(target="js")
pub extern "js" fn TypedArray::set(
  self : TypedArray,
  index : Int32,
  value : Double,
) -> Unit = "(a, i, v) => { a[i] = v; }"

///|
#cfg(target="native")
#alias("_[_]=_")
pub fn TypedArray::set(
  self : TypedArray,
  index : Int32,
  value : Double,
) -> Unit {
  if index < 0 || index >= self.len {
    return
  }
  ta_encode_into(
    self.name,
    self.buffer.bytes.val,
    self.byte_offset + index * ta_bpe(self.name),
    value,
  )
}

///|
/// `array[ index ] | 0`, for index data.
#cfg(target="js")
pub extern "js" fn TypedArray::get_int(
  self : TypedArray,
  index : Int32,
) -> Int32 = "(a, i) => a[i] | 0"

///|
#cfg(target="native")
pub fn TypedArray::get_int(self : TypedArray, index : Int32) -> Int32 {
  ta_to_int32(self.get(index))
}

///|
#cfg(target="js")
extern "js" fn typed_array_set_from(
  array : TypedArray,
  source : JsValue,
  offset : Int32,
) -> Unit = "(a, s, o) => a.set(s, o)"

///|
/// `array.set( source, offset )`.
pub fn[A : TypedArrayInit] TypedArray::set_from(
  self : TypedArray,
  source : A,
  offset~ : Int32 = 0,
) -> Unit {
  typed_array_set_from(self, source.to_js_init(), offset)
}

///|
#cfg(target="js")
extern "js" fn typed_array_slice(
  array : TypedArray,
  start : Int32,
  end : JsValue,
) -> TypedArray = "(a, s, e) => a.slice(s, e)"

///|
/// `array.slice( start, end )`; a copy with its own buffer.
pub fn TypedArray::slice(
  self : TypedArray,
  start~ : Int32 = 0,
  end? : Int32,
) -> TypedArray {
  typed_array_slice(
    self,
    start,
    match end {
      Some(end) => JsValue::of(end)
      None => JsValue::undefined()
    },
  )
}

///|
#cfg(target="js")
extern "js" fn typed_array_subarray(
  array : TypedArray,
  start : Int32,
  end : JsValue,
) -> TypedArray = "(a, s, e) => a.subarray(s, e)"

///|
/// `array.subarray( start, end )`; a view over the same buffer.
pub fn TypedArray::subarray(
  self : TypedArray,
  start~ : Int32 = 0,
  end? : Int32,
) -> TypedArray {
  typed_array_subarray(
    self,
    start,
    match end {
      Some(end) => JsValue::of(end)
      None => JsValue::undefined()
    },
  )
}

///|
#cfg(target="js")
extern "js" fn typed_array_to_fixed(array : TypedArray) -> FixedArray[Double] = "(a) => Array.from(a)"

///|
/// `Array.from( array )`.
#cfg(target="js")
pub fn TypedArray::to_array(self : TypedArray) -> Array[Double] {
  Array::from_fixed_array(typed_array_to_fixed(self))
}

///|
#cfg(target="native")
pub fn TypedArray::to_array(self : TypedArray) -> Array[Double] {
  Array::makei(self.len, i => self.get(i))
}

///|
/// `new array.constructor( array )`.
#cfg(target="js")
pub extern "js" fn TypedArray::clone(self : TypedArray) -> TypedArray = "(a) => new a.constructor(a)"

///|
#cfg(target="native")
pub fn TypedArray::clone(self : TypedArray) -> TypedArray {
  let copied = FixedArray::makei(self.byte_length(), fn(i) {
    self.buffer.bytes.val[self.byte_offset + i]
  })
  {
    name: self.name,
    buffer: { bytes: Ref(copied), uuid_cache: Ref(None), },
    byte_offset: 0,
    len: self.len,
  }
}

///|
/// `new array.constructor( init )`.
pub fn[A : TypedArrayInit] TypedArray::new_like(
  self : TypedArray,
  init : A,
) -> TypedArray {
  typed_array_new_by_name(self.type_name(), init.to_js_init())
}

///|
/// `new array.constructor( buffer )`.
#cfg(target="js")
pub extern "js" fn TypedArray::new_like_from_buffer(
  self : TypedArray,
  buffer : ArrayBuffer,
) -> TypedArray = "(a, b) => new a.constructor(b)"

///|
#cfg(target="native")
pub fn TypedArray::new_like_from_buffer(
  self : TypedArray,
  buffer : ArrayBuffer,
) -> TypedArray {
  let bpe = ta_bpe(self.name)
  let blen = buffer.bytes.val.length()
  if blen % bpe != 0 {
    abort("TypedArray: buffer byte length is not a multiple of element size")
  }
  { name: self.name, buffer, byte_offset: 0, len: blen / bpe, }
}

///|
#cfg(target="js")
pub extern "js" fn TypedArray::fill(self : TypedArray, value : Double) -> Unit = "(a, v) => a.fill(v)"

///|
#cfg(target="native")
pub fn TypedArray::fill(self : TypedArray, value : Double) -> Unit {
  for i in 0..<self.len {
    self.set(i, value)
  }
}

///|
#cfg(target="js")
pub extern "js" fn TypedArray::buffer(self : TypedArray) -> ArrayBuffer = "(a) => a.buffer"

///|
#cfg(target="native")
pub fn TypedArray::buffer(self : TypedArray) -> ArrayBuffer {
  self.buffer
}

///|
#cfg(target="js")
pub extern "js" fn TypedArray::byte_offset(self : TypedArray) -> Int32 = "(a) => a.byteOffset"

///|
#cfg(target="native")
pub fn TypedArray::byte_offset(self : TypedArray) -> Int32 {
  self.byte_offset
}

///|
#cfg(target="js")
pub extern "js" fn TypedArray::byte_length(self : TypedArray) -> Int32 = "(a) => a.byteLength"

///|
#cfg(target="native")
pub fn TypedArray::byte_length(self : TypedArray) -> Int32 {
  self.len * ta_bpe(self.name)
}

///|
#cfg(target="js")
pub extern "js" fn TypedArray::bytes_per_element(self : TypedArray) -> Int32 = "(a) => a.BYTES_PER_ELEMENT"

///|
#cfg(target="native")
pub fn TypedArray::bytes_per_element(self : TypedArray) -> Int32 {
  ta_bpe(self.name)
}

///|
#cfg(target="js")
pub extern "js" fn ArrayBuffer::new(byte_length : Int32) -> ArrayBuffer = "(n) => new ArrayBuffer(n)"

///|
#cfg(target="native")
pub fn ArrayBuffer::new(byte_length : Int32) -> ArrayBuffer {
  {
    bytes: Ref(FixedArray::makei(byte_length, fn(_i) { 0U.to_byte() })),
    uuid_cache: Ref(None),
  }
}

///|
#cfg(target="js")
pub extern "js" fn ArrayBuffer::byte_length(self : ArrayBuffer) -> Int32 = "(b) => b.byteLength"

///|
#cfg(target="native")
pub fn ArrayBuffer::byte_length(self : ArrayBuffer) -> Int32 {
  self.bytes.val.length()
}

///|
/// The uuid upstream stores as `buffer._uuid`, generated on first use.
#cfg(target="js")
pub fn ArrayBuffer::uuid(self : ArrayBuffer) -> String {
  let holder = JsValue::of(self)
  let existing = holder.get("_uuid")
  if existing.is_undefined() {
    let uuid = @math.generate_uuid()
    holder.set("_uuid", JsValue::of(uuid))
    uuid
  } else {
    existing.cast()
  }
}

///|
#cfg(target="native")
pub fn ArrayBuffer::uuid(self : ArrayBuffer) -> String {
  match self.uuid_cache.val {
    Some(u) => u
    None => {
      let uuid = @math.generate_uuid()
      self.uuid_cache.val = Some(uuid)
      uuid
    }
  }
}

///|
/// Native-target typed array implementation: elements are stored
/// as little-endian bytes in a shared `ArrayBuffer`, with JS
/// conversion semantics applied on every read/write (Float32
/// rounding, Uint8Clamped rounding, integer wrapping), so views
/// and reinterpretation behave as in JS.
#cfg(target="native")
fn ta_bpe(name : String) -> Int32 {
  match name {
    "Float32Array" | "Uint32Array" | "Int32Array" => 4
    "Float64Array" => 8
    "Uint16Array" | "Int16Array" => 2
    _ => 1
  }
}

///|
#cfg(target="native")
fn ta_read_uint(bytes : FixedArray[Byte], offset : Int32, n : Int32) -> UInt64 {
  let mut v = 0UL
  let mut i = n - 1
  while i >= 0 {
    v = (v << 8) | bytes[offset + i].to_uint64()
    i -= 1
  }
  v
}

///|
#cfg(target="native")
fn ta_write_uint(
  bytes : FixedArray[Byte],
  offset : Int32,
  n : Int32,
  v : UInt64,
) -> Unit {
  for i in 0..<n {
    bytes[offset + i] = ((v >> (i * 8)) & 0xFFUL).to_byte()
  }
}

///|
#cfg(target="native")
fn ta_f32_of_bits(bits : UInt32) -> Double {
  let sign = if bits >> 31 == 1U { -1.0 } else { 1.0 }
  let exp = ((bits >> 23) & 0xFFU).reinterpret_as_int()
  let mant = (bits & 0x7FFFFFU).to_int64().to_double()
  if exp == 0 {
    sign * (mant / 8388608.0) * ta_pow2(-126)
  } else if exp == 255 {
    if mant == 0.0 {
      sign * (1.0 / 0.0)
    } else {
      0.0 / 0.0
    }
  } else {
    sign * (1.0 + mant / 8388608.0) * ta_pow2(exp - 127)
  }
}

///|
#cfg(target="native")
fn ta_pow2(n : Int32) -> Double {
  let mut r = 1.0
  if n >= 0 {
    for _ in 0..<n {
      r *= 2.0
    }
  } else {
    for _ in 0..<-n {
      r /= 2.0
    }
  }
  r
}

///|
#cfg(target="native")
fn ta_wrap_unsigned(v : Double, bits : Int32) -> Double {
  if v != v {
    return 0.0
  }
  let modulus = ta_pow2(bits)
  let t = v.trunc()
  let m = t % modulus
  if m < 0.0 {
    m + modulus
  } else {
    m
  }
}

///|
#cfg(target="native")
fn ta_wrap_signed(v : Double, bits : Int32) -> Double {
  let u = ta_wrap_unsigned(v, bits)
  let half = ta_pow2(bits - 1)
  if u >= half {
    u - ta_pow2(bits)
  } else {
    u
  }
}

///|
#cfg(target="native")
fn ta_clamped_round(v : Double) -> Double {
  if v != v {
    return 0.0
  }
  let c = if v < 0.0 { 0.0 } else if v > 255.0 { 255.0 } else { v }
  let f = c.floor()
  let d = c - f
  if d > 0.5 {
    f + 1.0
  } else if d < 0.5 {
    f
  } else if f % 2.0 == 0.0 {
    f
  } else {
    f + 1.0
  }
}

///|
#cfg(target="native")
fn ta_convert(name : String, v : Double) -> Double {
  match name {
    "Float32Array" => Float::from_double(v).to_double()
    "Float64Array" => v
    "Uint8ClampedArray" => ta_clamped_round(v)
    "Uint8Array" => ta_wrap_unsigned(v, 8)
    "Uint16Array" => ta_wrap_unsigned(v, 16)
    "Uint32Array" => ta_wrap_unsigned(v, 32)
    "Int8Array" => ta_wrap_signed(v, 8)
    "Int16Array" => ta_wrap_signed(v, 16)
    _ => ta_wrap_signed(v, 32)
  }
}

///|
#cfg(target="native")
fn ta_decode(name : String, bytes : FixedArray[Byte], offset : Int32) -> Double {
  match name {
    "Float32Array" => ta_f32_of_bits(ta_read_uint(bytes, offset, 4).to_uint())
    "Float64Array" =>
      ta_read_uint(bytes, offset, 8)
      .reinterpret_as_int64()
      .reinterpret_as_double()
    "Uint8Array" | "Uint8ClampedArray" => bytes[offset].to_uint64().to_double()
    "Uint16Array" => ta_read_uint(bytes, offset, 2).to_double()
    "Int16Array" =>
      ta_wrap_signed(ta_read_uint(bytes, offset, 2).to_double(), 16)
    "Int8Array" => ta_wrap_signed(ta_read_uint(bytes, offset, 1).to_double(), 8)
    "Int32Array" =>
      ta_wrap_signed(ta_read_uint(bytes, offset, 4).to_double(), 32)
    _ => ta_read_uint(bytes, offset, 4).to_double()
  }
}

///|
#cfg(target="native")
fn ta_encode_into(
  name : String,
  bytes : FixedArray[Byte],
  offset : Int32,
  v : Double,
) -> Unit {
  let c = ta_convert(name, v)
  match name {
    "Float32Array" =>
      ta_write_uint(
        bytes,
        offset,
        4,
        Float::from_double(c).reinterpret_as_uint().to_uint64(),
      )
    "Float64Array" => ta_write_uint(bytes, offset, 8, c.reinterpret_as_uint64())
    "Uint16Array" | "Uint32Array" | "Uint8Array" | "Uint8ClampedArray" =>
      ta_write_uint(bytes, offset, ta_bpe(name), c.to_uint64())
    _ =>
      ta_write_uint(
        bytes,
        offset,
        ta_bpe(name),
        c.to_int64().reinterpret_as_uint64(),
      )
  }
}

///|
#cfg(target="native")
fn ta_to_int32(x : Double) -> Int32 {
  if x != x || x == 1.0 / 0.0 || x == -1.0 / 0.0 {
    return 0
  }
  let t = x.trunc()
  let m = t % 4294967296.0
  let u = if m < 0.0 { m + 4294967296.0 } else { m }
  if u >= 2147483648.0 {
    (u - 4294967296.0).to_int()
  } else {
    u.to_int()
  }
}

///|
#cfg(target="native")
fn typed_array_new_by_name(name : String, init : JsValue) -> TypedArray {
  let bpe = ta_bpe(name)
  match init {
    NumV(n) => {
      let len = ta_to_int32(n)
      if len < 0 {
        abort("TypedArray: invalid length")
      }
      {
        name,
        buffer: {
          bytes: Ref(FixedArray::makei(len * bpe, fn(_i) { 0U.to_byte() })),
          uuid_cache: Ref(None),
        },
        byte_offset: 0,
        len,
      }
    }
    TaV(ta) =>
      if ta.name == name {
        ta
      } else {
        typed_array_new_by_name(
          name,
          JsValue::ArrV(ta.to_array().map(v => JsValue::NumV(v))),
        )
      }
    ArrV(elems) => {
      let bytes = FixedArray::makei(elems.length() * bpe, fn(_i) {
        0U.to_byte()
      })
      let arr : TypedArray = {
        name,
        buffer: { bytes: Ref(bytes), uuid_cache: Ref(None), },
        byte_offset: 0,
        len: elems.length(),
      }
      for i in 0..<elems.length() {
        match elems[i] {
          NumV(v) => arr.set(i, v)
          _ => abort("TypedArray: non-numeric element in init array")
        }
      }
      arr
    }
    _ => abort("TypedArray: unsupported init for native target")
  }
}

///|
#cfg(target="native")
fn typed_array_view_by_name(
  name : String,
  buffer : ArrayBuffer,
  byte_offset : Int32,
  length : Int32,
) -> TypedArray {
  let bpe = ta_bpe(name)
  if byte_offset < 0 || byte_offset % bpe != 0 {
    abort("TypedArray: byte offset is not a multiple of element size")
  }
  let total = (buffer.bytes.val.length() - byte_offset) / bpe
  let len = if length < 0 { total } else { length }
  if len < 0 || byte_offset + len * bpe > buffer.bytes.val.length() {
    abort("TypedArray: view extends past end of buffer")
  }
  { name, buffer, byte_offset, len, }
}

///|
#cfg(target="native")
fn typed_array_set_from(
  array : TypedArray,
  source : JsValue,
  offset : Int32,
) -> Unit {
  match source {
    ArrV(elems) => {
      if offset < 0 || offset + elems.length() > array.len {
        abort("TypedArray.set: source extends past end of array")
      }
      for i in 0..<elems.length() {
        match elems[i] {
          NumV(v) => array.set(offset + i, v)
          _ => abort("TypedArray.set: non-numeric source element")
        }
      }
    }
    TaV(source_ta) => {
      if offset < 0 || offset + source_ta.len > array.len {
        abort("TypedArray.set: source extends past end of array")
      }
      for i in 0..<source_ta.len {
        array.set(offset + i, source_ta.get(i))
      }
    }
    _ => abort("TypedArray.set: unsupported source for native target")
  }
}

///|
#cfg(target="native")
fn ta_relative_index(index : Int32, len : Int32) -> Int32 {
  if index < 0 {
    let r = len + index
    if r < 0 {
      0
    } else {
      r
    }
  } else if index > len {
    len
  } else {
    index
  }
}

///|
#cfg(target="native")
fn typed_array_slice(
  array : TypedArray,
  start : Int32,
  end : JsValue,
) -> TypedArray {
  let len = array.len
  let s = ta_relative_index(start, len)
  let e = match end {
    NumV(n) => ta_relative_index(ta_to_int32(n), len)
    _ => len
  }
  let count = if e > s { e - s } else { 0 }
  let out_bytes = FixedArray::makei(count * ta_bpe(array.name), i => {
    array.buffer.bytes.val[array.byte_offset + s * ta_bpe(array.name) + i]
  })
  {
    name: array.name,
    buffer: { bytes: Ref(out_bytes), uuid_cache: Ref(None), },
    byte_offset: 0,
    len: count,
  }
}

///|
#cfg(target="native")
fn typed_array_subarray(
  array : TypedArray,
  start : Int32,
  end : JsValue,
) -> TypedArray {
  let len = array.len
  let s = ta_relative_index(start, len)
  let e = match end {
    NumV(n) => ta_relative_index(ta_to_int32(n), len)
    _ => len
  }
  let count = if e > s { e - s } else { 0 }
  {
    name: array.name,
    buffer: array.buffer,
    byte_offset: array.byte_offset + s * ta_bpe(array.name),
    len: count,
  }
}

///|
#cfg(target="native")
pub impl JsBox for TypedArray with fn js_box(self : TypedArray) -> JsValue {
  JsValue::TaV(self)
}

///|
#cfg(target="native")
pub impl JsUnbox for TypedArray with fn js_unbox(v : JsValue) -> TypedArray {
  match v {
    JsValue::TaV(ta) => ta
    ArrV(_elems) => typed_array_new_by_name("Float64Array", v)
    _ => abort("JsValue cast: expected typed array, got " + v.kind_name())
  }
}

///|
#cfg(target="native")
pub impl JsBox for ArrayBuffer with fn js_box(self : ArrayBuffer) -> JsValue {
  ArrV(
    Array::makei(self.bytes.val.length(), i => {
      JsValue::NumV(self.bytes.val[i].to_uint64().to_double())
    }),
  )
}

///|
#cfg(target="native")
pub impl JsUnbox for ArrayBuffer with fn js_unbox(v : JsValue) -> ArrayBuffer {
  match v {
    ArrV(elems) => {
      let bytes = FixedArray::makei(elems.length(), i => {
        match elems[i] {
          NumV(n) => n.to_int64().to_byte()
          _ => abort("JsValue cast: non-byte element in ArrayBuffer")
        }
      })
      { bytes: Ref(bytes), uuid_cache: Ref(None), }
    }
    _ => abort("JsValue cast: expected array, got " + v.kind_name())
  }
}

///|
#cfg(target="native")
pub impl TypedArrayInit for JsValue with fn to_js_init(self : JsValue) -> JsValue {
  self
}

///|
#cfg(target="native")
pub fn ArrayBuffer::to_bytes_copy(self : ArrayBuffer) -> Bytes {
  let raw = self.bytes.val
  let out : Array[Byte] = []
  for i in 0..<raw.length() {
    out.push(raw[i])
  }
  Bytes::from_array(out)
}

///|
#cfg(target="native")
pub fn ArrayBuffer::u64_at(self : ArrayBuffer, index : Int32) -> UInt64 {
  let raw = self.bytes.val
  let base = index * 8
  let mut result = 0UL
  let mut i = 0
  while i < 8 {
    result = result | (raw[base + i].to_uint64() << (8 * i))
    i += 1
  }
  result
}

///|
#cfg(target="native")
pub fn ArrayBuffer::from_shared_ref(
  shared : Ref[FixedArray[Byte]],
) -> ArrayBuffer {
  { bytes: shared, uuid_cache: Ref(None), }
}
