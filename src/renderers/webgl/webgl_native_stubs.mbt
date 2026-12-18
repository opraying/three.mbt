// Native-target stubs for the WebGL backend externs.
//
// The WebGL renderer itself is JS-only: on the native target the
// WebGPURenderer (over @gpu) is the renderer. These aborting twins
// exist so shared, target-neutral code that names WebGL types
// still compiles natively; calling any of them on native is a bug.
// Utility externs with real native semantics live beside their JS
// declarations instead (js_collections, webgl_helpers, gl_types).

///|
#cfg(target="native")
pub fn create_element_ns(_name : String) -> @core.JsValue {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn offscreen_canvas_2d_supported() -> Bool {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn new_offscreen_canvas(
  _width : Int32,
  _height : Int32,
) -> HTMLCanvasElement {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn HTMLCanvasElement::width(_self : HTMLCanvasElement) -> Int32 {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn HTMLCanvasElement::height(_self : HTMLCanvasElement) -> Int32 {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn HTMLCanvasElement::set_width(
  _self : HTMLCanvasElement,
  _value : Int32,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn HTMLCanvasElement::set_height(
  _self : HTMLCanvasElement,
  _value : Int32,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn HTMLCanvasElement::set_style_width(
  _self : HTMLCanvasElement,
  _value : String,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn HTMLCanvasElement::set_style_height(
  _self : HTMLCanvasElement,
  _value : String,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn HTMLCanvasElement::has_set_attribute(_self : HTMLCanvasElement) -> Bool {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn HTMLCanvasElement::set_attribute(
  _self : HTMLCanvasElement,
  _name : String,
  _value : String,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn HTMLCanvasElement::add_event_listener(
  _self : HTMLCanvasElement,
  _type_ : String,
  _listener : (@core.JsValue) -> Unit,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn HTMLCanvasElement::remove_event_listener(
  _self : HTMLCanvasElement,
  _type_ : String,
  _listener : (@core.JsValue) -> Unit,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_canvas_get_context(
  _canvas : HTMLCanvasElement,
  _name : String,
  _attributes : @core.JsValue,
) -> @core.JsValue {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn CanvasRenderingContext2D::draw_image(
  _self : CanvasRenderingContext2D,
  _image : @core.JsValue,
  _dx : Double,
  _dy : Double,
  _width : Double,
  _height : Double,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn set_timeout(_callback : () -> Unit, _delay : Double) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_navigator_user_agent() -> @core.JsValue {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn dom_event_prevent_default(_event : @core.JsValue) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn is_html_image_element(_value : @core.JsValue) -> Bool {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn is_html_canvas_element(_value : @core.JsValue) -> Bool {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn is_image_bitmap(_value : @core.JsValue) -> Bool {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn is_video_frame(_value : @core.JsValue) -> Bool {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn is_webgl1_context(_value : @core.JsValue) -> Bool {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn js_has_key(_value : @core.JsValue, _key : String) -> Bool {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn three_devtools_observe(_detail : @core.JsValue) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::active_texture(
  _self : WebGL2RenderingContext,
  _texture : Int32,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::attach_shader(
  _self : WebGL2RenderingContext,
  _program : GLProgram,
  _shader : GLShader,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::bind_attrib_location(
  _self : WebGL2RenderingContext,
  _program : GLProgram,
  _index : Int32,
  _name : String,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_gl_bind_buffer(
  _gl : WebGL2RenderingContext,
  _target : Int32,
  _buffer : @core.JsValue,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_gl_bind_buffer_base(
  _gl : WebGL2RenderingContext,
  _target : Int32,
  _index : Int32,
  _buffer : @core.JsValue,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_gl_bind_framebuffer(
  _gl : WebGL2RenderingContext,
  _target : Int32,
  _framebuffer : @core.JsValue,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_gl_bind_renderbuffer(
  _gl : WebGL2RenderingContext,
  _target : Int32,
  _renderbuffer : @core.JsValue,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_gl_bind_texture(
  _gl : WebGL2RenderingContext,
  _target : Int32,
  _texture : @core.JsValue,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_gl_bind_vertex_array(
  _gl : WebGL2RenderingContext,
  _array : @core.JsValue,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::blend_color(
  _self : WebGL2RenderingContext,
  _red : Double,
  _green : Double,
  _blue : Double,
  _alpha : Double,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::blend_equation(
  _self : WebGL2RenderingContext,
  _mode : Int32,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::blend_equation_separate(
  _self : WebGL2RenderingContext,
  _mode_rgb : Int32,
  _mode_alpha : Int32,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::blend_func(
  _self : WebGL2RenderingContext,
  _sfactor : Int32,
  _dfactor : Int32,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::blend_func_separate(
  _self : WebGL2RenderingContext,
  _src_rgb : Int32,
  _dst_rgb : Int32,
  _src_alpha : Int32,
  _dst_alpha : Int32,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::blit_framebuffer(
  _self : WebGL2RenderingContext,
  _src_x0 : Int32,
  _src_y0 : Int32,
  _src_x1 : Int32,
  _src_y1 : Int32,
  _dst_x0 : Int32,
  _dst_y0 : Int32,
  _dst_x1 : Int32,
  _dst_y1 : Int32,
  _mask : Int32,
  _filter : Int32,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_gl_buffer_data(
  _gl : WebGL2RenderingContext,
  _target : Int32,
  _data : @core.JsValue,
  _usage : Int32,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::buffer_data_size(
  _self : WebGL2RenderingContext,
  _target : Int32,
  _size : Int32,
  _usage : Int32,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_gl_buffer_sub_data(
  _gl : WebGL2RenderingContext,
  _target : Int32,
  _dst_byte_offset : Int32,
  _src_data : @core.JsValue,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_gl_buffer_sub_data_range(
  _gl : WebGL2RenderingContext,
  _target : Int32,
  _dst_byte_offset : Int32,
  _src_data : @core.JsValue,
  _src_offset : Int32,
  _length : Int32,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::clear(
  _self : WebGL2RenderingContext,
  _mask : Int32,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_gl_clear_bufferiv(
  _gl : WebGL2RenderingContext,
  _buffer : Int32,
  _drawbuffer : Int32,
  _values : @core.JsValue,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_gl_clear_bufferuiv(
  _gl : WebGL2RenderingContext,
  _buffer : Int32,
  _drawbuffer : Int32,
  _values : @core.JsValue,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::clear_color(
  _self : WebGL2RenderingContext,
  _red : Double,
  _green : Double,
  _blue : Double,
  _alpha : Double,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::clear_depth(
  _self : WebGL2RenderingContext,
  _depth : Double,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::clear_stencil(
  _self : WebGL2RenderingContext,
  _s : Int32,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::client_wait_sync(
  _self : WebGL2RenderingContext,
  _sync : GLSync,
  _flags : Int32,
  _timeout : Double,
) -> Int32 {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::color_mask(
  _self : WebGL2RenderingContext,
  _red : Bool,
  _green : Bool,
  _blue : Bool,
  _alpha : Bool,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::compile_shader(
  _self : WebGL2RenderingContext,
  _shader : GLShader,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_gl_compressed_tex_image2d(
  _gl : WebGL2RenderingContext,
  _target : Int32,
  _level : Int32,
  _internalformat : Int32,
  _width : Int32,
  _height : Int32,
  _border : Int32,
  _data : @core.JsValue,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_gl_compressed_tex_image3d(
  _gl : WebGL2RenderingContext,
  _target : Int32,
  _level : Int32,
  _internalformat : Int32,
  _width : Int32,
  _height : Int32,
  _depth : Int32,
  _border : Int32,
  _data : @core.JsValue,
  _src_offset : Int32,
  _src_length_override : Int32,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_gl_compressed_tex_sub_image2d(
  _gl : WebGL2RenderingContext,
  _target : Int32,
  _level : Int32,
  _xoffset : Int32,
  _yoffset : Int32,
  _width : Int32,
  _height : Int32,
  _format : Int32,
  _data : @core.JsValue,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_gl_compressed_tex_sub_image3d(
  _gl : WebGL2RenderingContext,
  _target : Int32,
  _level : Int32,
  _xoffset : Int32,
  _yoffset : Int32,
  _zoffset : Int32,
  _width : Int32,
  _height : Int32,
  _depth : Int32,
  _format : Int32,
  _data : @core.JsValue,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::copy_tex_sub_image2d(
  _self : WebGL2RenderingContext,
  _target : Int32,
  _level : Int32,
  _xoffset : Int32,
  _yoffset : Int32,
  _x : Int32,
  _y : Int32,
  _width : Int32,
  _height : Int32,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::copy_tex_sub_image3d(
  _self : WebGL2RenderingContext,
  _target : Int32,
  _level : Int32,
  _xoffset : Int32,
  _yoffset : Int32,
  _zoffset : Int32,
  _x : Int32,
  _y : Int32,
  _width : Int32,
  _height : Int32,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::create_buffer(
  _self : WebGL2RenderingContext,
) -> GLBuffer {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::create_framebuffer(
  _self : WebGL2RenderingContext,
) -> GLFramebuffer {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::create_program(
  _self : WebGL2RenderingContext,
) -> GLProgram {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::create_query(
  _self : WebGL2RenderingContext,
) -> GLQuery {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::create_renderbuffer(
  _self : WebGL2RenderingContext,
) -> GLRenderbuffer {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::create_shader(
  _self : WebGL2RenderingContext,
  _type_ : Int32,
) -> GLShader {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::create_texture(
  _self : WebGL2RenderingContext,
) -> GLTexture {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::create_vertex_array(
  _self : WebGL2RenderingContext,
) -> GLVertexArrayObject {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::cull_face(
  _self : WebGL2RenderingContext,
  _mode : Int32,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::delete_buffer(
  _self : WebGL2RenderingContext,
  _buffer : GLBuffer,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::delete_framebuffer(
  _self : WebGL2RenderingContext,
  _framebuffer : GLFramebuffer,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::delete_program(
  _self : WebGL2RenderingContext,
  _program : GLProgram,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::delete_query(
  _self : WebGL2RenderingContext,
  _query : GLQuery,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::delete_renderbuffer(
  _self : WebGL2RenderingContext,
  _renderbuffer : GLRenderbuffer,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::delete_shader(
  _self : WebGL2RenderingContext,
  _shader : GLShader,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::delete_sync(
  _self : WebGL2RenderingContext,
  _sync : GLSync,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::delete_texture(
  _self : WebGL2RenderingContext,
  _texture : GLTexture,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::delete_vertex_array(
  _self : WebGL2RenderingContext,
  _array : GLVertexArrayObject,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::depth_func(
  _self : WebGL2RenderingContext,
  _func : Int32,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::depth_mask(
  _self : WebGL2RenderingContext,
  _flag : Bool,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::detach_shader(
  _self : WebGL2RenderingContext,
  _program : GLProgram,
  _shader : GLShader,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::disable(
  _self : WebGL2RenderingContext,
  _cap : Int32,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::disable_vertex_attrib_array(
  _self : WebGL2RenderingContext,
  _index : Int32,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::draw_arrays(
  _self : WebGL2RenderingContext,
  _mode : Int32,
  _first : Int32,
  _count : Int32,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::draw_arrays_instanced(
  _self : WebGL2RenderingContext,
  _mode : Int32,
  _first : Int32,
  _count : Int32,
  _instance_count : Int32,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_gl_draw_buffers(
  _gl : WebGL2RenderingContext,
  _buffers : FixedArray[Int32],
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::draw_elements(
  _self : WebGL2RenderingContext,
  _mode : Int32,
  _count : Int32,
  _type_ : Int32,
  _offset : Int32,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::draw_elements_instanced(
  _self : WebGL2RenderingContext,
  _mode : Int32,
  _count : Int32,
  _type_ : Int32,
  _offset : Int32,
  _instance_count : Int32,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::enable(
  _self : WebGL2RenderingContext,
  _cap : Int32,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::enable_vertex_attrib_array(
  _self : WebGL2RenderingContext,
  _index : Int32,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::begin_query(
  _self : WebGL2RenderingContext,
  _target : Int32,
  _query : GLQuery,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::end_query(
  _self : WebGL2RenderingContext,
  _target : Int32,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::fence_sync(
  _self : WebGL2RenderingContext,
  _condition : Int32,
  _flags : Int32,
) -> GLSync {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::finish(_self : WebGL2RenderingContext) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::flush(_self : WebGL2RenderingContext) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_gl_framebuffer_renderbuffer(
  _gl : WebGL2RenderingContext,
  _target : Int32,
  _attachment : Int32,
  _renderbuffertarget : Int32,
  _renderbuffer : @core.JsValue,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_gl_framebuffer_texture2d(
  _gl : WebGL2RenderingContext,
  _target : Int32,
  _attachment : Int32,
  _textarget : Int32,
  _texture : @core.JsValue,
  _level : Int32,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_gl_framebuffer_texture_layer(
  _gl : WebGL2RenderingContext,
  _target : Int32,
  _attachment : Int32,
  _texture : @core.JsValue,
  _level : Int32,
  _layer : Int32,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::front_face(
  _self : WebGL2RenderingContext,
  _mode : Int32,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::generate_mipmap(
  _self : WebGL2RenderingContext,
  _target : Int32,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::get_active_attrib(
  _self : WebGL2RenderingContext,
  _program : GLProgram,
  _index : Int32,
) -> GLActiveInfo {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::get_active_uniform(
  _self : WebGL2RenderingContext,
  _program : GLProgram,
  _index : Int32,
) -> GLActiveInfo {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::get_attrib_location(
  _self : WebGL2RenderingContext,
  _program : GLProgram,
  _name : String,
) -> Int32 {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_gl_get_buffer_sub_data(
  _gl : WebGL2RenderingContext,
  _target : Int32,
  _src_byte_offset : Int32,
  _dst_buffer : @core.JsValue,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::get_context_attributes(
  _self : WebGL2RenderingContext,
) -> @core.JsValue {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::get_error(
  _self : WebGL2RenderingContext,
) -> Int32 {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_gl_get_extension(
  _gl : WebGL2RenderingContext,
  _name : String,
) -> @core.JsValue {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::get_parameter(
  _self : WebGL2RenderingContext,
  _pname : Int32,
) -> @core.JsValue {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_gl_get_program_info_log(
  _gl : WebGL2RenderingContext,
  _program : GLProgram,
) -> @core.JsValue {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::get_program_parameter(
  _self : WebGL2RenderingContext,
  _program : GLProgram,
  _pname : Int32,
) -> @core.JsValue {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::get_query_parameter(
  _self : WebGL2RenderingContext,
  _query : GLQuery,
  _pname : Int32,
) -> @core.JsValue {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_gl_get_shader_info_log(
  _gl : WebGL2RenderingContext,
  _shader : GLShader,
) -> @core.JsValue {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::get_shader_parameter(
  _self : WebGL2RenderingContext,
  _shader : GLShader,
  _pname : Int32,
) -> @core.JsValue {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::get_shader_precision_format(
  _self : WebGL2RenderingContext,
  _shadertype : Int32,
  _precisiontype : Int32,
) -> GLShaderPrecisionFormat {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_gl_get_shader_source(
  _gl : WebGL2RenderingContext,
  _shader : GLShader,
) -> @core.JsValue {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::get_uniform_block_index(
  _self : WebGL2RenderingContext,
  _program : GLProgram,
  _uniform_block_name : String,
) -> Int32 {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_gl_get_uniform_location(
  _gl : WebGL2RenderingContext,
  _program : GLProgram,
  _name : String,
) -> @core.JsValue {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_gl_invalidate_framebuffer(
  _gl : WebGL2RenderingContext,
  _target : Int32,
  _attachments : FixedArray[Int32],
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::line_width(
  _self : WebGL2RenderingContext,
  _width : Double,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::link_program(
  _self : WebGL2RenderingContext,
  _program : GLProgram,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::pixel_storei(
  _self : WebGL2RenderingContext,
  _pname : Int32,
  _param : Int32,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::pixel_storei_bool(
  _self : WebGL2RenderingContext,
  _pname : Int32,
  _param : Bool,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::polygon_offset(
  _self : WebGL2RenderingContext,
  _factor : Double,
  _units : Double,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::read_buffer(
  _self : WebGL2RenderingContext,
  _src : Int32,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_gl_read_pixels(
  _gl : WebGL2RenderingContext,
  _x : Int32,
  _y : Int32,
  _width : Int32,
  _height : Int32,
  _format : Int32,
  _type_ : Int32,
  _pixels : @core.JsValue,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::read_pixels_offset(
  _self : WebGL2RenderingContext,
  _x : Int32,
  _y : Int32,
  _width : Int32,
  _height : Int32,
  _format : Int32,
  _type_ : Int32,
  _offset : Int32,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::renderbuffer_storage(
  _self : WebGL2RenderingContext,
  _target : Int32,
  _internalformat : Int32,
  _width : Int32,
  _height : Int32,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::renderbuffer_storage_multisample(
  _self : WebGL2RenderingContext,
  _target : Int32,
  _samples : Int32,
  _internalformat : Int32,
  _width : Int32,
  _height : Int32,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::scissor(
  _self : WebGL2RenderingContext,
  _x : Double,
  _y : Double,
  _width : Double,
  _height : Double,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::shader_source(
  _self : WebGL2RenderingContext,
  _shader : GLShader,
  _source : String,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::stencil_func(
  _self : WebGL2RenderingContext,
  _func : Int32,
  _ref_ : Int32,
  _mask : Int32,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::stencil_mask(
  _self : WebGL2RenderingContext,
  _mask : Int32,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::stencil_op(
  _self : WebGL2RenderingContext,
  _fail : Int32,
  _zfail : Int32,
  _zpass : Int32,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::tex_element_image2d(
  _self : WebGL2RenderingContext,
  _target : Int32,
  _internalformat : Int32,
  _element : @core.JsValue,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::tex_element_image2d_full(
  _self : WebGL2RenderingContext,
  _target : Int32,
  _level : Int32,
  _internalformat : Int32,
  _format : Int32,
  _type_ : Int32,
  _element : @core.JsValue,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_gl_tex_image2d(
  _gl : WebGL2RenderingContext,
  _target : Int32,
  _level : Int32,
  _internalformat : Int32,
  _width : Int32,
  _height : Int32,
  _border : Int32,
  _format : Int32,
  _type_ : Int32,
  _pixels : @core.JsValue,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::tex_image2d_source(
  _self : WebGL2RenderingContext,
  _target : Int32,
  _level : Int32,
  _internalformat : Int32,
  _format : Int32,
  _type_ : Int32,
  _source : @core.JsValue,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_gl_tex_image3d(
  _gl : WebGL2RenderingContext,
  _target : Int32,
  _level : Int32,
  _internalformat : Int32,
  _width : Int32,
  _height : Int32,
  _depth : Int32,
  _border : Int32,
  _format : Int32,
  _type_ : Int32,
  _pixels : @core.JsValue,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::tex_parameterf(
  _self : WebGL2RenderingContext,
  _target : Int32,
  _pname : Int32,
  _param : Double,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::tex_parameteri(
  _self : WebGL2RenderingContext,
  _target : Int32,
  _pname : Int32,
  _param : Int32,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::tex_storage2d(
  _self : WebGL2RenderingContext,
  _target : Int32,
  _levels : Int32,
  _internalformat : Int32,
  _width : Int32,
  _height : Int32,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::tex_storage3d(
  _self : WebGL2RenderingContext,
  _target : Int32,
  _levels : Int32,
  _internalformat : Int32,
  _width : Int32,
  _height : Int32,
  _depth : Int32,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_gl_tex_sub_image2d(
  _gl : WebGL2RenderingContext,
  _target : Int32,
  _level : Int32,
  _xoffset : Int32,
  _yoffset : Int32,
  _width : Int32,
  _height : Int32,
  _format : Int32,
  _type_ : Int32,
  _pixels : @core.JsValue,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::tex_sub_image2d_source(
  _self : WebGL2RenderingContext,
  _target : Int32,
  _level : Int32,
  _xoffset : Int32,
  _yoffset : Int32,
  _format : Int32,
  _type_ : Int32,
  _source : @core.JsValue,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_gl_tex_sub_image3d(
  _gl : WebGL2RenderingContext,
  _target : Int32,
  _level : Int32,
  _xoffset : Int32,
  _yoffset : Int32,
  _zoffset : Int32,
  _width : Int32,
  _height : Int32,
  _depth : Int32,
  _format : Int32,
  _type_ : Int32,
  _pixels : @core.JsValue,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::uniform1f(
  _self : WebGL2RenderingContext,
  _location : GLUniformLocation,
  _x : Double,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::uniform1i(
  _self : WebGL2RenderingContext,
  _location : GLUniformLocation,
  _x : Int32,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::uniform1ui(
  _self : WebGL2RenderingContext,
  _location : GLUniformLocation,
  _x : Double,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_gl_uniform1fv(
  _gl : WebGL2RenderingContext,
  _location : GLUniformLocation,
  _data : @core.JsValue,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_gl_uniform1iv(
  _gl : WebGL2RenderingContext,
  _location : GLUniformLocation,
  _data : @core.JsValue,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_gl_uniform1uiv(
  _gl : WebGL2RenderingContext,
  _location : GLUniformLocation,
  _data : @core.JsValue,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_gl_vertex_attrib1fv(
  _gl : WebGL2RenderingContext,
  _index : Int32,
  _values : @core.JsValue,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::uniform2f(
  _self : WebGL2RenderingContext,
  _location : GLUniformLocation,
  _x : Double,
  _y : Double,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::uniform2i(
  _self : WebGL2RenderingContext,
  _location : GLUniformLocation,
  _x : Int32,
  _y : Int32,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::uniform2ui(
  _self : WebGL2RenderingContext,
  _location : GLUniformLocation,
  _x : Double,
  _y : Double,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_gl_uniform2fv(
  _gl : WebGL2RenderingContext,
  _location : GLUniformLocation,
  _data : @core.JsValue,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_gl_uniform2iv(
  _gl : WebGL2RenderingContext,
  _location : GLUniformLocation,
  _data : @core.JsValue,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_gl_uniform2uiv(
  _gl : WebGL2RenderingContext,
  _location : GLUniformLocation,
  _data : @core.JsValue,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_gl_vertex_attrib2fv(
  _gl : WebGL2RenderingContext,
  _index : Int32,
  _values : @core.JsValue,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::uniform3f(
  _self : WebGL2RenderingContext,
  _location : GLUniformLocation,
  _x : Double,
  _y : Double,
  _z : Double,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::uniform3i(
  _self : WebGL2RenderingContext,
  _location : GLUniformLocation,
  _x : Int32,
  _y : Int32,
  _z : Int32,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::uniform3ui(
  _self : WebGL2RenderingContext,
  _location : GLUniformLocation,
  _x : Double,
  _y : Double,
  _z : Double,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_gl_uniform3fv(
  _gl : WebGL2RenderingContext,
  _location : GLUniformLocation,
  _data : @core.JsValue,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_gl_uniform3iv(
  _gl : WebGL2RenderingContext,
  _location : GLUniformLocation,
  _data : @core.JsValue,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_gl_uniform3uiv(
  _gl : WebGL2RenderingContext,
  _location : GLUniformLocation,
  _data : @core.JsValue,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_gl_vertex_attrib3fv(
  _gl : WebGL2RenderingContext,
  _index : Int32,
  _values : @core.JsValue,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::uniform4f(
  _self : WebGL2RenderingContext,
  _location : GLUniformLocation,
  _x : Double,
  _y : Double,
  _z : Double,
  _w : Double,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::uniform4i(
  _self : WebGL2RenderingContext,
  _location : GLUniformLocation,
  _x : Int32,
  _y : Int32,
  _z : Int32,
  _w : Int32,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::uniform4ui(
  _self : WebGL2RenderingContext,
  _location : GLUniformLocation,
  _x : Double,
  _y : Double,
  _z : Double,
  _w : Double,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_gl_uniform4fv(
  _gl : WebGL2RenderingContext,
  _location : GLUniformLocation,
  _data : @core.JsValue,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_gl_uniform4iv(
  _gl : WebGL2RenderingContext,
  _location : GLUniformLocation,
  _data : @core.JsValue,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_gl_uniform4uiv(
  _gl : WebGL2RenderingContext,
  _location : GLUniformLocation,
  _data : @core.JsValue,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_gl_vertex_attrib4fv(
  _gl : WebGL2RenderingContext,
  _index : Int32,
  _values : @core.JsValue,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::uniform_block_binding(
  _self : WebGL2RenderingContext,
  _program : GLProgram,
  _uniform_block_index : Int32,
  _uniform_block_binding : Int32,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_gl_uniform_matrix2fv(
  _gl : WebGL2RenderingContext,
  _location : GLUniformLocation,
  _transpose : Bool,
  _data : @core.JsValue,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_gl_uniform_matrix3fv(
  _gl : WebGL2RenderingContext,
  _location : GLUniformLocation,
  _transpose : Bool,
  _data : @core.JsValue,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_gl_uniform_matrix4fv(
  _gl : WebGL2RenderingContext,
  _location : GLUniformLocation,
  _transpose : Bool,
  _data : @core.JsValue,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_gl_use_program(
  _gl : WebGL2RenderingContext,
  _program : @core.JsValue,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::vertex_attrib_divisor(
  _self : WebGL2RenderingContext,
  _index : Int32,
  _divisor : Int32,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::vertex_attrib_i_pointer(
  _self : WebGL2RenderingContext,
  _index : Int32,
  _size : Int32,
  _type_ : Int32,
  _stride : Int32,
  _offset : Int32,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::vertex_attrib_pointer(
  _self : WebGL2RenderingContext,
  _index : Int32,
  _size : Int32,
  _type_ : Int32,
  _normalized : Bool,
  _stride : Int32,
  _offset : Int32,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::viewport(
  _self : WebGL2RenderingContext,
  _x : Double,
  _y : Double,
  _width : Double,
  _height : Double,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::begin_transform_feedback(
  _self : WebGL2RenderingContext,
  _primitive_mode : Int32,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::clear_bufferfi(
  _self : WebGL2RenderingContext,
  _buffer : Int32,
  _drawbuffer : Int32,
  _depth : Double,
  _stencil : Int32,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_gl_clear_bufferfv(
  _gl : WebGL2RenderingContext,
  _buffer : Int32,
  _drawbuffer : Int32,
  _values : @core.JsValue,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::end_transform_feedback(
  _self : WebGL2RenderingContext,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::get_supported_extensions(
  _self : WebGL2RenderingContext,
) -> @core.JsValue {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::transform_feedback_varyings(
  _self : WebGL2RenderingContext,
  _program : GLProgram,
  _varyings : @core.JsValue,
  _buffer_mode : Int32,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_ext_multi_draw_arrays_webgl(
  _extension : GLExtension,
  _mode : Int32,
  _firsts : @core.JsValue,
  _firsts_offset : Int32,
  _counts : @core.JsValue,
  _counts_offset : Int32,
  _drawcount : Int32,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_ext_multi_draw_elements_webgl(
  _extension : GLExtension,
  _mode : Int32,
  _counts : @core.JsValue,
  _counts_offset : Int32,
  _type_ : Int32,
  _offsets : @core.JsValue,
  _offsets_offset : Int32,
  _drawcount : Int32,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_ext_multi_draw_arrays_instanced_webgl(
  _extension : GLExtension,
  _mode : Int32,
  _firsts : @core.JsValue,
  _firsts_offset : Int32,
  _counts : @core.JsValue,
  _counts_offset : Int32,
  _instance_counts : @core.JsValue,
  _instance_counts_offset : Int32,
  _drawcount : Int32,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_ext_multi_draw_elements_instanced_webgl(
  _extension : GLExtension,
  _mode : Int32,
  _counts : @core.JsValue,
  _counts_offset : Int32,
  _type_ : Int32,
  _offsets : @core.JsValue,
  _offsets_offset : Int32,
  _instance_counts : @core.JsValue,
  _instance_counts_offset : Int32,
  _drawcount : Int32,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn GLExtension::lose_context(_self : GLExtension) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn GLExtension::restore_context(_self : GLExtension) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn GLExtension::clip_control_ext(
  _self : GLExtension,
  _origin : Int32,
  _depth : Int32,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_ext_framebuffer_texture2d_multisample_ext(
  _extension : GLExtension,
  _target : Int32,
  _attachment : Int32,
  _textarget : Int32,
  _texture : @core.JsValue,
  _level : Int32,
  _samples : Int32,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn GLExtension::renderbuffer_storage_multisample_ext(
  _self : GLExtension,
  _target : Int32,
  _samples : Int32,
  _internalformat : Int32,
  _width : Int32,
  _height : Int32,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn GLExtension::get_translated_shader_source(
  _self : GLExtension,
  _shader : GLShader,
) -> String {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_ext_framebuffer_texture_multisample_multiview_ovr(
  _extension : GLExtension,
  _target : Int32,
  _attachment : Int32,
  _texture : @core.JsValue,
  _level : Int32,
  _samples : Int32,
  _base_view_index : Int32,
  _num_views : Int32,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::canvas(
  _self : WebGL2RenderingContext,
) -> HTMLCanvasElement {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::set_drawing_buffer_color_space(
  _self : WebGL2RenderingContext,
  _value : String,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::set_unpack_color_space(
  _self : WebGL2RenderingContext,
  _value : String,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::has_tex_element_image2d(
  _self : WebGL2RenderingContext,
) -> Bool {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn WebGL2RenderingContext::tex_element_image2d_length(
  _self : WebGL2RenderingContext,
) -> Int32 {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_gl_get_constant(
  _gl : WebGL2RenderingContext,
  _name : String,
) -> @core.JsValue {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn GLActiveInfo::name(_self : GLActiveInfo) -> String {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn GLActiveInfo::size(_self : GLActiveInfo) -> Int32 {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn GLActiveInfo::type_(_self : GLActiveInfo) -> Int32 {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn GLShaderPrecisionFormat::precision(
  _self : GLShaderPrecisionFormat,
) -> Int32 {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn GLShaderPrecisionFormat::range_min(
  _self : GLShaderPrecisionFormat,
) -> Int32 {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn GLShaderPrecisionFormat::range_max(
  _self : GLShaderPrecisionFormat,
) -> Int32 {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn GLExtension::constant(_self : GLExtension, _name : String) -> Int32 {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn js_number_to_int(_value : @core.JsValue) -> Int32 {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn js_to_double(_value : @core.JsValue) -> Double {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn js_truthy(_value : @core.JsValue) -> Bool {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn js_to_string(_value : @core.JsValue) -> String {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_array_like_to_doubles(_value : @core.JsValue) -> FixedArray[Double] {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn pmrem_generator_sqrt2() -> Double {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn pmrem_generator_pi() -> Double {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn pmrem_generator_dom_face_width(_image : @core.JsValue) -> Double {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn webgl_environments_dom_has_height(_image : @core.JsValue) -> Bool {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn webgl_environments_dom_has_index(_image : @core.JsValue, _i : Int32) -> Bool {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn webgl_program_handle_source(_string : String, _error_line : Int32) -> String {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn webgl_program_error_line(_errors : String) -> Int32 {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn webgl_program_to_fixed4(_x : Double) -> String {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn webgl_program_trim(_s : String) -> String {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn webgl_program_is_array_index(_key : String) -> Bool {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn webgl_program_replace_light_nums_js(
  _string : String,
  _nums : FixedArray[Int32],
) -> String {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn webgl_program_replace_clipping_plane_nums_js(
  _string : String,
  _num_clipping_planes : Int32,
  _union_clipping_planes : Int32,
) -> String {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn webgl_program_resolve_includes_js(
  _string : String,
  _lookup : (String) -> String,
) -> String {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn webgl_program_unroll_loops(_string : String) -> String {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn renderer_number_to_string(_x : Double) -> String {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn renderer_to_int32(_x : Double) -> Int32 {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn renderer_math_log(_x : Double) -> Double {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn renderer_math_pow(_x : Double, _y : Double) -> Double {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn renderer_math_ln2() -> Double {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn renderer_js_bool(_value : @core.JsValue, _key : String) -> Bool {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn webgl_shadow_map_has_non_default_layers(_mask : Double) -> Bool {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn webgl_state_parse_version(_gl_version : String) -> Double {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn textures_ffi_delete_framebuffer(
  _gl : WebGL2RenderingContext,
  _framebuffer : @core.JsValue,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn textures_ffi_delete_renderbuffer(
  _gl : WebGL2RenderingContext,
  _renderbuffer : @core.JsValue,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn textures_ffi_delete_texture(
  _gl : WebGL2RenderingContext,
  _texture : @core.JsValue,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn textures_layer_data(
  _data : @core.JsValue,
  _layer_byte_length : Double,
  _layer_index : Int32,
) -> @core.JsValue {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn textures_image_incomplete(_image : @core.JsValue) -> Bool {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn textures_natural_width(_image : @core.JsValue) -> Double {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn textures_natural_height(_image : @core.JsValue) -> Double {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn textures_display_width(_image : @core.JsValue) -> Double {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn textures_display_height(_image : @core.JsValue) -> Double {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn textures_js_width(_image : @core.JsValue) -> Double {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn textures_js_height(_image : @core.JsValue) -> Double {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn textures_canvas_has_attribute(
  _canvas : HTMLCanvasElement,
  _name : String,
) -> Bool {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn textures_parent_is(
  _image : @core.JsValue,
  _canvas : HTMLCanvasElement,
) -> Bool {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn textures_append_child(
  _canvas : HTMLCanvasElement,
  _image : @core.JsValue,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn textures_set_onpaint(
  _canvas : HTMLCanvasElement,
  _callback : (@core.JsValue) -> Unit,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn textures_request_paint(_canvas : HTMLCanvasElement) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn textures_changed_includes(
  _event : @core.JsValue,
  _image : @core.JsValue,
) -> Bool {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn textures_math_log2(_x : Double) -> Double {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn textures_math_floor(_x : Double) -> Double {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn textures_math_ceil(_x : Double) -> Double {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn textures_js_array_items(_value : @core.JsValue) -> FixedArray[@core.JsValue] {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn webgl_uniforms_call(
  _gl : WebGL2RenderingContext,
  _fn_name : String,
  _addr : GLUniformLocation,
  _args : FixedArray[@core.JsValue],
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn webgl_uniforms_parse_int(_s : String) -> Int32 {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_xr_array(_value : @core.JsValue) -> FixedArray[@core.JsValue] {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_xr_numbers(_value : @core.JsValue) -> FixedArray[Double] {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn xr_truthy(_value : @core.JsValue) -> Bool {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn xr_property_key(_value : @core.JsValue) -> String {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn XRSession::add_event_listener(
  _self : XRSession,
  _type_ : String,
  _listener : (@core.JsValue) -> Unit,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn XRSession::remove_event_listener(
  _self : XRSession,
  _type_ : String,
  _listener : (@core.JsValue) -> Unit,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn XRSession::update_render_state_base_layer(
  _self : XRSession,
  _layer : XRWebGLLayer,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn XRSession::update_render_state_layers(
  _self : XRSession,
  _layers : FixedArray[XRProjectionLayer],
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn XRSession::update_render_state_depth(
  _self : XRSession,
  _depth_near : Double,
  _depth_far : Double,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_xr_session_request_reference_space(
  _session : XRSession,
  _type_ : String,
  _on_done : (XRReferenceSpace) -> Unit,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn XRSession::environment_blend_mode(_self : XRSession) -> String {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_xr_session_enabled_features(_session : XRSession) -> @core.JsValue {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn XRSession::depth_usage_is(_self : XRSession, _value : String) -> Bool {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn XRSession::render_state(_self : XRSession) -> XRRenderState {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn XRSession::visibility_state(_self : XRSession) -> String {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn XRRenderState::depth_near(_self : XRRenderState) -> Double {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn XRRenderState::depth_far(_self : XRRenderState) -> Double {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_xr_frame_get_viewer_pose(
  _frame : XRFrame,
  _space : @core.JsValue,
) -> @core.JsValue {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn XRFrame::session(_self : XRFrame) -> XRSession {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_xr_frame_get_pose(
  _frame : XRFrame,
  _space : XRSpace,
  _base : @core.JsValue,
) -> @core.JsValue {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_xr_frame_get_joint_pose(
  _frame : XRFrame,
  _joint : XRJointSpace,
  _base : @core.JsValue,
) -> @core.JsValue {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn XRFrame::has_detected_planes(_self : XRFrame) -> Bool {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_xr_viewer_pose_views(_pose : XRViewerPose) -> @core.JsValue {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn XRView::transform(_self : XRView) -> XRRigidTransform {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_xr_view_projection_matrix(_view : XRView) -> @core.JsValue {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_xr_view_camera(_view : XRView) -> @core.JsValue {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_xr_rigid_transform_matrix(
  _transform : XRRigidTransform,
) -> @core.JsValue {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn XRPose::transform(_self : XRPose) -> XRRigidTransform {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_xr_pose_linear_velocity(_pose : XRPose) -> @core.JsValue {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_xr_pose_angular_velocity(_pose : XRPose) -> @core.JsValue {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn XRJointPose::transform(_self : XRJointPose) -> XRRigidTransform {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn XRJointPose::radius(_self : XRJointPose) -> Double {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn DOMPointReadOnly::x(_self : DOMPointReadOnly) -> Double {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn DOMPointReadOnly::y(_self : DOMPointReadOnly) -> Double {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn DOMPointReadOnly::z(_self : DOMPointReadOnly) -> Double {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn XRViewport::x(_self : XRViewport) -> Double {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn XRViewport::y(_self : XRViewport) -> Double {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn XRViewport::width(_self : XRViewport) -> Double {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn XRViewport::height(_self : XRViewport) -> Double {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_xr_input_source_hand(_source : XRInputSource) -> @core.JsValue {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn XRInputSource::handedness(_self : XRInputSource) -> String {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_xr_input_source_grip_space(_source : XRInputSource) -> @core.JsValue {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn XRInputSource::target_ray_space(_self : XRInputSource) -> XRSpace {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_xr_hand_values(_hand : XRHand) -> @core.JsValue {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn XRJointSpace::joint_name(_self : XRJointSpace) -> String {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn XRInputSourceEvent::input_source(
  _self : XRInputSourceEvent,
) -> XRInputSource {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn XRInputSourceEvent::frame(_self : XRInputSourceEvent) -> XRFrame {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn XRInputSourceEvent::type_(_self : XRInputSourceEvent) -> String {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_xr_change_event_added(
  _event : XRInputSourcesChangeEvent,
) -> @core.JsValue {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_xr_change_event_removed(
  _event : XRInputSourcesChangeEvent,
) -> @core.JsValue {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn XRWebGLLayer::new(
  _session : XRSession,
  _gl : WebGL2RenderingContext,
  _antialias : @core.JsValue,
  _alpha : Bool,
  _depth : @core.JsValue,
  _stencil : @core.JsValue,
  _framebuffer_scale_factor : Double,
) -> XRWebGLLayer {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn XRWebGLLayer::framebuffer_width(_self : XRWebGLLayer) -> Int32 {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn XRWebGLLayer::framebuffer_height(_self : XRWebGLLayer) -> Int32 {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_xr_webgl_layer_framebuffer(_layer : XRWebGLLayer) -> @core.JsValue {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn XRWebGLLayer::keeps_depth_values(_self : XRWebGLLayer) -> Bool {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn XRWebGLLayer::has_fixed_foveation(_self : XRWebGLLayer) -> Bool {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn XRWebGLLayer::set_fixed_foveation(
  _self : XRWebGLLayer,
  _value : Double,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn XRWebGLLayer::get_viewport(
  _self : XRWebGLLayer,
  _view : XRView,
) -> XRViewport {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn XRProjectionLayer::texture_width(_self : XRProjectionLayer) -> Int32 {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn XRProjectionLayer::texture_height(_self : XRProjectionLayer) -> Int32 {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn XRProjectionLayer::keeps_depth_values(_self : XRProjectionLayer) -> Bool {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn XRProjectionLayer::set_fixed_foveation(
  _self : XRProjectionLayer,
  _value : Double,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn xr_webgl_binding_supported() -> Bool {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn xr_webgl_binding_supports_layers() -> Bool {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn XRWebGLBinding::new(
  _session : XRSession,
  _gl : WebGL2RenderingContext,
) -> XRWebGLBinding {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_xr_binding_create_projection_layer(
  _binding : XRWebGLBinding,
  _color_format : Int32,
  _depth_format : @core.JsValue,
  _scale_factor : Double,
) -> XRProjectionLayer {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn XRWebGLBinding::get_view_sub_image(
  _self : XRWebGLBinding,
  _layer : XRProjectionLayer,
  _view : XRView,
) -> XRWebGLSubImage {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_xr_binding_get_depth_information(
  _binding : XRWebGLBinding,
  _view : XRView,
) -> @core.JsValue {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_xr_binding_get_camera_image(
  _binding : XRWebGLBinding,
  _camera : XRCamera,
) -> @core.JsValue {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn XRWebGLSubImage::viewport(_self : XRWebGLSubImage) -> XRViewport {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_xr_sub_image_color_texture(_image : XRWebGLSubImage) -> @core.JsValue {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_xr_sub_image_depth_stencil_texture(
  _image : XRWebGLSubImage,
) -> @core.JsValue {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn XRWebGLDepthInformation::is_valid(
  _self : XRWebGLDepthInformation,
) -> Bool {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_xr_depth_information_texture(
  _depth : XRWebGLDepthInformation,
) -> @core.JsValue {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn XRWebGLDepthInformation::depth_near(
  _self : XRWebGLDepthInformation,
) -> Double {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn XRWebGLDepthInformation::depth_far(
  _self : XRWebGLDepthInformation,
) -> Double {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
pub fn xr_compatible_attribute(_attributes : @core.JsValue) -> Bool {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn ffi_gl_make_xr_compatible(
  _gl : WebGL2RenderingContext,
  _on_done : () -> Unit,
) -> Unit {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn webxr_layers_with_eyes(_mask : Double) -> Double {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn webxr_layers_left(_mask : Double) -> Double {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn webxr_layers_right(_mask : Double) -> Double {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}

///|
#cfg(target="native")
fn webxr_math_atan(_x : Double) -> Double {
  abort(
    "three: WebGL backend is not available on the native target; use WebGPURenderer",
  )
}
