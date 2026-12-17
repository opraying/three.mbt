// Native-target `ktx-parse` twins for the JS externs in `ktx_parse.mbt`
// (upstream `examples/jsm/libs/ktx-parse.module.js`). The shared
// `read` algorithm (header, level index, DFD, key/value, BasisLZ
// global data) already exists in MoonBit; only the `DataView` /
// `Uint8Array` / `TextDecoder` primitives it reads through were
// JS-only, so this file supplies them over the native
// `@core.TypedArray` byte buffer. A `KtxParseDataView` handle is the
// `Uint8Array` view `new DataView(buffer, byteOffset, byteLength)`
// would denote: bounds are checked against that view, and returned
// byte views alias the same buffer, as in JS. Out-of-bounds reads
// abort with a `RangeError` message, mirroring the JS throws (native
// `try` cannot catch an abort; `read` surfaces the failing offset).

///|
#cfg(target = "native")
fn ktx_parse_native_view(dv : KtxParseDataView) -> @core.TypedArray {
  match dv.handle {
    @core.JsValue::TaV(ta) => ta
    _ => abort("three ktx-parse native twin: corrupt DataView handle")
  }
}

///|
#cfg(target = "native")
fn ktx_parse_native_byte(view : @core.TypedArray, offset : Int32) -> Int32 {
  if offset < 0 || offset >= view.byte_length() {
    abort("RangeError: Offset is outside the bounds of the DataView")
  }
  view.get_int(offset)
}

///|
#cfg(target = "native")
fn ktx_parse_native_check_span(
  buffer_length : Int32,
  start : Int32,
  length : Int32,
) -> Unit {
  if start < 0 || length < 0 || start + length > buffer_length {
    abort("RangeError: Invalid DataView length or offset")
  }
}

///|
#cfg(target = "native")
fn ktx_parse_native_bytes_of(t : @core.TypedArray) -> Array[Int32] {
  let view = @core.TypedArray::view_by_name(
    "Uint8Array",
    t.buffer(),
    byte_offset=t.byte_offset(),
    length=t.byte_length(),
  )
  view.to_array().map(v => v.to_int())
}

///|
/// WHATWG UTF-8 decoding with `TextDecoder` defaults (`fatal: false`):
/// invalid sequences become U+FFFD (maximal-subpart replacement) and a
/// leading BOM is stripped.
#cfg(target = "native")
fn ktx_parse_native_utf8_decode(bytes : Array[Int32]) -> String {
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
        builder.write_char(Int::unsafe_to_char(0xFFFD))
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
      builder.write_char(Int::unsafe_to_char(0xFFFD))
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
    builder.write_char(Int::unsafe_to_char(0xFFFD))
  }
  builder.to_string()
}

///|
/// `new DataView( t.buffer, t.byteOffset + byte_offset, byte_length )`.
#cfg(target = "native")
fn ktx_parse_data_view(
  t : @core.TypedArray,
  byte_offset : Double,
  byte_length : Double,
) -> KtxParseDataView {
  let offset = ktx_parse_double_to_int(byte_offset)
  let length = ktx_parse_double_to_int(byte_length)
  let start = t.byte_offset() + offset
  ktx_parse_native_check_span(t.buffer().byte_length(), start, length)
  let view = @core.TypedArray::view_by_name(
    "Uint8Array",
    t.buffer(),
    byte_offset=start,
    length=length,
  )
  { handle: @core.JsValue::TaV(view), }
}

///|
#cfg(target = "native")
fn ktx_parse_get_uint8(dv : KtxParseDataView, o : Int32) -> Int32 {
  ktx_parse_native_byte(ktx_parse_native_view(dv), o)
}

///|
#cfg(target = "native")
fn ktx_parse_get_uint16(
  dv : KtxParseDataView,
  o : Int32,
  le : Bool,
) -> Int32 {
  let view = ktx_parse_native_view(dv)
  let b0 = ktx_parse_native_byte(view, o)
  let b1 = ktx_parse_native_byte(view, o + 1)
  if le {
    b0 + b1 * 256
  } else {
    b0 * 256 + b1
  }
}

///|
#cfg(target = "native")
fn ktx_parse_get_uint32_number(
  dv : KtxParseDataView,
  o : Int32,
  le : Bool,
) -> Double {
  let view = ktx_parse_native_view(dv)
  let bytes = [
    ktx_parse_native_byte(view, o).to_double(),
    ktx_parse_native_byte(view, o + 1).to_double(),
    ktx_parse_native_byte(view, o + 2).to_double(),
    ktx_parse_native_byte(view, o + 3).to_double(),
  ]
  if le {
    bytes[0] + bytes[1] * 256.0 + bytes[2] * 65536.0 + bytes[3] * 16777216.0
  } else {
    bytes[3] + bytes[2] * 256.0 + bytes[1] * 65536.0 + bytes[0] * 16777216.0
  }
}

///|
#cfg(target = "native")
fn ktx_parse_get_int32(
  dv : KtxParseDataView,
  o : Int32,
  le : Bool,
) -> Int32 {
  let u = ktx_parse_get_uint32_number(dv, o, le)
  if u >= 2147483648.0 {
    (u - 4294967296.0).to_int()
  } else {
    u.to_int()
  }
}

///|
/// `new Uint8Array( dv.buffer, dv.byteOffset + offset, length )`.
#cfg(target = "native")
fn ktx_parse_view_bytes(
  dv : KtxParseDataView,
  offset : Int32,
  length : Int32,
) -> @core.TypedArray {
  let view = ktx_parse_native_view(dv)
  ktx_parse_native_check_span(view.byte_length(), offset, length)
  @core.TypedArray::view_by_name(
    "Uint8Array",
    view.buffer(),
    byte_offset=view.byte_offset() + offset,
    length=length,
  )
}

///|
/// `new Uint8Array( t.buffer, t.byteOffset + offset, length )`.
#cfg(target = "native")
fn ktx_parse_sub_bytes(
  t : @core.TypedArray,
  offset : Double,
  length : Double,
) -> @core.TypedArray {
  let off = ktx_parse_double_to_int(offset)
  let len = ktx_parse_double_to_int(length)
  let start = t.byte_offset() + off
  ktx_parse_native_check_span(t.buffer().byte_length(), start, len)
  @core.TypedArray::view_by_name(
    "Uint8Array",
    t.buffer(),
    byte_offset=start,
    length=len,
  )
}

///|
/// JS `x | 0` (`ToInt32`): `NaN` and infinities become 0, everything
/// else wraps modulo 2^32 into the signed range.
#cfg(target = "native")
fn ktx_parse_double_to_int(x : Double) -> Int32 {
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
/// `new TextDecoder().decode( t )`.
#cfg(target = "native")
fn ktx_parse_si(t : @core.TypedArray) -> String {
  ktx_parse_native_utf8_decode(ktx_parse_native_bytes_of(t))
}

///|
/// `/^ktx/i`: the key starts with `ktx`, case-insensitively.
#cfg(target = "native")
fn ktx_parse_is_ktx_key(key : String) -> Bool {
  let cs : Array[Char] = key.iter().collect()
  cs.length() >= 3 &&
  (cs[0] == 'k' || cs[0] == 'K') &&
  (cs[1] == 't' || cs[1] == 'T') &&
  (cs[2] == 'x' || cs[2] == 'X')
}

///|
/// `t.substring( 0, t.lastIndexOf( "\0" ) )`: everything before the
/// last NUL (empty when there is none, as JS clamps the negative end).
#cfg(target = "native")
fn ktx_parse_strip_nul(t : String) -> String {
  let cs : Array[Char] = t.iter().collect()
  let mut last = -1
  for i in 0..<cs.length() {
    if cs[i].to_int() == 0 {
      last = i
    }
  }
  if last < 0 {
    return ""
  }
  let builder = StringBuilder()
  for i in 0..<last {
    builder.write_char(cs[i])
  }
  builder.to_string()
}

///|
#cfg(target = "native")
fn ktx_parse_throw_error(message : String) -> Unit {
  abort(message)
}
