// Native (@gpu-backed) implementations of the WebGPU binding externs.
//
// Descriptor values arrive as JsValue object graphs built by the shared
// `to_js()` methods (ObjV/ArrV with camelCase keys, per the WebGPU IDL);
// helpers below extract fields and convert to @gpu typed descriptors.
// GpuError raises become aborts (JS surfaces them as async validation
// errors; documented divergence).

///|
#cfg(target = "native")
fn nget(o : @core.JsValue, key : String) -> @core.JsValue {
  match o {
    @core.JsValue::ObjV(m) =>
      match m.get(key) {
        Some(v) => v
        None => @core.JsValue::Undefined
      }
    _ => @core.JsValue::Undefined
  }
}

///|
#cfg(target = "native")
fn nnum(v : @core.JsValue, def : Double) -> Double {
  match v {
    @core.JsValue::NumV(x) => x
    _ => def
  }
}

///|
#cfg(target = "native")
fn nu32(o : @core.JsValue, key : String, def : UInt32) -> UInt32 {
  match nget(o, key) {
    @core.JsValue::NumV(x) => x.to_uint()
    @core.JsValue::Undefined => def
    _ => def
  }
}

///|
#cfg(target = "native")
fn ni32(o : @core.JsValue, key : String, def : Int32) -> Int32 {
  match nget(o, key) {
    @core.JsValue::NumV(x) => x.to_int()
    @core.JsValue::Undefined => def
    _ => def
  }
}

///|
#cfg(target = "native")
fn nu64(o : @core.JsValue, key : String, def : UInt64) -> UInt64 {
  match nget(o, key) {
    @core.JsValue::NumV(x) => x.to_uint64()
    @core.JsValue::Undefined => def
    _ => def
  }
}

///|
#cfg(target = "native")
fn nstr(o : @core.JsValue, key : String, def : String) -> String {
  match nget(o, key) {
    @core.JsValue::StrV(s) => s
    _ => def
  }
}

///|
#cfg(target = "native")
fn nbool(o : @core.JsValue, key : String, def : Bool) -> Bool {
  match nget(o, key) {
    @core.JsValue::BoolV(b) => b
    _ => def
  }
}

///|
#cfg(target = "native")
fn nlabel(o : @core.JsValue) -> String? {
  match nget(o, "label") {
    @core.JsValue::StrV(s) => Some(s)
    _ => None
  }
}

///|
#cfg(target = "native")
fn nitems(o : @core.JsValue, key : String) -> Array[@core.JsValue] {
  match nget(o, key) {
    @core.JsValue::ArrV(items) => items
    _ => []
  }
}

///|
#cfg(target = "native")
fn nfail_enum(kind : String, name : String) -> String {
  abort("three gpu native: unsupported " + kind + " '" + name + "'")
}

///|
#cfg(target = "native")
fn nformat(name : String) -> @gpu.TextureFormat {
  match @gpu.TextureFormat::parse(name) {
    Some(f) => f
    None => abort(nfail_enum("texture format", name))
  }
}

///|
#cfg(target = "native")
fn naddress_mode(name : String) -> @gpu.AddressMode {
  match name {
    "clamp-to-edge" => @gpu.ClampToEdge
    "repeat" => @gpu.Repeat
    "mirror-repeat" => @gpu.MirrorRepeat
    other => abort(nfail_enum("address mode", other))
  }
}

///|
#cfg(target = "native")
fn nfilter(name : String) -> @gpu.FilterMode {
  match name {
    "nearest" => @gpu.Nearest
    "linear" => @gpu.Linear
    other => abort(nfail_enum("filter mode", other))
  }
}

///|
#cfg(target = "native")
fn nmipmap_filter(name : String) -> @gpu.MipmapFilterMode {
  match name {
    "nearest" => @gpu.Nearest
    "linear" => @gpu.Linear
    other => abort(nfail_enum("mipmap filter mode", other))
  }
}

///|
#cfg(target = "native")
fn ncompare(name : String) -> @gpu.CompareFunction {
  match @gpu.CompareFunction::parse(name) {
    Some(f) => f
    None => abort(nfail_enum("compare function", name))
  }
}

///|
#cfg(target = "native")
fn ncull_mode(name : String) -> @gpu.CullMode {
  match name {
    "none" => @gpu.NoCull
    "front" => @gpu.Front
    "back" => @gpu.Back
    other => abort(nfail_enum("cull mode", other))
  }
}

///|
#cfg(target = "native")
fn nfront_face(name : String) -> @gpu.FrontFace {
  match name {
    "ccw" => @gpu.CCW
    "cw" => @gpu.CW
    other => abort(nfail_enum("front face", other))
  }
}

///|
#cfg(target = "native")
fn nstep_mode(name : String) -> @gpu.VertexStepMode {
  match name {
    "vertex" => @gpu.Vertex
    "instance" => @gpu.Instance
    other => abort(nfail_enum("vertex step mode", other))
  }
}

///|
#cfg(target = "native")
fn naspect(name : String) -> @gpu.TextureAspect {
  match name {
    "all" => @gpu.All
    "depth-only" => @gpu.DepthOnly
    "stencil-only" => @gpu.StencilOnly
    other => abort(nfail_enum("texture aspect", other))
  }
}

///|
#cfg(target = "native")
fn nview_dimension(name : String) -> @gpu.TextureViewDimension {
  match @gpu.TextureViewDimension::parse(name) {
    Some(f) => f
    None => abort(nfail_enum("texture view dimension", name))
  }
}

///|
#cfg(target = "native")
fn nsample_type(name : String) -> @gpu.TextureSampleType {
  match name {
    "float" => @gpu.Float
    "unfilterable-float" => @gpu.UnfilterableFloat
    "depth" => @gpu.Depth
    "sint" => @gpu.Sint
    "uint" => @gpu.Uint
    other => abort(nfail_enum("texture sample type", other))
  }
}

///|
#cfg(target = "native")
fn nbuffer_binding_type(name : String) -> @gpu.BufferBindingType {
  match name {
    "uniform" => @gpu.Uniform
    "storage" => @gpu.Storage
    "read-only-storage" => @gpu.ReadOnlyStorage
    other => abort(nfail_enum("buffer binding type", other))
  }
}

///|
#cfg(target = "native")
fn nsampler_binding_type(name : String) -> @gpu.SamplerBindingType {
  match name {
    "filtering" => @gpu.Filtering
    "non-filtering" => @gpu.NonFiltering
    "comparison" => @gpu.Comparison
    other => abort(nfail_enum("sampler binding type", other))
  }
}

///|
#cfg(target = "native")
fn nstorage_access(name : String) -> @gpu.StorageTextureAccess {
  match name {
    "write-only" => @gpu.WriteOnly
    "read-write" => @gpu.ReadWrite
    "read-only" => @gpu.ReadOnly
    other => abort(nfail_enum("storage texture access", other))
  }
}

///|
#cfg(target = "native")
fn nload_op(name : String, has_clear : Bool) -> @gpu.LoadOp {
  match name {
    "load" => @gpu.Load
    "clear" => @gpu.Clear
    _ =>
      if has_clear {
        @gpu.Clear
      } else {
        @gpu.Load
      }
  }
}

///|
#cfg(target = "native")
fn nstore_op(name : String) -> @gpu.StoreOp {
  match name {
    "discard" => @gpu.Discard
    _ => @gpu.Store
  }
}

///|
#cfg(target = "native")
fn nformat_name(format : @gpu.TextureFormat) -> String {
  match format {
    @gpu.RGBA8Unorm => "rgba8unorm"
    @gpu.RGBA8UnormSrgb => "rgba8unorm-srgb"
    @gpu.BGRA8Unorm => "bgra8unorm"
    @gpu.BGRA8UnormSrgb => "bgra8unorm-srgb"
    @gpu.R8Unorm => "r8unorm"
    @gpu.RG8Unorm => "rg8unorm"
    @gpu.R16Float => "r16float"
    @gpu.RG16Float => "rg16float"
    @gpu.RGBA16Float => "rgba16float"
    @gpu.R32Float => "r32float"
    @gpu.RGBA32Float => "rgba32float"
    @gpu.R32Uint => "r32uint"
    @gpu.R32Sint => "r32sint"
    @gpu.RGBA8Uint => "rgba8uint"
    @gpu.RGBA8Sint => "rgba8sint"
    @gpu.RGB10A2Unorm => "rgb10a2unorm"
    @gpu.Depth16Unorm => "depth16unorm"
    @gpu.Depth24Plus => "depth24plus"
    @gpu.Depth24PlusStencil8 => "depth24plus-stencil8"
    @gpu.Depth32Float => "depth32float"
    @gpu.Stencil8 => "stencil8"
  }
}

///|
/// Raw bytes of any buffer-source JS value (typed array / array buffer /
/// number array / loaders `__bytes` blob), honoring its element kind.
#cfg(target = "native")
fn nbytes(value : @core.JsValue) -> Bytes {
  match value {
    @core.JsValue::TaV(ta) => {
      match ta.kind() {
        @math.Float32Array =>
          @gpu.f32_array_to_bytes(ta.to_array().map(v => Float::from_double(v)))
        @math.Uint32Array | @math.Int32Array =>
          @gpu.u32_array_to_bytes(ta.to_array().map(v => v.to_uint()))
        @math.Uint16Array | @math.Int16Array => {
          let out : Array[Byte] = []
          for i in 0..<ta.len {
            let v = ta.get_int(i).to_uint()
            out.push((v & 0xFFU).to_byte())
            out.push(((v >> 8) & 0xFFU).to_byte())
          }
          Bytes::from_array(out)
        }
        _ => {
          let out : Array[Byte] = []
          for i in 0..<ta.len {
            out.push(ta.get_int(i).to_byte())
          }
          Bytes::from_array(out)
        }
      }
    }
    @core.JsValue::ArrV(items) => {
      let out : Array[Byte] = []
      for item in items {
        match item {
          @core.JsValue::NumV(v) => out.push(v.to_int().to_byte())
          _ => abort("three gpu native: non-numeric array element in buffer data")
        }
      }
      Bytes::from_array(out)
    }
    @core.JsValue::ObjV(m) =>
      match m.get("__bytes") {
        Some(@core.JsValue::ArrV(items)) => {
          let out : Array[Byte] = []
          for item in items {
            match item {
              @core.JsValue::NumV(v) => out.push(v.to_int().to_byte())
              _ => abort("three gpu native: non-numeric blob byte")
            }
          }
          Bytes::from_array(out)
        }
        _ => abort("three gpu native: unsupported buffer source object")
      }
    _ => abort("three gpu native: unsupported buffer source")
  }
}

///|
#cfg(target = "native")
fn nbytes_view(value : @core.JsValue) -> BytesView {
  nbytes(value).view()
}

///|
#cfg(target = "native")
fn nopt_num(v : @core.JsValue) -> Double? {
  match v {
    @core.JsValue::NumV(x) => Some(x)
    _ => None
  }
}

///|
/// Construct a native `GPU` from an executor context (host injection point).
#cfg(target = "native")
pub fn GPU::from_context(context : @gpu.GpuContext) -> GPU {
  { context, }
}

///|
#cfg(target = "native")
pub fn GPUDevice::from_native(device : @gpu.GpuDevice) -> GPUDevice {
  { device, }
}

///|
#cfg(target = "native")
pub fn GPUCanvasContext::from_native(
  context : @gpu.GpuCanvasContext,
) -> GPUCanvasContext {
  { context, }
}

///|
#cfg(target = "native")
fn ffi_gpu_request_adapter(
  o : GPU,
  _options : @core.JsValue,
) -> @core.JsValue {
  let adapter : GPUAdapter = { context: o.context, }
  @loaders.promise_fulfilled_value(@core.JsValue::of(adapter))
}

///|
#cfg(target = "native")
pub fn GPU::get_preferred_canvas_format(self : GPU) -> String {
  nformat_name(self.context.device().preferred_canvas_format())
}

///|
/// Preferred canvas format from a concrete device (native twin used
/// where no ambient `navigator.gpu` exists).
#cfg(target = "native")
pub fn GPUDevice::preferred_canvas_format_name(self : GPUDevice) -> String {
  nformat_name(self.device.preferred_canvas_format())
}

///|
#cfg(target = "native")
fn ffi_gpu_wgsl_language_features(o : GPU) -> @core.JsValue {
  ignore(o)
  @core.JsValue::ArrV([])
}

///|
#cfg(target = "native")
pub fn WGSLLanguageFeatures::has(
  self : WGSLLanguageFeatures,
  _name : String,
) -> Bool {
  false
}

///|
#cfg(target = "native")
fn ffi_gpu_adapter_request_device(
  o : GPUAdapter,
  _descriptor : @core.JsValue,
) -> @core.JsValue {
  let device : GPUDevice = { device: o.context.device(), }
  @loaders.promise_fulfilled_value(@core.JsValue::of(device))
}

///|
#cfg(target = "native")
pub fn GPUAdapter::features(self : GPUAdapter) -> GPUSupportedFeatures {
  { names: self.context.device().features(), }
}

///|
#cfg(target = "native")
pub fn GPUAdapter::limits(self : GPUAdapter) -> GPUSupportedLimits {
  { limits: self.context.device().limits(), }
}

///|
#cfg(target = "native")
pub fn GPUAdapter::info(self : GPUAdapter) -> GPUAdapterInfo {
  { info: self.context.device().adapter_info(), }
}

///|
#cfg(target = "native")
pub fn GPUAdapterInfo::vendor(self : GPUAdapterInfo) -> String {
  self.info.vendor
}

///|
#cfg(target = "native")
pub fn GPUAdapterInfo::architecture(self : GPUAdapterInfo) -> String {
  self.info.architecture
}

///|
#cfg(target = "native")
pub fn GPUAdapterInfo::device(self : GPUAdapterInfo) -> String {
  self.info.device
}

///|
#cfg(target = "native")
pub fn GPUAdapterInfo::description(self : GPUAdapterInfo) -> String {
  self.info.description
}

///|
#cfg(target = "native")
pub fn GPUSupportedFeatures::has(
  self : GPUSupportedFeatures,
  name : String,
) -> Bool {
  // "core-features-and-limits" is the browser umbrella feature: a device
  // reporting it is a core (not compatibility-mode) device, so three.js
  // keeps MSAA samples and uses depth sample types / texture_depth_2d /
  // per-target MRT blending (WebGPUBackend init and the branches keyed on
  // `compatibility_mode`). wgpu-native never mints that string into the
  // device feature list (the WebGPUNative conversion maps the
  // CoreFeaturesAndLimits bit to no name, and device creation there
  // filters it out of the requested features), yet its devices are core
  // by construction: they are always created with the adapter's full
  // limits and spec features, never a compatibility feature level with
  // reduced limits. This twin is only minted from such a device's facts
  // (GPUAdapter::features / GPUDevice::features above), so report the
  // umbrella as present on native; the JS twin is the external binding
  // and is untouched.
  if name == "core-features-and-limits" {
    true
  } else {
    self.names.contains(name)
  }
}
///|
#cfg(target = "native")
pub fn GPUSupportedLimits::max_texture_dimension1d(self : GPUSupportedLimits) -> Double {
  self.limits.max_texture_dimension_1d.to_double()
}

///|
#cfg(target = "native")
pub fn GPUSupportedLimits::max_texture_dimension2d(self : GPUSupportedLimits) -> Double {
  self.limits.max_texture_dimension_2d.to_double()
}

///|
#cfg(target = "native")
pub fn GPUSupportedLimits::max_texture_dimension3d(self : GPUSupportedLimits) -> Double {
  self.limits.max_texture_dimension_3d.to_double()
}

///|
#cfg(target = "native")
pub fn GPUSupportedLimits::max_texture_array_layers(self : GPUSupportedLimits) -> Double {
  self.limits.max_texture_array_layers.to_double()
}

///|
#cfg(target = "native")
pub fn GPUSupportedLimits::max_bind_groups(self : GPUSupportedLimits) -> Double {
  self.limits.max_bind_groups.to_double()
}

///|
#cfg(target = "native")
pub fn GPUSupportedLimits::max_bindings_per_bind_group(self : GPUSupportedLimits) -> Double {
  self.limits.max_bindings_per_bind_group.to_double()
}

///|
#cfg(target = "native")
pub fn GPUSupportedLimits::max_dynamic_uniform_buffers_per_pipeline_layout(self : GPUSupportedLimits) -> Double {
  self.limits.max_dynamic_uniform_buffers_per_pipeline_layout.to_double()
}

///|
#cfg(target = "native")
pub fn GPUSupportedLimits::max_dynamic_storage_buffers_per_pipeline_layout(self : GPUSupportedLimits) -> Double {
  self.limits.max_dynamic_storage_buffers_per_pipeline_layout.to_double()
}

///|
#cfg(target = "native")
pub fn GPUSupportedLimits::max_sampled_textures_per_shader_stage(self : GPUSupportedLimits) -> Double {
  self.limits.max_sampled_textures_per_shader_stage.to_double()
}

///|
#cfg(target = "native")
pub fn GPUSupportedLimits::max_samplers_per_shader_stage(self : GPUSupportedLimits) -> Double {
  self.limits.max_samplers_per_shader_stage.to_double()
}

///|
#cfg(target = "native")
pub fn GPUSupportedLimits::max_storage_buffers_per_shader_stage(self : GPUSupportedLimits) -> Double {
  self.limits.max_storage_buffers_per_shader_stage.to_double()
}

///|
#cfg(target = "native")
pub fn GPUSupportedLimits::max_storage_textures_per_shader_stage(self : GPUSupportedLimits) -> Double {
  self.limits.max_storage_textures_per_shader_stage.to_double()
}

///|
#cfg(target = "native")
pub fn GPUSupportedLimits::max_uniform_buffers_per_shader_stage(self : GPUSupportedLimits) -> Double {
  self.limits.max_uniform_buffers_per_shader_stage.to_double()
}

///|
#cfg(target = "native")
pub fn GPUSupportedLimits::max_uniform_buffer_binding_size(self : GPUSupportedLimits) -> Double {
  self.limits.max_uniform_buffer_binding_size.to_double()
}

///|
#cfg(target = "native")
pub fn GPUSupportedLimits::max_storage_buffer_binding_size(self : GPUSupportedLimits) -> Double {
  self.limits.max_storage_buffer_binding_size.to_double()
}

///|
#cfg(target = "native")
pub fn GPUSupportedLimits::min_uniform_buffer_offset_alignment(self : GPUSupportedLimits) -> Double {
  self.limits.min_uniform_buffer_offset_alignment.to_double()
}

///|
#cfg(target = "native")
pub fn GPUSupportedLimits::min_storage_buffer_offset_alignment(self : GPUSupportedLimits) -> Double {
  self.limits.min_storage_buffer_offset_alignment.to_double()
}

///|
#cfg(target = "native")
pub fn GPUSupportedLimits::max_vertex_buffers(self : GPUSupportedLimits) -> Double {
  self.limits.max_vertex_buffers.to_double()
}

///|
#cfg(target = "native")
pub fn GPUSupportedLimits::max_buffer_size(self : GPUSupportedLimits) -> Double {
  self.limits.max_buffer_size.to_double()
}

///|
#cfg(target = "native")
pub fn GPUSupportedLimits::max_vertex_attributes(self : GPUSupportedLimits) -> Double {
  self.limits.max_vertex_attributes.to_double()
}

///|
#cfg(target = "native")
pub fn GPUSupportedLimits::max_vertex_buffer_array_stride(self : GPUSupportedLimits) -> Double {
  self.limits.max_vertex_buffer_array_stride.to_double()
}

///|
#cfg(target = "native")
pub fn GPUSupportedLimits::max_inter_stage_shader_variables(self : GPUSupportedLimits) -> Double {
  self.limits.max_inter_stage_shader_variables.to_double()
}

///|
#cfg(target = "native")
pub fn GPUSupportedLimits::max_color_attachments(self : GPUSupportedLimits) -> Double {
  self.limits.max_color_attachments.to_double()
}

///|
#cfg(target = "native")
pub fn GPUSupportedLimits::max_color_attachment_bytes_per_sample(self : GPUSupportedLimits) -> Double {
  self.limits.max_color_attachment_bytes_per_sample.to_double()
}

///|
#cfg(target = "native")
pub fn GPUSupportedLimits::max_compute_workgroup_storage_size(self : GPUSupportedLimits) -> Double {
  self.limits.max_compute_workgroup_storage_size.to_double()
}

///|
#cfg(target = "native")
pub fn GPUSupportedLimits::max_compute_invocations_per_workgroup(self : GPUSupportedLimits) -> Double {
  self.limits.max_compute_invocations_per_workgroup.to_double()
}

///|
#cfg(target = "native")
pub fn GPUSupportedLimits::max_compute_workgroup_size_x(self : GPUSupportedLimits) -> Double {
  self.limits.max_compute_workgroup_size_x.to_double()
}

///|
#cfg(target = "native")
pub fn GPUSupportedLimits::max_compute_workgroup_size_y(self : GPUSupportedLimits) -> Double {
  self.limits.max_compute_workgroup_size_y.to_double()
}

///|
#cfg(target = "native")
pub fn GPUSupportedLimits::max_compute_workgroup_size_z(self : GPUSupportedLimits) -> Double {
  self.limits.max_compute_workgroup_size_z.to_double()
}

///|
#cfg(target = "native")
pub fn GPUSupportedLimits::max_compute_workgroups_per_dimension(self : GPUSupportedLimits) -> Double {
  self.limits.max_compute_workgroups_per_dimension.to_double()
}

///|
#cfg(target = "native")
pub fn GPUSupportedLimits::max_bind_groups_plus_vertex_buffers(
  self : GPUSupportedLimits,
) -> Double {
  self.limits.max_bind_groups.to_double() +
    self.limits.max_vertex_buffers.to_double()
}

///|
#cfg(target = "native")
pub fn GPUDevice::features(self : GPUDevice) -> GPUSupportedFeatures {
  { names: self.device.features(), }
}

///|
#cfg(target = "native")
pub fn GPUDevice::limits(self : GPUDevice) -> GPUSupportedLimits {
  { limits: self.device.limits(), }
}

///|
#cfg(target = "native")
pub fn GPUDevice::queue(self : GPUDevice) -> GPUQueue {
  { device: self.device, }
}

///|
#cfg(target = "native")
pub fn GPUDevice::destroy(self : GPUDevice) -> Unit {
  ignore(self)
}

///|
#cfg(target = "native")
pub fn GPUDevice::label(self : GPUDevice) -> String {
  ignore(self)
  ""
}

///|
#cfg(target = "native")
pub fn GPUDevice::set_label(self : GPUDevice, _value : String) -> Unit {
  ignore(self)
}

///|
#cfg(target = "native")
pub fn GPUDevice::push_error_scope(
  self : GPUDevice,
  _filter : String,
) -> Unit {
  self.device.push_error_scope()
}

///|
#cfg(target = "native")
fn ffi_gpu_device_pop_error_scope(o : GPUDevice) -> @core.JsValue {
  let reports = o.device.pop_error_scope()
  match reports {
    [first, ..] => {
      let obj : Map[String, @core.JsValue] = Map([])
      obj["message"] = @core.JsValue::StrV(first.message)
      let gpu_error : GPUError = { handle: @core.JsValue::ObjV(obj), }
      @loaders.promise_fulfilled_value(@core.JsValue::of(gpu_error))
    }
    [] => @loaders.promise_fulfilled_value(@core.JsValue::undefined())
  }
}

///|
#cfg(target = "native")
let _uncaptured_handlers : Array[(UInt32, (GPUUncapturedErrorEvent) -> Unit)] =
  []

///|
#cfg(target = "native")
fn ngpu_drain_uncaptured(device : @gpu.GpuDevice) -> Unit {
  let reports = device.take_uncaptured_errors()
  if reports.length() == 0 {
    return
  }
  for (_, handler) in _uncaptured_handlers {
    for report in reports {
      let obj : Map[String, @core.JsValue] = Map([])
      obj["message"] = @core.JsValue::StrV(report.message)
      let event : GPUUncapturedErrorEvent = {
        handle: @core.JsValue::ObjV(obj),
      }
      handler(event)
    }
  }
}

///|
#cfg(target = "native")
pub fn GPUDevice::set_onuncapturederror(
  self : GPUDevice,
  handler : (GPUUncapturedErrorEvent) -> Unit,
) -> Unit {
  _uncaptured_handlers.push((0U, handler))
  ignore(self)
}

///|
#cfg(target = "native")
fn ffi_gpu_device_create_buffer(
  o : GPUDevice,
  descriptor : @core.JsValue,
) -> GPUBuffer {
  let buffer = try {
    o.device.create_buffer(
      size=nu64(descriptor, "size", 0UL),
      usage=nu32(descriptor, "usage", 0U),
      label?=nlabel(descriptor),
    )
  } catch {
    e => abort("three gpu createBuffer: " + e.message())
  }
  match nget(descriptor, "mappedAtCreation") {
    @core.JsValue::BoolV(true) => {
      let zeros : Array[Byte] = []
      let mut i = 0
      while i < buffer.size.to_int() {
        zeros.push((0U).to_byte())
        i += 1
      }
      let zero_fixed = FixedArray::from_array(zeros)
      _mapped_buffers[buffer.handle] = Ref(zero_fixed)
      _mapped_write_buffers[buffer.handle] = _mapped_buffers[buffer.handle]
    }
    _ => ()
  }
  { buffer, }
}

///|
#cfg(target = "native")
fn ntexture_size(
  size_value : @core.JsValue,
) -> (UInt32, UInt32, UInt32) {
  match size_value {
    @core.JsValue::NumV(w) => (w.to_uint(), 1U, 1U)
    obj => (
      nu32(obj, "width", 0U),
      nu32(obj, "height", 1U),
      nu32(obj, "depthOrArrayLayers", 1U),
    )
  }
}

///|
#cfg(target = "native")
fn ffi_gpu_device_create_texture(
  o : GPUDevice,
  descriptor : @core.JsValue,
) -> GPUTexture {
  let (width, height, depth_layers) = ntexture_size(nget(descriptor, "size"))
  let dimension = match nget(descriptor, "dimension") {
    @core.JsValue::StrV(s) =>
      match @gpu.TextureDimension::parse(s) {
        Some(d) => d
        None => abort(nfail_enum("texture dimension", s))
      }
    _ => @gpu.D2
  }
  let view_formats : Array[@gpu.TextureFormat] = nitems(
    descriptor, "viewFormats",
  ).map(v =>
    match v {
      @core.JsValue::StrV(s) => nformat(s)
      _ => abort("three gpu native: viewFormats entries must be strings")
    }
  )
  let texture = try {
    o.device.create_texture(
      width=width,
      height=height,
      format=nformat(nstr(descriptor, "format", "rgba8unorm")),
      usage=nu32(descriptor, "usage", 0U),
      depth_or_array_layers=depth_layers,
      dimension=dimension,
      mip_level_count=nu32(descriptor, "mipLevelCount", 1U),
      sample_count=nu32(descriptor, "sampleCount", 1U),
      view_formats=view_formats,
      label?=nlabel(descriptor),
    )
  } catch {
    e => abort("three gpu createTexture: " + e.message())
  }
  {
    inner: GPUTextureInner::Tex(texture),
    canvas_width: 0,
    canvas_height: 0,
    canvas_format: "",
  }
}

///|
#cfg(target = "native")
fn ffi_gpu_device_create_sampler(
  o : GPUDevice,
  descriptor : @core.JsValue,
) -> GPUSampler {
  let text : (String) -> String = key => nstr(descriptor, key, "")
  let sampler = try {
    o.device.create_sampler(
      address_mode_u=naddress_mode(
        if text("addressModeU") == "" {
          "clamp-to-edge"
        } else {
          text("addressModeU")
        },
      ),
      address_mode_v=naddress_mode(
        if text("addressModeV") == "" {
          "clamp-to-edge"
        } else {
          text("addressModeV")
        },
      ),
      address_mode_w=naddress_mode(
        if text("addressModeW") == "" {
          "clamp-to-edge"
        } else {
          text("addressModeW")
        },
      ),
      mag_filter=nfilter(
        if text("magFilter") == "" { "nearest" } else { text("magFilter") },
      ),
      min_filter=nfilter(
        if text("minFilter") == "" { "nearest" } else { text("minFilter") },
      ),
      mipmap_filter=nmipmap_filter(
        if text("mipmapFilter") == "" {
          "nearest"
        } else {
          text("mipmapFilter")
        },
      ),
      lod_min_clamp=Float::from_double(nnum(nget(descriptor, "lodMinClamp"), 0.0)),
      lod_max_clamp=Float::from_double(nnum(nget(descriptor, "lodMaxClamp"), 32.0)),
      compare?=match nget(descriptor, "compare") {
        @core.JsValue::StrV(s) => Some(ncompare(s))
        _ => None
      },
      max_anisotropy=nu32(descriptor, "maxAnisotropy", 1U),
      label?=nlabel(descriptor),
    )
  } catch {
    e => abort("three gpu createSampler: " + e.message())
  }
  { sampler, }
}

///|
#cfg(target = "native")
fn ffi_gpu_device_create_shader_module(
  o : GPUDevice,
  descriptor : @core.JsValue,
) -> GPUShaderModule {
  let module_ = try {
    o.device.create_shader_module(
      nstr(descriptor, "code", ""),
      label?=nlabel(descriptor),
    )
  } catch {
    e => abort("three gpu createShaderModule: " + e.message())
  }
  { module_, }
}

///|
#cfg(target = "native")
fn nbind_group_layout_entry(
  entry : @core.JsValue,
) -> @gpu.BindGroupLayoutEntry {
  let binding = nu32(entry, "binding", 0U)
  let visibility = nu32(entry, "visibility", 0U)
  let layout = match nget(entry, "buffer") {
    @core.JsValue::ObjV(_) as buf => {
      let b = nget(entry, "buffer")
      ignore(buf)
      @gpu.BindingLayout::Buffer(
        nbuffer_binding_type(nstr(b, "type", "uniform")),
      )
    }
    _ =>
      match nget(entry, "sampler") {
        @core.JsValue::ObjV(_) => {
          let s = nget(entry, "sampler")
          @gpu.BindingLayout::Sampler(nsampler_binding_type(nstr(s, "type", "filtering")))
        }
        _ =>
          match nget(entry, "texture") {
            @core.JsValue::ObjV(_) => {
              let t = nget(entry, "texture")
              @gpu.BindingLayout::Texture(
                sample_type=nsample_type(nstr(t, "sampleType", "float")),
                view_dimension=nview_dimension(
                  nstr(t, "viewDimension", "2d"),
                ),
                multisampled=nbool(t, "multisampled", false),
              )
            }
            _ =>
              match nget(entry, "storageTexture") {
                @core.JsValue::ObjV(_) => {
                  let st = nget(entry, "storageTexture")
                  @gpu.BindingLayout::StorageTexture(
                    format=nformat(nstr(st, "format", "rgba8unorm")),
                    access=nstorage_access(nstr(st, "access", "write-only")),
                    view_dimension=nview_dimension(
                      nstr(st, "viewDimension", "2d"),
                    ),
                  )
                }
                _ => abort("three gpu native: bind group layout entry has no resource kind")
              }
          }
      }
  }
  let (has_dynamic_offset, min_binding_size) = match nget(entry, "buffer") {
    @core.JsValue::ObjV(_) => {
      let b = nget(entry, "buffer")
      (
        nbool(b, "hasDynamicOffset", false),
        nopt_num(nget(b, "minBindingSize")).map(v => v.to_uint64())
      )
    }
    _ => (false, None)
  }
  {
    binding,
    visibility,
    layout,
    has_dynamic_offset,
    min_binding_size,
  }
}


///|
#cfg(target = "native")
fn ndebug_value(v : @core.JsValue) -> String {
  match v {
    @core.JsValue::Null => "null"
    @core.JsValue::Undefined => "undefined"
    @core.JsValue::BoolV(b) => b.to_string()
    @core.JsValue::NumV(n) => n.to_string()
    @core.JsValue::StrV(s) => s
    @core.JsValue::ArrV(items) =>
      "[" + items.map(x => ndebug_value(x)).join(", ") + "]"
    @core.JsValue::ObjV(m) => {
      let parts : Array[String] = []
      for k, val in m {
        parts.push(k + "=" + ndebug_value(val))
      }
      "{" + parts.join(", ") + "}"
    }
    _ => "?"
  }
}

///|
#cfg(target = "native")
fn ffi_gpu_device_create_bind_group_layout(
  o : GPUDevice,
  descriptor : @core.JsValue,
) -> GPUBindGroupLayout {
  let entries = nitems(descriptor, "entries").map(e =>
    nbind_group_layout_entry(e)
  )
  let layout = try {
    o.device.create_bind_group_layout(entries, label?=nlabel(descriptor))
  } catch {
    e => abort("three gpu createBindGroupLayout: " + e.message())
  }
  { layout, }
}

///|
#cfg(target = "native")
fn ffi_gpu_device_create_pipeline_layout(
  o : GPUDevice,
  descriptor : @core.JsValue,
) -> GPUPipelineLayout {
  let layouts = nitems(descriptor, "bindGroupLayouts").map(v => {
    let wrapped : GPUBindGroupLayout = v.cast()
    wrapped.layout
  })
  let layout = try {
    o.device.create_pipeline_layout(layouts, label?=nlabel(descriptor))
  } catch {
    e => abort("three gpu createPipelineLayout: " + e.message())
  }
  { layout, }
}

///|
#cfg(target = "native")
fn ntagged_resource(tag : String, value : @core.JsValue) -> @core.JsValue {
  let obj : Map[String, @core.JsValue] = Map([])
  obj["$res"] = @core.JsValue::StrV(tag)
  match value {
    @core.JsValue::ObjV(inner) => {
      for k, v in inner {
        obj[k] = v
      }
    }
    other => obj["$v"] = other
  }
  @core.JsValue::ObjV(obj)
}

///|
#cfg(target = "native")
pub fn GPUBindingResource::to_js(self : GPUBindingResource) -> @core.JsValue {
  match self {
    Sampler(v) => ntagged_resource("sampler", @core.JsValue::of(v))
    TextureView(v) =>
      ntagged_resource("textureView", @core.JsValue::of(v))
    BufferBinding(v) => v.to_js()
    ExternalTexture(_) =>
      abort("three gpu native: GPUExternalTexture bindings are unsupported")
    Texture(v) => ntagged_resource("texture", @core.JsValue::of(v))
    Buffer(v) => ntagged_resource("buffer", @core.JsValue::of(v))
  }
}

///|
#cfg(target = "native")
fn nbind_group_entry(entry : @core.JsValue) -> @gpu.BindGroupEntry {
  let binding = nu32(entry, "binding", 0U)
  let resource_value = nget(entry, "resource")
  let resource = match resource_value {
    @core.JsValue::ObjV(m) =>
      match m.get("$res") {
        Some(@core.JsValue::StrV(tag)) => {
          let bare : @core.JsValue = {
            let inner : Map[String, @core.JsValue] = Map([])
            for k, v in m {
              if k != "$res" {
                inner[k] = v
              }
            }
            @core.JsValue::ObjV(inner)
          }
          match tag {
            "sampler" => {
              let wrapped : GPUSampler = bare.cast()
              @gpu.BindingResource::Sampler(wrapped.sampler.handle)
            }
            "textureView" => {
              let wrapped : GPUTextureView = bare.cast()
              @gpu.BindingResource::TextureView(wrapped.view.handle)
            }
            "texture" => {
              let wrapped : GPUTexture = bare.cast()
              match wrapped.inner {
                GPUTextureInner::Tex(t) => {
                  let view = try {
                    t.create_view()
                  } catch {
                    e => abort("three gpu native: " + e.message())
                  }
                  @gpu.BindingResource::TextureView(view.handle)
                }
                GPUTextureInner::CanvasView(v) =>
                  @gpu.BindingResource::TextureView(v.handle)
              }
            }
            "buffer" => {
              let wrapped : GPUBuffer = bare.cast()
              @gpu.BindingResource::Buffer(buffer=wrapped.buffer.handle, offset=0UL, size=None)
            }
            _ => abort("three gpu native: unknown binding resource tag")
          }
        }
        _ => {
          // GPUBufferBinding object: { buffer, offset?, size? }
          let wrapped_buffer : GPUBuffer = nget(resource_value, "buffer").cast()
          @gpu.BindingResource::Buffer(
            buffer=wrapped_buffer.buffer.handle,
            offset=nu64(resource_value, "offset", 0UL),
            size=nopt_num(nget(resource_value, "size")).map(v => v.to_uint64())
          )
        }
      }
    _ => abort("three gpu native: bind group entry resource is not an object")
  }
  { binding, resource, }
}

///|
#cfg(target = "native")
fn ffi_gpu_device_create_bind_group(
  o : GPUDevice,
  descriptor : @core.JsValue,
) -> GPUBindGroup {
  let layout_wrapped : GPUBindGroupLayout = nget(descriptor, "layout").cast()
  let entries = nitems(descriptor, "entries").map(e => nbind_group_entry(e))
  let group = try {
    o.device.create_bind_group(
      layout_wrapped.layout,
      entries,
      label?=nlabel(descriptor),
    )
  } catch {
    e => abort("three gpu createBindGroup: " + e.message())
  }
  { group, }
}

///|
#cfg(target = "native")
fn nblend_component(value : @core.JsValue) -> @gpu.BlendComponent {
  let factor : (String, String) -> @gpu.BlendFactor = (key, def) =>
    match @gpu.BlendFactor::parse(nstr(value, key, def)) {
      Some(f) => f
      None => abort(nfail_enum("blend factor", nstr(value, key, def)))
    }
  let operation = match @gpu.BlendOperation::parse(
    nstr(value, "operation", "add"),
  ) {
    Some(op) => op
    None => abort(nfail_enum("blend operation", nstr(value, "operation", "add")))
  }
  {
    src_factor: factor("srcFactor", "one"),
    dst_factor: factor("dstFactor", "zero"),
    operation,
  }
}

///|
#cfg(target = "native")
fn nstencil_face(value : @core.JsValue) -> @gpu.StencilFaceState {
  let op : (String) -> @gpu.StencilOperation = key =>
    match @gpu.StencilOperation::parse(nstr(value, key, "keep")) {
      Some(op) => op
      None => abort(nfail_enum("stencil operation", nstr(value, key, "keep")))
    }
  {
    compare: ncompare(nstr(value, "compare", "always")),
    fail_op: op("failOp"),
    depth_fail_op: op("depthFailOp"),
    pass_op: op("passOp"),
  }
}

///|
#cfg(target = "native")
fn ndepth_stencil_state(
  value : @core.JsValue,
) -> @gpu.DepthStencilState? {
  match value {
    @core.JsValue::ObjV(_) =>
      Some({
        format: nformat(nstr(value, "format", "depth24plus-stencil8")),
        depth_write_enabled: nbool(value, "depthWriteEnabled", true),
        depth_compare: ncompare(nstr(value, "depthCompare", "less")),
        stencil_front: nstencil_face(nget(value, "stencilFront")),
        stencil_back: nstencil_face(nget(value, "stencilBack")),
        stencil_read_mask: nu32(value, "stencilReadMask", 0xFFFFFFFFU),
        stencil_write_mask: nu32(value, "stencilWriteMask", 0xFFFFFFFFU),
        depth_bias: ni32(value, "depthBias", 0),
        depth_bias_slope_scale: Float::from_double(
          nnum(nget(value, "depthBiasSlopeScale"), 0.0),
        ),
        depth_bias_clamp: Float::from_double(
          nnum(nget(value, "depthBiasClamp"), 0.0),
        ),
      })
    _ => None
  }
}

///|
#cfg(target = "native")
fn nvertex_buffers(
  value : @core.JsValue,
) -> Array[@gpu.VertexBufferLayout] {
  let layouts : Array[@gpu.VertexBufferLayout] = nitems(value, "buffers").map(
    buf => {
      let attributes : Array[@gpu.VertexAttribute] = nitems(
        buf, "attributes",
      ).map(attr => {
      let format_name = nstr(attr, "format", "float32")
      let format = match @gpu.VertexFormat::parse(format_name) {
        Some(f) => f
        None => abort(nfail_enum("vertex format", format_name))
      }
      {
        format,
        offset: nu64(attr, "offset", 0UL),
        shader_location: nu32(attr, "shaderLocation", 0U),
      }
    })
    {
      array_stride: nu64(buf, "arrayStride", 0UL),
      step_mode: nstep_mode(nstr(buf, "stepMode", "vertex")),
        attributes,
      }
    },
  )
  layouts
}

///|
#cfg(target = "native")
fn ncolor_targets(
  fragment : @core.JsValue,
) -> Array[@gpu.ColorTargetState?] {
  nitems(fragment, "targets").map(target =>
    match target {
      @core.JsValue::ObjV(_) => {
        let blend : @gpu.BlendState? = match nget(target, "blend") {
          @core.JsValue::ObjV(_) => {
            let b = nget(target, "blend")
            let blend_state : @gpu.BlendState = {
              color: nblend_component(nget(b, "color")),
              alpha: nblend_component(nget(b, "alpha")),
            }
            Some(blend_state)
          }
          _ => None
        }
        let state : @gpu.ColorTargetState = {
          format: nformat(nstr(target, "format", "rgba8unorm")),
          blend,
          write_mask: nu32(target, "writeMask", 0xFU),
        }
        Some(state)
      }
      _ => None
    }
  )
}

///|
#cfg(target = "native")
fn npipeline_layout_arg(
  value : @core.JsValue,
) -> @gpu.GpuPipelineLayout? {
  match value {
    @core.JsValue::ObjV(_) => {
      let wrapped : GPUPipelineLayout = value.cast()
      Some(wrapped.layout)
    }
    _ => None
  }
}

///|
#cfg(target = "native")
fn ffi_gpu_device_create_render_pipeline(
  o : GPUDevice,
  descriptor : @core.JsValue,
) -> GPURenderPipeline {
  let vertex = nget(descriptor, "vertex")
  let vertex_module : GPUShaderModule = nget(vertex, "module").cast()
  let fragment = nget(descriptor, "fragment")
  let fragment_module = match nget(fragment, "module") {
    @core.JsValue::ObjV(_) => {
      let wrapped : GPUShaderModule = nget(fragment, "module").cast()
      Some(wrapped.module_)
    }
    _ => None
  }
  let primitive = nget(descriptor, "primitive")
  let topology = match @gpu.PrimitiveTopology::parse(
    nstr(primitive, "topology", "triangle-list"),
  ) {
    Some(t) => t
    None => abort(nfail_enum("primitive topology", nstr(primitive, "topology", "triangle-list")))
  }
  let strip_index_format = match nget(primitive, "stripIndexFormat") {
    @core.JsValue::StrV(s) =>
      match @gpu.IndexFormat::parse(s) {
        Some(f) => Some(f)
        None => abort(nfail_enum("strip index format", s))
      }
    _ => None
  }
  let multisample = nget(descriptor, "multisample")
  let pipeline = try {
    o.device.create_render_pipeline(
      layout?=npipeline_layout_arg(nget(descriptor, "layout")),
      vertex_module.module_,
      vertex_entry_point=nstr(vertex, "entryPoint", "mainVS"),
      fragment_module?=fragment_module,
      fragment_entry_point=nstr(fragment, "entryPoint", "main"),
      targets=ncolor_targets(fragment),
      vertex_buffers=nvertex_buffers(vertex),
      topology=topology,
      strip_index_format?=strip_index_format,
      front_face=nfront_face(nstr(primitive, "frontFace", "ccw")),
      cull_mode=ncull_mode(nstr(primitive, "cullMode", "none")),
      unclipped_depth=nbool(primitive, "unclippedDepth", false),
      depth_stencil?=ndepth_stencil_state(nget(descriptor, "depthStencil")),
      sample_count=nu32(multisample, "count", 1U),
      sample_mask=nu32(multisample, "mask", 0xFFFFFFFFU),
      alpha_to_coverage_enabled=nbool(
        multisample, "alphaToCoverageEnabled", false,
      ),
      label?=nlabel(descriptor),
    )
  } catch {
    e => abort("three gpu createRenderPipeline: " + e.message())
  }
  { pipeline, }
}

///|
#cfg(target = "native")
fn ffi_gpu_device_create_compute_pipeline(
  o : GPUDevice,
  descriptor : @core.JsValue,
) -> GPUComputePipeline {
  let compute = nget(descriptor, "compute")
  let wrapped : GPUShaderModule = nget(compute, "module").cast()
  let pipeline = try {
    o.device.create_compute_pipeline(
      layout?=npipeline_layout_arg(nget(descriptor, "layout")),
      wrapped.module_,
      entry_point=nstr(compute, "entryPoint", "main"),
      label?=nlabel(descriptor),
    )
  } catch {
    e => abort("three gpu createComputePipeline: " + e.message())
  }
  { pipeline, }
}

///|
#cfg(target = "native")
fn ffi_gpu_device_create_compute_pipeline_async(
  o : GPUDevice,
  descriptor : @core.JsValue,
) -> @core.JsValue {
  let pipeline = ffi_gpu_device_create_compute_pipeline(o, descriptor)
  @loaders.promise_fulfilled_value(@core.JsValue::of(pipeline))
}

///|
#cfg(target = "native")
fn ffi_gpu_device_create_render_pipeline_async(
  o : GPUDevice,
  descriptor : @core.JsValue,
) -> @core.JsValue {
  let pipeline = ffi_gpu_device_create_render_pipeline(o, descriptor)
  @loaders.promise_fulfilled_value(@core.JsValue::of(pipeline))
}

///|
#cfg(target = "native")
fn ffi_gpu_device_create_command_encoder(
  o : GPUDevice,
  descriptor : @core.JsValue,
) -> GPUCommandEncoder {
  let encoder = try {
    o.device.create_command_encoder(label?=nlabel(descriptor))
  } catch {
    e => abort("three gpu createCommandEncoder: " + e.message())
  }
  { encoder, }
}

///|
#cfg(target = "native")
fn ffi_gpu_device_create_render_bundle_encoder(
  o : GPUDevice,
  descriptor : @core.JsValue,
) -> GPURenderBundleEncoder {
  let color_formats = nitems(descriptor, "colorFormats").map(v =>
    match v {
      @core.JsValue::StrV(s) => Some(nformat(s))
      _ => None
    }
  )
  let depth_stencil_format = match nget(descriptor, "depthStencilFormat") {
    @core.JsValue::StrV(s) => Some(nformat(s))
    _ => None
  }
  let encoder = o.device.create_render_bundle_encoder(
    color_formats=color_formats,
    depth_stencil_format?=depth_stencil_format,
    sample_count=nu32(descriptor, "sampleCount", 1U),
    label?=nlabel(descriptor),
  )
  { encoder, }
}

///|
#cfg(target = "native")
fn ffi_gpu_device_create_query_set(
  o : GPUDevice,
  descriptor : @core.JsValue,
) -> GPUQuerySet {
  let type_name = nstr(descriptor, "type", "occlusion")
  let query_type = match @gpu.QueryType::parse(type_name) {
    Some(t) => t
    None => abort(nfail_enum("query type", type_name))
  }
  let set = try {
    o.device.create_query_set(
      type_=query_type,
      count=nu32(descriptor, "count", 0U),
      label?=nlabel(descriptor),
    )
  } catch {
    e => abort("three gpu createQuerySet: " + e.message())
  }
  { set, }
}

///|
#cfg(target = "native")
fn ffi_gpu_queue_submit(
  o : GPUQueue,
  command_buffers : @core.JsValue,
) -> Unit {
  let buffers = nitems_from(command_buffers).map(v => {
    let wrapped : GPUCommandBuffer = v.cast()
    wrapped.buffer
  })
  ignore(o.device.submit(buffers))
  ngpu_drain_uncaptured(o.device)
}

///|
#cfg(target = "native")
fn nitems_from(value : @core.JsValue) -> Array[@core.JsValue] {
  match value {
    @core.JsValue::ArrV(items) => items
    _ => abort("three gpu native: expected JS array")
  }
}

///|
#cfg(target = "native")
fn ffi_gpu_queue_on_submitted_work_done(o : GPUQueue) -> @core.JsValue {
  o.device.poll()
  @loaders.promise_fulfilled_value(@core.JsValue::undefined())
}

///|
#cfg(target = "native")
fn n_slice_bytes(
  data : Bytes,
  offset_value : @core.JsValue,
  size_value : @core.JsValue,
) -> Bytes {
  let off = match nopt_num(offset_value) {
    Some(v) => v.to_int()
    None => 0
  }
  let len = match nopt_num(size_value) {
    Some(v) => v.to_int()
    None => data.length() - off
  }
  let out : Array[Byte] = []
  let mut i = off
  while i < off + len && i < data.length() {
    out.push(data[i])
    i += 1
  }
  Bytes::from_array(out)
}


///|
#cfg(target = "native")
fn nbuffer_source_bytes(
  data : @core.JsValue,
  data_offset : @core.JsValue,
  size : @core.JsValue,
) -> Bytes {
  let off_elems = match nopt_num(data_offset) {
    Some(v) => v.to_int()
    None => 0
  }
  let size_elems = nopt_num(size).map(v => v.to_int())
  match data {
    @core.JsValue::TaV(ta) => {
      let elem = ta.bytes_per_element()
      let start = off_elems * elem
      let len = match size_elems {
        Some(n) => n * elem
        None => ta.byte_length() - off_elems * elem
      }
      let size_value = @core.JsValue::NumV(len.to_double())
      let start_value = @core.JsValue::NumV(start.to_double())
      n_slice_bytes(nbytes(data), start_value, size_value)
    }
    _ => {
      let size_value = match size_elems {
        Some(n) => @core.JsValue::NumV(n.to_double())
        None => @core.JsValue::Undefined
      }
      let start_value = @core.JsValue::NumV(off_elems.to_double())
      n_slice_bytes(nbytes(data), start_value, size_value)
    }
  }
}

///|
#cfg(target = "native")
fn ffi_gpu_queue_write_buffer(
  o : GPUQueue,
  buffer : GPUBuffer,
  buffer_offset : Int32,
  data : @core.JsValue,
  data_offset : @core.JsValue,
  size : @core.JsValue,
) -> Unit {
  let bytes = nbuffer_source_bytes(data, data_offset, size)
  try {
    o.device.write_buffer(
      buffer.buffer,
      bytes.view(),
      offset=buffer_offset.to_uint64(),
    )
  } catch {
    e => abort("three gpu queue.writeBuffer: " + e.message())
  }
}

///|
#cfg(target = "native")
fn nori(
  value : @core.JsValue,
) -> (UInt32, UInt32, UInt32) {
  match value {
    @core.JsValue::NumV(v) => (v.to_uint(), 0U, 0U)
    @core.JsValue::ArrV(items) => (
      (if items.length() > 0 { nnum(items[0], 0.0) } else { 0.0 }).to_uint(),
      (if items.length() > 1 { nnum(items[1], 0.0) } else { 0.0 }).to_uint(),
      (if items.length() > 2 { nnum(items[2], 0.0) } else { 0.0 }).to_uint(),
    )
    obj => (
      nu32(obj, "x", 0U),
      nu32(obj, "y", 0U),
      nu32(obj, "z", 0U),
    )
  }
}

///|
#cfg(target = "native")
fn nsize3(
  value : @core.JsValue,
  def_w : UInt32,
  def_h : UInt32,
  def_d : UInt32,
) -> (UInt32, UInt32, UInt32) {
  match value {
    @core.JsValue::NumV(v) => (v.to_uint(), def_h, def_d)
    obj => (
      nu32(obj, "width", def_w),
      nu32(obj, "height", def_h),
      nu32(obj, "depthOrArrayLayers", def_d),
    )
  }
}

///|
#cfg(target = "native")
fn ffi_gpu_queue_write_texture(
  o : GPUQueue,
  destination : @core.JsValue,
  data : @core.JsValue,
  data_layout : @core.JsValue,
  size : @core.JsValue,
) -> Unit {
  let wrapped : GPUTexture = nget(destination, "texture").cast()
  let (x, y, z) = nori(nget(destination, "origin"))
  let layout = data_layout
  let bytes = n_slice_bytes(
    nbytes(data),
    nget(layout, "offset"),
    @core.JsValue::Undefined,
  )
  let (copy_w, copy_h, copy_d) = nsize3(size, 0U, 0U, 1U)
  let bytes_per_row = match nopt_num(nget(layout, "bytesPerRow")) {
    Some(v) => v.to_uint()
    None => copy_w * 4U
  }
  match wrapped.inner {
    GPUTextureInner::Tex(texture) => {
      try {
        o.device.write_texture(
          texture,
          bytes.view(),
          bytes_per_row=bytes_per_row,
          width?=if copy_w == 0U { None } else { Some(copy_w) },
          height?=if copy_h == 0U { None } else { Some(copy_h) },
          depth_or_array_layers=copy_d,
          mip_level=nu32(destination, "mipLevel", 0U),
          x=x,
          y=y,
          z=z,
        )
      } catch {
        e => abort("three gpu queue.writeTexture: " + e.message())
      }
    }
    GPUTextureInner::CanvasView(_) =>
      abort("three gpu native: writeTexture to a canvas texture is unsupported")
  }
}

///|
#cfg(target = "native")
let _mapped_buffers : Map[UInt32, Ref[FixedArray[Byte]]] = Map([])

///|
#cfg(target = "native")
let _mapped_write_buffers : Map[UInt32, Ref[FixedArray[Byte]]] = Map([])

///|
#cfg(target = "native")
fn ffi_gpu_buffer_map_async(
  o : GPUBuffer,
  mode : Int32,
  offset : @core.JsValue,
  size : @core.JsValue,
) -> @core.JsValue {
  let off = match nopt_num(offset) {
    Some(v) => v.to_int()
    None => 0
  }
  let bytes = try {
    o.buffer.device.read_buffer(
      o.buffer,
      offset=off.to_uint64(),
      size?=nopt_num(size).map(v => v.to_uint64())
    )
  } catch {
    e => abort("three gpu buffer.mapAsync: " + e.message())
  }
  let snapshot : Array[Byte] = []
  for byte in bytes {
    snapshot.push(byte)
  }
  let shared = Ref(FixedArray::from_array(snapshot))
  _mapped_buffers[o.buffer.handle] = shared
  if mode == 2 {
    _mapped_write_buffers[o.buffer.handle] = shared
  }
  @loaders.promise_fulfilled_value(@core.JsValue::undefined())
}

///|
#cfg(target = "native")
fn ffi_gpu_buffer_get_mapped_range(
  o : GPUBuffer,
  offset : @core.JsValue,
  size : @core.JsValue,
) -> @core.ArrayBuffer {
  let shared = match _mapped_buffers.get(o.buffer.handle) {
    Some(b) => b
    None =>
      abort("three gpu native: getMappedRange on an unmapped buffer")
  }
  ignore(offset)
  ignore(size)
  @core.ArrayBuffer::from_shared_ref(shared)
}

///|
#cfg(target = "native")
pub fn GPUBuffer::unmap(self : GPUBuffer) -> Unit {
  match _mapped_write_buffers.get(self.buffer.handle) {
    Some(shared) => {
      ignore(_mapped_write_buffers.remove(self.buffer.handle))
      let current : Array[Byte] = []
      for byte in shared.val {
        current.push(byte)
      }
      let bytes = Bytes::from_array(current)
      try {
        self.buffer.device.write_buffer(self.buffer, bytes.view())
      } catch {
        e => abort("three gpu buffer.unmap: " + e.message())
      }
    }
    None => ()
  }
  ignore(_mapped_buffers.remove(self.buffer.handle))
}

///|
#cfg(target = "native")
pub fn GPUBuffer::destroy(self : GPUBuffer) -> Unit {
  self.buffer.destroy()
}

///|
#cfg(target = "native")
pub fn GPUBuffer::size(self : GPUBuffer) -> Int32 {
  self.buffer.size.to_int()
}

///|
#cfg(target = "native")
pub fn GPUBuffer::usage(self : GPUBuffer) -> Int32 {
  self.buffer.usage.to_int()
}

///|
#cfg(target = "native")
pub fn GPUBuffer::map_state(self : GPUBuffer) -> String {
  if _mapped_buffers.contains(self.buffer.handle) {
    "mapped"
  } else {
    "unmapped"
  }
}

///|
#cfg(target = "native")
pub fn GPUBuffer::label(self : GPUBuffer) -> String {
  ignore(self)
  ""
}

///|
#cfg(target = "native")
pub fn GPUBuffer::set_label(self : GPUBuffer, _value : String) -> Unit {
  ignore(self)
}

///|
#cfg(target = "native")
fn ntexture_view_descriptor(
  value : @core.JsValue,
) -> @gpu.TextureViewDescriptor? {
  match value {
    @core.JsValue::ObjV(_) =>
      Some({
        label: nlabel(value),
        format: match nget(value, "format") {
          @core.JsValue::StrV(s) => Some(nformat(s))
          _ => None
        },
        dimension: match nget(value, "dimension") {
          @core.JsValue::StrV(s) => Some(nview_dimension(s))
          _ => None
        },
        aspect: naspect(nstr(value, "aspect", "all")),
        base_mip_level: nu32(value, "baseMipLevel", 0U),
        mip_level_count: nopt_num(nget(value, "mipLevelCount")).map(v =>
          v.to_uint()
        ),
        base_array_layer: nu32(value, "baseArrayLayer", 0U),
        array_layer_count: nopt_num(nget(value, "arrayLayerCount")).map(v =>
          v.to_uint()
        ),
      })
    _ => None
  }
}

///|
#cfg(target = "native")
fn ffi_gpu_texture_create_view(
  o : GPUTexture,
  descriptor : @core.JsValue,
) -> GPUTextureView {
  match o.inner {
    GPUTextureInner::Tex(texture) => {
      let view = try {
        texture.create_view(desc?=ntexture_view_descriptor(descriptor))
      } catch {
        e => abort("three gpu texture.createView: " + e.message())
      }
      { view, }
    }
    GPUTextureInner::CanvasView(view) => { view, }
  }
}

///|
#cfg(target = "native")
pub fn GPUTexture::create_view_js(
  self : GPUTexture,
  descriptor : @core.JsValue,
) -> GPUTextureView {
  ffi_gpu_texture_create_view(self, descriptor)
}

///|
#cfg(target = "native")
pub fn GPUTexture::destroy(self : GPUTexture) -> Unit {
  match self.inner {
    GPUTextureInner::Tex(texture) => texture.destroy()
    GPUTextureInner::CanvasView(_) => ()
  }
}

///|
#cfg(target = "native")
pub fn GPUTexture::width(self : GPUTexture) -> Int32 {
  match self.inner {
    GPUTextureInner::Tex(texture) => texture.width.to_int()
    GPUTextureInner::CanvasView(_) => self.canvas_width
  }
}

///|
#cfg(target = "native")
pub fn GPUTexture::height(self : GPUTexture) -> Int32 {
  match self.inner {
    GPUTextureInner::Tex(texture) => texture.height.to_int()
    GPUTextureInner::CanvasView(_) => self.canvas_height
  }
}

///|
#cfg(target = "native")
pub fn GPUTexture::depth_or_array_layers(self : GPUTexture) -> Int32 {
  match self.inner {
    GPUTextureInner::Tex(texture) =>
      texture.depth_or_array_layers.to_int()
    GPUTextureInner::CanvasView(_) => 1
  }
}

///|
#cfg(target = "native")
pub fn GPUTexture::mip_level_count(self : GPUTexture) -> Int32 {
  match self.inner {
    GPUTextureInner::Tex(texture) => texture.mip_level_count.to_int()
    GPUTextureInner::CanvasView(_) => 1
  }
}

///|
#cfg(target = "native")
pub fn GPUTexture::sample_count(self : GPUTexture) -> Int32 {
  match self.inner {
    GPUTextureInner::Tex(texture) => texture.sample_count.to_int()
    GPUTextureInner::CanvasView(_) => 1
  }
}

///|
#cfg(target = "native")
pub fn GPUTexture::dimension(self : GPUTexture) -> String {
  match self.inner {
    GPUTextureInner::Tex(texture) =>
      match texture.dimension {
        @gpu.D1 => "1d"
        @gpu.D2 => "2d"
        @gpu.D3 => "3d"
      }
    GPUTextureInner::CanvasView(_) => "2d"
  }
}

///|
#cfg(target = "native")
pub fn GPUTexture::format(self : GPUTexture) -> String {
  match self.inner {
    GPUTextureInner::Tex(texture) => nformat_name(texture.format)
    GPUTextureInner::CanvasView(_) => self.canvas_format
  }
}

///|
#cfg(target = "native")
pub fn GPUTexture::usage(self : GPUTexture) -> Int32 {
  match self.inner {
    GPUTextureInner::Tex(texture) => texture.usage.to_int()
    GPUTextureInner::CanvasView(_) => 16
  }
}

///|
#cfg(target = "native")
pub fn GPUTexture::label(self : GPUTexture) -> String {
  ignore(self)
  ""
}

///|
#cfg(target = "native")
pub fn GPUTexture::set_label(self : GPUTexture, _value : String) -> Unit {
  ignore(self)
}

///|
#cfg(target = "native")
fn ffi_gpu_texture_texture_binding_view_dimension(
  o : GPUTexture,
) -> @core.JsValue {
  match o.inner {
    GPUTextureInner::Tex(texture) =>
      match texture.dimension {
        @gpu.D1 => @core.JsValue::StrV("1d")
        @gpu.D2 => @core.JsValue::StrV("2d")
        @gpu.D3 => @core.JsValue::StrV("3d")
      }
    GPUTextureInner::CanvasView(_) => @core.JsValue::StrV("2d")
  }
}

///|
#cfg(target = "native")
fn ncompilation_message_value(
  message : @gpu.CompilationMessage,
) -> @core.JsValue {
  let obj : Map[String, @core.JsValue] = Map([])
  obj["message"] = @core.JsValue::StrV(message.message)
  obj["type"] = @core.JsValue::StrV(
    match message.type_ {
      @gpu.Error => "error"
      @gpu.Warning => "warning"
      @gpu.Info => "info"
    },
  )
  obj["lineNum"] = match message.line_num {
    Some(v) => @core.JsValue::NumV(v.to_double())
    None => @core.JsValue::Undefined
  }
  obj["linePos"] = match message.line_pos {
    Some(v) => @core.JsValue::NumV(v.to_double())
    None => @core.JsValue::Undefined
  }
  obj["offset"] = match message.offset {
    Some(v) => @core.JsValue::NumV(v.to_double())
    None => @core.JsValue::Undefined
  }
  obj["length"] = match message.length {
    Some(v) => @core.JsValue::NumV(v.to_double())
    None => @core.JsValue::Undefined
  }
  @core.JsValue::ObjV(obj)
}

///|
#cfg(target = "native")
fn ffi_gpu_shader_module_get_compilation_info(
  o : GPUShaderModule,
) -> @core.JsValue {
  let messages = o.module_.compilation_info().map(m =>
    ncompilation_message_value(m)
  )
  let info : GPUCompilationInfo = {
    handle: @core.JsValue::ArrV(messages),
  }
  @loaders.promise_fulfilled_value(@core.JsValue::of(info))
}

///|
#cfg(target = "native")
fn ffi_gpu_compilation_info_messages(
  o : GPUCompilationInfo,
) -> @core.JsValue {
  o.handle
}

///|
#cfg(target = "native")
pub fn GPUCompilationMessage::message(self : GPUCompilationMessage) -> String {
  nstr(self.handle, "message", "")
}

///|
#cfg(target = "native")
pub fn GPUCompilationMessage::type_(self : GPUCompilationMessage) -> String {
  nstr(self.handle, "type", "info")
}

///|
#cfg(target = "native")
pub fn GPUCompilationMessage::line_num(self : GPUCompilationMessage) -> Int32 {
  ni32(self.handle, "lineNum", 0)
}

///|
#cfg(target = "native")
pub fn GPUCompilationMessage::line_pos(self : GPUCompilationMessage) -> Int32 {
  ni32(self.handle, "linePos", 0)
}

///|
#cfg(target = "native")
pub fn GPUCompilationMessage::offset(self : GPUCompilationMessage) -> Int32 {
  ni32(self.handle, "offset", 0)
}

///|
#cfg(target = "native")
pub fn GPUCompilationMessage::length(self : GPUCompilationMessage) -> Int32 {
  ni32(self.handle, "length", 0)
}

///|
#cfg(target = "native")
pub fn GPURenderPipeline::get_bind_group_layout(
  self : GPURenderPipeline,
  index : Int32,
) -> GPUBindGroupLayout {
  let layout = try {
    self.pipeline.get_bind_group_layout(index.to_uint())
  } catch {
    e => abort("three gpu getBindGroupLayout: " + e.message())
  }
  { layout, }
}

///|
#cfg(target = "native")
pub fn GPUComputePipeline::get_bind_group_layout(
  self : GPUComputePipeline,
  index : Int32,
) -> GPUBindGroupLayout {
  let layout = try {
    self.pipeline.get_bind_group_layout(index.to_uint())
  } catch {
    e => abort("three gpu getBindGroupLayout: " + e.message())
  }
  { layout, }
}

///|
#cfg(target = "native")
pub fn GPUQuerySet::destroy(self : GPUQuerySet) -> Unit {
  self.set.destroy()
}

///|
#cfg(target = "native")
pub fn GPUQuerySet::type_(self : GPUQuerySet) -> String {
  match self.set.type_ {
    @gpu.Occlusion => "occlusion"
    @gpu.Timestamp => "timestamp"
  }
}

///|
#cfg(target = "native")
pub fn GPUQuerySet::count(self : GPUQuerySet) -> Int32 {
  self.set.count.to_int()
}

///|
#cfg(target = "native")
fn ncolor_value(value : @core.JsValue) -> @gpu.Color {
  match value {
    @core.JsValue::ObjV(_) => {
      r: nnum(nget(value, "r"), 0.0),
      g: nnum(nget(value, "g"), 0.0),
      b: nnum(nget(value, "b"), 0.0),
      a: nnum(nget(value, "a"), 1.0),
    }
    _ => { r: 0.0, g: 0.0, b: 0.0, a: 0.0, }
  }
}

///|
#cfg(target = "native")
fn ncolor_attachment(
  value : @core.JsValue,
) -> @gpu.ColorAttachment? {
  match value {
    @core.JsValue::ObjV(_) => {
      let clear_value = nget(value, "clearValue")
      let load = nload_op(
        nstr(value, "loadOp", ""),
        !clear_value.is_undefined(),
      )
      let wrapped_view = nget(value, "view")
      match wrapped_view {
        @core.JsValue::ObjV(_) => {
          let view : GPUTextureView = wrapped_view.cast()
          let resolve_target = match nget(value, "resolveTarget") {
            @core.JsValue::ObjV(_) => {
              let rt : GPUTextureView = nget(value, "resolveTarget").cast()
              Some(rt.view.handle)
            }
            _ => None
          }
          Some({
            view: view.view.handle,
            resolve_target,
            load,
            store: nstore_op(nstr(value, "storeOp", "")),
            clear: ncolor_value(clear_value),
          })
        }
        _ => None
      }
    }
    @core.JsValue::ObjV(_) => None
    _ => None
  }
}

///|
#cfg(target = "native")
fn ndepth_stencil_attachment(
  value : @core.JsValue,
) -> @gpu.DepthStencilAttachment? {
  match value {
    @core.JsValue::ObjV(_) => {
      let wrapped_view = nget(value, "view")
      match wrapped_view {
        @core.JsValue::ObjV(_) => {
          let view : GPUTextureView = wrapped_view.cast()
          let depth : @gpu.DepthOps? = if nget(value, "depthLoadOp").is_undefined() &&
            nget(value, "depthStoreOp").is_undefined() &&
            nget(value, "depthClearValue").is_undefined() {
            None
          } else {
            Some({
              load: nload_op(
                nstr(value, "depthLoadOp", ""),
                nget(value, "depthClearValue") is @core.JsValue::NumV(_),
              ),
              store: nstore_op(nstr(value, "depthStoreOp", "")),
              clear_value: Float::from_double(
                nnum(nget(value, "depthClearValue"), 0.0),
              ),
            })
          }
          let stencil : @gpu.StencilOps? = if nget(value, "stencilLoadOp").is_undefined() &&
            nget(value, "stencilStoreOp").is_undefined() {
            None
          } else {
            Some({
              load: nload_op(
                nstr(value, "stencilLoadOp", ""),
                nget(value, "stencilClearValue") is @core.JsValue::NumV(_),
              ),
              store: nstore_op(nstr(value, "stencilStoreOp", "")),
              clear_value: ni32(value, "stencilClearValue", 0).to_uint(),
            })
          }
          Some({
            view: view.view.handle,
            depth,
            stencil,
          })
        }
        _ => None
      }
    }
    _ => None
  }
}

///|
#cfg(target = "native")
fn ntimestamp_writes(value : @core.JsValue) -> @gpu.TimestampWrites? {
  match value {
    @core.JsValue::ObjV(_) => {
      let wrapped : GPUQuerySet = nget(value, "querySet").cast()
      let begin_index = nopt_num(nget(value, "beginningOfPassWriteIndex")).map(
        v => v.to_uint(),
      )
      let end_index = nopt_num(nget(value, "endOfPassWriteIndex")).map(
        v => v.to_uint(),
      )
      let writes : @gpu.TimestampWrites = {
        query_set: wrapped.set.handle,
        beginning_of_pass_write_index: begin_index,
        end_of_pass_write_index: end_index,
      }
      Some(writes)
    }
    _ => None
  }
}

///|
#cfg(target = "native")
fn ffi_gpu_command_encoder_begin_render_pass(
  o : GPUCommandEncoder,
  descriptor : @core.JsValue,
) -> GPURenderPassEncoder {
  let color_attachments = nitems(descriptor, "colorAttachments").map(a =>
    ncolor_attachment(a)
  )
  let query_wrapped = match nget(descriptor, "occlusionQuerySet") {
    @core.JsValue::ObjV(_) => {
      let wrapped : GPUQuerySet = nget(descriptor, "occlusionQuerySet").cast()
      Some(wrapped.set)
    }
    _ => None
  }
  let pass = try {
    o.encoder.begin_render_pass(
      color_attachments,
      depth_stencil_attachment?=ndepth_stencil_attachment(
        nget(descriptor, "depthStencilAttachment"),
      ),
      timestamp_writes?=ntimestamp_writes(nget(descriptor, "timestampWrites")),
      occlusion_query_set?=query_wrapped,
      label?=nlabel(descriptor),
    )
  } catch {
    e => abort("three gpu beginRenderPass: " + e.message())
  }
  { pass, }
}

///|
#cfg(target = "native")
fn ffi_gpu_command_encoder_begin_compute_pass(
  o : GPUCommandEncoder,
  descriptor : @core.JsValue,
) -> GPUComputePassEncoder {
  let pass = try {
    o.encoder.begin_compute_pass(
      timestamp_writes?=ntimestamp_writes(nget(descriptor, "timestampWrites")),
      label?=nlabel(descriptor),
    )
  } catch {
    e => abort("three gpu beginComputePass: " + e.message())
  }
  { pass, }
}

///|
#cfg(target = "native")
fn ncopy_origin(value : @core.JsValue) -> (UInt32, UInt32, UInt32) {
  nori(value)
}

///|
#cfg(target = "native")
fn ntexel_copy(
  value : @core.JsValue,
) -> (GPUTexture, UInt32, (UInt32, UInt32), UInt32) {
  let wrapped : GPUTexture = nget(value, "texture").cast()
  match wrapped.inner {
    GPUTextureInner::Tex(texture) => {
      let (x, y, z) = ncopy_origin(nget(value, "origin"))
      (
        {
          inner: GPUTextureInner::Tex(texture),
          canvas_width: 0,
          canvas_height: 0,
          canvas_format: "",
        },
        nu32(value, "mipLevel", 0U),
        (x, y),
        z,
      )
    }
    GPUTextureInner::CanvasView(_) =>
      abort("three gpu native: texture copies involving canvas textures are unsupported")
  }
}

///|
#cfg(target = "native")
fn nbuffer_copy(
  value : @core.JsValue,
) -> (@gpu.GpuBuffer, UInt64, UInt32?, UInt32?) {
  let wrapped : GPUBuffer = nget(value, "buffer").cast()
  (
    wrapped.buffer,
    nu64(value, "offset", 0UL),
    nopt_num(nget(value, "bytesPerRow")).map(v => v.to_uint()),
    nopt_num(nget(value, "rowsPerImage")).map(v => v.to_uint()),
  )
}

///|
#cfg(target = "native")
pub fn GPUCommandEncoder::copy_buffer_to_buffer(
  self : GPUCommandEncoder,
  source : GPUBuffer,
  source_offset : Int32,
  destination : GPUBuffer,
  destination_offset : Int32,
  size : Int32,
) -> Unit {
  try {
    self.encoder.copy_buffer_to_buffer(
      source.buffer,
      source_offset=source_offset.to_uint64(),
      destination.buffer,
      destination_offset=destination_offset.to_uint64(),
      size=size.to_uint64(),
    )
  } catch {
    e => abort("three gpu copyBufferToBuffer: " + e.message())
  }
}

///|
#cfg(target = "native")
fn ffi_gpu_command_encoder_copy_buffer_to_texture(
  o : GPUCommandEncoder,
  source : @core.JsValue,
  destination : @core.JsValue,
  copy_size : @core.JsValue,
) -> Unit {
  let (buffer, buffer_offset, bytes_per_row, rows_per_image) = nbuffer_copy(
    source,
  )
  let (dest_wrapped, mip_level, origin, origin_z) = ntexel_copy(destination)
  let (w, h, d) = nsize3(copy_size, 0U, 0U, 1U)
  match dest_wrapped.inner {
    GPUTextureInner::Tex(texture) => {
      try {
        o.encoder.copy_buffer_to_texture(
          buffer,
          buffer_offset=buffer_offset,
          bytes_per_row?=bytes_per_row,
          rows_per_image?=rows_per_image,
          texture,
          mip_level=mip_level,
          origin=origin,
          origin_z=origin_z,
          width?=if w == 0U { None } else { Some(w) },
          height?=if h == 0U { None } else { Some(h) },
          depth_or_array_layers=d,
        )
      } catch {
        e => abort("three gpu copyBufferToTexture: " + e.message())
      }
    }
    GPUTextureInner::CanvasView(_) => ()
  }
}

///|
#cfg(target = "native")
fn ffi_gpu_command_encoder_copy_texture_to_buffer(
  o : GPUCommandEncoder,
  source : @core.JsValue,
  destination : @core.JsValue,
  copy_size : @core.JsValue,
) -> Unit {
  let (src_wrapped, mip_level, origin, origin_z) = ntexel_copy(source)
  let (buffer, buffer_offset, bytes_per_row, rows_per_image) = nbuffer_copy(
    destination,
  )
  let (w, h, d) = nsize3(copy_size, 0U, 0U, 1U)
  match src_wrapped.inner {
    GPUTextureInner::Tex(texture) => {
      try {
        o.encoder.copy_texture_to_buffer(
          texture,
          mip_level=mip_level,
          origin=origin,
          origin_z=origin_z,
          width?=if w == 0U { None } else { Some(w) },
          height?=if h == 0U { None } else { Some(h) },
          depth_or_array_layers=d,
          buffer,
          buffer_offset=buffer_offset,
          bytes_per_row?=bytes_per_row,
          rows_per_image?=rows_per_image,
        )
      } catch {
        e => abort("three gpu copyTextureToBuffer: " + e.message())
      }
    }
    GPUTextureInner::CanvasView(_) => ()
  }
}

///|
#cfg(target = "native")
fn ffi_gpu_command_encoder_copy_texture_to_texture(
  o : GPUCommandEncoder,
  source : @core.JsValue,
  destination : @core.JsValue,
  copy_size : @core.JsValue,
) -> Unit {
  let (src_wrapped, src_mip, src_origin, src_z) = ntexel_copy(source)
  let (dst_wrapped, dst_mip, dst_origin, dst_z) = ntexel_copy(destination)
  let (w, h, d) = nsize3(copy_size, 0U, 0U, 1U)
  match (src_wrapped.inner, dst_wrapped.inner) {
    (GPUTextureInner::Tex(src), GPUTextureInner::Tex(dst)) => {
      try {
        o.encoder.copy_texture_to_texture(
          src,
          source_mip_level=src_mip,
          source_origin=src_origin,
          source_origin_z=src_z,
          dst,
          destination_mip_level=dst_mip,
          destination_origin=dst_origin,
          destination_origin_z=dst_z,
          width?=if w == 0U { None } else { Some(w) },
          height?=if h == 0U { None } else { Some(h) },
          depth_or_array_layers=d,
        )
      } catch {
        e => abort("three gpu copyTextureToTexture: " + e.message())
      }
    }
    _ => abort("three gpu native: texture-to-texture copies involving canvas textures are unsupported")
  }
}

///|
#cfg(target = "native")
fn ffi_gpu_command_encoder_clear_buffer(
  o : GPUCommandEncoder,
  buffer : GPUBuffer,
  offset : @core.JsValue,
  size : @core.JsValue,
) -> Unit {
  try {
    o.encoder.clear_buffer(
      buffer.buffer,
      offset=nu64_from(offset),
      size?=nopt_num(size).map(v => v.to_uint64())
    )
  } catch {
    e => abort("three gpu clearBuffer: " + e.message())
  }
}

///|
#cfg(target = "native")
fn nu64_from(value : @core.JsValue) -> UInt64 {
  match nopt_num(value) {
    Some(v) => v.to_uint64()
    None => 0UL
  }
}

///|
#cfg(target = "native")
pub fn GPUCommandEncoder::resolve_query_set(
  self : GPUCommandEncoder,
  query_set : GPUQuerySet,
  first_query : Int32,
  query_count : Int32,
  destination : GPUBuffer,
  destination_offset : Int32,
) -> Unit {
  try {
    self.encoder.resolve_query_set(
      query_set.set,
      first_query=first_query.to_uint(),
      query_count=query_count.to_uint(),
      destination.buffer,
      destination_offset=destination_offset.to_uint64(),
    )
  } catch {
    e => abort("three gpu resolveQuerySet: " + e.message())
  }
}

///|
#cfg(target = "native")
fn ffi_gpu_command_encoder_finish(
  o : GPUCommandEncoder,
  _descriptor : @core.JsValue,
) -> GPUCommandBuffer {
  let buffer = try {
    o.encoder.finish()
  } catch {
    e => abort("three gpu finish: " + e.message())
  }
  { buffer, }
}

///|
#cfg(target = "native")
pub fn GPURenderPassEncoder::set_pipeline(
  self : GPURenderPassEncoder,
  pipeline : GPURenderPipeline,
) -> Unit {
  try {
    self.pass.set_pipeline(pipeline.pipeline)
  } catch {
    e => abort("three gpu setPipeline: " + e.message())
  }
}

///|
#cfg(target = "native")
pub fn GPURenderPassEncoder::set_bind_group(
  self : GPURenderPassEncoder,
  index : Int32,
  bind_group : GPUBindGroup,
) -> Unit {
  try {
    self.pass.set_bind_group(index.to_uint(), bind_group.group)
  } catch {
    e => abort("three gpu setBindGroup: " + e.message())
  }
}

///|
#cfg(target = "native")
fn ffi_gpu_render_pass_encoder_set_index_buffer(
  o : GPURenderPassEncoder,
  buffer : GPUBuffer,
  index_format : String,
  offset : @core.JsValue,
  size : @core.JsValue,
) -> Unit {
  let format = match @gpu.IndexFormat::parse(index_format) {
    Some(f) => f
    None => abort(nfail_enum("index format", index_format))
  }
  try {
    o.pass.set_index_buffer(
      buffer.buffer,
      format,
      offset=nu64_from(offset),
      size?=nopt_num(size).map(v => v.to_uint64())
    )
  } catch {
    e => abort("three gpu setIndexBuffer: " + e.message())
  }
}

///|
#cfg(target = "native")
fn ffi_gpu_render_pass_encoder_set_vertex_buffer(
  o : GPURenderPassEncoder,
  slot : Int32,
  buffer : GPUBuffer,
  offset : @core.JsValue,
  size : @core.JsValue,
) -> Unit {
  try {
    o.pass.set_vertex_buffer(
      slot.to_uint(),
      buffer.buffer,
      offset=nu64_from(offset),
      size?=nopt_num(size).map(v => v.to_uint64())
    )
  } catch {
    e => abort("three gpu setVertexBuffer: " + e.message())
  }
}

///|
#cfg(target = "native")
fn nopt_u32_value(value : @core.JsValue, def : UInt32) -> UInt32 {
  match nopt_num(value) {
    Some(v) => v.to_uint()
    None => def
  }
}

///|
#cfg(target = "native")
fn ffi_gpu_render_pass_encoder_draw(
  o : GPURenderPassEncoder,
  vertex_count : Int32,
  instance_count : @core.JsValue,
  first_vertex : @core.JsValue,
  first_instance : @core.JsValue,
) -> Unit {
  try {
    o.pass.draw(
      vertex_count.to_uint(),
      instance_count=nopt_u32_value(instance_count, 1U),
      first_vertex=nopt_u32_value(first_vertex, 0U),
      first_instance=nopt_u32_value(first_instance, 0U),
    )
  } catch {
    e => abort("three gpu draw: " + e.message())
  }
}

///|
#cfg(target = "native")
fn ffi_gpu_render_pass_encoder_draw_indexed(
  o : GPURenderPassEncoder,
  index_count : Int32,
  instance_count : @core.JsValue,
  first_index : @core.JsValue,
  base_vertex : @core.JsValue,
  first_instance : @core.JsValue,
) -> Unit {
  try {
    o.pass.draw_indexed(
      index_count.to_uint(),
      instance_count=nopt_u32_value(instance_count, 1U),
      first_index=nopt_u32_value(first_index, 0U),
      base_vertex=match nopt_num(base_vertex) {
        Some(v) => v.to_int()
        None => 0
      },
      first_instance=nopt_u32_value(first_instance, 0U),
    )
  } catch {
    e => abort("three gpu drawIndexed: " + e.message())
  }
}

///|
#cfg(target = "native")
pub fn GPURenderPassEncoder::draw_indirect(
  self : GPURenderPassEncoder,
  indirect_buffer : GPUBuffer,
  indirect_offset : Int32,
) -> Unit {
  try {
    self.pass.draw_indirect(
      indirect_buffer.buffer,
      indirect_offset=indirect_offset.to_uint64(),
    )
  } catch {
    e => abort("three gpu drawIndirect: " + e.message())
  }
}

///|
#cfg(target = "native")
pub fn GPURenderPassEncoder::draw_indexed_indirect(
  self : GPURenderPassEncoder,
  indirect_buffer : GPUBuffer,
  indirect_offset : Int32,
) -> Unit {
  try {
    self.pass.draw_indexed_indirect(
      indirect_buffer.buffer,
      indirect_offset=indirect_offset.to_uint64(),
    )
  } catch {
    e => abort("three gpu drawIndexedIndirect: " + e.message())
  }
}

///|
#cfg(target = "native")
pub fn GPURenderPassEncoder::set_viewport(
  self : GPURenderPassEncoder,
  x : Double,
  y : Double,
  width : Double,
  height : Double,
  min_depth : Double,
  max_depth : Double,
) -> Unit {
  try {
    self.pass.set_viewport(
      Float::from_double(x),
      Float::from_double(y),
      Float::from_double(width),
      Float::from_double(height),
      min_depth=Float::from_double(min_depth),
      max_depth=Float::from_double(max_depth),
    )
  } catch {
    e => abort("three gpu setViewport: " + e.message())
  }
}

///|
#cfg(target = "native")
pub fn GPURenderPassEncoder::set_scissor_rect(
  self : GPURenderPassEncoder,
  x : Int32,
  y : Int32,
  width : Int32,
  height : Int32,
) -> Unit {
  try {
    self.pass.set_scissor_rect(
      x.to_uint(),
      y.to_uint(),
      width.to_uint(),
      height.to_uint(),
    )
  } catch {
    e => abort("three gpu setScissorRect: " + e.message())
  }
}

///|
#cfg(target = "native")
fn ffi_gpu_render_pass_encoder_set_blend_constant(
  o : GPURenderPassEncoder,
  color : @core.JsValue,
) -> Unit {
  try {
    o.pass.set_blend_constant(ncolor_value(color))
  } catch {
    e => abort("three gpu setBlendConstant: " + e.message())
  }
}

///|
#cfg(target = "native")
fn ffi_gpu_render_pass_encoder_set_stencil_reference(
  o : GPURenderPassEncoder,
  reference : @core.JsValue,
) -> Unit {
  try {
    o.pass.set_stencil_reference(nopt_u32_value(reference, 0U))
  } catch {
    e => abort("three gpu setStencilReference: " + e.message())
  }
}

///|
#cfg(target = "native")
pub fn GPURenderPassEncoder::begin_occlusion_query(
  self : GPURenderPassEncoder,
  query_index : Int32,
) -> Unit {
  try {
    self.pass.begin_occlusion_query(query_index.to_uint())
  } catch {
    e => abort("three gpu beginOcclusionQuery: " + e.message())
  }
}

///|
#cfg(target = "native")
pub fn GPURenderPassEncoder::end_occlusion_query(
  self : GPURenderPassEncoder,
) -> Unit {
  try {
    self.pass.end_occlusion_query()
  } catch {
    e => abort("three gpu endOcclusionQuery: " + e.message())
  }
}

///|
#cfg(target = "native")
fn ffi_gpu_render_pass_encoder_execute_bundles(
  o : GPURenderPassEncoder,
  bundles : @core.JsValue,
) -> Unit {
  let wrapped_bundles = nitems_from(bundles).map(v => {
    let wrapped : GPURenderBundle = v.cast()
    wrapped.bundle
  })
  try {
    o.pass.execute_bundles(wrapped_bundles)
  } catch {
    e => abort("three gpu executeBundles: " + e.message())
  }
}

///|
#cfg(target = "native")
pub fn GPURenderPassEncoder::end(self : GPURenderPassEncoder) -> Unit {
  try {
    self.pass.end()
  } catch {
    e => abort("three gpu pass.end: " + e.message())
  }
}

///|
#cfg(target = "native")
pub fn GPUComputePassEncoder::set_pipeline(
  self : GPUComputePassEncoder,
  pipeline : GPUComputePipeline,
) -> Unit {
  try {
    self.pass.set_pipeline(pipeline.pipeline)
  } catch {
    e => abort("three gpu setPipeline: " + e.message())
  }
}

///|
#cfg(target = "native")
pub fn GPUComputePassEncoder::set_bind_group(
  self : GPUComputePassEncoder,
  index : Int32,
  bind_group : GPUBindGroup,
) -> Unit {
  try {
    self.pass.set_bind_group(index.to_uint(), bind_group.group)
  } catch {
    e => abort("three gpu setBindGroup: " + e.message())
  }
}

///|
#cfg(target = "native")
fn ffi_gpu_compute_pass_encoder_dispatch_workgroups(
  o : GPUComputePassEncoder,
  workgroup_count_x : Int32,
  workgroup_count_y : @core.JsValue,
  workgroup_count_z : @core.JsValue,
) -> Unit {
  try {
    o.pass.dispatch_workgroups(
      workgroup_count_x.to_uint(),
      y=nopt_u32_value(workgroup_count_y, 1U),
      z=nopt_u32_value(workgroup_count_z, 1U),
    )
  } catch {
    e => abort("three gpu dispatchWorkgroups: " + e.message())
  }
}

///|
#cfg(target = "native")
pub fn GPUComputePassEncoder::dispatch_workgroups_indirect(
  self : GPUComputePassEncoder,
  indirect_buffer : GPUBuffer,
  indirect_offset : Int32,
) -> Unit {
  try {
    self.pass.dispatch_workgroups_indirect(
      indirect_buffer.buffer,
      indirect_offset=indirect_offset.to_uint64(),
    )
  } catch {
    e => abort("three gpu dispatchWorkgroupsIndirect: " + e.message())
  }
}

///|
#cfg(target = "native")
pub fn GPUComputePassEncoder::end(self : GPUComputePassEncoder) -> Unit {
  try {
    self.pass.end()
  } catch {
    e => abort("three gpu computePass.end: " + e.message())
  }
}

///|
#cfg(target = "native")
pub fn GPURenderBundleEncoder::set_pipeline(
  self : GPURenderBundleEncoder,
  pipeline : GPURenderPipeline,
) -> Unit {
  try {
    self.encoder.set_pipeline(pipeline.pipeline)
  } catch {
    e => abort("three gpu setPipeline: " + e.message())
  }
}

///|
#cfg(target = "native")
pub fn GPURenderBundleEncoder::set_bind_group(
  self : GPURenderBundleEncoder,
  index : Int32,
  bind_group : GPUBindGroup,
) -> Unit {
  try {
    self.encoder.set_bind_group(index.to_uint(), bind_group.group)
  } catch {
    e => abort("three gpu setBindGroup: " + e.message())
  }
}

///|
#cfg(target = "native")
fn ffi_gpu_render_bundle_encoder_set_index_buffer(
  o : GPURenderBundleEncoder,
  buffer : GPUBuffer,
  index_format : String,
  offset : @core.JsValue,
  size : @core.JsValue,
) -> Unit {
  let format = match @gpu.IndexFormat::parse(index_format) {
    Some(f) => f
    None => abort(nfail_enum("index format", index_format))
  }
  try {
    o.encoder.set_index_buffer(
      buffer.buffer,
      format,
      offset=nu64_from(offset),
      size?=nopt_num(size).map(v => v.to_uint64())
    )
  } catch {
    e => abort("three gpu setIndexBuffer: " + e.message())
  }
}

///|
#cfg(target = "native")
fn ffi_gpu_render_bundle_encoder_set_vertex_buffer(
  o : GPURenderBundleEncoder,
  slot : Int32,
  buffer : GPUBuffer,
  offset : @core.JsValue,
  size : @core.JsValue,
) -> Unit {
  try {
    o.encoder.set_vertex_buffer(
      slot.to_uint(),
      buffer.buffer,
      offset=nu64_from(offset),
      size?=nopt_num(size).map(v => v.to_uint64())
    )
  } catch {
    e => abort("three gpu setVertexBuffer: " + e.message())
  }
}

///|
#cfg(target = "native")
fn ffi_gpu_render_bundle_encoder_draw(
  o : GPURenderBundleEncoder,
  vertex_count : Int32,
  instance_count : @core.JsValue,
  first_vertex : @core.JsValue,
  first_instance : @core.JsValue,
) -> Unit {
  try {
    o.encoder.draw(
      vertex_count.to_uint(),
      instance_count=nopt_u32_value(instance_count, 1U),
      first_vertex=nopt_u32_value(first_vertex, 0U),
      first_instance=nopt_u32_value(first_instance, 0U),
    )
  } catch {
    e => abort("three gpu draw: " + e.message())
  }
}

///|
#cfg(target = "native")
fn ffi_gpu_render_bundle_encoder_draw_indexed(
  o : GPURenderBundleEncoder,
  index_count : Int32,
  instance_count : @core.JsValue,
  first_index : @core.JsValue,
  base_vertex : @core.JsValue,
  first_instance : @core.JsValue,
) -> Unit {
  try {
    o.encoder.draw_indexed(
      index_count.to_uint(),
      instance_count=nopt_u32_value(instance_count, 1U),
      first_index=nopt_u32_value(first_index, 0U),
      base_vertex=match nopt_num(base_vertex) {
        Some(v) => v.to_int()
        None => 0
      },
      first_instance=nopt_u32_value(first_instance, 0U),
    )
  } catch {
    e => abort("three gpu drawIndexed: " + e.message())
  }
}

///|
#cfg(target = "native")
pub fn GPURenderBundleEncoder::draw_indirect(
  self : GPURenderBundleEncoder,
  indirect_buffer : GPUBuffer,
  indirect_offset : Int32,
) -> Unit {
  try {
    self.encoder.draw_indirect(
      indirect_buffer.buffer,
      indirect_offset=indirect_offset.to_uint64(),
    )
  } catch {
    e => abort("three gpu drawIndirect: " + e.message())
  }
}

///|
#cfg(target = "native")
pub fn GPURenderBundleEncoder::draw_indexed_indirect(
  self : GPURenderBundleEncoder,
  indirect_buffer : GPUBuffer,
  indirect_offset : Int32,
) -> Unit {
  try {
    self.encoder.draw_indexed_indirect(
      indirect_buffer.buffer,
      indirect_offset=indirect_offset.to_uint64(),
    )
  } catch {
    e => abort("three gpu drawIndexedIndirect: " + e.message())
  }
}

///|
#cfg(target = "native")
fn ffi_gpu_render_bundle_encoder_finish(
  o : GPURenderBundleEncoder,
  _descriptor : @core.JsValue,
) -> GPURenderBundle {
  let bundle = try {
    o.encoder.finish()
  } catch {
    e => abort("three gpu bundle.finish: " + e.message())
  }
  { bundle, }
}

///|
#cfg(target = "native")
fn ffi_gpu_canvas_context_configure(
  o : GPUCanvasContext,
  configuration : @core.JsValue,
) -> Unit {
  let view_formats = nitems(configuration, "viewFormats").map(v =>
    match v {
      @core.JsValue::StrV(s) => nformat(s)
      _ => abort("three gpu native: viewFormats entries must be strings")
    }
  )
  try {
    o.context.configure(
      width=o.context.width(),
      height=o.context.height(),
      format?=match nget(configuration, "format") {
        @core.JsValue::StrV(s) => Some(nformat(s))
        _ => None
      },
      usage?=match nopt_num(nget(configuration, "usage")) {
        Some(v) => Some(v.to_uint())
        None => None
      },
      view_formats?=if view_formats.length() == 0 {
        None
      } else {
        Some(view_formats)
      },
    )
  } catch {
    e => abort("three gpu canvasContext.configure: " + e.message())
  }
}

///|
#cfg(target = "native")
pub fn GPUCanvasContext::unconfigure(self : GPUCanvasContext) -> Unit {
  self.context.unconfigure()
}

///|
#cfg(target = "native")
pub fn GPUCanvasContext::get_current_texture(
  self : GPUCanvasContext,
) -> GPUTexture {
  let view = try {
    self.context.get_current_texture_view()
  } catch {
    e => abort("three gpu getCurrentTexture: " + e.message())
  }
  {
    inner: GPUTextureInner::CanvasView(view),
    canvas_width: self.context.width().to_int(),
    canvas_height: self.context.height().to_int(),
    canvas_format: nformat_name(self.context.format()),
  }
}

///|
#cfg(target = "native")
fn ffi_gpu_device_lost(o : GPUDevice) -> @core.JsValue {
  ignore(o)
  @loaders.promise_pending_value()
}

///|
#cfg(target = "native")
pub fn GPUDeviceLostInfo::reason(self : GPUDeviceLostInfo) -> String {
  nstr(self.handle, "reason", "unknown")
}

///|
#cfg(target = "native")
pub fn GPUDeviceLostInfo::message(self : GPUDeviceLostInfo) -> String {
  nstr(self.handle, "message", "")
}

///|
#cfg(target = "native")
pub fn GPUError::message(self : GPUError) -> String {
  nstr(self.handle, "message", "")
}

///|
#cfg(target = "native")
pub fn GPUError::type_name(self : GPUError) -> String {
  nstr(self.handle, "type", "GPUValidationError")
}

///|
#cfg(target = "native")
fn ffi_error_message(err : @core.JsValue) -> @core.JsValue {
  match err.get("message") {
    @core.JsValue::StrV(s) => @core.JsValue::StrV(s)
    _ => err
  }
}

///|
#cfg(target = "native")
pub fn GPUUncapturedErrorEvent::error(
  self : GPUUncapturedErrorEvent,
) -> GPUError {
  { handle: self.handle, }
}

///|
#cfg(target = "native")
pub fn is_render_bundle_encoder(_value : @core.JsValue) -> Bool {
  false
}

///|
#cfg(target = "native")
pub fn has_set_blend_constant(_pass : @core.JsValue) -> Bool {
  true
}

///|
#cfg(target = "native")
pub fn has_texture_usage_transient_attachment() -> Bool {
  false
}

///|
#cfg(target = "native")
pub fn GPUQueue::has_copy_element_image_to_texture(
  self : GPUQueue,
) -> Bool {
  ignore(self)
  false
}

///|
#cfg(target = "native")
pub fn GPUQueue::copy_element_image_to_texture_length(
  self : GPUQueue,
) -> Int32 {
  ignore(self)
  0
}

///|
#cfg(target = "native")
pub fn big_uint64_is_zero(
  buffer : @core.ArrayBuffer,
  index : Int32,
) -> Bool {
  buffer.u64_at(index) == 0UL
}

///|
#cfg(target = "native")
pub fn big_uint64_difference(
  buffer : @core.ArrayBuffer,
  start : Int32,
  end : Int32,
) -> Double {
  let diff = buffer.u64_at(end) - buffer.u64_at(start)
  diff.to_double()
}

///|
#cfg(target = "native")
pub fn json_stringify(value : @core.JsValue) -> String {
  @json.Json::stringify(value.to_json())
}
