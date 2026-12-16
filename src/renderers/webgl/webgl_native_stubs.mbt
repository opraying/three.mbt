// Native-target stubs for the WebGL backend externs.
//
// The WebGL renderer itself is JS-only: on the native target the
// WebGPURenderer (over @gpu) is the renderer. These aborting twins
// exist so shared, target-neutral code that names WebGL types
// still compiles natively; calling any of them on native is a bug.
// Utility externs with real native semantics live beside their JS
// declarations instead (js_collections, webgl_helpers, gl_types).

///|
#cfg(target = "native")
pub fn create_canvas_element() -> HTMLCanvasElement {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn create_element_ns(name : String) -> @core.JsValue {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn offscreen_canvas_2d_supported() -> Bool {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn new_offscreen_canvas( width : Int32, height : Int32, ) -> HTMLCanvasElement {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn HTMLCanvasElement::width(self : HTMLCanvasElement) -> Int32 {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn HTMLCanvasElement::height(self : HTMLCanvasElement) -> Int32 {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn HTMLCanvasElement::set_width( self : HTMLCanvasElement, value : Int32, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn HTMLCanvasElement::set_height( self : HTMLCanvasElement, value : Int32, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn HTMLCanvasElement::set_style_width( self : HTMLCanvasElement, value : String, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn HTMLCanvasElement::set_style_height( self : HTMLCanvasElement, value : String, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn HTMLCanvasElement::has_set_attribute( self : HTMLCanvasElement, ) -> Bool {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn HTMLCanvasElement::set_attribute( self : HTMLCanvasElement, name : String, value : String, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn HTMLCanvasElement::add_event_listener( self : HTMLCanvasElement, type_ : String, listener : (@core.JsValue) -> Unit, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn HTMLCanvasElement::remove_event_listener( self : HTMLCanvasElement, type_ : String, listener : (@core.JsValue) -> Unit, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_canvas_get_context( canvas : HTMLCanvasElement, name : String, attributes : @core.JsValue, ) -> @core.JsValue {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn CanvasRenderingContext2D::draw_image( self : CanvasRenderingContext2D, image : @core.JsValue, dx : Double, dy : Double, width : Double, height : Double, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_global_self() -> @core.JsValue {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn AnimationFrameProvider::request_animation_frame( self : AnimationFrameProvider, callback : (Double, @core.JsValue) -> Unit, ) -> @core.JsValue {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn AnimationFrameProvider::cancel_animation_frame( self : AnimationFrameProvider, request_id : @core.JsValue, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn set_timeout(callback : () -> Unit, delay : Double) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_navigator_user_agent() -> @core.JsValue {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn dom_event_prevent_default(event : @core.JsValue) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn is_html_image_element(value : @core.JsValue) -> Bool {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn is_html_canvas_element(value : @core.JsValue) -> Bool {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn is_image_bitmap(value : @core.JsValue) -> Bool {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn is_video_frame(value : @core.JsValue) -> Bool {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn is_webgl1_context(value : @core.JsValue) -> Bool {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn js_has_key(value : @core.JsValue, key : String) -> Bool {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn three_devtools_observe(detail : @core.JsValue) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::active_texture( self : WebGL2RenderingContext, texture : Int32, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::attach_shader( self : WebGL2RenderingContext, program : GLProgram, shader : GLShader, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::bind_attrib_location( self : WebGL2RenderingContext, program : GLProgram, index : Int32, name : String, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_gl_bind_buffer( gl : WebGL2RenderingContext, target : Int32, buffer : @core.JsValue, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_gl_bind_buffer_base( gl : WebGL2RenderingContext, target : Int32, index : Int32, buffer : @core.JsValue, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_gl_bind_framebuffer( gl : WebGL2RenderingContext, target : Int32, framebuffer : @core.JsValue, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_gl_bind_renderbuffer( gl : WebGL2RenderingContext, target : Int32, renderbuffer : @core.JsValue, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_gl_bind_texture( gl : WebGL2RenderingContext, target : Int32, texture : @core.JsValue, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_gl_bind_vertex_array( gl : WebGL2RenderingContext, array : @core.JsValue, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::blend_color( self : WebGL2RenderingContext, red : Double, green : Double, blue : Double, alpha : Double, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::blend_equation( self : WebGL2RenderingContext, mode : Int32, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::blend_equation_separate( self : WebGL2RenderingContext, mode_rgb : Int32, mode_alpha : Int32, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::blend_func( self : WebGL2RenderingContext, sfactor : Int32, dfactor : Int32, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::blend_func_separate( self : WebGL2RenderingContext, src_rgb : Int32, dst_rgb : Int32, src_alpha : Int32, dst_alpha : Int32, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::blit_framebuffer( self : WebGL2RenderingContext, src_x0 : Int32, src_y0 : Int32, src_x1 : Int32, src_y1 : Int32, dst_x0 : Int32, dst_y0 : Int32, dst_x1 : Int32, dst_y1 : Int32, mask : Int32, filter : Int32, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_gl_buffer_data( gl : WebGL2RenderingContext, target : Int32, data : @core.JsValue, usage : Int32, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::buffer_data_size( self : WebGL2RenderingContext, target : Int32, size : Int32, usage : Int32, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_gl_buffer_sub_data( gl : WebGL2RenderingContext, target : Int32, dst_byte_offset : Int32, src_data : @core.JsValue, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_gl_buffer_sub_data_range( gl : WebGL2RenderingContext, target : Int32, dst_byte_offset : Int32, src_data : @core.JsValue, src_offset : Int32, length : Int32, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::clear( self : WebGL2RenderingContext, mask : Int32, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_gl_clear_bufferiv( gl : WebGL2RenderingContext, buffer : Int32, drawbuffer : Int32, values : @core.JsValue, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_gl_clear_bufferuiv( gl : WebGL2RenderingContext, buffer : Int32, drawbuffer : Int32, values : @core.JsValue, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::clear_color( self : WebGL2RenderingContext, red : Double, green : Double, blue : Double, alpha : Double, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::clear_depth( self : WebGL2RenderingContext, depth : Double, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::clear_stencil( self : WebGL2RenderingContext, s : Int32, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::client_wait_sync( self : WebGL2RenderingContext, sync : GLSync, flags : Int32, timeout : Double, ) -> Int32 {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::color_mask( self : WebGL2RenderingContext, red : Bool, green : Bool, blue : Bool, alpha : Bool, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::compile_shader( self : WebGL2RenderingContext, shader : GLShader, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_gl_compressed_tex_image2d( gl : WebGL2RenderingContext, target : Int32, level : Int32, internalformat : Int32, width : Int32, height : Int32, border : Int32, data : @core.JsValue, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_gl_compressed_tex_image3d( gl : WebGL2RenderingContext, target : Int32, level : Int32, internalformat : Int32, width : Int32, height : Int32, depth : Int32, border : Int32, data : @core.JsValue, src_offset : Int32, src_length_override : Int32, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_gl_compressed_tex_sub_image2d( gl : WebGL2RenderingContext, target : Int32, level : Int32, xoffset : Int32, yoffset : Int32, width : Int32, height : Int32, format : Int32, data : @core.JsValue, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_gl_compressed_tex_sub_image3d( gl : WebGL2RenderingContext, target : Int32, level : Int32, xoffset : Int32, yoffset : Int32, zoffset : Int32, width : Int32, height : Int32, depth : Int32, format : Int32, data : @core.JsValue, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::copy_tex_sub_image2d( self : WebGL2RenderingContext, target : Int32, level : Int32, xoffset : Int32, yoffset : Int32, x : Int32, y : Int32, width : Int32, height : Int32, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::copy_tex_sub_image3d( self : WebGL2RenderingContext, target : Int32, level : Int32, xoffset : Int32, yoffset : Int32, zoffset : Int32, x : Int32, y : Int32, width : Int32, height : Int32, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::create_buffer( self : WebGL2RenderingContext, ) -> GLBuffer {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::create_framebuffer( self : WebGL2RenderingContext, ) -> GLFramebuffer {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::create_program( self : WebGL2RenderingContext, ) -> GLProgram {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::create_query( self : WebGL2RenderingContext, ) -> GLQuery {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::create_renderbuffer( self : WebGL2RenderingContext, ) -> GLRenderbuffer {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::create_shader( self : WebGL2RenderingContext, type_ : Int32, ) -> GLShader {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::create_texture( self : WebGL2RenderingContext, ) -> GLTexture {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::create_vertex_array( self : WebGL2RenderingContext, ) -> GLVertexArrayObject {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::cull_face( self : WebGL2RenderingContext, mode : Int32, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::delete_buffer( self : WebGL2RenderingContext, buffer : GLBuffer, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::delete_framebuffer( self : WebGL2RenderingContext, framebuffer : GLFramebuffer, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::delete_program( self : WebGL2RenderingContext, program : GLProgram, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::delete_query( self : WebGL2RenderingContext, query : GLQuery, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::delete_renderbuffer( self : WebGL2RenderingContext, renderbuffer : GLRenderbuffer, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::delete_shader( self : WebGL2RenderingContext, shader : GLShader, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::delete_sync( self : WebGL2RenderingContext, sync : GLSync, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::delete_texture( self : WebGL2RenderingContext, texture : GLTexture, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::delete_vertex_array( self : WebGL2RenderingContext, array : GLVertexArrayObject, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::depth_func( self : WebGL2RenderingContext, func : Int32, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::depth_mask( self : WebGL2RenderingContext, flag : Bool, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::detach_shader( self : WebGL2RenderingContext, program : GLProgram, shader : GLShader, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::disable( self : WebGL2RenderingContext, cap : Int32, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::disable_vertex_attrib_array( self : WebGL2RenderingContext, index : Int32, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::draw_arrays( self : WebGL2RenderingContext, mode : Int32, first : Int32, count : Int32, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::draw_arrays_instanced( self : WebGL2RenderingContext, mode : Int32, first : Int32, count : Int32, instance_count : Int32, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_gl_draw_buffers( gl : WebGL2RenderingContext, buffers : FixedArray[Int32], ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::draw_elements( self : WebGL2RenderingContext, mode : Int32, count : Int32, type_ : Int32, offset : Int32, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::draw_elements_instanced( self : WebGL2RenderingContext, mode : Int32, count : Int32, type_ : Int32, offset : Int32, instance_count : Int32, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::enable( self : WebGL2RenderingContext, cap : Int32, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::enable_vertex_attrib_array( self : WebGL2RenderingContext, index : Int32, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::begin_query( self : WebGL2RenderingContext, target : Int32, query : GLQuery, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::end_query( self : WebGL2RenderingContext, target : Int32, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::fence_sync( self : WebGL2RenderingContext, condition : Int32, flags : Int32, ) -> GLSync {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::finish( self : WebGL2RenderingContext, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::flush( self : WebGL2RenderingContext, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_gl_framebuffer_renderbuffer( gl : WebGL2RenderingContext, target : Int32, attachment : Int32, renderbuffertarget : Int32, renderbuffer : @core.JsValue, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_gl_framebuffer_texture2d( gl : WebGL2RenderingContext, target : Int32, attachment : Int32, textarget : Int32, texture : @core.JsValue, level : Int32, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_gl_framebuffer_texture_layer( gl : WebGL2RenderingContext, target : Int32, attachment : Int32, texture : @core.JsValue, level : Int32, layer : Int32, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::front_face( self : WebGL2RenderingContext, mode : Int32, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::generate_mipmap( self : WebGL2RenderingContext, target : Int32, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::get_active_attrib( self : WebGL2RenderingContext, program : GLProgram, index : Int32, ) -> GLActiveInfo {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::get_active_uniform( self : WebGL2RenderingContext, program : GLProgram, index : Int32, ) -> GLActiveInfo {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::get_attrib_location( self : WebGL2RenderingContext, program : GLProgram, name : String, ) -> Int32 {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_gl_get_buffer_sub_data( gl : WebGL2RenderingContext, target : Int32, src_byte_offset : Int32, dst_buffer : @core.JsValue, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::get_context_attributes( self : WebGL2RenderingContext, ) -> @core.JsValue {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::get_error( self : WebGL2RenderingContext, ) -> Int32 {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_gl_get_extension( gl : WebGL2RenderingContext, name : String, ) -> @core.JsValue {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::get_parameter( self : WebGL2RenderingContext, pname : Int32, ) -> @core.JsValue {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_gl_get_program_info_log( gl : WebGL2RenderingContext, program : GLProgram, ) -> @core.JsValue {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::get_program_parameter( self : WebGL2RenderingContext, program : GLProgram, pname : Int32, ) -> @core.JsValue {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::get_query_parameter( self : WebGL2RenderingContext, query : GLQuery, pname : Int32, ) -> @core.JsValue {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_gl_get_shader_info_log( gl : WebGL2RenderingContext, shader : GLShader, ) -> @core.JsValue {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::get_shader_parameter( self : WebGL2RenderingContext, shader : GLShader, pname : Int32, ) -> @core.JsValue {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::get_shader_precision_format( self : WebGL2RenderingContext, shadertype : Int32, precisiontype : Int32, ) -> GLShaderPrecisionFormat {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_gl_get_shader_source( gl : WebGL2RenderingContext, shader : GLShader, ) -> @core.JsValue {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::get_uniform_block_index( self : WebGL2RenderingContext, program : GLProgram, uniform_block_name : String, ) -> Int32 {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_gl_get_uniform_location( gl : WebGL2RenderingContext, program : GLProgram, name : String, ) -> @core.JsValue {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_gl_invalidate_framebuffer( gl : WebGL2RenderingContext, target : Int32, attachments : FixedArray[Int32], ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::line_width( self : WebGL2RenderingContext, width : Double, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::link_program( self : WebGL2RenderingContext, program : GLProgram, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::pixel_storei( self : WebGL2RenderingContext, pname : Int32, param : Int32, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::pixel_storei_bool( self : WebGL2RenderingContext, pname : Int32, param : Bool, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::polygon_offset( self : WebGL2RenderingContext, factor : Double, units : Double, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::read_buffer( self : WebGL2RenderingContext, src : Int32, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_gl_read_pixels( gl : WebGL2RenderingContext, x : Int32, y : Int32, width : Int32, height : Int32, format : Int32, type_ : Int32, pixels : @core.JsValue, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::read_pixels_offset( self : WebGL2RenderingContext, x : Int32, y : Int32, width : Int32, height : Int32, format : Int32, type_ : Int32, offset : Int32, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::renderbuffer_storage( self : WebGL2RenderingContext, target : Int32, internalformat : Int32, width : Int32, height : Int32, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::renderbuffer_storage_multisample( self : WebGL2RenderingContext, target : Int32, samples : Int32, internalformat : Int32, width : Int32, height : Int32, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::scissor( self : WebGL2RenderingContext, x : Double, y : Double, width : Double, height : Double, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::shader_source( self : WebGL2RenderingContext, shader : GLShader, source : String, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::stencil_func( self : WebGL2RenderingContext, func : Int32, ref_ : Int32, mask : Int32, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::stencil_mask( self : WebGL2RenderingContext, mask : Int32, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::stencil_op( self : WebGL2RenderingContext, fail : Int32, zfail : Int32, zpass : Int32, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::tex_element_image2d( self : WebGL2RenderingContext, target : Int32, internalformat : Int32, element : @core.JsValue, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::tex_element_image2d_full( self : WebGL2RenderingContext, target : Int32, level : Int32, internalformat : Int32, format : Int32, type_ : Int32, element : @core.JsValue, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_gl_tex_image2d( gl : WebGL2RenderingContext, target : Int32, level : Int32, internalformat : Int32, width : Int32, height : Int32, border : Int32, format : Int32, type_ : Int32, pixels : @core.JsValue, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::tex_image2d_source( self : WebGL2RenderingContext, target : Int32, level : Int32, internalformat : Int32, format : Int32, type_ : Int32, source : @core.JsValue, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_gl_tex_image3d( gl : WebGL2RenderingContext, target : Int32, level : Int32, internalformat : Int32, width : Int32, height : Int32, depth : Int32, border : Int32, format : Int32, type_ : Int32, pixels : @core.JsValue, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::tex_parameterf( self : WebGL2RenderingContext, target : Int32, pname : Int32, param : Double, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::tex_parameteri( self : WebGL2RenderingContext, target : Int32, pname : Int32, param : Int32, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::tex_storage2d( self : WebGL2RenderingContext, target : Int32, levels : Int32, internalformat : Int32, width : Int32, height : Int32, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::tex_storage3d( self : WebGL2RenderingContext, target : Int32, levels : Int32, internalformat : Int32, width : Int32, height : Int32, depth : Int32, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_gl_tex_sub_image2d( gl : WebGL2RenderingContext, target : Int32, level : Int32, xoffset : Int32, yoffset : Int32, width : Int32, height : Int32, format : Int32, type_ : Int32, pixels : @core.JsValue, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::tex_sub_image2d_source( self : WebGL2RenderingContext, target : Int32, level : Int32, xoffset : Int32, yoffset : Int32, format : Int32, type_ : Int32, source : @core.JsValue, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_gl_tex_sub_image3d( gl : WebGL2RenderingContext, target : Int32, level : Int32, xoffset : Int32, yoffset : Int32, zoffset : Int32, width : Int32, height : Int32, depth : Int32, format : Int32, type_ : Int32, pixels : @core.JsValue, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::uniform1f( self : WebGL2RenderingContext, location : GLUniformLocation, x : Double, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::uniform1i( self : WebGL2RenderingContext, location : GLUniformLocation, x : Int32, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::uniform1ui( self : WebGL2RenderingContext, location : GLUniformLocation, x : Double, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_gl_uniform1fv( gl : WebGL2RenderingContext, location : GLUniformLocation, data : @core.JsValue, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_gl_uniform1iv( gl : WebGL2RenderingContext, location : GLUniformLocation, data : @core.JsValue, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_gl_uniform1uiv( gl : WebGL2RenderingContext, location : GLUniformLocation, data : @core.JsValue, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_gl_vertex_attrib1fv( gl : WebGL2RenderingContext, index : Int32, values : @core.JsValue, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::uniform2f( self : WebGL2RenderingContext, location : GLUniformLocation, x : Double, y : Double, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::uniform2i( self : WebGL2RenderingContext, location : GLUniformLocation, x : Int32, y : Int32, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::uniform2ui( self : WebGL2RenderingContext, location : GLUniformLocation, x : Double, y : Double, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_gl_uniform2fv( gl : WebGL2RenderingContext, location : GLUniformLocation, data : @core.JsValue, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_gl_uniform2iv( gl : WebGL2RenderingContext, location : GLUniformLocation, data : @core.JsValue, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_gl_uniform2uiv( gl : WebGL2RenderingContext, location : GLUniformLocation, data : @core.JsValue, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_gl_vertex_attrib2fv( gl : WebGL2RenderingContext, index : Int32, values : @core.JsValue, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::uniform3f( self : WebGL2RenderingContext, location : GLUniformLocation, x : Double, y : Double, z : Double, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::uniform3i( self : WebGL2RenderingContext, location : GLUniformLocation, x : Int32, y : Int32, z : Int32, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::uniform3ui( self : WebGL2RenderingContext, location : GLUniformLocation, x : Double, y : Double, z : Double, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_gl_uniform3fv( gl : WebGL2RenderingContext, location : GLUniformLocation, data : @core.JsValue, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_gl_uniform3iv( gl : WebGL2RenderingContext, location : GLUniformLocation, data : @core.JsValue, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_gl_uniform3uiv( gl : WebGL2RenderingContext, location : GLUniformLocation, data : @core.JsValue, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_gl_vertex_attrib3fv( gl : WebGL2RenderingContext, index : Int32, values : @core.JsValue, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::uniform4f( self : WebGL2RenderingContext, location : GLUniformLocation, x : Double, y : Double, z : Double, w : Double, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::uniform4i( self : WebGL2RenderingContext, location : GLUniformLocation, x : Int32, y : Int32, z : Int32, w : Int32, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::uniform4ui( self : WebGL2RenderingContext, location : GLUniformLocation, x : Double, y : Double, z : Double, w : Double, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_gl_uniform4fv( gl : WebGL2RenderingContext, location : GLUniformLocation, data : @core.JsValue, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_gl_uniform4iv( gl : WebGL2RenderingContext, location : GLUniformLocation, data : @core.JsValue, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_gl_uniform4uiv( gl : WebGL2RenderingContext, location : GLUniformLocation, data : @core.JsValue, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_gl_vertex_attrib4fv( gl : WebGL2RenderingContext, index : Int32, values : @core.JsValue, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::uniform_block_binding( self : WebGL2RenderingContext, program : GLProgram, uniform_block_index : Int32, uniform_block_binding : Int32, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_gl_uniform_matrix2fv( gl : WebGL2RenderingContext, location : GLUniformLocation, transpose : Bool, data : @core.JsValue, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_gl_uniform_matrix3fv( gl : WebGL2RenderingContext, location : GLUniformLocation, transpose : Bool, data : @core.JsValue, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_gl_uniform_matrix4fv( gl : WebGL2RenderingContext, location : GLUniformLocation, transpose : Bool, data : @core.JsValue, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_gl_use_program( gl : WebGL2RenderingContext, program : @core.JsValue, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::vertex_attrib_divisor( self : WebGL2RenderingContext, index : Int32, divisor : Int32, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::vertex_attrib_i_pointer( self : WebGL2RenderingContext, index : Int32, size : Int32, type_ : Int32, stride : Int32, offset : Int32, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::vertex_attrib_pointer( self : WebGL2RenderingContext, index : Int32, size : Int32, type_ : Int32, normalized : Bool, stride : Int32, offset : Int32, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::viewport( self : WebGL2RenderingContext, x : Double, y : Double, width : Double, height : Double, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::begin_transform_feedback( self : WebGL2RenderingContext, primitive_mode : Int32, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::clear_bufferfi( self : WebGL2RenderingContext, buffer : Int32, drawbuffer : Int32, depth : Double, stencil : Int32, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_gl_clear_bufferfv( gl : WebGL2RenderingContext, buffer : Int32, drawbuffer : Int32, values : @core.JsValue, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::end_transform_feedback( self : WebGL2RenderingContext, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::get_supported_extensions( self : WebGL2RenderingContext, ) -> @core.JsValue {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::transform_feedback_varyings( self : WebGL2RenderingContext, program : GLProgram, varyings : @core.JsValue, buffer_mode : Int32, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_ext_multi_draw_arrays_webgl( extension : GLExtension, mode : Int32, firsts : @core.JsValue, firsts_offset : Int32, counts : @core.JsValue, counts_offset : Int32, drawcount : Int32, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_ext_multi_draw_elements_webgl( extension : GLExtension, mode : Int32, counts : @core.JsValue, counts_offset : Int32, type_ : Int32, offsets : @core.JsValue, offsets_offset : Int32, drawcount : Int32, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_ext_multi_draw_arrays_instanced_webgl( extension : GLExtension, mode : Int32, firsts : @core.JsValue, firsts_offset : Int32, counts : @core.JsValue, counts_offset : Int32, instance_counts : @core.JsValue, instance_counts_offset : Int32, drawcount : Int32, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_ext_multi_draw_elements_instanced_webgl( extension : GLExtension, mode : Int32, counts : @core.JsValue, counts_offset : Int32, type_ : Int32, offsets : @core.JsValue, offsets_offset : Int32, instance_counts : @core.JsValue, instance_counts_offset : Int32, drawcount : Int32, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn GLExtension::lose_context(self : GLExtension) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn GLExtension::restore_context(self : GLExtension) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn GLExtension::clip_control_ext( self : GLExtension, origin : Int32, depth : Int32, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_ext_framebuffer_texture2d_multisample_ext( extension : GLExtension, target : Int32, attachment : Int32, textarget : Int32, texture : @core.JsValue, level : Int32, samples : Int32, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn GLExtension::renderbuffer_storage_multisample_ext( self : GLExtension, target : Int32, samples : Int32, internalformat : Int32, width : Int32, height : Int32, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn GLExtension::get_translated_shader_source( self : GLExtension, shader : GLShader, ) -> String {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_ext_framebuffer_texture_multisample_multiview_ovr( extension : GLExtension, target : Int32, attachment : Int32, texture : @core.JsValue, level : Int32, samples : Int32, base_view_index : Int32, num_views : Int32, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::canvas( self : WebGL2RenderingContext, ) -> HTMLCanvasElement {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::set_drawing_buffer_color_space( self : WebGL2RenderingContext, value : String, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::set_unpack_color_space( self : WebGL2RenderingContext, value : String, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::has_tex_element_image2d( self : WebGL2RenderingContext, ) -> Bool {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn WebGL2RenderingContext::tex_element_image2d_length( self : WebGL2RenderingContext, ) -> Int32 {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_gl_get_constant( gl : WebGL2RenderingContext, name : String, ) -> @core.JsValue {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn GLActiveInfo::name(self : GLActiveInfo) -> String {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn GLActiveInfo::size(self : GLActiveInfo) -> Int32 {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn GLActiveInfo::type_(self : GLActiveInfo) -> Int32 {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn GLShaderPrecisionFormat::precision( self : GLShaderPrecisionFormat, ) -> Int32 {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn GLShaderPrecisionFormat::range_min( self : GLShaderPrecisionFormat, ) -> Int32 {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn GLShaderPrecisionFormat::range_max( self : GLShaderPrecisionFormat, ) -> Int32 {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn GLExtension::constant( self : GLExtension, name : String, ) -> Int32 {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn js_number_to_int(value : @core.JsValue) -> Int32 {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn js_to_double(value : @core.JsValue) -> Double {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn js_truthy(value : @core.JsValue) -> Bool {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn js_to_string(value : @core.JsValue) -> String {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_array_like_to_doubles( value : @core.JsValue, ) -> FixedArray[Double] {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}











///|
#cfg(target = "native")
fn pmrem_generator_sqrt2() -> Double {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn pmrem_generator_pi() -> Double {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn pmrem_generator_dom_face_width(image : @core.JsValue) -> Double {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn webgl_environments_dom_has_height(image : @core.JsValue) -> Bool {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn webgl_environments_dom_has_index( image : @core.JsValue, i : Int32, ) -> Bool {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn js_math_min(a : Double, b : Double) -> Double {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn js_math_max(a : Double, b : Double) -> Double {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_js_try(f : () -> Unit) -> @core.JsValue {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn webgl_program_handle_source( string : String, error_line : Int32, ) -> String {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn webgl_program_error_line(errors : String) -> Int32 {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn webgl_program_to_fixed4(x : Double) -> String {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn webgl_program_trim(s : String) -> String {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn webgl_program_is_array_index(key : String) -> Bool {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn webgl_program_replace_light_nums_js( string : String, nums : FixedArray[Int32], ) -> String {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn webgl_program_replace_clipping_plane_nums_js( string : String, num_clipping_planes : Int32, union_clipping_planes : Int32, ) -> String {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn webgl_program_resolve_includes_js( string : String, lookup : (String) -> String, ) -> String {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn webgl_program_unroll_loops(string : String) -> String {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn renderer_number_to_string(x : Double) -> String {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn renderer_to_int32(x : Double) -> Int32 {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn renderer_math_log(x : Double) -> Double {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn renderer_math_pow(x : Double, y : Double) -> Double {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn renderer_math_ln2() -> Double {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn renderer_js_bool(value : @core.JsValue, key : String) -> Bool {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn webgl_shadow_map_has_non_default_layers(mask : Double) -> Bool {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn webgl_state_parse_version(gl_version : String) -> Double {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn textures_ffi_delete_framebuffer( gl : WebGL2RenderingContext, framebuffer : @core.JsValue, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn textures_ffi_delete_renderbuffer( gl : WebGL2RenderingContext, renderbuffer : @core.JsValue, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn textures_ffi_delete_texture( gl : WebGL2RenderingContext, texture : @core.JsValue, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn textures_layer_data( data : @core.JsValue, layer_byte_length : Double, layer_index : Int32, ) -> @core.JsValue {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn textures_image_incomplete(image : @core.JsValue) -> Bool {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn textures_natural_width(image : @core.JsValue) -> Double {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn textures_natural_height(image : @core.JsValue) -> Double {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn textures_display_width(image : @core.JsValue) -> Double {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn textures_display_height(image : @core.JsValue) -> Double {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn textures_js_width(image : @core.JsValue) -> Double {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn textures_js_height(image : @core.JsValue) -> Double {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn textures_canvas_has_attribute( canvas : HTMLCanvasElement, name : String, ) -> Bool {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn textures_parent_is( image : @core.JsValue, canvas : HTMLCanvasElement, ) -> Bool {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn textures_append_child( canvas : HTMLCanvasElement, image : @core.JsValue, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn textures_set_onpaint( canvas : HTMLCanvasElement, callback : (@core.JsValue) -> Unit, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn textures_request_paint(canvas : HTMLCanvasElement) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn textures_changed_includes( event : @core.JsValue, image : @core.JsValue, ) -> Bool {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn textures_math_log2(x : Double) -> Double {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn textures_math_floor(x : Double) -> Double {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn textures_math_ceil(x : Double) -> Double {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn textures_js_array_items( value : @core.JsValue, ) -> FixedArray[@core.JsValue] {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn webgl_uniforms_call( gl : WebGL2RenderingContext, fn_name : String, addr : GLUniformLocation, args : FixedArray[@core.JsValue], ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn webgl_uniforms_parse_int(s : String) -> Int32 {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_xr_array(value : @core.JsValue) -> FixedArray[@core.JsValue] {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_xr_numbers(value : @core.JsValue) -> FixedArray[Double] {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn xr_truthy(value : @core.JsValue) -> Bool {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn xr_property_key(value : @core.JsValue) -> String {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn XRSession::add_event_listener( self : XRSession, type_ : String, listener : (@core.JsValue) -> Unit, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn XRSession::remove_event_listener( self : XRSession, type_ : String, listener : (@core.JsValue) -> Unit, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn XRSession::update_render_state_base_layer( self : XRSession, layer : XRWebGLLayer, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn XRSession::update_render_state_layers( self : XRSession, layers : FixedArray[XRProjectionLayer], ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn XRSession::update_render_state_depth( self : XRSession, depth_near : Double, depth_far : Double, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_xr_session_request_reference_space( session : XRSession, type_ : String, on_done : (XRReferenceSpace) -> Unit, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn XRSession::environment_blend_mode( self : XRSession, ) -> String {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_xr_session_enabled_features( session : XRSession, ) -> @core.JsValue {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn XRSession::depth_usage_is( self : XRSession, value : String, ) -> Bool {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn XRSession::render_state(self : XRSession) -> XRRenderState {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn XRSession::visibility_state(self : XRSession) -> String {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn XRRenderState::depth_near(self : XRRenderState) -> Double {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn XRRenderState::depth_far(self : XRRenderState) -> Double {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_xr_frame_get_viewer_pose( frame : XRFrame, space : @core.JsValue, ) -> @core.JsValue {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn XRFrame::session(self : XRFrame) -> XRSession {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_xr_frame_get_pose( frame : XRFrame, space : XRSpace, base : @core.JsValue, ) -> @core.JsValue {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_xr_frame_get_joint_pose( frame : XRFrame, joint : XRJointSpace, base : @core.JsValue, ) -> @core.JsValue {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn XRFrame::has_detected_planes(self : XRFrame) -> Bool {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_xr_viewer_pose_views(pose : XRViewerPose) -> @core.JsValue {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn XRView::transform(self : XRView) -> XRRigidTransform {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_xr_view_projection_matrix(view : XRView) -> @core.JsValue {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_xr_view_camera(view : XRView) -> @core.JsValue {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_xr_rigid_transform_matrix( transform : XRRigidTransform, ) -> @core.JsValue {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn XRPose::transform(self : XRPose) -> XRRigidTransform {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_xr_pose_linear_velocity(pose : XRPose) -> @core.JsValue {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_xr_pose_angular_velocity(pose : XRPose) -> @core.JsValue {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn XRJointPose::transform( self : XRJointPose, ) -> XRRigidTransform {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn XRJointPose::radius(self : XRJointPose) -> Double {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn DOMPointReadOnly::x(self : DOMPointReadOnly) -> Double {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn DOMPointReadOnly::y(self : DOMPointReadOnly) -> Double {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn DOMPointReadOnly::z(self : DOMPointReadOnly) -> Double {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn XRViewport::x(self : XRViewport) -> Double {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn XRViewport::y(self : XRViewport) -> Double {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn XRViewport::width(self : XRViewport) -> Double {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn XRViewport::height(self : XRViewport) -> Double {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_xr_input_source_hand( source : XRInputSource, ) -> @core.JsValue {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn XRInputSource::handedness(self : XRInputSource) -> String {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_xr_input_source_grip_space( source : XRInputSource, ) -> @core.JsValue {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn XRInputSource::target_ray_space( self : XRInputSource, ) -> XRSpace {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_xr_hand_values(hand : XRHand) -> @core.JsValue {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn XRJointSpace::joint_name(self : XRJointSpace) -> String {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn XRInputSourceEvent::input_source( self : XRInputSourceEvent, ) -> XRInputSource {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn XRInputSourceEvent::frame( self : XRInputSourceEvent, ) -> XRFrame {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn XRInputSourceEvent::type_( self : XRInputSourceEvent, ) -> String {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_xr_change_event_added( event : XRInputSourcesChangeEvent, ) -> @core.JsValue {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_xr_change_event_removed( event : XRInputSourcesChangeEvent, ) -> @core.JsValue {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn XRWebGLLayer::new( session : XRSession, gl : WebGL2RenderingContext, antialias : @core.JsValue, alpha : Bool, depth : @core.JsValue, stencil : @core.JsValue, framebuffer_scale_factor : Double, ) -> XRWebGLLayer {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn XRWebGLLayer::framebuffer_width( self : XRWebGLLayer, ) -> Int32 {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn XRWebGLLayer::framebuffer_height( self : XRWebGLLayer, ) -> Int32 {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_xr_webgl_layer_framebuffer( layer : XRWebGLLayer, ) -> @core.JsValue {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn XRWebGLLayer::keeps_depth_values( self : XRWebGLLayer, ) -> Bool {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn XRWebGLLayer::has_fixed_foveation( self : XRWebGLLayer, ) -> Bool {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn XRWebGLLayer::set_fixed_foveation( self : XRWebGLLayer, value : Double, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn XRWebGLLayer::get_viewport( self : XRWebGLLayer, view : XRView, ) -> XRViewport {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn XRProjectionLayer::texture_width( self : XRProjectionLayer, ) -> Int32 {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn XRProjectionLayer::texture_height( self : XRProjectionLayer, ) -> Int32 {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn XRProjectionLayer::keeps_depth_values( self : XRProjectionLayer, ) -> Bool {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn XRProjectionLayer::set_fixed_foveation( self : XRProjectionLayer, value : Double, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn xr_webgl_binding_supported() -> Bool {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn xr_webgl_binding_supports_layers() -> Bool {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn XRWebGLBinding::new( session : XRSession, gl : WebGL2RenderingContext, ) -> XRWebGLBinding {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_xr_binding_create_projection_layer( binding : XRWebGLBinding, color_format : Int32, depth_format : @core.JsValue, scale_factor : Double, ) -> XRProjectionLayer {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn XRWebGLBinding::get_view_sub_image( self : XRWebGLBinding, layer : XRProjectionLayer, view : XRView, ) -> XRWebGLSubImage {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_xr_binding_get_depth_information( binding : XRWebGLBinding, view : XRView, ) -> @core.JsValue {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_xr_binding_get_camera_image( binding : XRWebGLBinding, camera : XRCamera, ) -> @core.JsValue {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn XRWebGLSubImage::viewport( self : XRWebGLSubImage, ) -> XRViewport {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_xr_sub_image_color_texture( image : XRWebGLSubImage, ) -> @core.JsValue {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_xr_sub_image_depth_stencil_texture( image : XRWebGLSubImage, ) -> @core.JsValue {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn XRWebGLDepthInformation::is_valid( self : XRWebGLDepthInformation, ) -> Bool {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_xr_depth_information_texture( depth : XRWebGLDepthInformation, ) -> @core.JsValue {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn XRWebGLDepthInformation::depth_near( self : XRWebGLDepthInformation, ) -> Double {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn XRWebGLDepthInformation::depth_far( self : XRWebGLDepthInformation, ) -> Double {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
pub fn xr_compatible_attribute(attributes : @core.JsValue) -> Bool {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn ffi_gl_make_xr_compatible( gl : WebGL2RenderingContext, on_done : () -> Unit, ) -> Unit {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn webxr_layers_with_eyes(mask : Double) -> Double {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn webxr_layers_left(mask : Double) -> Double {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn webxr_layers_right(mask : Double) -> Double {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}

///|
#cfg(target = "native")
fn webxr_math_atan(x : Double) -> Double {
  abort("three: WebGL backend is not available on the native target; use WebGPURenderer")
}
