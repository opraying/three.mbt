// Real native twins for the KTX2 task-cache WeakMap helpers (the
// cache global initializes at package load, so these must never abort).

///|
#cfg(target = "native")
fn ktx2_key_equal(a : @core.JsValue, b : @core.JsValue) -> Bool {
  if a.strict_equal(b) {
    return true
  }
  match (a, b) {
    (@core.JsValue::ObjV(ma), @core.JsValue::ObjV(mb)) => {
      for id_key in ["$oid", "$weakref", "$finreg", "$mid", "$tid"] {
        match (ma.get(id_key), mb.get(id_key)) {
          (Some(@core.JsValue::NumV(x)), Some(@core.JsValue::NumV(y))) =>
            if x == y {
              return true
            }
          _ => ()
        }
      }
      match (ma.get("$tb"), mb.get("$tb")) {
        (Some(@core.JsValue::NumV(x)), Some(@core.JsValue::NumV(y))) =>
          if x == y {
            match (ma.get("$tt"), mb.get("$tt")) {
              (Some(@core.JsValue::StrV(ta)), Some(@core.JsValue::StrV(tb))) =>
                if ta == tb {
                  return true
                }
              (None, None) => return true
              _ => ()
            }
          }
        _ => ()
      }
      false
    }
    _ => false
  }
}

///|
#cfg(target = "native")
fn ktx2_weak_entries(
  map : Ktx2WeakMap,
) -> Array[@core.JsValue] {
  match map.handle.get("__entries") {
    @core.JsValue::ArrV(items) => items
    _ => []
  }
}

///|
#cfg(target = "native")
fn ktx2_weak_map_new() -> Ktx2WeakMap {
  let obj : Map[String, @core.JsValue] = Map([])
  obj["__entries"] = @core.JsValue::ArrV([])
  { handle: @core.JsValue::ObjV(obj), }
}

///|
#cfg(target = "native")
fn ktx2_weak_map_has(map : Ktx2WeakMap, key : @core.JsValue) -> Bool {
  for entry in ktx2_weak_entries(map) {
    match entry {
      @core.JsValue::ArrV(pair) =>
        if pair.length() == 2 && ktx2_key_equal(pair[0], key) {
          return true
        }
      _ => ()
    }
  }
  false
}

///|
#cfg(target = "native")
fn ktx2_weak_map_get(
  map : Ktx2WeakMap,
  key : @core.JsValue,
) -> @core.JsValue {
  for entry in ktx2_weak_entries(map) {
    match entry {
      @core.JsValue::ArrV(pair) =>
        if pair.length() == 2 && ktx2_key_equal(pair[0], key) {
          return pair[1]
        }
      _ => ()
    }
  }
  @core.JsValue::undefined()
}

///|
#cfg(target = "native")
fn ktx2_weak_map_set(
  map : Ktx2WeakMap,
  key : @core.JsValue,
  value : @core.JsValue,
) -> Unit {
  let entries = ktx2_weak_entries(map)
  for i in 0..<entries.length() {
    match entries[i] {
      @core.JsValue::ArrV(pair) =>
        if pair.length() == 2 && ktx2_key_equal(pair[0], key) {
          entries[i] = @core.JsValue::ArrV([key, value])
          return
        }
      _ => ()
    }
  }
  entries.push(@core.JsValue::ArrV([key, value]))
}

// Native twins for the remaining `KTX2Loader` JS externs (the
// container parse itself lives in `@libs`: `read` in `ktx_parse.mbt`
// over the twins in `ktx_parse_native_decode.mbt`, and ZSTD
// supercompression over the `@libs` `ZSTDDecoder` twins). With these,
// files whose `vkFormat` names a concrete format and whose
// supercompression scheme is `NONE` or `ZSTD` load end-to-end via
// `KTX2Loader::parse` -> `createTexture` -> `createRawTexture`: the
// result is a `DataTexture` (or a compressed-format texture) built by
// the shared code and marked with `set_needs_update`, so native
// upload takes the buffer path and no `__rgba8` DOM-image marking
// is needed. Basis-compressed files (`vkFormat == VK_FORMAT_UNDEFINED`,
// or Basis UASTC HDR needing the transcoder) still need the JS/wasm
// transcoder worker: `init` reaches `ktx2_create_object_url` only
// after fetching it, and that twin aborts with a Basis-specific
// message rather than minting a worker URL.

///|
#cfg(target = "native")
fn ktx2_console_warn(message : String) -> Unit {
  eprintln(message)
}

///|
#cfg(target = "native")
fn ktx2_has_msc_transcoder() -> Bool {
  false
}

///|
#cfg(target = "native")
fn ktx2_navigator_is_linux_desktop() -> Bool {
  false
}

///|
/// Native extension shims expose no `getSupportedProfiles`, so the
/// ASTC HDR profile counts as unsupported (the raw-texture path only
/// consults this for Basis UASTC HDR detection, which stays on the
/// JS/wasm transcoder path anyway).
#cfg(target = "native")
fn ktx2_astc_has_hdr_profile(extension : @webgl.GLExtension) -> Bool {
  ignore(extension)
  false
}

///|
/// Basis-only: called from `KTX2Loader::init` to mint the transcoder
/// worker's source URL. There is no native Basis transcoder, so this
/// aborts with a documented message instead of a generic stub abort.
#cfg(target = "native")
fn ktx2_create_object_url(body : String) -> String {
  ignore(body)
  abort(
    "THREE.KTX2Loader: Basis Universal transcoding is not supported on " +
    "the native target (the Basis transcoder worker is JS/wasm only); " +
    "use the JS/wasm build for Basis-compressed (UASTC/ETC1S) KTX2 " +
    "textures. Uncompressed and ZSTD-supercompressed KTX2 textures " +
    "are supported natively.",
  )
}

///|
#cfg(target = "native")
fn ktx2_revoke_object_url(url : String) -> Unit {
  @base_loaders.js_revoke_object_url(url)
}

///|
/// `b.slice( 0 )`: a copy of the buffer's bytes.
#cfg(target = "native")
fn ktx2_array_buffer_slice0(buffer : @core.JsValue) -> @core.JsValue {
  match buffer {
    @core.JsValue::ArrV(elems) => @core.JsValue::ArrV(elems.copy())
    @core.JsValue::TaV(ta) => @core.JsValue::of(ta.slice())
    _ => abort("TypeError: ktx2_array_buffer_slice0: expected an ArrayBuffer")
  }
}

///|
/// `new Uint8Array( b )`: a native `ArrayBuffer` boxes to `ArrV` of
/// byte numbers and a typed array to `TaV`.
#cfg(target = "native")
fn ktx2_new_uint8_array(buffer : @core.JsValue) -> @core.TypedArray {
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
          _ => abort("three KTX2 native twin: non-byte ArrayBuffer element")
        }
      }
      @core.TypedArray::uint8(bytes)
    }
    _ => abort("three KTX2 native twin: expected ArrayBuffer input")
  }
}

///|
/// `fn.substring( fn.indexOf( '{' ) + 1, fn.lastIndexOf( '}' ) )`.
#cfg(target = "native")
fn ktx2_function_body(source : String) -> String {
  let cs : Array[Char] = source.iter().collect()
  let mut first = -1
  let mut last = -1
  for i in 0..<cs.length() {
    if cs[i] == '{' && first < 0 {
      first = i
    }
    if cs[i] == '}' {
      last = i
    }
  }
  if first < 0 || last < 0 || last <= first {
    return ""
  }
  let builder = StringBuilder()
  for i in (first + 1)..<last {
    builder.write_char(cs[i])
  }
  builder.to_string()
}

///|
/// `new <name>( d.buffer, d.byteOffset, d.byteLength / <name>.BYTES_PER_ELEMENT )`.
#cfg(target = "native")
fn ktx2_level_view(
  name : String,
  level_data : @core.TypedArray,
) -> @core.TypedArray {
  let bpe = match name {
    "Float32Array" | "Uint32Array" => 4
    "Uint16Array" => 2
    _ => 1
  }
  @core.TypedArray::view_by_name(
    name,
    level_data.buffer(),
    byte_offset=level_data.byte_offset(),
    length=level_data.byte_length() / bpe,
  )
}

///|
/// `d.subarray( s, e )`; fractional bounds truncate as in JS.
#cfg(target = "native")
fn ktx2_subarray(
  data : @core.TypedArray,
  start : Double,
  end : Double,
) -> @core.TypedArray {
  data.subarray(start=start.to_int(), end=end.to_int())
}

///|
/// `promise.then( f )` with `f` possibly `undefined` (identity), or a
/// boxed `Ktx2Callback` whose return value becomes the resolution.
#cfg(target = "native")
fn ktx2_promise_then(
  promise : @utils.AddonPromise,
  f : @core.JsValue,
) -> @utils.AddonPromise {
  match f {
    @core.JsValue::Null | @core.JsValue::Undefined =>
      promise.then_(fn(v : @core.JsValue) { v })
    _ => {
      let callback : Ktx2Callback = f.cast()
      promise.then_(fn(v : @core.JsValue) {
        (callback.f)(v)
        @core.JsValue::undefined()
      })
    }
  }
}

///|
/// `promise.catch( f )` with `f` possibly `undefined` (the rejection
/// propagates unchanged, so the promise itself is returned).
#cfg(target = "native")
fn ktx2_promise_catch(
  promise : @utils.AddonPromise,
  f : @core.JsValue,
) -> @utils.AddonPromise {
  match f {
    @core.JsValue::Null | @core.JsValue::Undefined => promise
    _ => {
      let callback : Ktx2Callback = f.cast()
      promise.catch_(fn(e : @core.JsValue) {
        (callback.f)(e)
        @core.JsValue::undefined()
      })
    }
  }
}

///|
/// `_createTextureFrom`'s destructuring, which throws a `TypeError`
/// without `data`.
#cfg(target = "native")
fn ktx2_destructure_transcode_result(
  transcode_result : @core.JsValue,
) -> @core.JsValue {
  let data = transcode_result.get("data")
  match data {
    @core.JsValue::Null | @core.JsValue::Undefined =>
      abort(
        "TypeError: Cannot destructure property 'data' of " +
        "'transcodeResult' as it is undefined.",
      )
    _ => {
      let result = @core.JsValue::object()
      result.set("messageType", transcode_result.get("type"))
      result.set("error", transcode_result.get("error"))
      result.set("faces", data.get("faces"))
      result.set("width", data.get("width"))
      result.set("height", data.get("height"))
      result.set("format", data.get("format"))
      result.set("type", data.get("type"))
      result.set("dfdFlags", data.get("dfdFlags"))
      result
    }
  }
}

///|
#cfg(target = "native")
fn ktx2_js_length(array : @core.JsValue) -> Int32 {
  match array {
    @core.JsValue::ArrV(elems) => elems.length()
    @core.JsValue::TaV(ta) => ta.length()
    @core.JsValue::StrV(s) => s.iter().collect().length()
    _ => abort("TypeError: ktx2_js_length: expected an array")
  }
}

///|
#cfg(target = "native")
fn ktx2_js_at(array : @core.JsValue, i : Int32) -> @core.JsValue {
  match array {
    @core.JsValue::ArrV(elems) =>
      if i >= 0 && i < elems.length() {
        elems[i]
      } else {
        @core.JsValue::undefined()
      }
    @core.JsValue::TaV(ta) => @core.JsValue::NumV(ta.get(i))
    _ => abort("TypeError: ktx2_js_at: expected an array")
  }
}

///|
/// JS `v | 0` (`ToInt32`).
#cfg(target = "native")
fn ktx2_native_to_int32(x : Double) -> Int32 {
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
#cfg(target = "native")
fn ktx2_js_int(value : @core.JsValue) -> Int32 {
  match value {
    @core.JsValue::NumV(n) => ktx2_native_to_int32(n)
    @core.JsValue::BoolV(b) => if b { 1 } else { 0 }
    _ => abort("TypeError: ktx2_js_int: expected a number")
  }
}
