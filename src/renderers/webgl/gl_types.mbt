// Hand-written half of the WebGL 2 bindings: the opaque types, the `GLData` argument
// trait, property accessors and `getParameter` readers. The `gl.*` methods themselves are
// generated into gl_context.mbt.
//
// Handles are opaque JS objects. Where upstream passes or receives `null`, the binding
// takes or returns `T?`. Option of an external type is boxed on the JS backend, so never
// compare two `T?` with `physical_equal`; use `same_handle`.

///|
/// The `WebGL2RenderingContext` the renderer draws with.
#cfg(target = "js")
#external
pub type WebGL2RenderingContext

#cfg(target = "native")
pub struct WebGL2RenderingContext {
  handle : @core.JsValue
}

///|
/// `WebGLBuffer`.
#cfg(target = "js")
#external
pub type GLBuffer

#cfg(target = "native")
pub struct GLBuffer {
  handle : @core.JsValue
}

///|
/// `WebGLTexture`.
#cfg(target = "js")
#external
pub type GLTexture

#cfg(target = "native")
pub struct GLTexture {
  handle : @core.JsValue
}

///|
/// `WebGLProgram`, the GL object. The three.js class is `WebGLProgram` in this package.
#cfg(target = "js")
#external
pub type GLProgram

#cfg(target = "native")
pub struct GLProgram {
  handle : @core.JsValue
}

///|
/// `WebGLShader`.
#cfg(target = "js")
#external
pub type GLShader

#cfg(target = "native")
pub struct GLShader {
  handle : @core.JsValue
}

///|
/// `WebGLFramebuffer`.
#cfg(target = "js")
#external
pub type GLFramebuffer

#cfg(target = "native")
pub struct GLFramebuffer {
  handle : @core.JsValue
}

///|
/// `WebGLRenderbuffer`.
#cfg(target = "js")
#external
pub type GLRenderbuffer

#cfg(target = "native")
pub struct GLRenderbuffer {
  handle : @core.JsValue
}

///|
/// `WebGLVertexArrayObject`.
#cfg(target = "js")
#external
pub type GLVertexArrayObject

#cfg(target = "native")
pub struct GLVertexArrayObject {
  handle : @core.JsValue
}

///|
/// `WebGLUniformLocation`.
#cfg(target = "js")
#external
pub type GLUniformLocation

#cfg(target = "native")
pub struct GLUniformLocation {
  handle : @core.JsValue
}

///|
/// `WebGLQuery`.
#cfg(target = "js")
#external
pub type GLQuery

#cfg(target = "native")
pub struct GLQuery {
  handle : @core.JsValue
}

///|
/// `WebGLSync`.
#cfg(target = "js")
#external
pub type GLSync

#cfg(target = "native")
pub struct GLSync {
  handle : @core.JsValue
}

///|
/// An extension object returned by `gl.getExtension( name )`.
#cfg(target = "js")
#external
pub type GLExtension

#cfg(target = "native")
pub struct GLExtension {
  handle : @core.JsValue
}

///|
/// `WebGLActiveInfo`, from `getActiveAttrib` / `getActiveUniform`.
#cfg(target = "js")
#external
pub type GLActiveInfo

#cfg(target = "native")
pub struct GLActiveInfo {
  handle : @core.JsValue
}

///|
/// `WebGLShaderPrecisionFormat`.
#cfg(target = "js")
#external
pub type GLShaderPrecisionFormat

#cfg(target = "native")
pub struct GLShaderPrecisionFormat {
  handle : @core.JsValue
}

///|
/// A value passed where WebGL takes a buffer source or array: typed arrays from core pass
/// through as their JS value, `Array[Double]`/`Array[Int]` as JS arrays.
pub(open) trait GLData {
  fn to_gl_data(Self) -> @core.JsValue
}

///|
pub impl GLData for @core.TypedArray with fn to_gl_data(self) {
  @core.JsValue::of(self)
}

///|
/// `T` is `Double` or `Int`; the array is copied into a JS array.
#cfg(target = "js")
pub impl[T] GLData for Array[T] with fn to_gl_data(self) {
  @core.JsValue::of(FixedArray::from_array(self[:]))
}

///|
#cfg(target = "js")
pub impl[T] GLData for FixedArray[T] with fn to_gl_data(self) {
  @core.JsValue::of(self)
}

///|
/// Any JS value, e.g. `JsValue::null()` for "no data".
pub impl GLData for @core.JsValue with fn to_gl_data(self) {
  self
}

///|
/// `None` passes `null`.
pub impl[T : GLData] GLData for T? with fn to_gl_data(self) {
  match self {
    Some(value) => value.to_gl_data()
    None => @core.JsValue::null()
  }
}

///|
/// `Some(x)` -> `x`, `None` -> `null`.
#cfg(target = "js")
fn[T] gl_nullable(value : T?) -> @core.JsValue {
  match value {
    Some(v) => @core.JsValue::of(v)
    None => @core.JsValue::null()
  }
}

///|
/// `null` / `undefined` -> `None`.
#cfg(target = "js")
fn[T] gl_option(value : @core.JsValue) -> T? {
  if value.is_null() || value.is_undefined() {
    None
  } else {
    Some(value.cast())
  }
}

///|
/// JS `a === b` on two optional handles (or any reference values): both `None`, or both
/// `Some` of the same object.
pub fn[T] same_handle(a : T?, b : T?) -> Bool {
  match (a, b) {
    (None, None) => true
    (Some(x), Some(y)) => physical_equal(x, y)
    _ => false
  }
}

///|
/// `gl.canvas`.
#cfg(target = "js")
pub extern "js" fn WebGL2RenderingContext::canvas(
  self : WebGL2RenderingContext,
) -> HTMLCanvasElement = "(gl) => gl.canvas"

///|
/// `gl.drawingBufferColorSpace = value`.
#cfg(target = "js")
pub extern "js" fn WebGL2RenderingContext::set_drawing_buffer_color_space(
  self : WebGL2RenderingContext,
  value : String,
) -> Unit = "(gl, v) => { gl.drawingBufferColorSpace = v; }"

///|
/// `gl.unpackColorSpace = value`.
#cfg(target = "js")
pub extern "js" fn WebGL2RenderingContext::set_unpack_color_space(
  self : WebGL2RenderingContext,
  value : String,
) -> Unit = "(gl, v) => { gl.unpackColorSpace = v; }"

///|
/// `'texElementImage2D' in gl`.
#cfg(target = "js")
pub extern "js" fn WebGL2RenderingContext::has_tex_element_image2d(
  self : WebGL2RenderingContext,
) -> Bool = "(gl) => 'texElementImage2D' in gl"

///|
/// `gl.texElementImage2D.length`, which tells the 3- and 6-argument forms apart.
#cfg(target = "js")
pub extern "js" fn WebGL2RenderingContext::tex_element_image2d_length(
  self : WebGL2RenderingContext,
) -> Int32 = "(gl) => gl.texElementImage2D.length"

///|
#cfg(target = "js")
extern "js" fn ffi_gl_get_constant(
  gl : WebGL2RenderingContext,
  name : String,
) -> @core.JsValue = "(gl, n) => gl[n]"

///|
/// `gl[ name ]`, the dynamic constant lookup `WebGLUtils.convert` falls back to.
pub fn WebGL2RenderingContext::get_constant(
  self : WebGL2RenderingContext,
  name : String,
) -> Int32? {
  gl_option(ffi_gl_get_constant(self, name))
}

///|
/// `gl.getParameter( pname )` for numeric parameters.
pub fn WebGL2RenderingContext::get_parameter_int(
  self : WebGL2RenderingContext,
  pname : Int32,
) -> Int32 {
  js_number_to_int(self.get_parameter(pname))
}

///|
/// `gl.getParameter( pname )` for string parameters such as `VERSION`.
pub fn WebGL2RenderingContext::get_parameter_string(
  self : WebGL2RenderingContext,
  pname : Int32,
) -> String {
  js_to_string(self.get_parameter(pname))
}

///|
/// `gl.getParameter( pname )` for array parameters such as `SCISSOR_BOX`, `VIEWPORT`.
pub fn WebGL2RenderingContext::get_parameter_array(
  self : WebGL2RenderingContext,
  pname : Int32,
) -> Array[Double] {
  js_array_like_to_doubles(self.get_parameter(pname))
}

///|
/// `info.name`.
#cfg(target = "js")
pub extern "js" fn GLActiveInfo::name(self : GLActiveInfo) -> String = "(i) => i.name"

///|
/// `info.size`.
#cfg(target = "js")
pub extern "js" fn GLActiveInfo::size(self : GLActiveInfo) -> Int32 = "(i) => i.size"

///|
/// `info.type`.
#cfg(target = "js")
pub extern "js" fn GLActiveInfo::type_(self : GLActiveInfo) -> Int32 = "(i) => i.type"

///|
/// `format.precision`.
#cfg(target = "js")
pub extern "js" fn GLShaderPrecisionFormat::precision(
  self : GLShaderPrecisionFormat,
) -> Int32 = "(f) => f.precision"

///|
/// `format.rangeMin`.
#cfg(target = "js")
pub extern "js" fn GLShaderPrecisionFormat::range_min(
  self : GLShaderPrecisionFormat,
) -> Int32 = "(f) => f.rangeMin"

///|
/// `format.rangeMax`.
#cfg(target = "js")
pub extern "js" fn GLShaderPrecisionFormat::range_max(
  self : GLShaderPrecisionFormat,
) -> Int32 = "(f) => f.rangeMax"

///|
/// `extension[ name ]`, a constant such as `COMPRESSED_RGB_S3TC_DXT1_EXT`.
#cfg(target = "js")
pub extern "js" fn GLExtension::constant(
  self : GLExtension,
  name : String,
) -> Int32 = "(e, n) => e[n]"

///|
/// `Number( value ) | 0`; `true` reads as 1, as JS coerces it.
#cfg(target = "js")
pub extern "js" fn js_number_to_int(value : @core.JsValue) -> Int32 = "(v) => Number(v) | 0"

///|
/// `Number( value )`.
#cfg(target = "js")
pub extern "js" fn js_to_double(value : @core.JsValue) -> Double = "(v) => Number(v)"

///|
/// JS truthiness, `!! value`.
#cfg(target = "js")
pub extern "js" fn js_truthy(value : @core.JsValue) -> Bool = "(v) => !!v"

///|
/// `String( value )`.
#cfg(target = "js")
pub extern "js" fn js_to_string(value : @core.JsValue) -> String = "(v) => String(v)"

///|
/// `Array.from( value )` for an array or typed array of numbers.
pub fn js_array_like_to_doubles(value : @core.JsValue) -> Array[Double] {
  Array::from_fixed_array(ffi_array_like_to_doubles(value))
}

///|
#cfg(target = "js")
extern "js" fn ffi_array_like_to_doubles(
  value : @core.JsValue,
) -> FixedArray[Double] = "(v) => Array.from(v)"

///|
// Native-target identity boxing for the dualized handle types:
// on native the handle JsValue is the value itself.

///|
#cfg(target = "native")
pub impl @core.JsBox for HTMLCanvasElement with fn js_box(self : HTMLCanvasElement) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for HTMLCanvasElement with fn js_unbox(v : @core.JsValue) -> HTMLCanvasElement {
  { handle: v, }
}

///|
#cfg(target = "native")
pub impl @core.JsBox for CanvasRenderingContext2D with fn js_box(self : CanvasRenderingContext2D) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for CanvasRenderingContext2D with fn js_unbox(v : @core.JsValue) -> CanvasRenderingContext2D {
  { handle: v, }
}

///|
#cfg(target = "native")
pub impl @core.JsBox for AnimationFrameProvider with fn js_box(self : AnimationFrameProvider) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for AnimationFrameProvider with fn js_unbox(v : @core.JsValue) -> AnimationFrameProvider {
  { handle: v, }
}

///|
#cfg(target = "native")
pub impl @core.JsBox for WebGL2RenderingContext with fn js_box(self : WebGL2RenderingContext) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for WebGL2RenderingContext with fn js_unbox(v : @core.JsValue) -> WebGL2RenderingContext {
  { handle: v, }
}

///|
#cfg(target = "native")
pub impl @core.JsBox for GLBuffer with fn js_box(self : GLBuffer) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for GLBuffer with fn js_unbox(v : @core.JsValue) -> GLBuffer {
  { handle: v, }
}

///|
#cfg(target = "native")
pub impl @core.JsBox for GLTexture with fn js_box(self : GLTexture) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for GLTexture with fn js_unbox(v : @core.JsValue) -> GLTexture {
  { handle: v, }
}

///|
#cfg(target = "native")
pub impl @core.JsBox for GLProgram with fn js_box(self : GLProgram) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for GLProgram with fn js_unbox(v : @core.JsValue) -> GLProgram {
  { handle: v, }
}

///|
#cfg(target = "native")
pub impl @core.JsBox for GLShader with fn js_box(self : GLShader) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for GLShader with fn js_unbox(v : @core.JsValue) -> GLShader {
  { handle: v, }
}

///|
#cfg(target = "native")
pub impl @core.JsBox for GLFramebuffer with fn js_box(self : GLFramebuffer) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for GLFramebuffer with fn js_unbox(v : @core.JsValue) -> GLFramebuffer {
  { handle: v, }
}

///|
#cfg(target = "native")
pub impl @core.JsBox for GLRenderbuffer with fn js_box(self : GLRenderbuffer) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for GLRenderbuffer with fn js_unbox(v : @core.JsValue) -> GLRenderbuffer {
  { handle: v, }
}

///|
#cfg(target = "native")
pub impl @core.JsBox for GLVertexArrayObject with fn js_box(self : GLVertexArrayObject) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for GLVertexArrayObject with fn js_unbox(v : @core.JsValue) -> GLVertexArrayObject {
  { handle: v, }
}

///|
#cfg(target = "native")
pub impl @core.JsBox for GLUniformLocation with fn js_box(self : GLUniformLocation) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for GLUniformLocation with fn js_unbox(v : @core.JsValue) -> GLUniformLocation {
  { handle: v, }
}

///|
#cfg(target = "native")
pub impl @core.JsBox for GLQuery with fn js_box(self : GLQuery) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for GLQuery with fn js_unbox(v : @core.JsValue) -> GLQuery {
  { handle: v, }
}

///|
#cfg(target = "native")
pub impl @core.JsBox for GLSync with fn js_box(self : GLSync) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for GLSync with fn js_unbox(v : @core.JsValue) -> GLSync {
  { handle: v, }
}

///|
#cfg(target = "native")
pub impl @core.JsBox for GLExtension with fn js_box(self : GLExtension) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for GLExtension with fn js_unbox(v : @core.JsValue) -> GLExtension {
  { handle: v, }
}

///|
#cfg(target = "native")
pub impl @core.JsBox for GLActiveInfo with fn js_box(self : GLActiveInfo) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for GLActiveInfo with fn js_unbox(v : @core.JsValue) -> GLActiveInfo {
  { handle: v, }
}

///|
#cfg(target = "native")
pub impl @core.JsBox for GLShaderPrecisionFormat with fn js_box(self : GLShaderPrecisionFormat) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for GLShaderPrecisionFormat with fn js_unbox(v : @core.JsValue) -> GLShaderPrecisionFormat {
  { handle: v, }
}

///|
#cfg(target = "native")
pub impl @core.JsBox for WebGLRenderTarget with fn js_box(self : WebGLRenderTarget) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for WebGLRenderTarget with fn js_unbox(v : @core.JsValue) -> WebGLRenderTarget {
  { handle: v, }
}

///|
#cfg(target = "native")
pub impl @core.JsBox for WebGL3DRenderTarget with fn js_box(self : WebGL3DRenderTarget) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for WebGL3DRenderTarget with fn js_unbox(v : @core.JsValue) -> WebGL3DRenderTarget {
  { handle: v, }
}

///|
#cfg(target = "native")
pub impl @core.JsBox for WebGLArrayRenderTarget with fn js_box(self : WebGLArrayRenderTarget) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for WebGLArrayRenderTarget with fn js_unbox(v : @core.JsValue) -> WebGLArrayRenderTarget {
  { handle: v, }
}

///|
#cfg(target = "native")
pub impl @core.JsBox for WebGLCubeRenderTarget with fn js_box(self : WebGLCubeRenderTarget) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for WebGLCubeRenderTarget with fn js_unbox(v : @core.JsValue) -> WebGLCubeRenderTarget {
  { handle: v, }
}

///|
#cfg(target = "native")
pub impl @core.JsBox for XRSession with fn js_box(self : XRSession) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for XRSession with fn js_unbox(v : @core.JsValue) -> XRSession {
  { handle: v, }
}

///|
#cfg(target = "native")
pub impl @core.JsBox for XRFrame with fn js_box(self : XRFrame) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for XRFrame with fn js_unbox(v : @core.JsValue) -> XRFrame {
  { handle: v, }
}

///|
#cfg(target = "native")
pub impl @core.JsBox for XRReferenceSpace with fn js_box(self : XRReferenceSpace) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for XRReferenceSpace with fn js_unbox(v : @core.JsValue) -> XRReferenceSpace {
  { handle: v, }
}

///|
#cfg(target = "native")
pub impl @core.JsBox for XRSpace with fn js_box(self : XRSpace) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for XRSpace with fn js_unbox(v : @core.JsValue) -> XRSpace {
  { handle: v, }
}

///|
#cfg(target = "native")
pub impl @core.JsBox for XRJointSpace with fn js_box(self : XRJointSpace) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for XRJointSpace with fn js_unbox(v : @core.JsValue) -> XRJointSpace {
  { handle: v, }
}

///|
#cfg(target = "native")
pub impl @core.JsBox for XRHand with fn js_box(self : XRHand) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for XRHand with fn js_unbox(v : @core.JsValue) -> XRHand {
  { handle: v, }
}

///|
#cfg(target = "native")
pub impl @core.JsBox for XRInputSource with fn js_box(self : XRInputSource) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for XRInputSource with fn js_unbox(v : @core.JsValue) -> XRInputSource {
  { handle: v, }
}

///|
#cfg(target = "native")
pub impl @core.JsBox for XRViewerPose with fn js_box(self : XRViewerPose) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for XRViewerPose with fn js_unbox(v : @core.JsValue) -> XRViewerPose {
  { handle: v, }
}

///|
#cfg(target = "native")
pub impl @core.JsBox for XRView with fn js_box(self : XRView) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for XRView with fn js_unbox(v : @core.JsValue) -> XRView {
  { handle: v, }
}

///|
#cfg(target = "native")
pub impl @core.JsBox for XRViewport with fn js_box(self : XRViewport) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for XRViewport with fn js_unbox(v : @core.JsValue) -> XRViewport {
  { handle: v, }
}

///|
#cfg(target = "native")
pub impl @core.JsBox for XRRigidTransform with fn js_box(self : XRRigidTransform) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for XRRigidTransform with fn js_unbox(v : @core.JsValue) -> XRRigidTransform {
  { handle: v, }
}

///|
#cfg(target = "native")
pub impl @core.JsBox for XRPose with fn js_box(self : XRPose) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for XRPose with fn js_unbox(v : @core.JsValue) -> XRPose {
  { handle: v, }
}

///|
#cfg(target = "native")
pub impl @core.JsBox for XRJointPose with fn js_box(self : XRJointPose) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for XRJointPose with fn js_unbox(v : @core.JsValue) -> XRJointPose {
  { handle: v, }
}

///|
#cfg(target = "native")
pub impl @core.JsBox for DOMPointReadOnly with fn js_box(self : DOMPointReadOnly) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for DOMPointReadOnly with fn js_unbox(v : @core.JsValue) -> DOMPointReadOnly {
  { handle: v, }
}

///|
#cfg(target = "native")
pub impl @core.JsBox for XRRenderState with fn js_box(self : XRRenderState) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for XRRenderState with fn js_unbox(v : @core.JsValue) -> XRRenderState {
  { handle: v, }
}

///|
#cfg(target = "native")
pub impl @core.JsBox for XRWebGLLayer with fn js_box(self : XRWebGLLayer) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for XRWebGLLayer with fn js_unbox(v : @core.JsValue) -> XRWebGLLayer {
  { handle: v, }
}

///|
#cfg(target = "native")
pub impl @core.JsBox for XRProjectionLayer with fn js_box(self : XRProjectionLayer) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for XRProjectionLayer with fn js_unbox(v : @core.JsValue) -> XRProjectionLayer {
  { handle: v, }
}

///|
#cfg(target = "native")
pub impl @core.JsBox for XRWebGLBinding with fn js_box(self : XRWebGLBinding) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for XRWebGLBinding with fn js_unbox(v : @core.JsValue) -> XRWebGLBinding {
  { handle: v, }
}

///|
#cfg(target = "native")
pub impl @core.JsBox for XRWebGLSubImage with fn js_box(self : XRWebGLSubImage) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for XRWebGLSubImage with fn js_unbox(v : @core.JsValue) -> XRWebGLSubImage {
  { handle: v, }
}

///|
#cfg(target = "native")
pub impl @core.JsBox for XRWebGLDepthInformation with fn js_box(self : XRWebGLDepthInformation) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for XRWebGLDepthInformation with fn js_unbox(v : @core.JsValue) -> XRWebGLDepthInformation {
  { handle: v, }
}

///|
#cfg(target = "native")
pub impl @core.JsBox for XRCamera with fn js_box(self : XRCamera) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for XRCamera with fn js_unbox(v : @core.JsValue) -> XRCamera {
  { handle: v, }
}

///|
#cfg(target = "native")
pub impl @core.JsBox for XRInputSourceEvent with fn js_box(self : XRInputSourceEvent) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for XRInputSourceEvent with fn js_unbox(v : @core.JsValue) -> XRInputSourceEvent {
  { handle: v, }
}

///|
#cfg(target = "native")
pub impl @core.JsBox for XRInputSourcesChangeEvent with fn js_box(self : XRInputSourcesChangeEvent) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for XRInputSourcesChangeEvent with fn js_unbox(v : @core.JsValue) -> XRInputSourcesChangeEvent {
  { handle: v, }
}

///|
/// Native identity boxing for the renderer/manager structs.
///|
#cfg(target = "native")
let _webGLRenderer_box_store : Array[WebGLRenderer] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for WebGLRenderer with fn js_box(self : WebGLRenderer) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webGLRenderer_box_store, self, "WebGLRenderer")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for WebGLRenderer with fn js_unbox(v : @core.JsValue) -> WebGLRenderer {
  @core.jsbox_unwrap_value(_webGLRenderer_box_store, v)
}

///|
#cfg(target = "native")
let _webXRManager_box_store : Array[WebXRManager] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for WebXRManager with fn js_box(self : WebXRManager) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_webXRManager_box_store, self, "WebXRManager")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for WebXRManager with fn js_unbox(v : @core.JsValue) -> WebXRManager {
  @core.jsbox_unwrap_value(_webXRManager_box_store, v)
}

///|
#cfg(target = "native")
pub impl[T : @core.JsBox] GLData for Array[T] with fn to_gl_data(self) {
  @core.JsValue::of(FixedArray::from_array(self[:]))
}

///|
#cfg(target = "native")
pub impl[T : @core.JsBox] GLData for FixedArray[T] with fn to_gl_data(self) {
  @core.JsValue::of(self)
}

///|
#cfg(target = "native")
fn[T : @core.JsBox] gl_nullable(value : T?) -> @core.JsValue {
  match value {
    Some(v) => @core.JsValue::of(v)
    None => @core.JsValue::null()
  }
}

///|
#cfg(target = "native")
fn[T : @core.JsUnbox] gl_option(value : @core.JsValue) -> T? {
  if value.is_null() || value.is_undefined() {
    None
  } else {
    Some(value.cast())
  }
}
