// JS bindings GLTFLoader needs. The glTF JSON stays the JS object `JSON.parse`
// returns, as upstream (the parser reads and annotates it, and `extras` objects are
// assigned into `userData` as they are); these helpers read it with JS semantics.

///|
using @utils {type AddonPromise}

///|
/// `a[ i ]`.
#cfg(target = "js")
extern "js" fn gltf_at(array : JsValue, index : Int32) -> JsValue = "(a, i) => a[i]"

///|
/// `a.length`.
#cfg(target = "js")
extern "js" fn gltf_length(array : JsValue) -> Int32 = "(a) => a.length"

///|
/// `!! v`.
#cfg(target = "js")
extern "js" fn gltf_truthy(value : JsValue) -> Bool = "(v) => !!v"

///|
/// `v !== undefined`.
fn gltf_defined(value : JsValue) -> Bool {
  !value.is_undefined()
}

///|
/// The keys `for ( const k in o )` visits.
#cfg(target = "js")
extern "js" fn gltf_keys_fixed(object : JsValue) -> FixedArray[String] =
  #|(o) => { const r = []; if (o === undefined || o === null) return r; for (const k in o) r.push(k); return r; }

///|
fn gltf_keys(object : JsValue) -> Array[String] {
  Array::from_fixed_array(gltf_keys_fixed(object))
}

///|
/// `Array.isArray( v )`.
#cfg(target = "js")
extern "js" fn gltf_is_array(value : JsValue) -> Bool = "(v) => Array.isArray(v)"

///|
/// `a || b`.
#cfg(target = "js")
extern "js" fn gltf_or(a : JsValue, b : JsValue) -> JsValue = "(a, b) => a || b"

///|
/// `v === n`, with `v` any JS value.
#cfg(target = "js")
extern "js" fn gltf_equals_number(value : JsValue, n : Double) -> Bool = "(v, n) => v === n"

///|
/// `v === s`.
#cfg(target = "js")
extern "js" fn gltf_equals_string(value : JsValue, s : String) -> Bool = "(v, s) => v === s"

///|
/// `v === true`.
#cfg(target = "js")
extern "js" fn gltf_is_true(value : JsValue) -> Bool = "(v) => v === true"

///|
/// `String( v )`, as `+` concatenation writes a value.
#cfg(target = "js")
extern "js" fn gltf_string(value : JsValue) -> String = "(v) => String(v)"

///|
/// `typeof v === 'string'`.
#cfg(target = "js")
extern "js" fn gltf_is_string(value : JsValue) -> Bool = "(v) => typeof v === 'string'"

///|
/// `v instanceof ArrayBuffer`.
#cfg(target = "js")
extern "js" fn gltf_is_array_buffer(value : JsValue) -> Bool = "(v) => v instanceof ArrayBuffer"

///|
/// `JSON.parse( text )` (throws as upstream).
#cfg(target = "js")
extern "js" fn gltf_json_parse(text : JsValue) -> JsValue = "(t) => JSON.parse(t)"

///|
/// `new TextDecoder().decode( new Uint8Array( buffer, offset, length ) )`.
#cfg(target = "js")
extern "js" fn gltf_decode_text(
  buffer : JsValue,
  offset : Int32,
  length : Int32,
) -> String = "(b, o, l) => new TextDecoder().decode(new Uint8Array(b, o, l))"

///|
/// `new TextDecoder().decode( data )` on a whole `ArrayBuffer`.
#cfg(target = "js")
extern "js" fn gltf_decode_all(buffer : JsValue) -> String = "(b) => new TextDecoder().decode(b)"

///|
/// `textDecoder.decode( new Uint8Array( data.slice( 0, 4 ) ) )`.
#cfg(target = "js")
extern "js" fn gltf_decode_magic(buffer : JsValue) -> String = "(b) => new TextDecoder().decode(new Uint8Array(b.slice(0, 4)))"

///|
/// `new DataView( buffer, offset ).getUint32( index, true )`.
#cfg(target = "js")
extern "js" fn gltf_get_uint32(
  buffer : JsValue,
  offset : Int32,
  index : Int32,
) -> Double = "(b, o, i) => new DataView(b, o).getUint32(i, true)"

///|
/// `new DataView( buffer ).getUint8( index )`.
#cfg(target = "js")
extern "js" fn gltf_get_uint8(buffer : JsValue, index : Int32) -> Int32 = "(b, i) => new DataView(b).getUint8(i)"

///|
/// `new DataView( buffer ).getUint16( index, littleEndian )`.
#cfg(target = "js")
extern "js" fn gltf_get_uint16(
  buffer : JsValue,
  index : Int32,
  little_endian : Bool,
) -> Int32 = "(b, i, e) => new DataView(b).getUint16(i, e)"

///|
/// `new DataView( buffer ).getUint32( index, littleEndian )`.
#cfg(target = "js")
extern "js" fn gltf_get_uint32_le(
  buffer : JsValue,
  index : Int32,
  little_endian : Bool,
) -> Double = "(b, i, e) => new DataView(b).getUint32(i, e)"

///|
/// `new DataView( buffer ).getFloat32( index, littleEndian )`.
#cfg(target = "js")
extern "js" fn gltf_get_float32(
  buffer : JsValue,
  index : Int32,
  little_endian : Bool,
) -> Double = "(b, i, e) => new DataView(b).getFloat32(i, e)"

///|
/// `new DataView( buffer ).getFloat64( index, littleEndian )`.
#cfg(target = "js")
extern "js" fn gltf_get_float64(
  buffer : JsValue,
  index : Int32,
  little_endian : Bool,
) -> Double = "(b, i, e) => new DataView(b).getFloat64(i, e)"

///|
/// `buffer.slice( begin, end )` on an `ArrayBuffer`.
#cfg(target = "js")
extern "js" fn gltf_slice(
  buffer : JsValue,
  begin : Int32,
  end : Int32,
) -> JsValue = "(b, s, e) => b.slice(s, e)"

///|
/// `json.asset === undefined || json.asset.version[ 0 ] < 2`.
#cfg(target = "js")
extern "js" fn gltf_unsupported_asset(json : JsValue) -> Bool = "(j) => j.asset === undefined || j.asset.version[0] < 2"

///|
/// `Object.assign( userData, extras )` with upstream's type check.
#cfg(target = "js")
extern "js" fn gltf_assign_extras(user_data : JsValue, def : JsValue) -> Unit =
  #|(userData, def) => {
  #|  if (def.extras !== undefined) {
  #|    if (typeof def.extras === 'object') {
  #|      Object.assign(userData, def.extras);
  #|    } else {
  #|      console.warn('THREE.GLTFLoader: Ignoring primitive type .extras, ' + def.extras);
  #|    }
  #|  }
  #|}

///|
/// `userData.gltfExtensions = userData.gltfExtensions || {}; userData.gltfExtensions[ name ] = value`.
#cfg(target = "js")
extern "js" fn gltf_add_user_extension(
  user_data : JsValue,
  name : String,
  value : JsValue,
) -> Unit =
  #|(u, n, v) => { u.gltfExtensions = u.gltfExtensions || {}; u.gltfExtensions[n] = v; }

///|
/// `delete o[ key ]`.
#cfg(target = "js")
extern "js" fn gltf_delete(object : JsValue, key : String) -> Unit = "(o, k) => { delete o[k]; }"

///|
/// `( a ) + ':' + ( b )` with JS concatenation.
#cfg(target = "js")
extern "js" fn gltf_concat_key(a : JsValue, b : JsValue) -> String = "(a, b) => a + ':' + b"

///|
/// `Object.keys( o ).sort()`.
#cfg(target = "js")
extern "js" fn gltf_sorted_keys_fixed(object : JsValue) -> FixedArray[String] = "(o) => Object.keys(o).sort()"

///|
fn gltf_sorted_keys(object : JsValue) -> Array[String] {
  Array::from_fixed_array(gltf_sorted_keys_fixed(object))
}

///|
/// `getImageURIMimeType( uri )`.
#cfg(target = "js")
extern "js" fn gltf_image_uri_mime_type(uri : JsValue) -> String =
  #|(uri) => {
  #|  if (uri.search(/\.jpe?g($|\?)/i) > 0 || uri.search(/^data\:image\/jpeg/) === 0) return 'image/jpeg';
  #|  if (uri.search(/\.webp($|\?)/i) > 0 || uri.search(/^data\:image\/webp/) === 0) return 'image/webp';
  #|  if (uri.search(/\.ktx2($|\?)/i) > 0 || uri.search(/^data\:image\/ktx2/) === 0) return 'image/ktx2';
  #|  return 'image/png';
  #|}

///|
/// The browser checks of the `GLTFParser` constructor: whether to use `TextureLoader`.
#cfg(target = "js")
extern "js" fn gltf_use_texture_loader() -> Bool =
  #|() => {
  #|  let isSafari = false;
  #|  let safariVersion = - 1;
  #|  let isFirefox = false;
  #|  let firefoxVersion = - 1;
  #|  if (typeof navigator !== 'undefined' && typeof navigator.userAgent !== 'undefined') {
  #|    const userAgent = navigator.userAgent;
  #|    isSafari = /^((?!chrome|android).)*safari/i.test(userAgent) === true;
  #|    const safariMatch = userAgent.match(/Version\/(\d+)/);
  #|    safariVersion = isSafari && safariMatch ? parseInt(safariMatch[1], 10) : - 1;
  #|    isFirefox = userAgent.indexOf('Firefox') > - 1;
  #|    firefoxVersion = isFirefox ? userAgent.match(/Firefox\/([0-9]+)\./)[1] : - 1;
  #|  }
  #|  return typeof createImageBitmap === 'undefined' || (isSafari && safariVersion < 17) || (isFirefox && firefoxVersion < 98);
  #|}

///|
/// `URL.createObjectURL( new Blob( [ bufferView ], { type: mimeType } ) )`, with
/// `self.URL || self.webkitURL`.
#cfg(target = "js")
extern "js" fn gltf_create_object_url(
  buffer : JsValue,
  mime_type : JsValue,
) -> String =
  #|(b, t) => { const URL = self.URL || self.webkitURL; return URL.createObjectURL(new Blob([b], { type: t })); }

///|
/// `URL.revokeObjectURL( url )`.
#cfg(target = "js")
extern "js" fn gltf_revoke_object_url(url : JsValue) -> Unit =
  #|(u) => { const URL = self.URL || self.webkitURL; URL.revokeObjectURL(u); }

///|
/// `console.error( message, value )`.
#cfg(target = "js")
extern "js" fn gltf_console_error2(message : String, value : JsValue) -> Unit = "(m, v) => console.error(m, v)"

///|
/// `console.error( value )`.
#cfg(target = "js")
extern "js" fn gltf_console_error(value : JsValue) -> Unit = "(v) => console.error(v)"

///|
/// `console.warn( message )`.
#cfg(target = "js")
extern "js" fn gltf_console_warn(message : String) -> Unit = "(m) => console.warn(m)"

///|
/// `console.warn( format, value )`.
#cfg(target = "js")
extern "js" fn gltf_console_warn2(message : String, value : JsValue) -> Unit = "(m, v) => console.warn(m, v)"

///|
#cfg(target = "js")
extern "js" fn gltf_js_string(value : String) -> JsValue = "(s) => s"

///|
#cfg(target = "js")
extern "js" fn gltf_js_number(value : Double) -> JsValue = "(n) => n"

///|
/// `Math.floor`.
#cfg(target = "js")
extern "js" fn gltf_floor(value : Double) -> Double = "Math.floor"

///|
/// `Math.max` with JS NaN semantics.
#cfg(target = "js")
extern "js" fn gltf_max(a : Double, b : Double) -> Double = "Math.max"

///|
/// `Math.abs`.
#cfg(target = "js")
extern "js" fn gltf_abs(a : Double) -> Double = "Math.abs"

///|
/// `Math.cos`.
#cfg(target = "js")
extern "js" fn gltf_cos(a : Double) -> Double = "Math.cos"

///|
/// `Math.sin`.
#cfg(target = "js")
extern "js" fn gltf_sin(a : Double) -> Double = "Math.sin"

// --- JS objects and maps ---------------------------------------------------------

///|
/// A JS `Map` keyed by object identity, as upstream's `associations`.
#cfg(target = "js")
#external
priv type GltfJsMap

#cfg(target = "native")
priv struct GltfJsMap {
  handle : @core.JsValue
}

///|
#cfg(target = "js")
extern "js" fn GltfJsMap::new() -> GltfJsMap = "() => new Map()"

///|
#cfg(target = "js")
extern "js" fn GltfJsMap::get(self : GltfJsMap, key : JsValue) -> JsValue = "(m, k) => m.get(k)"

///|
#cfg(target = "js")
extern "js" fn GltfJsMap::set(
  self : GltfJsMap,
  key : JsValue,
  value : JsValue,
) -> Unit = "(m, k, v) => { m.set(k, v); }"

///|
#cfg(target = "js")
extern "js" fn GltfJsMap::has(self : GltfJsMap, key : JsValue) -> Bool = "(m, k) => m.has(k)"

///|
#cfg(target = "js")
extern "js" fn GltfJsMap::size(self : GltfJsMap) -> Int32 = "(m) => m.size"

///|
/// `Array.from( map.values() )`.
#cfg(target = "js")
extern "js" fn GltfJsMap::values_fixed(self : GltfJsMap) -> FixedArray[JsValue] = "(m) => Array.from(m.values())"

///|
fn GltfJsMap::values(self : GltfJsMap) -> Array[JsValue] {
  Array::from_fixed_array(GltfJsMap::values_fixed(self))
}

///|
/// `sanitizedName in this.nodeNamesUsed` on a plain object, as upstream.
#cfg(target = "js")
extern "js" fn gltf_in(object : JsValue, key : String) -> Bool = "(o, k) => k in o"

///|
/// `++ o[ key ]`.
#cfg(target = "js")
extern "js" fn gltf_pre_increment(object : JsValue, key : String) -> JsValue = "(o, k) => ++o[k]"

// --- meshopt decoder ---------------------------------------------------------------

///|
/// `! decoder || ! decoder.supported`.
#cfg(target = "js")
extern "js" fn gltf_meshopt_unsupported(decoder : JsValue) -> Bool = "(d) => !d || !d.supported"

///|
/// `decoder.decodeGltfBufferAsync` is set.
#cfg(target = "js")
extern "js" fn gltf_meshopt_has_async(decoder : JsValue) -> Bool = "(d) => d.decodeGltfBufferAsync ? true : false"

///|
/// `decoder.decodeGltfBufferAsync( count, stride, source, mode, filter )`.
#cfg(target = "js")
extern "js" fn gltf_meshopt_decode_async(
  decoder : JsValue,
  count : JsValue,
  stride : JsValue,
  source : JsValue,
  mode : JsValue,
  filter : JsValue,
) -> AddonPromise = "(d, c, s, src, m, f) => d.decodeGltfBufferAsync(c, s, src, m, f)"

///|
/// `decoder.ready`.
#cfg(target = "js")
extern "js" fn gltf_meshopt_ready(decoder : JsValue) -> AddonPromise = "(d) => d.ready"

///|
/// `const result = new ArrayBuffer( count * stride ); decoder.decodeGltfBuffer( new Uint8Array( result ), ... ); return result;`.
#cfg(target = "js")
extern "js" fn gltf_meshopt_decode_sync(
  decoder : JsValue,
  count : JsValue,
  stride : JsValue,
  source : JsValue,
  mode : JsValue,
  filter : JsValue,
) -> JsValue =
  #|(d, count, stride, source, mode, filter) => {
  #|  const result = new ArrayBuffer(count * stride);
  #|  d.decodeGltfBuffer(new Uint8Array(result), count, stride, source, mode, filter);
  #|  return result;
  #|}

///|
/// `new Uint8Array( buffer, byteOffset, byteLength )`.
#cfg(target = "js")
extern "js" fn gltf_uint8_view(
  buffer : JsValue,
  offset : Int32,
  length : Int32,
) -> JsValue = "(b, o, l) => new Uint8Array(b, o, l)"

///|
/// `res.buffer`.
#cfg(target = "js")
extern "js" fn gltf_buffer_of(value : JsValue) -> JsValue = "(v) => v.buffer"

///|
/// Copies a plain JS array into a resizable MoonBit array.
#cfg(target = "js")
fn[T] gltf_array(value : JsValue) -> Array[T] {
  Array::from_fixed_array((value.cast() : FixedArray[T]))
}

///|
#cfg(target = "native")
fn[T : @core.JsUnbox] gltf_array(value : JsValue) -> Array[T] {
  Array::from_fixed_array((value.cast() : FixedArray[T]))
}

// --- native twins --------------------------------------------------------------
//
// Real native-target implementations of the JS externs above (and of the glTF
// JS helpers defined in the sibling gltf_*.mbt files), replacing the aborting
// stubs in loaders_native_stubs.mbt. JS semantics are mirrored with the
// native `JsValue` representation (`src/core/js_value.mbt`): plain JS values
// are the tagged variants, and an `ArrayBuffer` arrives as `TaV` (a typed
// array) or as `ArrV` of byte numbers (core's `ArrayBuffer` boxing) — both
// accepted here; buffers produced here use the `ArrV` form so downstream
// `cast::<ArrayBuffer>()` round-trips. The meshopt decoder calls are
// implemented in `meshopt_native_decode.mbt`; `URL.createObjectURL` stays
// an aborting stub (no native Blob), see loaders_native_stubs.mbt.

///|
/// JS `String( x )` for a number: integers without a decimal point, `NaN`,
/// `Infinity` spelled out.
#cfg(target = "native")
fn gltf_js_number_string(x : Double) -> String {
  if x != x {
    "NaN"
  } else if x == 1.0 / 0.0 {
    "Infinity"
  } else if x == -1.0 / 0.0 {
    "-Infinity"
  } else if x == x.trunc() && x.abs() < 1.0e21 {
    x.to_int64().to_string()
  } else {
    x.to_string()
  }
}

///|
/// JS `String( v )`.
#cfg(target = "native")
fn gltf_native_value_to_string(value : JsValue) -> String {
  match value {
    JsValue::Null => "null"
    JsValue::Undefined => "undefined"
    JsValue::BoolV(b) => if b { "true" } else { "false" }
    JsValue::NumV(n) => gltf_js_number_string(n)
    JsValue::StrV(s) => s
    JsValue::ArrV(a) =>
      a
      .map(v => {
        match v {
          JsValue::Null | JsValue::Undefined => ""
          other => gltf_native_value_to_string(other)
        }
      })
      .join(",")
    JsValue::ObjV(_) => "[object Object]"
    JsValue::TaV(ta) =>
      ta.to_array().map(v => gltf_js_number_string(v)).join(",")
    JsValue::JsonFnV(_) | JsValue::UnitFnV(_) => ""
  }
}

///|
/// JS `Number( s )` for a string: trimmed decimal/hex/Infinity, else `NaN`.
#cfg(target = "native")
fn gltf_string_to_number(s : String) -> Double {
  let cs : Array[Char] = s.iter().collect()
  let is_space = fn(c : Char) -> Bool {
    c == ' ' ||
    c == '\t' ||
    c == '\n' ||
    c == '\r' ||
    c.to_int() == 11 ||
    c.to_int() == 12
  }
  let mut lo = 0
  let mut hi = cs.length() - 1
  while lo <= hi && is_space(cs[lo]) {
    lo += 1
  }
  while hi >= lo && is_space(cs[hi]) {
    hi -= 1
  }
  if lo > hi {
    return 0.0
  }
  if hi - lo + 1 >= 8 {
    let word : Array[Char] = cs[lo:hi + 1].to_owned()
    if word == ['I', 'n', 'f', 'i', 'n', 'i', 't', 'y'] {
      return 1.0 / 0.0
    }
    if hi - lo + 1 >= 9 &&
      word[0] == '-' &&
      word[1:].to_owned() == ['I', 'n', 'f', 'i', 'n', 'i', 't', 'y'] {
      return -1.0 / 0.0
    }
  }
  // Unsigned hex (a sign makes JS `Number` return NaN here).
  if hi - lo >= 1 && cs[lo] == '0' && (cs[lo + 1] == 'x' || cs[lo + 1] == 'X') {
    if lo + 2 > hi {
      return 0.0 / 0.0
    }
    let mut hex_value = 0.0
    let mut hex_i = lo + 2
    while hex_i <= hi {
      let c = cs[hex_i]
      hex_i += 1
      let digit = if c >= '0' && c <= '9' {
        (c.to_int() - '0'.to_int()).to_double()
      } else if c >= 'a' && c <= 'f' {
        (c.to_int() - 'a'.to_int() + 10).to_double()
      } else if c >= 'A' && c <= 'F' {
        (c.to_int() - 'A'.to_int() + 10).to_double()
      } else {
        return 0.0 / 0.0
      }
      hex_value = hex_value * 16.0 + digit
    }
    return hex_value
  }
  let mut i = lo
  let mut sign = 1.0
  if cs[i] == '-' {
    sign = -1.0
    i += 1
  } else if cs[i] == '+' {
    i += 1
  }
  let mut value = 0.0
  let mut digits = 0
  while i <= hi && cs[i] >= '0' && cs[i] <= '9' {
    value = value * 10.0 + (cs[i].to_int() - '0'.to_int()).to_double()
    digits += 1
    i += 1
  }
  if i <= hi && cs[i] == '.' {
    i += 1
    let mut scale = 0.1
    while i <= hi && cs[i] >= '0' && cs[i] <= '9' {
      value += (cs[i].to_int() - '0'.to_int()).to_double() * scale
      scale /= 10.0
      digits += 1
      i += 1
    }
  }
  if digits == 0 {
    return 0.0 / 0.0
  }
  if i <= hi && (cs[i] == 'e' || cs[i] == 'E') {
    i += 1
    let mut exp_sign = 1
    if i <= hi && cs[i] == '-' {
      exp_sign = -1
      i += 1
    } else if i <= hi && cs[i] == '+' {
      i += 1
    }
    let mut exp_value = 0
    let mut exp_digits = 0
    while i <= hi && cs[i] >= '0' && cs[i] <= '9' {
      exp_value = exp_value * 10 + (cs[i].to_int() - '0'.to_int())
      exp_digits += 1
      i += 1
    }
    if exp_digits == 0 {
      return 0.0 / 0.0
    }
    let mut factor = 1.0
    let steps = if exp_value > 400 { 400 } else { exp_value }
    for _ in 0..<steps {
      factor *= 10.0
    }
    value = if exp_sign > 0 { value * factor } else { value / factor }
  }
  if i <= hi {
    0.0 / 0.0
  } else {
    sign * value
  }
}

///|
/// JS `Number( v )` (ToNumber) for the values glTF JSON contains.
#cfg(target = "native")
fn gltf_to_number_value(value : JsValue) -> Double {
  match value {
    JsValue::NumV(n) => n
    JsValue::BoolV(b) => if b { 1.0 } else { 0.0 }
    JsValue::Null => 0.0
    JsValue::Undefined => 0.0 / 0.0
    JsValue::StrV(s) => gltf_string_to_number(s)
    JsValue::JsonFnV(_) | JsValue::UnitFnV(_) => 0.0 / 0.0
    other => gltf_string_to_number(gltf_native_value_to_string(other))
  }
}

///|
/// The bytes of a buffer `JsValue`: a typed array's viewed bytes, or an
/// `ArrV` of byte numbers (core's native `ArrayBuffer` boxing). Anything
/// else is a type error, as on JS.
#cfg(target = "native")
fn gltf_native_buffer_bytes(buffer : JsValue) -> Array[Int32] {
  match buffer {
    JsValue::TaV(ta) => {
      let byte_offset = ta.byte_offset()
      let length = ta.byte_length()
      let view = @core.TypedArray::view_by_name(
        "Uint8Array",
        ta.buffer(),
        byte_offset~,
        length~,
      )
      view.to_array().map(v => v.to_int())
    }
    JsValue::ArrV(elems) => {
      let out : Array[Int32] = []
      for e in elems {
        match e {
          JsValue::NumV(n) => {
            let m = n.trunc().to_int() % 256
            out.push(if m < 0 { m + 256 } else { m })
          }
          _ =>
            abort(
              "TypeError: glTF buffer value is not an ArrayBuffer or typed array",
            )
        }
      }
      out
    }
    _ =>
      abort("TypeError: glTF buffer value is not an ArrayBuffer or typed array")
  }
}

///|
/// The canonical native buffer `JsValue` (see the section comment above).
#cfg(target = "native")
fn gltf_native_buffer_value(bytes : Array[Int32]) -> JsValue {
  JsValue::ArrV(bytes.map(b => JsValue::NumV(b.to_double())))
}

///|
/// WHATWG UTF-8 decoding with `TextDecoder` defaults (`fatal: false`):
/// invalid sequences become U+FFFD (maximal-subpart replacement) and a
/// leading BOM is stripped.
#cfg(target = "native")
fn gltf_utf8_decode_bytes(bytes : Array[Int32]) -> String {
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
        builder.write_char(Char::from_int(byte))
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
      // Error: emit one U+FFFD for the consumed prefix and reprocess
      // this byte from scratch, as the Encoding standard requires.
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
      builder.write_char(Char::from_int(code_point))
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
/// UTF-8 encoding, for building test fixtures natively.
#cfg(target = "native")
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
/// The index of a canonical array-index key (`"0"` … `"4294967294"`), or
/// `None`.
#cfg(target = "native")
fn gltf_array_index_key(key : String) -> Int32? {
  let cs : Array[Char] = key.iter().collect()
  if cs.is_empty() || cs.length() > 10 {
    return None
  }
  if cs.length() > 1 && cs[0] == '0' {
    return None
  }
  let mut value = 0L
  for c in cs {
    if c < '0' || c > '9' {
      return None
    }
    value = value * 10L + (c.to_int() - '0'.to_int()).to_int64()
  }
  if value > 4294967294L {
    None
  } else {
    Some(value.to_int())
  }
}

///|
/// The order JS visits own keys: array-index keys ascending first, then the
/// rest in the given (insertion) order, duplicates dropped after the first.
#cfg(target = "native")
fn gltf_js_order_keys(keys : Array[String]) -> Array[String] {
  let indexed : Array[(Int32, String)] = []
  let rest : Array[String] = []
  let seen : Array[String] = []
  for key in keys {
    if seen.search_by(k => k == key) is Some(_) {
      continue
    }
    seen.push(key)
    match gltf_array_index_key(key) {
      Some(i) => indexed.push((i, key))
      None => rest.push(key)
    }
  }
  indexed.sort_by((a, b) => a.0.compare(b.0))
  let out : Array[String] = indexed.map(p => p.1)
  for key in rest {
    out.push(key)
  }
  out
}

///|
/// `s.toLowerCase()` (ASCII subset; glTF keys it is used on are ASCII).
#cfg(target = "native")
fn gltf_to_lower_case(s : String) -> String {
  let builder = StringBuilder()
  for c in s {
    if c >= 'A' && c <= 'Z' {
      builder.write_char(
        Char::from_int(c.to_int() - 'A'.to_int() + 'a'.to_int()),
      )
    } else {
      builder.write_char(c)
    }
  }
  builder.to_string()
}

///|
#cfg(target = "native")
fn gltf_truthy(value : JsValue) -> Bool {
  match value {
    JsValue::Null | JsValue::Undefined => false
    JsValue::BoolV(b) => b
    JsValue::NumV(n) => !(n == 0.0 || n != n)
    JsValue::StrV(s) => !s.is_empty()
    _ => true
  }
}

///|
#cfg(target = "native")
fn gltf_or(a : JsValue, b : JsValue) -> JsValue {
  if gltf_truthy(a) {
    a
  } else {
    b
  }
}

///|
#cfg(target = "native")
fn gltf_is_true(value : JsValue) -> Bool {
  match value {
    JsValue::BoolV(true) => true
    _ => false
  }
}

///|
#cfg(target = "native")
fn gltf_equals_number(value : JsValue, n : Double) -> Bool {
  match value {
    JsValue::NumV(v) => v == n
    _ => false
  }
}

///|
#cfg(target = "native")
fn gltf_equals_string(value : JsValue, s : String) -> Bool {
  match value {
    JsValue::StrV(v) => v == s
    _ => false
  }
}

///|
#cfg(target = "native")
fn gltf_is_string(value : JsValue) -> Bool {
  match value {
    JsValue::StrV(_) => true
    _ => false
  }
}

///|
#cfg(target = "native")
fn gltf_is_array(value : JsValue) -> Bool {
  match value {
    JsValue::ArrV(_) => true
    _ => false
  }
}

///|
/// `v instanceof ArrayBuffer`. On native, core boxes an `ArrayBuffer` as an
/// `ArrV` of byte numbers (indistinguishable from a plain JS array of
/// numbers) and typed arrays as `TaV`; both are accepted as buffers here.
/// The only call site is `GLTFLoader::parse`'s top-level data check.
#cfg(target = "native")
fn gltf_is_array_buffer(value : JsValue) -> Bool {
  match value {
    JsValue::ArrV(_) | JsValue::TaV(_) => true
    _ => false
  }
}

///|
#cfg(target = "native")
fn gltf_string(value : JsValue) -> String {
  gltf_native_value_to_string(value)
}

///|
#cfg(target = "native")
fn gltf_js_string(value : String) -> JsValue {
  JsValue::StrV(value)
}

///|
#cfg(target = "native")
fn gltf_js_number(value : Double) -> JsValue {
  JsValue::NumV(value)
}

///|
/// `array[ index ]`; out-of-range reads are `undefined`, as in JS.
#cfg(target = "native")
fn gltf_at(array : JsValue, index : Int32) -> JsValue {
  match array {
    JsValue::ArrV(a) =>
      if index >= 0 && index < a.length() {
        a[index]
      } else {
        JsValue::Undefined
      }
    JsValue::StrV(s) => {
      let cs : Array[Char] = s.iter().collect()
      if index >= 0 && index < cs.length() {
        let builder = StringBuilder()
        builder.write_char(cs[index])
        JsValue::StrV(builder.to_string())
      } else {
        JsValue::Undefined
      }
    }
    JsValue::TaV(ta) =>
      if index >= 0 && index < ta.length() {
        JsValue::NumV(ta.get(index))
      } else {
        JsValue::Undefined
      }
    JsValue::ObjV(m) =>
      match m.get(index.to_string()) {
        Some(v) => v
        None => JsValue::Undefined
      }
    JsValue::Null | JsValue::Undefined =>
      abort(
        "TypeError: Cannot read properties of " +
        array.kind_name() +
        " (reading '" +
        index.to_string() +
        "')",
      )
    _ => JsValue::Undefined
  }
}

///|
/// `array.length` (for a string, the UTF-16 code-unit count, as in JS).
#cfg(target = "native")
fn gltf_length(array : JsValue) -> Int32 {
  match array {
    JsValue::ArrV(a) => a.length()
    JsValue::TaV(ta) => ta.length()
    JsValue::StrV(s) => {
      let mut len = 0
      for c in s {
        len += if c.to_int() > 0xFFFF { 2 } else { 1 }
      }
      len
    }
    JsValue::Null | JsValue::Undefined =>
      abort(
        "TypeError: Cannot read properties of " +
        array.kind_name() +
        " (reading 'length')",
      )
    _ => 0
  }
}

///|
/// The keys `for ( const k in o )` visits, in JS order.
#cfg(target = "native")
fn gltf_keys_fixed(object : JsValue) -> FixedArray[String] {
  let keys : Array[String] = match object {
    JsValue::ObjV(m) => {
      let out : Array[String] = []
      for k, _ in m {
        out.push(k)
      }
      out
    }
    JsValue::ArrV(a) => Array::makei(a.length(), i => i.to_string())
    JsValue::TaV(ta) => Array::makei(ta.length(), i => i.to_string())
    JsValue::StrV(s) => {
      let cs : Array[Char] = s.iter().collect()
      Array::makei(cs.length(), i => i.to_string())
    }
    _ => []
  }
  FixedArray::from_array(gltf_js_order_keys(keys))
}

///|
#cfg(target = "native")
fn gltf_sorted_keys_fixed(object : JsValue) -> FixedArray[String] {
  let keys = Array::from_fixed_array(gltf_keys_fixed(object))
  keys.sort_by((a, b) => a.compare(b))
  FixedArray::from_array(keys)
}

///|
/// The order `for ( const k in object )` visits these keys (see
/// `gltf_js_order_keys`).
#cfg(target = "native")
fn gltf_js_key_order_fixed(keys : FixedArray[String]) -> FixedArray[String] {
  FixedArray::from_array(gltf_js_order_keys(Array::from_fixed_array(keys)))
}

///|
/// `JSON.parse( text )`; invalid JSON aborts with a `SyntaxError`-style
/// message, as upstream's throw. The argument is string-coerced first, as
/// `JSON.parse` does.
#cfg(target = "native")
fn gltf_json_parse(text : JsValue) -> JsValue {
  let text_str = gltf_string(text)
  let ok = Ref(true)
  let parsed = @json.parse(text_str) catch {
    _ => {
      ok.val = false
      @json.Json::null()
    }
  }
  if ok.val {
    JsValue::from_json(parsed)
  } else {
    abort("SyntaxError: JSON.parse: invalid JSON")
  }
}

///|
#cfg(target = "native")
fn gltf_floor(value : Double) -> Double {
  value.floor()
}

///|
/// `Math.max` with JS NaN semantics.
#cfg(target = "native")
fn gltf_max(a : Double, b : Double) -> Double {
  if a != a || b != b {
    0.0 / 0.0
  } else if a > b {
    a
  } else {
    b
  }
}

///|
#cfg(target = "native")
fn gltf_abs(a : Double) -> Double {
  a.abs()
}

///|
#cfg(target = "native")
fn gltf_cos(a : Double) -> Double {
  @cmath.cos(a)
}

///|
#cfg(target = "native")
fn gltf_sin(a : Double) -> Double {
  @cmath.sin(a)
}

///|
/// `console.error( value )`.
#cfg(target = "native")
fn gltf_console_error(value : JsValue) -> Unit {
  eprintln(gltf_string(value))
}

///|
/// `console.error( message, value )`.
#cfg(target = "native")
fn gltf_console_error2(message : String, value : JsValue) -> Unit {
  eprintln(message + " " + gltf_string(value))
}

///|
/// `console.warn( message )`.
#cfg(target = "native")
fn gltf_console_warn(message : String) -> Unit {
  eprintln(message)
}

///|
/// `console.warn( format, value )`.
#cfg(target = "native")
fn gltf_console_warn2(message : String, value : JsValue) -> Unit {
  eprintln(message + " " + gltf_string(value))
}

///|
/// `new TextDecoder().decode( new Uint8Array( buffer, offset, length ) )`.
#cfg(target = "native")
fn gltf_decode_text(buffer : JsValue, offset : Int32, length : Int32) -> String {
  let bytes = gltf_native_buffer_bytes(buffer)
  if offset < 0 || length < 0 || offset + length > bytes.length() {
    abort("RangeError: Invalid typed array length or offset")
  }
  let slice : Array[Int32] = []
  let mut slice_i = offset
  while slice_i < offset + length {
    slice.push(bytes[slice_i])
    slice_i += 1
  }
  gltf_utf8_decode_bytes(slice)
}

///|
/// `new TextDecoder().decode( data )` on a whole `ArrayBuffer`.
#cfg(target = "native")
fn gltf_decode_all(buffer : JsValue) -> String {
  gltf_utf8_decode_bytes(gltf_native_buffer_bytes(buffer))
}

///|
/// `textDecoder.decode( new Uint8Array( data.slice( 0, 4 ) ) )` (`slice`
/// clamps, so short buffers decode fewer than 4 bytes).
#cfg(target = "native")
fn gltf_decode_magic(buffer : JsValue) -> String {
  let bytes = gltf_native_buffer_bytes(buffer)
  let count = if bytes.length() < 4 { bytes.length() } else { 4 }
  let slice : Array[Int32] = []
  for i in 0..<count {
    slice.push(bytes[i])
  }
  gltf_utf8_decode_bytes(slice)
}

///|
/// Reads `size` bytes at `index` as an unsigned integer, DataView-style
/// (bounds-checked).
#cfg(target = "native")
fn gltf_dv_read_uint(
  bytes : Array[Int32],
  index : Int32,
  size : Int32,
  little_endian : Bool,
) -> UInt64 {
  if index < 0 || index + size > bytes.length() {
    abort("RangeError: Offset is outside the bounds of the DataView")
  }
  let mut value = 0UL
  if little_endian {
    let mut i = size - 1
    while i >= 0 {
      value = (value << 8) | bytes[index + i].to_uint64()
      i -= 1
    }
  } else {
    for i in 0..<size {
      value = (value << 8) | bytes[index + i].to_uint64()
    }
  }
  value
}

///|
#cfg(target = "native")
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

///|
/// The exact `Float32` value for IEEE-754 binary32 `bits`.
#cfg(target = "native")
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
/// `new DataView( buffer, offset ).getUint32( index, true )`.
#cfg(target = "native")
fn gltf_get_uint32(buffer : JsValue, offset : Int32, index : Int32) -> Double {
  let bytes = gltf_native_buffer_bytes(buffer)
  gltf_dv_read_uint(bytes, offset + index, 4, true).to_double()
}

///|
#cfg(target = "native")
fn gltf_get_uint8(buffer : JsValue, index : Int32) -> Int32 {
  let bytes = gltf_native_buffer_bytes(buffer)
  gltf_dv_read_uint(bytes, index, 1, true).to_int()
}

///|
#cfg(target = "native")
fn gltf_get_uint16(
  buffer : JsValue,
  index : Int32,
  little_endian : Bool,
) -> Int32 {
  let bytes = gltf_native_buffer_bytes(buffer)
  gltf_dv_read_uint(bytes, index, 2, little_endian).to_int()
}

///|
#cfg(target = "native")
fn gltf_get_uint32_le(
  buffer : JsValue,
  index : Int32,
  little_endian : Bool,
) -> Double {
  let bytes = gltf_native_buffer_bytes(buffer)
  gltf_dv_read_uint(bytes, index, 4, little_endian).to_double()
}

///|
#cfg(target = "native")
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
#cfg(target = "native")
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
/// `buffer.slice( begin, end )` on an `ArrayBuffer` (relative indices,
/// clamped; a copy).
#cfg(target = "native")
fn gltf_slice(buffer : JsValue, begin : Int32, end : Int32) -> JsValue {
  let bytes = gltf_native_buffer_bytes(buffer)
  let normalize = fn(idx : Int32) -> Int32 {
    let relative = if idx < 0 { bytes.length() + idx } else { idx }
    if relative < 0 {
      0
    } else if relative > bytes.length() {
      bytes.length()
    } else {
      relative
    }
  }
  let from = normalize(begin)
  let to = normalize(end)
  let slice : Array[Int32] = []
  let mut i = from
  while i < to {
    slice.push(bytes[i])
    i += 1
  }
  gltf_native_buffer_value(slice)
}

///|
/// `buffer.byteLength`.
#cfg(target = "native")
fn gltf_byte_length(buffer : JsValue) -> Int32 {
  gltf_native_buffer_bytes(buffer).length()
}

///|
/// `new Uint8Array( buffer, byteOffset, byteLength )`.
#cfg(target = "native")
fn gltf_uint8_view(buffer : JsValue, offset : Int32, length : Int32) -> JsValue {
  let bytes = gltf_native_buffer_bytes(buffer)
  if offset < 0 || length < 0 || offset + length > bytes.length() {
    abort("RangeError: Invalid typed array length or offset")
  }
  let full = @core.TypedArray::uint8(bytes.map(b => b.to_double()))
  let byte_offset = offset
  let view = @core.TypedArray::view_by_name(
    "Uint8Array",
    full.buffer(),
    byte_offset~,
    length~,
  )
  JsValue::of(view)
}

///|
/// `res.buffer`.
#cfg(target = "native")
fn gltf_buffer_of(value : JsValue) -> JsValue {
  gltf_native_buffer_value(gltf_native_buffer_bytes(value))
}

///|
/// `json.asset === undefined || json.asset.version[ 0 ] < 2`.
#cfg(target = "native")
fn gltf_unsupported_asset(json : JsValue) -> Bool {
  let asset = json.get("asset")
  if asset.is_undefined() {
    true
  } else {
    let version = asset.get("version")
    gltf_to_number_value(gltf_at(version, 0)) < 2.0
  }
}

///|
/// `Object.assign( userData, extras )` with upstream's type check.
#cfg(target = "native")
fn gltf_assign_extras(user_data : JsValue, def : JsValue) -> Unit {
  let extras = def.get("extras")
  if extras.is_undefined() {
    return
  }
  match extras {
    JsValue::ObjV(m) =>
      for k, v in m {
        user_data.set(k, v)
      }
    JsValue::ArrV(a) =>
      for i in 0..<a.length() {
        user_data.set(i.to_string(), a[i])
      }
    JsValue::TaV(ta) =>
      for i in 0..<ta.length() {
        user_data.set(i.to_string(), JsValue::NumV(ta.get(i)))
      }
    JsValue::Null => ()
    _ =>
      gltf_console_warn(
        "THREE.GLTFLoader: Ignoring primitive type .extras, " +
        gltf_string(extras),
      )
  }
}

///|
/// `userData.gltfExtensions = userData.gltfExtensions || {}; userData.gltfExtensions[ name ] = value`.
#cfg(target = "native")
fn gltf_add_user_extension(
  user_data : JsValue,
  name : String,
  value : JsValue,
) -> Unit {
  let existing = user_data.get("gltfExtensions")
  let extensions = match existing {
    JsValue::ObjV(_) => existing
    _ => JsValue::object()
  }
  user_data.set("gltfExtensions", extensions)
  extensions.set(name, value)
}

///|
/// `delete o[ key ]` (on an array this leaves a hole, as in JS).
#cfg(target = "native")
fn gltf_delete(object : JsValue, key : String) -> Unit {
  match object {
    JsValue::ObjV(m) => ignore(m.remove(key))
    JsValue::ArrV(a) =>
      match gltf_array_index_key(key) {
        Some(i) => if i < a.length() { a[i] = JsValue::Undefined }
        None => ()
      }
    _ => ()
  }
}

///|
/// `( a ) + ':' + ( b )` with JS concatenation.
#cfg(target = "native")
fn gltf_concat_key(a : JsValue, b : JsValue) -> String {
  gltf_string(a) + ":" + gltf_string(b)
}

///|
/// `Object.assign( {}, o )`.
#cfg(target = "native")
fn gltf_object_assign_copy(o : JsValue) -> JsValue {
  let copy = JsValue::object()
  match o {
    JsValue::ObjV(m) =>
      for k, v in m {
        copy.set(k, v)
      }
    JsValue::ArrV(a) =>
      for i in 0..<a.length() {
        copy.set(i.to_string(), a[i])
      }
    JsValue::StrV(s) => {
      let cs : Array[Char] = s.iter().collect()
      for i in 0..<cs.length() {
        let builder = StringBuilder()
        builder.write_char(cs[i])
        copy.set(i.to_string(), JsValue::StrV(builder.to_string()))
      }
    }
    JsValue::TaV(ta) =>
      for i in 0..<ta.length() {
        copy.set(i.to_string(), JsValue::NumV(ta.get(i)))
      }
    _ => ()
  }
  copy
}

///|
/// `lightDef.spot = lightDef.spot || {}` and the cone angle defaults.
#cfg(target = "native")
fn gltf_spot_defaults(light_def : JsValue) -> Unit {
  let spot_value = light_def.get("spot")
  let spot = if gltf_truthy(spot_value) {
    spot_value
  } else {
    JsValue::object()
  }
  light_def.set("spot", spot)
  if spot.get("innerConeAngle").is_undefined() {
    spot.set("innerConeAngle", JsValue::NumV(0.0))
  }
  if spot.get("outerConeAngle").is_undefined() {
    spot.set("outerConeAngle", JsValue::NumV(3.141592653589793 / 4.0))
  }
}

///|
/// `getImageURIMimeType( uri )`.
#cfg(target = "native")
fn gltf_image_uri_mime_type(uri : JsValue) -> String {
  let lower = gltf_to_lower_case(gltf_string(uri))
  let cs : Array[Char] = lower.iter().collect()
  let has_data_prefix = fn(prefix : String) -> Bool {
    let pcs : Array[Char] = prefix.iter().collect()
    if cs.length() < pcs.length() {
      return false
    }
    for i in 0..<pcs.length() {
      if cs[i] != pcs[i] {
        return false
      }
    }
    true
  }
  // Upstream's regexes: /\.jpe?g($|\?)/i with search index > 0 (a match at
  // index 0 is ignored — the data-URI checks cover that case).
  let has_extension = fn(ext : String) -> Bool {
    let ecs : Array[Char] = ext.iter().collect()
    let mut i = 1
    while i + ecs.length() <= cs.length() {
      let mut matched = true
      for j in 0..<ecs.length() {
        if cs[i + j] != ecs[j] {
          matched = false
        }
      }
      if matched &&
        (i + ecs.length() == cs.length() || cs[i + ecs.length()] == '?') {
        return true
      }
      i += 1
    }
    false
  }
  if has_data_prefix("data:image/jpeg") ||
    has_extension(".jpg") ||
    has_extension(".jpeg") {
    "image/jpeg"
  } else if has_data_prefix("data:image/webp") || has_extension(".webp") {
    "image/webp"
  } else if has_data_prefix("data:image/ktx2") || has_extension(".ktx2") {
    "image/ktx2"
  } else {
    "image/png"
  }
}

///|
/// The browser checks of the `GLTFParser` constructor. Native has no
/// `navigator`/`createImageBitmap`, so upstream's
/// `typeof createImageBitmap === 'undefined'` branch applies: use the
/// `TextureLoader`.
#cfg(target = "native")
fn gltf_use_texture_loader() -> Bool {
  true
}

///|
/// `URL.revokeObjectURL( url )` on native: drops the blob registry
/// entry minted by `gltf_create_object_url`.
#cfg(target = "native")
fn gltf_revoke_object_url(url : JsValue) -> Unit {
  match url {
    JsValue::StrV(s) => @base_loaders.js_revoke_object_url(s)
    _ => ()
  }
}

///|
/// `sanitizedName in this.nodeNamesUsed` on a plain object, as upstream.
#cfg(target = "native")
fn gltf_in(object : JsValue, key : String) -> Bool {
  match object {
    JsValue::ObjV(m) => m.get(key) is Some(_)
    JsValue::ArrV(a) => {
      let indexed = match gltf_array_index_key(key) {
        Some(i) => i < a.length()
        None => false
      }
      key == "length" || indexed
    }
    JsValue::TaV(ta) => {
      let indexed = match gltf_array_index_key(key) {
        Some(i) => i < ta.length()
        None => false
      }
      indexed
    }
    JsValue::StrV(s) => {
      let cs : Array[Char] = s.iter().collect()
      let indexed = match gltf_array_index_key(key) {
        Some(i) => i < cs.length()
        None => false
      }
      key == "length" || indexed
    }
    JsValue::Null | JsValue::Undefined =>
      abort(
        "TypeError: Cannot use 'in' operator to search for '" +
        key +
        "' in " +
        object.kind_name(),
      )
    _ => false
  }
}

///|
/// `++ o[ key ]`.
#cfg(target = "native")
fn gltf_pre_increment(object : JsValue, key : String) -> JsValue {
  let next = gltf_to_number_value(object.get(key)) + 1.0
  object.set(key, JsValue::NumV(next))
  JsValue::NumV(next)
}

///|
/// `! decoder || ! decoder.supported`.
#cfg(target = "native")
fn gltf_meshopt_unsupported(decoder : JsValue) -> Bool {
  if decoder.is_null() || decoder.is_undefined() {
    true
  } else {
    !gltf_truthy(decoder.get("supported"))
  }
}

///|
/// `decoder.decodeGltfBufferAsync` is set.
#cfg(target = "native")
fn gltf_meshopt_has_async(decoder : JsValue) -> Bool {
  if decoder.is_null() || decoder.is_undefined() {
    false
  } else {
    gltf_truthy(decoder.get("decodeGltfBufferAsync"))
  }
}

///|
/// `array.indexOf( value )`.
#cfg(target = "native")
fn gltf_index_of(array : JsValue, value : String) -> Int32 {
  match array {
    JsValue::ArrV(a) => {
      for i in 0..<a.length() {
        if gltf_equals_string(a[i], value) {
          return i
        }
      }
      -1
    }
    JsValue::StrV(s) => {
      let cs : Array[Char] = s.iter().collect()
      let needle : Array[Char] = value.iter().collect()
      if needle.is_empty() {
        return 0
      }
      let mut i = 0
      while i + needle.length() <= cs.length() {
        let mut matched = true
        for j in 0..<needle.length() {
          if cs[i + j] != needle[j] {
            matched = false
          }
        }
        if matched {
          return i
        }
        i += 1
      }
      -1
    }
    JsValue::TaV(ta) => {
      let wanted = gltf_string_to_number(value)
      if wanted != wanted {
        -1
      } else {
        let mut found = -1
        for i in 0..<ta.length() {
          if found < 0 && ta.get(i) == wanted {
            found = i
          }
        }
        found
      }
    }
    JsValue::Null | JsValue::Undefined =>
      abort(
        "TypeError: Cannot read properties of " +
        array.kind_name() +
        " (reading 'indexOf')",
      )
    _ => -1
  }
}

///|
/// `v.buf instanceof Float32Array`. Native sample values arrive as a plain
/// `ArrV` of numbers (never a Float32Array-backed view), so only a real
/// Float32 typed array qualifies.
#cfg(target = "native")
fn gltf_is_float32_array(v : JsValue) -> Bool {
  match v {
    JsValue::TaV(ta) => ta.type_name() == "Float32Array"
    _ => false
  }
}

///|
/// `o[ k ]` with any key value.
#cfg(target = "native")
fn gltf_index_any(object : JsValue, key : JsValue) -> JsValue {
  match object {
    JsValue::TaV(ta) => {
      let index = match key {
        JsValue::NumV(n) => n.to_int()
        JsValue::StrV(s) =>
          match gltf_array_index_key(s) {
            Some(i) => i
            None => -1
          }
        _ => -1
      }
      if index >= 0 && index < ta.length() {
        JsValue::NumV(ta.get(index))
      } else {
        JsValue::Undefined
      }
    }
    JsValue::Null | JsValue::Undefined =>
      abort(
        "TypeError: Cannot read properties of " +
        object.kind_name() +
        " (reading '" +
        gltf_string(key) +
        "')",
      )
    _ => object.get(gltf_string(key))
  }
}

///|
/// `v > 0`.
#cfg(target = "native")
fn gltf_greater_than_zero(v : JsValue) -> Bool {
  gltf_to_number_value(v) > 0.0
}

// --- native `Map` for parser associations --------------------------------------
//
// A JS `Map` keyed by object identity, stored as an `ArrV` of `[key, value]`
// pairs in insertion order (the handle's array is shared, so copies of the
// struct observe each other's mutations, as JS object identity requires).
// Boxed-object keys minted per `JsValue::of` call (fresh `{"$oid": id}`
// maps) compare by that id/tag, since `strict_equal` on distinct maps is
// pointer equality only.

///|
#cfg(target = "native")
fn gltf_map_key_equal(a : JsValue, b : JsValue) -> Bool {
  if a.strict_equal(b) {
    return true
  }
  match (a, b) {
    (JsValue::ObjV(ma), JsValue::ObjV(mb)) => {
      match (ma.get("$oid"), mb.get("$oid")) {
        (Some(JsValue::NumV(x)), Some(JsValue::NumV(y))) =>
          if x == y {
            return true
          }
        _ => ()
      }
      match (ma.get("$tb"), mb.get("$tb"), ma.get("$tt"), mb.get("$tt")) {
        (
          Some(JsValue::NumV(x)),
          Some(JsValue::NumV(y)),
          Some(JsValue::StrV(tx)),
          Some(JsValue::StrV(ty)),
        ) => x == y && tx == ty
        (Some(JsValue::NumV(x)), Some(JsValue::NumV(y)), None, None) => x == y
        _ => false
      }
    }
    _ => false
  }
}

///|
#cfg(target = "native")
fn gltf_map_entries(handle : JsValue) -> Array[JsValue] {
  match handle {
    JsValue::ArrV(entries) => entries
    _ => abort("GltfJsMap: corrupt handle")
  }
}

///|
#cfg(target = "native")
fn GltfJsMap::new() -> GltfJsMap {
  { handle: JsValue::ArrV([]), }
}

///|
#cfg(target = "native")
fn GltfJsMap::get(self : GltfJsMap, key : JsValue) -> JsValue {
  for entry in gltf_map_entries(self.handle) {
    match entry {
      JsValue::ArrV(pair) =>
        if pair.length() == 2 && gltf_map_key_equal(pair[0], key) {
          return pair[1]
        }
      _ => ()
    }
  }
  JsValue::Undefined
}

///|
#cfg(target = "native")
fn GltfJsMap::set(self : GltfJsMap, key : JsValue, value : JsValue) -> Unit {
  let entries = gltf_map_entries(self.handle)
  for entry in entries {
    match entry {
      JsValue::ArrV(pair) =>
        if pair.length() == 2 && gltf_map_key_equal(pair[0], key) {
          pair[1] = value
          return
        }
      _ => ()
    }
  }
  entries.push(JsValue::ArrV([key, value]))
}

///|
#cfg(target = "native")
fn GltfJsMap::has(self : GltfJsMap, key : JsValue) -> Bool {
  for entry in gltf_map_entries(self.handle) {
    match entry {
      JsValue::ArrV(pair) =>
        if pair.length() == 2 && gltf_map_key_equal(pair[0], key) {
          return true
        }
      _ => ()
    }
  }
  false
}

///|
#cfg(target = "native")
fn GltfJsMap::size(self : GltfJsMap) -> Int32 {
  gltf_map_entries(self.handle).length()
}

///|
#cfg(target = "native")
fn GltfJsMap::values_fixed(self : GltfJsMap) -> FixedArray[JsValue] {
  let values : Array[JsValue] = []
  for entry in gltf_map_entries(self.handle) {
    match entry {
      JsValue::ArrV(pair) => if pair.length() == 2 { values.push(pair[1]) }
      _ => ()
    }
  }
  FixedArray::from_array(values)
}

// --- native test-fixture helpers -------------------------------------------------
// (JS twins live in gltf_loader_wbtest.mbt under `#cfg(target = "js")`.)

///|
/// Builds a minimal `.glb` with the given JSON text and an 8-byte BIN chunk.
#cfg(target = "native")
fn gltf_test_glb(json : String, version : Int32) -> JsValue {
  let text = gltf_utf8_encode_string(json)
  let json_len = (text.length() + 3) / 4 * 4
  let total = 12 + 8 + json_len + 8 + 8
  let bytes : Array[Int32] = []
  let push_u32 = fn(v : Int32) -> Unit {
    for i in 0..<4 {
      bytes.push((v >> (8 * i)) & 0xFF)
    }
  }
  for b in [0x67, 0x6C, 0x54, 0x46] {
    bytes.push(b)
  }
  push_u32(version)
  push_u32(total)
  push_u32(json_len)
  push_u32(0x4E4F534A)
  for b in text {
    bytes.push(b)
  }
  for _ in text.length()..<json_len {
    bytes.push(0x20)
  }
  push_u32(8)
  push_u32(0x004E4942)
  for b in [1, 2, 3, 4, 5, 6, 7, 8] {
    bytes.push(b)
  }
  gltf_native_buffer_value(bytes)
}

///|
/// `e.message`.
#cfg(target = "native")
fn gltf_error_message(e : JsValue) -> JsValue {
  e.get("message")
}
