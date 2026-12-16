// Native-target aborting twins for JS externs in this package.

///|
#cfg(target = "native")
fn draco_new_worker(url : String) -> DracoJsWorker {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn draco_worker_post_init( worker : DracoJsWorker, decoder_config : JsValue, ) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn draco_worker_post_decode( worker : DracoJsWorker, id : Int32, task_config : JsValue, buffer : JsValue, ) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn draco_worker_set_onmessage( worker : DracoJsWorker, f : (JsValue) -> Unit, ) -> Unit {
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
fn draco_sort_raw( array : FixedArray[DracoWorker], f : (DracoWorker, DracoWorker) -> Double, ) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn draco_task_config( attribute_ids : JsValue, attribute_types : JsValue, use_unique_ids : Bool, vertex_color_space : String, ) -> JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn ExrDataView::of_buffer( buffer : @core.ArrayBuffer, ) -> ExrDataView {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn ExrDataView::new( buffer : @core.ArrayBuffer, offset : Int32, length : Double, ) -> ExrDataView {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn ExrDataView::buffer(self : ExrDataView) -> @core.ArrayBuffer {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn ExrDataView::get_uint32( self : ExrDataView, offset : Int32, little_endian : Bool, ) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn ExrDataView::get_int32( self : ExrDataView, offset : Int32, little_endian : Bool, ) -> Int32 {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn ExrDataView::get_uint16( self : ExrDataView, offset : Int32, little_endian : Bool, ) -> Int32 {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn ExrDataView::get_uint8( self : ExrDataView, offset : Int32, ) -> Int32 {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn ExrDataView::get_int8( self : ExrDataView, offset : Int32, ) -> Int32 {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn ExrDataView::get_float32( self : ExrDataView, offset : Int32, little_endian : Bool, ) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn ExrDataView::get_big_int64_number( self : ExrDataView, offset : Int32, little_endian : Bool, ) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn ExrDataView::set_uint16( self : ExrDataView, offset : Int32, value : Double, little_endian : Bool, ) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn ExrDataView::set_uint32( self : ExrDataView, offset : Int32, value : Double, little_endian : Bool, ) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn ExrDataView::set_float32( self : ExrDataView, offset : Int32, value : Double, little_endian : Bool, ) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn exr_array_buffer_byte_length( buffer : @core.ArrayBuffer, ) -> Int32 {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn exr_array_buffer_slice( buffer : @core.ArrayBuffer, start : Int32, end : Double, ) -> @core.ArrayBuffer {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn exr_typed_slice( array : @core.TypedArray, start : Int32, end : Double, ) -> @core.TypedArray {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn exr_new_typed( name : String, length : Double, ) -> @core.TypedArray {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn exr_typed_view( name : String, buffer : @core.ArrayBuffer, byte_offset : Int32, length : Int32, ) -> @core.TypedArray {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn exr_typed_of_buffer( name : String, buffer : @core.ArrayBuffer, ) -> @core.TypedArray {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn exr_typed_fill( array : @core.TypedArray, value : Double, start : Int32, end : Int32, ) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn exr_text_decode(bytes : @core.TypedArray) -> String {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn exr_new_uint8_from_buffer( buffer : @core.JsValue, ) -> @core.TypedArray {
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
fn exr_js_set( o : @core.JsValue, k : String, v : @core.JsValue, ) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn exr_js_array( values : FixedArray[@core.JsValue], ) -> @core.JsValue {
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
fn exr_typed_get_number( array : @core.TypedArray, index : Double, ) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn exr_typed_set_at( array : @core.TypedArray, index : Double, value : Double, ) -> Unit {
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
fn gltf_to_lower_case(s : String) -> String {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn gltf_spot_defaults(light_def : JsValue) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn gltf_object_assign_copy(o : JsValue) -> JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn gltf_js_key_order_fixed( keys : FixedArray[String], ) -> FixedArray[String] {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn gltf_is_float32_array(v : @core.JsValue) -> Bool {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn gltf_at(array : JsValue, index : Int32) -> JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn gltf_length(array : JsValue) -> Int32 {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn gltf_truthy(value : JsValue) -> Bool {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn gltf_keys_fixed(object : JsValue) -> FixedArray[String] {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn gltf_is_array(value : JsValue) -> Bool {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn gltf_or(a : JsValue, b : JsValue) -> JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn gltf_equals_number(value : JsValue, n : Double) -> Bool {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn gltf_equals_string(value : JsValue, s : String) -> Bool {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn gltf_is_true(value : JsValue) -> Bool {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn gltf_string(value : JsValue) -> String {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn gltf_is_string(value : JsValue) -> Bool {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn gltf_is_array_buffer(value : JsValue) -> Bool {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn gltf_json_parse(text : JsValue) -> JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn gltf_decode_text( buffer : JsValue, offset : Int32, length : Int32, ) -> String {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn gltf_decode_all(buffer : JsValue) -> String {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn gltf_decode_magic(buffer : JsValue) -> String {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn gltf_get_uint32( buffer : JsValue, offset : Int32, index : Int32, ) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn gltf_slice( buffer : JsValue, begin : Int32, end : Int32, ) -> JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn gltf_unsupported_asset(json : JsValue) -> Bool {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn gltf_assign_extras(user_data : JsValue, def : JsValue) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn gltf_add_user_extension( user_data : JsValue, name : String, value : JsValue, ) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn gltf_delete(object : JsValue, key : String) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn gltf_concat_key(a : JsValue, b : JsValue) -> String {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn gltf_sorted_keys_fixed(object : JsValue) -> FixedArray[String] {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn gltf_image_uri_mime_type(uri : JsValue) -> String {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn gltf_use_texture_loader() -> Bool {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn gltf_create_object_url( buffer : JsValue, mime_type : JsValue, ) -> String {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn gltf_revoke_object_url(url : JsValue) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn gltf_console_error2(message : String, value : JsValue) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn gltf_console_error(value : JsValue) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn gltf_console_warn(message : String) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn gltf_console_warn2(message : String, value : JsValue) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn gltf_js_string(value : String) -> JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn gltf_js_number(value : Double) -> JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn gltf_floor(value : Double) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn gltf_max(a : Double, b : Double) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn gltf_abs(a : Double) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn gltf_cos(a : Double) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn gltf_sin(a : Double) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn GltfJsMap::new() -> GltfJsMap {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn GltfJsMap::get(self : GltfJsMap, key : JsValue) -> JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn GltfJsMap::set( self : GltfJsMap, key : JsValue, value : JsValue, ) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn GltfJsMap::has(self : GltfJsMap, key : JsValue) -> Bool {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn GltfJsMap::size(self : GltfJsMap) -> Int32 {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn GltfJsMap::values_fixed(self : GltfJsMap) -> FixedArray[JsValue] {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn gltf_in(object : JsValue, key : String) -> Bool {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn gltf_pre_increment(object : JsValue, key : String) -> JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn gltf_meshopt_unsupported(decoder : JsValue) -> Bool {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn gltf_meshopt_has_async(decoder : JsValue) -> Bool {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn gltf_meshopt_decode_async( decoder : JsValue, count : JsValue, stride : JsValue, source : JsValue, mode : JsValue, filter : JsValue, ) -> AddonPromise {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn gltf_meshopt_ready(decoder : JsValue) -> AddonPromise {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn gltf_meshopt_decode_sync( decoder : JsValue, count : JsValue, stride : JsValue, source : JsValue, mode : JsValue, filter : JsValue, ) -> JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn gltf_uint8_view( buffer : JsValue, offset : Int32, length : Int32, ) -> JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn gltf_buffer_of(value : JsValue) -> JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn gltf_index_of(array : @core.JsValue, value : String) -> Int32 {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn gltf_byte_length(buffer : JsValue) -> Int32 {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn gltf_test_glb(json : String, version : Int32) -> JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn gltf_error_message(e : JsValue) -> JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn gltf_index_any(object : JsValue, key : JsValue) -> JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn gltf_greater_than_zero(v : JsValue) -> Bool {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn HdrRegExp::new(source : String) -> HdrRegExp {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn hdr_match(line : String, re : HdrRegExp) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn hdr_match_group(m : @core.JsValue, i : Int32) -> String {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn hdr_index_of_newline(s : String) -> Int32 {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn hdr_slice(s : String, start : Int32, end : Int32) -> String {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn hdr_string_length(s : String) -> Int32 {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn hdr_char_at0(s : String) -> String {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn hdr_parse_float(s : String) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn hdr_parse_int(s : String) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn hdr_chunk_string( buffer : @core.TypedArray, p : Int32, n : Int32, ) -> String {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn hdr_throw_error(message : String) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn hdr_math_pow(x : Double, y : Double) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn hdr_math_min(x : Double, y : Double) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn hdr_tex_extra( header : String, gamma : Double, exposure : Double, ) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn hdr_new_typed_array( name : String, length : Double, ) -> @core.TypedArray {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn hdr_new_uint8(buffer : @core.JsValue) -> @core.TypedArray {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn hdr_test_try(f : () -> Unit) -> String {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn hdr_test_get(o : @core.JsValue, k : String) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn ktx2_weak_map_new() -> Ktx2WeakMap {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn ktx2_weak_map_has( map : Ktx2WeakMap, key : @core.JsValue, ) -> Bool {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn ktx2_weak_map_get( map : Ktx2WeakMap, key : @core.JsValue, ) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn ktx2_weak_map_set( map : Ktx2WeakMap, key : @core.JsValue, value : @core.JsValue, ) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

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
fn ktx2_astc_has_hdr_profile( extension : @webgl.GLExtension, ) -> Bool {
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
fn ktx2_array_buffer_slice0( buffer : @core.JsValue, ) -> @core.JsValue {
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
fn ktx2_level_view( name : String, level_data : @core.TypedArray, ) -> @core.TypedArray {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn ktx2_subarray( data : @core.TypedArray, start : Double, end : Double, ) -> @core.TypedArray {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn ktx2_promise_then( promise : @utils.AddonPromise, f : @core.JsValue, ) -> @utils.AddonPromise {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn ktx2_promise_catch( promise : @utils.AddonPromise, f : @core.JsValue, ) -> @utils.AddonPromise {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn ktx2_destructure_transcode_result( transcode_result : @core.JsValue, ) -> @core.JsValue {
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
fn UhdrDataView::new( buffer : @core.ArrayBuffer, offset : Int32, length : Int32, ) -> UhdrDataView {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn UhdrDataView::get_uint32( self : UhdrDataView, offset : Int32, little_endian : Bool, ) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn UhdrDataView::get_int32( self : UhdrDataView, offset : Int32, little_endian : Bool, ) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn UhdrDataView::get_uint8( self : UhdrDataView, offset : Int32, ) -> Int32 {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn UhdrDataView::get_uint32_default( self : UhdrDataView, offset : Int32, ) -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn uhdr_text_decode(bytes : @core.TypedArray) -> String {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn uhdr_uint8_view( buffer : @core.JsValue, offset : Double, length : Double, ) -> @core.TypedArray {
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
fn uhdr_first_element( doc : @core.JsValue, tag : String, ) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn uhdr_get_attribute( node : @core.JsValue, name : String, ) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn uhdr_parse_float_or( value : @core.JsValue, fallback : Double, ) -> Double {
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
fn uhdr_decode_images( a : @core.TypedArray, b : @core.TypedArray, on_images : (@core.JsValue, @core.JsValue) -> Unit, on_catch : (@core.JsValue) -> Unit, ) -> Unit {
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
fn uhdr_set_size( canvas : @core.JsValue, w : Double, h : Double, ) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn uhdr_draw_image_scaled( ctx : @core.JsValue, image : @core.JsValue, sw : Double, sh : Double, dw : Double, dh : Double, ) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn uhdr_draw_image( ctx : @core.JsValue, image : @core.JsValue, ) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn uhdr_get_image_data( ctx : @core.JsValue, w : Double, h : Double, ) -> @core.TypedArray {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn uhdr_try(f : () -> Unit) -> @core.JsValue {
  abort("three: this JS-interop helper has no native twin yet")
}
