// Real native-target twins for the EXR loader's JS externs (the aborting
// stubs that used to live in `loaders_native_stubs.mbt`).
//
// An `ExrDataView` handle is a `TaV` holding a `Uint8Array` view over the
// underlying `ArrayBuffer` (created with
// `TypedArray::view_by_name`), so reads/writes go through the shared native
// byte buffer exactly like JS views over one buffer, and `buffer()` can
// return the full underlying buffer. An `ArrayBuffer` arriving as a
// `JsValue` is either that `TaV` form or core's `ArrV` byte-number boxing;
// both are accepted. Out-of-bounds DataView access aborts with a
// `RangeError:`-prefixed message, mirroring JS.

///|
#cfg(target = "native")
fn exr_native_bpe(name : String) -> Int32 {
  match name {
    "Float32Array" | "Uint32Array" | "Int32Array" => 4
    "Float64Array" => 8
    "Uint16Array" | "Int16Array" => 2
    _ => 1
  }
}

///|
#cfg(target = "native")
fn exr_native_relative_index(index : Int32, len : Int32) -> Int32 {
  if index < 0 {
    let r = len + index
    if r < 0 { 0 } else { r }
  } else if index > len {
    len
  } else {
    index
  }
}

///|
/// JS relative-index resolution for a `Double` end index: `NaN` is 0,
/// fractions truncate toward zero, negatives count from the end, and the
/// result is clamped to `[0, len]`.
#cfg(target = "native")
fn exr_native_relative_double_index(value : Double, len : Int32) -> Int32 {
  if value != value {
    0
  } else {
    let t = value.trunc()
    if t < 0.0 {
      let r = len.to_double() + t
      if r < 0.0 { 0 } else { r.to_int() }
    } else if t > len.to_double() {
      len
    } else {
      t.to_int()
    }
  }
}

///|
/// `x | 0` (JS ToInt32).
#cfg(target = "native")
fn exr_to_int32(x : Double) -> Int32 {
  if x != x || x == 1.0 / 0.0 || x == -1.0 / 0.0 {
    0
  } else {
    let t = x.trunc()
    let m = t % 4294967296.0
    let u = if m < 0.0 { m + 4294967296.0 } else { m }
    if u >= 2147483648.0 {
      (u - 4294967296.0).to_int()
    } else {
      u.to_int()
    }
  }
}

///|
/// JS `String( number )`.
#cfg(target = "native")
fn exr_number_string(value : Double) -> String {
  if value != value {
    "NaN"
  } else if value == 1.0 / 0.0 {
    "Infinity"
  } else if value == -1.0 / 0.0 {
    "-Infinity"
  } else if value == value.trunc() && value.abs() < 1.0e21 {
    value.to_int64().to_string()
  } else {
    value.to_string()
  }
}

///|
/// JS `String( value )`.
#cfg(target = "native")
fn exr_native_js_to_string(value : @core.JsValue) -> String {
  match value {
    @core.JsValue::Null => "null"
    @core.JsValue::Undefined => "undefined"
    @core.JsValue::BoolV(b) => if b { "true" } else { "false" }
    @core.JsValue::NumV(n) => exr_number_string(n)
    @core.JsValue::StrV(s) => s
    @core.JsValue::ArrV(a) =>
      a
      .map(v => {
        match v {
          @core.JsValue::Null | @core.JsValue::Undefined => ""
          other => exr_native_js_to_string(other)
        }
      })
      .join(",")
    @core.JsValue::ObjV(_) => "[object Object]"
    @core.JsValue::TaV(ta) =>
      ta.to_array().map(v => exr_number_string(v)).join(",")
    @core.JsValue::JsonFnV(_) | @core.JsValue::UnitFnV(_) => ""
  }
}

///|
#cfg(target = "native")
fn exr_js_string_of(value : @core.JsValue) -> String {
  exr_native_js_to_string(value)
}

///|
#cfg(target = "native")
fn exr_dv_view(view : ExrDataView) -> @core.TypedArray {
  match view.handle {
    @core.JsValue::TaV(ta) => ta
    other =>
      abort(
        "three EXR native twin: DataView handle is not a byte view, got " +
        other.kind_name(),
      )
  }
}

///|
#cfg(target = "native")
fn exr_dv_check(view : @core.TypedArray, offset : Int32, size : Int32) -> Unit {
  if offset < 0 || offset > view.length() - size {
    abort("RangeError: Offset is outside the bounds of the DataView")
  }
}

///|
#cfg(target = "native")
fn exr_dv_byte(view : @core.TypedArray, offset : Int32) -> Int32 {
  view.get_int(offset)
}

///|
#cfg(target = "native")
fn exr_dv_read_uint(
  view : @core.TypedArray,
  offset : Int32,
  size : Int32,
  little_endian : Bool,
) -> UInt64 {
  exr_dv_check(view, offset, size)
  let mut v = 0UL
  for i in 0..<size {
    let mem = if little_endian { offset + i } else { offset + size - 1 - i }
    v = v | (exr_dv_byte(view, mem).to_uint64() << (8 * i))
  }
  v
}

///|
/// JS ToUint32/ToUint16 value wrapping as a `UInt64`.
#cfg(target = "native")
fn exr_dv_wrap_u64(value : Double, bits : Int32) -> UInt64 {
  if value != value {
    0UL
  } else {
    let mut modulus = 1.0
    for _ in 0..<bits {
      modulus *= 2.0
    }
    let t = value.trunc()
    let m = t % modulus
    let u = if m < 0.0 { m + modulus } else { m }
    if u != u {
      0UL
    } else {
      u.to_int64().reinterpret_as_uint64()
    }
  }
}

///|
#cfg(target = "native")
fn exr_dv_write_uint(
  view : @core.TypedArray,
  offset : Int32,
  size : Int32,
  value : UInt64,
  little_endian : Bool,
) -> Unit {
  exr_dv_check(view, offset, size)
  for i in 0..<size {
    let mem = if little_endian { offset + i } else { offset + size - 1 - i }
    view.set(mem, ((value >> (8 * i)) & 0xFFUL).to_double())
  }
}

///|
#cfg(target = "native")
fn ExrDataView::of_buffer(buffer : @core.ArrayBuffer) -> ExrDataView {
  {
    handle: @core.JsValue::TaV(
      @core.TypedArray::view_by_name("Uint8Array", buffer),
    ),
  }
}

///|
#cfg(target = "native")
fn ExrDataView::new(
  buffer : @core.ArrayBuffer,
  offset : Int32,
  length : Double,
) -> ExrDataView {
  let byte_length = buffer.byte_length()
  if offset < 0 || offset > byte_length {
    abort("RangeError: Offset is outside the bounds of the DataView")
  }
  let mut len = byte_length - offset
  if length != length {
    len = 0
  } else if length < 0.0 || length > len.to_double() {
    abort("RangeError: Offset is outside the bounds of the DataView")
  } else {
    len = length.trunc().to_int()
  }
  {
    handle: @core.JsValue::TaV(
      @core.TypedArray::view_by_name(
        "Uint8Array",
        buffer,
        byte_offset=offset,
        length=len,
      ),
    ),
  }
}

///|
#cfg(target = "native")
fn ExrDataView::buffer(self : ExrDataView) -> @core.ArrayBuffer {
  exr_dv_view(self).buffer()
}

///|
#cfg(target = "native")
fn ExrDataView::get_uint32(
  self : ExrDataView,
  offset : Int32,
  little_endian : Bool,
) -> Double {
  exr_dv_read_uint(exr_dv_view(self), offset, 4, little_endian).to_double()
}

///|
#cfg(target = "native")
fn ExrDataView::get_int32(
  self : ExrDataView,
  offset : Int32,
  little_endian : Bool,
) -> Int32 {
  exr_dv_read_uint(exr_dv_view(self), offset, 4, little_endian)
  .to_uint()
  .reinterpret_as_int()
}

///|
#cfg(target = "native")
fn ExrDataView::get_uint16(
  self : ExrDataView,
  offset : Int32,
  little_endian : Bool,
) -> Int32 {
  exr_dv_read_uint(exr_dv_view(self), offset, 2, little_endian)
  .to_double()
  .to_int()
}

///|
#cfg(target = "native")
fn ExrDataView::get_uint8(self : ExrDataView, offset : Int32) -> Int32 {
  let view = exr_dv_view(self)
  exr_dv_check(view, offset, 1)
  exr_dv_byte(view, offset)
}

///|
#cfg(target = "native")
fn ExrDataView::get_int8(self : ExrDataView, offset : Int32) -> Int32 {
  let byte = self.get_uint8(offset)
  if byte > 127 { byte - 256 } else { byte }
}

///|
#cfg(target = "native")
fn ExrDataView::get_float32(
  self : ExrDataView,
  offset : Int32,
  little_endian : Bool,
) -> Double {
  ignore(little_endian)
  let view = exr_dv_view(self)
  exr_dv_check(view, offset, 4)
  let scratch = @core.TypedArray::uint8(4)
  for i in 0..<4 {
    scratch.set(i, exr_dv_byte(view, offset + i).to_double())
  }
  @core.TypedArray::view_by_name("Float32Array", scratch.buffer()).get(0)
}

///|
#cfg(target = "native")
fn ExrDataView::get_big_int64_number(
  self : ExrDataView,
  offset : Int32,
  little_endian : Bool,
) -> Double {
  exr_dv_read_uint(exr_dv_view(self), offset, 8, little_endian)
  .reinterpret_as_int64()
  .to_double()
}

///|
#cfg(target = "native")
fn ExrDataView::set_uint16(
  self : ExrDataView,
  offset : Int32,
  value : Double,
  little_endian : Bool,
) -> Unit {
  exr_dv_write_uint(
    exr_dv_view(self),
    offset,
    2,
    exr_dv_wrap_u64(value, 16),
    little_endian,
  )
}

///|
#cfg(target = "native")
fn ExrDataView::set_uint32(
  self : ExrDataView,
  offset : Int32,
  value : Double,
  little_endian : Bool,
) -> Unit {
  exr_dv_write_uint(
    exr_dv_view(self),
    offset,
    4,
    exr_dv_wrap_u64(value, 32),
    little_endian,
  )
}

///|
#cfg(target = "native")
fn ExrDataView::set_float32(
  self : ExrDataView,
  offset : Int32,
  value : Double,
  little_endian : Bool,
) -> Unit {
  ignore(little_endian)
  let view = exr_dv_view(self)
  exr_dv_check(view, offset, 4)
  let scratch = @core.TypedArray::float32(1)
  scratch.set(0, value)
  let bytes = @core.TypedArray::view_by_name("Uint8Array", scratch.buffer())
  for i in 0..<4 {
    view.set(offset + i, bytes.get(i))
  }
}

///|
#cfg(target = "native")
fn exr_array_buffer_byte_length(buffer : @core.ArrayBuffer) -> Int32 {
  buffer.byte_length()
}

///|
/// `buffer.slice( start, end )`: a copy with its own buffer.
#cfg(target = "native")
fn exr_array_buffer_slice(
  buffer : @core.ArrayBuffer,
  start : Int32,
  end : Double,
) -> @core.ArrayBuffer {
  let len = buffer.byte_length()
  let s = exr_native_relative_index(start, len)
  let e = exr_native_relative_double_index(end, len)
  let view = @core.TypedArray::view_by_name("Uint8Array", buffer)
  view.slice(start=s, end=e).buffer()
}

///|
/// `array.slice( start, end )` with an end that may exceed the `Int` range.
#cfg(target = "native")
fn exr_typed_slice(
  array : @core.TypedArray,
  start : Int32,
  end : Double,
) -> @core.TypedArray {
  let e = exr_native_relative_double_index(end, array.length())
  array.slice(start=start, end=e)
}

///|
/// `new globalThis[ name ]( length )`, with a length that may be fractional.
#cfg(target = "native")
fn exr_new_typed(name : String, length : Double) -> @core.TypedArray {
  if length != length {
    @core.TypedArray::new_by_name(name, 0)
  } else if length < 0.0 || length == 1.0 / 0.0 || length > 2147483647.0 {
    abort(
      "RangeError: Invalid typed array length: " + exr_number_string(length),
    )
  } else {
    @core.TypedArray::new_by_name(name, length.trunc().to_int())
  }
}

///|
/// `new globalThis[ name ]( buffer, byteOffset, length )`.
#cfg(target = "native")
fn exr_typed_view(
  name : String,
  buffer : @core.ArrayBuffer,
  byte_offset : Int32,
  length : Int32,
) -> @core.TypedArray {
  if length < 0 {
    abort("RangeError: Invalid typed array length: " + length.to_string())
  }
  @core.TypedArray::view_by_name(
    name,
    buffer,
    byte_offset=byte_offset,
    length=length,
  )
}

///|
/// `new globalThis[ name ]( buffer )`.
#cfg(target = "native")
fn exr_typed_of_buffer(
  name : String,
  buffer : @core.ArrayBuffer,
) -> @core.TypedArray {
  if buffer.byte_length() % exr_native_bpe(name) != 0 {
    abort(
      "RangeError: byte length of " + name + " should be a multiple of " +
      exr_native_bpe(name).to_string(),
    )
  }
  @core.TypedArray::view_by_name(name, buffer)
}

///|
/// `array.fill( value )` with `start`/`end`.
#cfg(target = "native")
fn exr_typed_fill(
  array : @core.TypedArray,
  value : Double,
  start : Int32,
  end : Int32,
) -> Unit {
  let len = array.length()
  let s = exr_native_relative_index(start, len)
  let e = exr_native_relative_index(end, len)
  for i in s..<e {
    array.set(i, value)
  }
}

///|
/// WHATWG UTF-8 decoding with `TextDecoder` defaults (`fatal: false`):
/// invalid sequences become U+FFFD and a leading BOM is stripped.
#cfg(target = "native")
fn exr_native_utf8_decode_bytes(bytes : Array[Int32]) -> String {
  let mut i = 0
  if bytes.length() >= 3 &&
    bytes[0] == 0xEF &&
    bytes[1] == 0xBB &&
    bytes[2] == 0xBF {
    i = 3
  }
  let builder = StringBuilder()
  let mut code_point = 0
  let mut seen = 0
  let mut needed = 0
  let mut lower = 0x80
  let mut upper = 0xBF
  while i < bytes.length() {
    let byte = bytes[i]
    if needed == 0 {
      if byte <= 0x7F {
        builder.write_char(byte.unsafe_to_char())
      } else if byte >= 0xC2 && byte <= 0xDF {
        needed = 1
        code_point = byte & 0x1F
      } else if byte >= 0xE0 && byte <= 0xEF {
        if byte == 0xE0 {
          lower = 0xA0
        } else if byte == 0xED {
          upper = 0x9F
        }
        needed = 2
        code_point = byte & 0x0F
      } else if byte >= 0xF0 && byte <= 0xF4 {
        if byte == 0xF0 {
          lower = 0x90
        } else if byte == 0xF4 {
          upper = 0x8F
        }
        needed = 3
        code_point = byte & 0x07
      } else {
        builder.write_char(Char::from_int(0xFFFD))
      }
      i += 1
      continue
    }
    if byte < lower || byte > upper {
      needed = 0
      seen = 0
      code_point = 0
      lower = 0x80
      upper = 0xBF
      builder.write_char(Char::from_int(0xFFFD))
      continue
    }
    lower = 0x80
    upper = 0xBF
    code_point = (code_point << 6) | (byte & 0x3F)
    seen += 1
    if seen == needed {
      builder.write_char(code_point.unsafe_to_char())
      needed = 0
      seen = 0
      code_point = 0
    }
    i += 1
  }
  if needed != 0 {
    builder.write_char(Char::from_int(0xFFFD))
  }
  builder.to_string()
}

///|
/// `new TextDecoder().decode( bytes )`.
#cfg(target = "native")
fn exr_text_decode(bytes : @core.TypedArray) -> String {
  let elems : Array[Int32] = []
  for i in 0..<bytes.length() {
    elems.push(bytes.get_int(i) & 0xFF)
  }
  exr_native_utf8_decode_bytes(elems)
}

///|
#cfg(target = "native")
fn exr_native_array_buffer_from_js(
  buffer : @core.JsValue,
) -> @core.ArrayBuffer {
  match buffer {
    @core.JsValue::TaV(ta) => ta.buffer()
    @core.JsValue::ArrV(_) => {
      let ab : @core.ArrayBuffer = buffer.cast()
      ab
    }
    other =>
      abort(
        "three EXR native twin: expected ArrayBuffer, got " + other.kind_name(),
      )
  }
}

///|
/// `new Uint8Array( buffer )`.
#cfg(target = "native")
fn exr_new_uint8_from_buffer(buffer : @core.JsValue) -> @core.TypedArray {
  match buffer {
    @core.JsValue::TaV(ta) =>
      if ta.type_name() == "Uint8Array" {
        ta
      } else {
        @core.TypedArray::uint8(ta.to_array())
      }
    @core.JsValue::ArrV(elems) => {
      let bytes : Array[Double] = []
      for e in elems {
        match e {
          @core.JsValue::NumV(v) => bytes.push(v)
          _ => abort("three EXR native twin: non-byte ArrayBuffer element")
        }
      }
      @core.TypedArray::uint8(bytes)
    }
    other =>
      abort(
        "three EXR native twin: expected ArrayBuffer, got " + other.kind_name(),
      )
  }
}

///|
/// `new DataView( buffer )` for an `ArrayBuffer` arriving as a `JsValue`.
#cfg(target = "native")
fn exr_data_view_from_js(buffer : @core.JsValue) -> ExrDataView {
  match buffer {
    @core.JsValue::TaV(ta) => {
      let view = @core.TypedArray::view_by_name(
        "Uint8Array",
        ta.buffer(),
        byte_offset=ta.byte_offset(),
        length=ta.byte_length(),
      )
      { handle: @core.JsValue::TaV(view), }
    }
    _ => ExrDataView::of_buffer(exr_native_array_buffer_from_js(buffer))
  }
}

///|
#cfg(target = "native")
fn exr_throw_error(message : String) -> Unit {
  abort(message)
}

///|
#cfg(target = "native")
fn exr_throw_type_error(message : String) -> Unit {
  abort("TypeError: " + message)
}

///|
#cfg(target = "native")
fn exr_console_warn(message : String) -> Unit {
  eprintln(message)
}

///|
#cfg(target = "native")
fn exr_console_error(message : String, value : Int32) -> Unit {
  eprintln(message + " " + value.to_string())
}

///|
#cfg(target = "native")
fn exr_math_pow(x : Double, y : Double) -> Double {
  @cmath.pow(x, y)
}

///|
#cfg(target = "native")
fn exr_math_log(x : Double) -> Double {
  @cmath.ln(x)
}

///|
#cfg(target = "native")
fn exr_math_log2(x : Double) -> Double {
  @cmath.log2(x)
}

///|
#cfg(target = "native")
fn exr_math_cos(x : Double) -> Double {
  @cmath.cos(x)
}

///|
#cfg(target = "native")
fn exr_math_abs(x : Double) -> Double {
  x.abs()
}

///|
#cfg(target = "native")
fn exr_math_max(x : Double, y : Double) -> Double {
  if x != x || y != y {
    0.0 / 0.0
  } else if x > y {
    x
  } else {
    y
  }
}

///|
#cfg(target = "native")
fn exr_math_min(x : Double, y : Double) -> Double {
  if x != x || y != y {
    0.0 / 0.0
  } else if x < y {
    x
  } else {
    y
  }
}

///|
#cfg(target = "native")
fn exr_math_floor(x : Double) -> Double {
  x.floor()
}

///|
#cfg(target = "native")
fn exr_math_ceil(x : Double) -> Double {
  x.ceil()
}

///|
#cfg(target = "native")
fn exr_math_trunc(x : Double) -> Double {
  x.trunc()
}

///|
#cfg(target = "native")
fn exr_js_object() -> @core.JsValue {
  @core.JsValue::object()
}

///|
#cfg(target = "native")
fn exr_js_set(o : @core.JsValue, k : String, v : @core.JsValue) -> Unit {
  o.set(k, v)
}

///|
#cfg(target = "native")
fn exr_js_array(values : FixedArray[@core.JsValue]) -> @core.JsValue {
  @core.JsValue::ArrV(Array::from_fixed_array(values))
}

///|
#cfg(target = "native")
fn exr_js_bool(value : Bool) -> @core.JsValue {
  @core.JsValue::BoolV(value)
}

///|
/// JS `s.length` is a UTF-16 code-unit count; EXR names reaching this
/// helper are ASCII, where char count and code units agree.
#cfg(target = "native")
fn exr_string_length(s : String) -> Int32 {
  let cs : Array[Char] = s.iter().collect()
  cs.length()
}

///|
#cfg(target = "native")
fn exr_last_index_of_dot(s : String) -> Int32 {
  let cs : Array[Char] = s.iter().collect()
  let mut result = -1
  for i in 0..<cs.length() {
    if cs[i] == '.' {
      result = i
    }
  }
  result
}

///|
#cfg(target = "native")
fn exr_substring_from(s : String, start : Int32) -> String {
  let cs : Array[Char] = s.iter().collect()
  let from = if start < 0 { 0 } else { start }
  if from >= cs.length() {
    ""
  } else {
    let b = StringBuilder()
    let mut i = from
    while i < cs.length() {
      b.write_char(cs[i])
      i += 1
    }
    b.to_string()
  }
}

///|
/// `array[ index ]` with a JS number index (`undefined` past the end,
/// surfaced here as `NaN`).
#cfg(target = "native")
fn exr_typed_get_number(array : @core.TypedArray, index : Double) -> Double {
  if index != index ||
    index != index.trunc() ||
    index < 0.0 ||
    index >= array.length().to_double() {
    0.0 / 0.0
  } else {
    array.get(index.to_int())
  }
}

///|
/// `array[ index ] = value` for a JS number index (out-of-range writes
/// are dropped).
#cfg(target = "native")
fn exr_typed_set_at(
  array : @core.TypedArray,
  index : Double,
  value : Double,
) -> Unit {
  if index == index &&
    index == index.trunc() &&
    index >= 0.0 &&
    index < array.length().to_double() {
    array.set(index.to_int(), value)
  }
}

///|
/// `({ header })`, the `extra` upstream stores on the texture data.
#cfg(target = "native")
fn exr_tex_extra(header : @core.JsValue) -> @core.JsValue {
  let obj : Map[String, @core.JsValue] = Map([])
  obj["header"] = header
  @core.JsValue::ObjV(obj)
}

///|
#cfg(target = "native")
fn exr_test_try(f : () -> Unit) -> String {
  try {
    f()
    "ok"
  } catch {
    e => {
      let s = e.to_string()
      if s.has_prefix("TypeError:") ||
        s.has_prefix("RangeError:") ||
        s.has_prefix("Error:") {
        s
      } else {
        "Error: " + s
      }
    }
  }
}
