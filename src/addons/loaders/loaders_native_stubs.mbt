// Native-target aborting twins for JS externs in this package.

///|
#cfg(target = "native")
fn draco_new_worker(url : String) -> DracoJsWorker {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn draco_worker_post_init(
  worker : DracoJsWorker,
  decoder_config : JsValue,
) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn draco_worker_post_decode(
  worker : DracoJsWorker,
  id : Int32,
  task_config : JsValue,
  buffer : JsValue,
) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn draco_worker_set_onmessage(
  worker : DracoJsWorker,
  f : (JsValue) -> Unit,
) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn draco_worker_terminate(worker : DracoJsWorker) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn draco_json_stringify(value : JsValue) -> String {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn draco_byte_length(buffer : JsValue) -> Int32 {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn draco_use_js(decoder_config : JsValue) -> Bool {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn draco_create_object_url(body : String) -> String {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn draco_revoke_object_url(url : String) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn draco_is_float32_array(array : JsValue) -> Bool {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn draco_truthy(value : JsValue) -> Bool {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn draco_console_warn(message : String) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn draco_console_error(message : String) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn draco_console_log(message : String, value : JsValue) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn draco_type_error(message : String) -> JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn draco_sort_raw(
  array : FixedArray[DracoWorker],
  f : (DracoWorker, DracoWorker) -> Double,
) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn draco_task_config(
  attribute_ids : JsValue,
  attribute_types : JsValue,
  use_unique_ids : Bool,
  vertex_color_space : String,
) -> JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn ExrDataView::of_buffer(buffer : @core.ArrayBuffer) -> ExrDataView {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn ExrDataView::new(
  buffer : @core.ArrayBuffer,
  offset : Int32,
  length : Double,
) -> ExrDataView {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn ExrDataView::buffer(self : ExrDataView) -> @core.ArrayBuffer {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn ExrDataView::get_uint32(
  self : ExrDataView,
  offset : Int32,
  little_endian : Bool,
) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn ExrDataView::get_int32(
  self : ExrDataView,
  offset : Int32,
  little_endian : Bool,
) -> Int32 {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn ExrDataView::get_uint16(
  self : ExrDataView,
  offset : Int32,
  little_endian : Bool,
) -> Int32 {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn ExrDataView::get_uint8(self : ExrDataView, offset : Int32) -> Int32 {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn ExrDataView::get_int8(self : ExrDataView, offset : Int32) -> Int32 {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn ExrDataView::get_float32(
  self : ExrDataView,
  offset : Int32,
  little_endian : Bool,
) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn ExrDataView::get_big_int64_number(
  self : ExrDataView,
  offset : Int32,
  little_endian : Bool,
) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn ExrDataView::set_uint16(
  self : ExrDataView,
  offset : Int32,
  value : Double,
  little_endian : Bool,
) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn ExrDataView::set_uint32(
  self : ExrDataView,
  offset : Int32,
  value : Double,
  little_endian : Bool,
) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn ExrDataView::set_float32(
  self : ExrDataView,
  offset : Int32,
  value : Double,
  little_endian : Bool,
) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn exr_array_buffer_byte_length(buffer : @core.ArrayBuffer) -> Int32 {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn exr_array_buffer_slice(
  buffer : @core.ArrayBuffer,
  start : Int32,
  end : Double,
) -> @core.ArrayBuffer {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn exr_typed_slice(
  array : @core.TypedArray,
  start : Int32,
  end : Double,
) -> @core.TypedArray {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn exr_new_typed(name : String, length : Double) -> @core.TypedArray {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn exr_typed_view(
  name : String,
  buffer : @core.ArrayBuffer,
  byte_offset : Int32,
  length : Int32,
) -> @core.TypedArray {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn exr_typed_of_buffer(
  name : String,
  buffer : @core.ArrayBuffer,
) -> @core.TypedArray {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn exr_typed_fill(
  array : @core.TypedArray,
  value : Double,
  start : Int32,
  end : Int32,
) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn exr_text_decode(bytes : @core.TypedArray) -> String {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn exr_new_uint8_from_buffer(buffer : @core.JsValue) -> @core.TypedArray {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn exr_data_view_from_js(buffer : @core.JsValue) -> ExrDataView {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn exr_throw_error(message : String) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn exr_throw_type_error(message : String) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn exr_console_warn(message : String) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn exr_console_error(message : String, value : Int32) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn exr_number_string(value : Double) -> String {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn exr_math_pow(x : Double, y : Double) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn exr_math_log(x : Double) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn exr_math_log2(x : Double) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn exr_math_cos(x : Double) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn exr_math_abs(x : Double) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn exr_math_max(x : Double, y : Double) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn exr_math_min(x : Double, y : Double) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn exr_math_floor(x : Double) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn exr_math_ceil(x : Double) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn exr_math_trunc(x : Double) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn exr_to_int32(x : Double) -> Int32 {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn exr_js_object() -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn exr_js_set(o : @core.JsValue, k : String, v : @core.JsValue) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn exr_js_array(values : FixedArray[@core.JsValue]) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn exr_js_bool(value : Bool) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn exr_js_string_of(value : @core.JsValue) -> String {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn exr_string_length(s : String) -> Int32 {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn exr_last_index_of_dot(s : String) -> Int32 {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn exr_substring_from(s : String, start : Int32) -> String {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn exr_typed_get_number(array : @core.TypedArray, index : Double) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn exr_typed_set_at(
  array : @core.TypedArray,
  index : Double,
  value : Double,
) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn exr_tex_extra(header : @core.JsValue) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn exr_test_try(f : () -> Unit) -> String {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn gltf_create_object_url(buffer : JsValue, mime_type : JsValue) -> String {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn gltf_meshopt_decode_async(
  decoder : JsValue,
  count : JsValue,
  stride : JsValue,
  source : JsValue,
  mode : JsValue,
  filter : JsValue,
) -> AddonPromise {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn gltf_meshopt_ready(decoder : JsValue) -> AddonPromise {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn gltf_meshopt_decode_sync(
  decoder : JsValue,
  count : JsValue,
  stride : JsValue,
  source : JsValue,
  mode : JsValue,
  filter : JsValue,
) -> JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
// Native twins for the HDR loader's JS helpers. The five upstream
// regexps are replaced by hand parsers accepting exactly the shapes
// those regexps accept (see `hdr_match`); `HdrRegExp.handle` carries
// the pattern string, and a match is `ArrV([full, group1, ...])` or
// `Null`, mirroring JS `String.match` results.
#cfg(target = "native")
fn hdr_native_is_space(c : Char) -> Bool {
  c == ' ' ||
  c == '\t' ||
  c == '\n' ||
  c == '\r' ||
  c.to_int() == 11 ||
  c.to_int() == 12 ||
  c.to_int() == 0xA0 ||
  c.to_int() == 0xFEFF ||
  c.to_int() == 0x2028 ||
  c.to_int() == 0x2029
}

///|
#cfg(target = "native")
fn hdr_native_is_digit(c : Char) -> Bool {
  c >= '0' && c <= '9'
}

///|
#cfg(target = "native")
fn hdr_native_from_chars(
  cs : Array[Char],
  start : Int32,
  end : Int32,
) -> String {
  let b = StringBuilder()
  let mut i = start
  while i < end {
    b.write_char(cs[i])
    i += 1
  }
  b.to_string()
}

///|
#cfg(target = "native")
fn hdr_native_match_array(groups : Array[String]) -> @core.JsValue {
  @core.JsValue::ArrV(groups.map(g => @core.JsValue::StrV(g)))
}

///|
#cfg(target = "native")
fn hdr_native_at_keyword(cs : Array[Char], i : Int32, keyword : String) -> Bool {
  let ks : Array[Char] = keyword.iter().collect()
  if i < 0 || i + ks.length() > cs.length() {
    return false
  }
  let mut j = 0
  while j < ks.length() {
    if cs[i + j] != ks[j] {
      return false
    }
    j += 1
  }
  true
}

///|
/// `^#\?(\S+)` (no end anchor upstream).
#cfg(target = "native")
fn hdr_native_match_magic(cs : Array[Char]) -> @core.JsValue {
  if cs.length() >= 2 && cs[0] == '#' && cs[1] == '?' {
    let mut j = 2
    while j < cs.length() && !hdr_native_is_space(cs[j]) {
      j += 1
    }
    if j > 2 {
      return hdr_native_match_array([
        hdr_native_from_chars(cs, 0, j),
        hdr_native_from_chars(cs, 2, j),
      ])
    }
  }
  @core.JsValue::Null
}

///|
/// `^\s*KEYWORD\s*=\s*(\d+(\.\d+)?)\s*$` for GAMMA / EXPOSURE.
#cfg(target = "native")
fn hdr_native_match_keyword_number(
  cs : Array[Char],
  keyword : String,
) -> @core.JsValue {
  let kw_len : Array[Char] = keyword.iter().collect()
  let mut i = 0
  while i < cs.length() && hdr_native_is_space(cs[i]) {
    i += 1
  }
  if !hdr_native_at_keyword(cs, i, keyword) {
    return @core.JsValue::Null
  }
  i += kw_len.length()
  while i < cs.length() && hdr_native_is_space(cs[i]) {
    i += 1
  }
  if i >= cs.length() || cs[i] != '=' {
    return @core.JsValue::Null
  }
  i += 1
  while i < cs.length() && hdr_native_is_space(cs[i]) {
    i += 1
  }
  let start = i
  while i < cs.length() && hdr_native_is_digit(cs[i]) {
    i += 1
  }
  if i == start {
    return @core.JsValue::Null
  }
  let mut group2 = ""
  if i < cs.length() && cs[i] == '.' {
    let dot = i
    let mut j = i + 1
    while j < cs.length() && hdr_native_is_digit(cs[j]) {
      j += 1
    }
    if j == i + 1 {
      return @core.JsValue::Null
    }
    group2 = hdr_native_from_chars(cs, dot, j)
    i = j
  }
  let group1 = hdr_native_from_chars(cs, start, i)
  while i < cs.length() && hdr_native_is_space(cs[i]) {
    i += 1
  }
  if i != cs.length() {
    return @core.JsValue::Null
  }
  hdr_native_match_array([
    hdr_native_from_chars(cs, 0, cs.length()),
    group1,
    group2,
  ])
}

///|
/// `^\s*FORMAT=(\S+)\s*$` (no whitespace allowed around `=` upstream).
#cfg(target = "native")
fn hdr_native_match_format(cs : Array[Char]) -> @core.JsValue {
  let mut i = 0
  while i < cs.length() && hdr_native_is_space(cs[i]) {
    i += 1
  }
  if !hdr_native_at_keyword(cs, i, "FORMAT") {
    return @core.JsValue::Null
  }
  i += 6
  if i >= cs.length() || cs[i] != '=' {
    return @core.JsValue::Null
  }
  i += 1
  let start = i
  while i < cs.length() && !hdr_native_is_space(cs[i]) {
    i += 1
  }
  if i == start {
    return @core.JsValue::Null
  }
  let group1 = hdr_native_from_chars(cs, start, i)
  while i < cs.length() && hdr_native_is_space(cs[i]) {
    i += 1
  }
  if i != cs.length() {
    return @core.JsValue::Null
  }
  hdr_native_match_array([hdr_native_from_chars(cs, 0, cs.length()), group1])
}

///|
/// `^\s*\-Y\s+(\d+)\s+\+X\s+(\d+)\s*$`: upstream accepts only the
/// `-Y ... +X ...` orientation, so every other RGBE orientation
/// (flipped/rotated) fails with "missing image size specifier" as
/// upstream. Group 1 is the height, group 2 the width.
#cfg(target = "native")
fn hdr_native_match_dimensions(cs : Array[Char]) -> @core.JsValue {
  let mut i = 0
  while i < cs.length() && hdr_native_is_space(cs[i]) {
    i += 1
  }
  if !hdr_native_at_keyword(cs, i, "-Y") {
    return @core.JsValue::Null
  }
  i += 2
  if i >= cs.length() || !hdr_native_is_space(cs[i]) {
    return @core.JsValue::Null
  }
  while i < cs.length() && hdr_native_is_space(cs[i]) {
    i += 1
  }
  let start1 = i
  while i < cs.length() && hdr_native_is_digit(cs[i]) {
    i += 1
  }
  if i == start1 {
    return @core.JsValue::Null
  }
  let group1 = hdr_native_from_chars(cs, start1, i)
  if i >= cs.length() || !hdr_native_is_space(cs[i]) {
    return @core.JsValue::Null
  }
  while i < cs.length() && hdr_native_is_space(cs[i]) {
    i += 1
  }
  if !hdr_native_at_keyword(cs, i, "+X") {
    return @core.JsValue::Null
  }
  i += 2
  if i >= cs.length() || !hdr_native_is_space(cs[i]) {
    return @core.JsValue::Null
  }
  while i < cs.length() && hdr_native_is_space(cs[i]) {
    i += 1
  }
  let start2 = i
  while i < cs.length() && hdr_native_is_digit(cs[i]) {
    i += 1
  }
  if i == start2 {
    return @core.JsValue::Null
  }
  let group2 = hdr_native_from_chars(cs, start2, i)
  while i < cs.length() && hdr_native_is_space(cs[i]) {
    i += 1
  }
  if i != cs.length() {
    return @core.JsValue::Null
  }
  hdr_native_match_array([
    hdr_native_from_chars(cs, 0, cs.length()),
    group1,
    group2,
  ])
}

///|
#cfg(target = "native")
fn HdrRegExp::new(source : String) -> HdrRegExp {
  { handle: @core.JsValue::StrV(source), }
}

///|
#cfg(target = "native")
fn hdr_match(line : String, re : HdrRegExp) -> @core.JsValue {
  let pattern = match re.handle {
    @core.JsValue::StrV(s) => s
    _ => abort("three HDR native twin: regexp without pattern")
  }
  let cs : Array[Char] = line.iter().collect()
  if pattern == "^#\\?(\\S+)" {
    hdr_native_match_magic(cs)
  } else if pattern == "^\\s*GAMMA\\s*=\\s*(\\d+(\\.\\d+)?)\\s*$" {
    hdr_native_match_keyword_number(cs, "GAMMA")
  } else if pattern == "^\\s*EXPOSURE\\s*=\\s*(\\d+(\\.\\d+)?)\\s*$" {
    hdr_native_match_keyword_number(cs, "EXPOSURE")
  } else if pattern == "^\\s*FORMAT=(\\S+)\\s*$" {
    hdr_native_match_format(cs)
  } else if pattern == "^\\s*\\-Y\\s+(\\d+)\\s+\\+X\\s+(\\d+)\\s*$" {
    hdr_native_match_dimensions(cs)
  } else {
    abort("three HDR native twin: unsupported regexp: " + pattern)
  }
}

///|
#cfg(target = "native")
fn hdr_match_group(m : @core.JsValue, i : Int32) -> String {
  match m {
    @core.JsValue::ArrV(a) =>
      if i >= 0 && i < a.length() {
        match a[i] {
          @core.JsValue::StrV(s) => s
          _ => ""
        }
      } else {
        ""
      }
    _ => ""
  }
}

///|
#cfg(target = "native")
fn hdr_index_of_newline(s : String) -> Int32 {
  let cs : Array[Char] = s.iter().collect()
  let mut i = 0
  while i < cs.length() {
    if cs[i] == '\n' {
      return i
    }
    i += 1
  }
  -1
}

///|
#cfg(target = "native")
fn hdr_slice(s : String, start : Int32, end : Int32) -> String {
  let cs : Array[Char] = s.iter().collect()
  let len = cs.length()
  let mut from = if start < 0 { len + start } else { start }
  let mut to = if end < 0 { len + end } else { end }
  if from < 0 {
    from = 0
  } else if from > len {
    from = len
  }
  if to < 0 {
    to = 0
  } else if to > len {
    to = len
  }
  if from >= to {
    ""
  } else {
    hdr_native_from_chars(cs, from, to)
  }
}

///|
#cfg(target = "native")
fn hdr_string_length(s : String) -> Int32 {
  let cs : Array[Char] = s.iter().collect()
  cs.length()
}

///|
#cfg(target = "native")
fn hdr_char_at0(s : String) -> String {
  let cs : Array[Char] = s.iter().collect()
  if cs.is_empty() {
    ""
  } else {
    cs[0].to_string()
  }
}

///|
/// JS `parseFloat`: longest valid decimal prefix, `NaN` when none.
#cfg(target = "native")
fn hdr_parse_float(s : String) -> Double {
  let cs : Array[Char] = s.iter().collect()
  let len = cs.length()
  let mut i = 0
  while i < len && hdr_native_is_space(cs[i]) {
    i += 1
  }
  let mut neg = false
  if i < len && (cs[i] == '+' || cs[i] == '-') {
    neg = cs[i] == '-'
    i += 1
  }
  if hdr_native_at_keyword(cs, i, "Infinity") {
    return if neg { -1.0 / 0.0 } else { 1.0 / 0.0 }
  }
  let mut mantissa = 0.0
  let mut int_digits = 0
  while i < len && hdr_native_is_digit(cs[i]) {
    mantissa = mantissa * 10.0 + (cs[i].to_int() - '0'.to_int()).to_double()
    int_digits += 1
    i += 1
  }
  let mut frac_digits = 0
  if i < len && cs[i] == '.' {
    let mut j = i + 1
    while j < len && hdr_native_is_digit(cs[j]) {
      j += 1
    }
    if int_digits > 0 || j > i + 1 {
      let mut k = i + 1
      while k < j {
        mantissa = mantissa * 10.0 + (cs[k].to_int() - '0'.to_int()).to_double()
        frac_digits += 1
        k += 1
      }
      i = j
    }
  }
  if int_digits == 0 && frac_digits == 0 {
    return 0.0 / 0.0
  }
  let mut value = mantissa
  for _ in 0..<frac_digits {
    value /= 10.0
  }
  if i < len && (cs[i] == 'e' || cs[i] == 'E') {
    let mut j = i + 1
    let mut eneg = false
    if j < len && (cs[j] == '+' || cs[j] == '-') {
      eneg = cs[j] == '-'
      j += 1
    }
    let exp_start = j
    let mut exp = 0
    while j < len && hdr_native_is_digit(cs[j]) {
      exp = exp * 10 + (cs[j].to_int() - '0'.to_int())
      j += 1
    }
    if j > exp_start {
      let mut k = 0
      while k < exp {
        if eneg {
          value /= 10.0
        } else {
          value *= 10.0
        }
        if value == 0.0 || value == 1.0 / 0.0 {
          break
        }
        k += 1
      }
    }
  }
  if neg {
    -value
  } else {
    value
  }
}

///|
/// JS `parseInt(s, 10)`: optional sign then decimal digits prefix.
#cfg(target = "native")
fn hdr_parse_int(s : String) -> Double {
  let cs : Array[Char] = s.iter().collect()
  let len = cs.length()
  let mut i = 0
  while i < len && hdr_native_is_space(cs[i]) {
    i += 1
  }
  let mut neg = false
  if i < len && (cs[i] == '+' || cs[i] == '-') {
    neg = cs[i] == '-'
    i += 1
  }
  let mut value = 0.0
  let mut any = false
  while i < len && hdr_native_is_digit(cs[i]) {
    value = value * 10.0 + (cs[i].to_int() - '0'.to_int()).to_double()
    any = true
    i += 1
  }
  if !any {
    0.0 / 0.0
  } else if neg {
    -value
  } else {
    value
  }
}

///|
/// One byte per char, clamped to the buffer like JS
/// `buffer.subarray(p, p + n)` (negative indices count from the end).
#cfg(target = "native")
fn hdr_chunk_string(buffer : @core.TypedArray, p : Int32, n : Int32) -> String {
  let byte_length = buffer.byte_length()
  let mut start = if p < 0 { byte_length + p } else { p }
  let mut end = if p + n < 0 { byte_length + p + n } else { p + n }
  if start < 0 {
    start = 0
  } else if start > byte_length {
    start = byte_length
  }
  if end < 0 {
    end = 0
  } else if end > byte_length {
    end = byte_length
  }
  let b = StringBuilder()
  let mut i = start
  while i < end {
    b.write_char(Char::from_int(buffer.get_int(i)))
    i += 1
  }
  b.to_string()
}

///|
#cfg(target = "native")
fn hdr_throw_error(message : String) -> Unit {
  abort(message)
}

///|
#cfg(target = "native")
fn hdr_math_pow(x : Double, y : Double) -> Double {
  @cmath.pow(x, y)
}

///|
#cfg(target = "native")
fn hdr_math_min(x : Double, y : Double) -> Double {
  if x != x || y != y {
    0.0 / 0.0
  } else if x < y {
    x
  } else if y < x {
    y
  } else {
    x
  }
}

///|
#cfg(target = "native")
fn hdr_tex_extra(
  header : String,
  gamma : Double,
  exposure : Double,
) -> @core.JsValue {
  let obj : Map[String, @core.JsValue] = Map([])
  obj["header"] = @core.JsValue::StrV(header)
  obj["gamma"] = @core.JsValue::NumV(gamma)
  obj["exposure"] = @core.JsValue::NumV(exposure)
  @core.JsValue::ObjV(obj)
}

///|
#cfg(target = "native")
fn hdr_new_typed_array(name : String, length : Double) -> @core.TypedArray {
  @core.TypedArray::new_by_name(name, length.to_int())
}

///|
/// `new Uint8Array(buffer)`: a native `ArrayBuffer` boxes to
/// `ArrV` of byte numbers and a typed array to `TaV`.
#cfg(target = "native")
fn hdr_new_uint8(buffer : @core.JsValue) -> @core.TypedArray {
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
          _ => abort("three HDR native twin: non-byte ArrayBuffer element")
        }
      }
      @core.TypedArray::uint8(bytes)
    }
    _ => abort("three HDR native twin: expected ArrayBuffer input")
  }
}

///|
#cfg(target = "native")
fn hdr_test_try(f : () -> Unit) -> String {
  try {
    f()
    "ok"
  } catch {
    e => "Error: " + e.to_string()
  }
}

///|
#cfg(target = "native")
fn hdr_test_get(o : @core.JsValue, k : String) -> @core.JsValue {
  o.get(k)
}

///|
// Minimal strong side-table stand-in for JS `WeakMap` (pairs of
// `ArrV([key, value])`); also unblocks package init, which builds
// `ktx2_task_cache` at load time.




///|
#cfg(target = "native")
fn ktx2_console_warn(message : String) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn ktx2_has_msc_transcoder() -> Bool {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn ktx2_navigator_is_linux_desktop() -> Bool {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn ktx2_astc_has_hdr_profile(extension : @webgl.GLExtension) -> Bool {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn ktx2_create_object_url(body : String) -> String {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn ktx2_revoke_object_url(url : String) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn ktx2_array_buffer_slice0(buffer : @core.JsValue) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn ktx2_new_uint8_array(buffer : @core.JsValue) -> @core.TypedArray {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn ktx2_function_body(source : String) -> String {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn ktx2_level_view(
  name : String,
  level_data : @core.TypedArray,
) -> @core.TypedArray {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn ktx2_subarray(
  data : @core.TypedArray,
  start : Double,
  end : Double,
) -> @core.TypedArray {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn ktx2_promise_then(
  promise : @utils.AddonPromise,
  f : @core.JsValue,
) -> @utils.AddonPromise {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn ktx2_promise_catch(
  promise : @utils.AddonPromise,
  f : @core.JsValue,
) -> @utils.AddonPromise {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn ktx2_destructure_transcode_result(
  transcode_result : @core.JsValue,
) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn ktx2_js_length(array : @core.JsValue) -> Int32 {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn ktx2_js_at(array : @core.JsValue, i : Int32) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn ktx2_js_int(value : @core.JsValue) -> Int32 {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn rgbe_console_warn(message : String) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn UhdrDataView::new(
  buffer : @core.ArrayBuffer,
  offset : Int32,
  length : Int32,
) -> UhdrDataView {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn UhdrDataView::get_uint32(
  self : UhdrDataView,
  offset : Int32,
  little_endian : Bool,
) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn UhdrDataView::get_int32(
  self : UhdrDataView,
  offset : Int32,
  little_endian : Bool,
) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn UhdrDataView::get_uint8(self : UhdrDataView, offset : Int32) -> Int32 {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn UhdrDataView::get_uint32_default(
  self : UhdrDataView,
  offset : Int32,
) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn uhdr_text_decode(bytes : @core.TypedArray) -> String {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn uhdr_uint8_view(
  buffer : @core.JsValue,
  offset : Double,
  length : Double,
) -> @core.TypedArray {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn uhdr_new_uint8(buffer : @core.JsValue) -> @core.TypedArray {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn uhdr_throw_error(message : @core.JsValue) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn uhdr_console_error(error : @core.JsValue) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn uhdr_math_pow(x : Double, y : Double) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn uhdr_math_log2(x : Double) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn uhdr_math_min(x : Double, y : Double) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn uhdr_math_max(x : Double, y : Double) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn uhdr_to_int32(value : Double) -> Int32 {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn uhdr_parse_xml(text : String) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn uhdr_first_element(doc : @core.JsValue, tag : String) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn uhdr_get_attribute(node : @core.JsValue, name : String) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn uhdr_parse_float_or(value : @core.JsValue, fallback : Double) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn uhdr_parse_float_offset(value : @core.JsValue) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn uhdr_truthy(value : @core.JsValue) -> Bool {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn uhdr_is_string_true(value : @core.JsValue) -> Bool {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn uhdr_decode_images(
  a : @core.TypedArray,
  b : @core.TypedArray,
  on_images : (@core.JsValue, @core.JsValue) -> Unit,
  on_catch : (@core.JsValue) -> Unit,
) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn uhdr_number(o : @core.JsValue, key : String) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn uhdr_create_canvas() -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn uhdr_get_context(canvas : @core.JsValue) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn uhdr_set_size(canvas : @core.JsValue, w : Double, h : Double) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn uhdr_draw_image_scaled(
  ctx : @core.JsValue,
  image : @core.JsValue,
  sw : Double,
  sh : Double,
  dw : Double,
  dh : Double,
) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn uhdr_draw_image(ctx : @core.JsValue, image : @core.JsValue) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn uhdr_get_image_data(
  ctx : @core.JsValue,
  w : Double,
  h : Double,
) -> @core.TypedArray {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn uhdr_try(f : () -> Unit) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}
