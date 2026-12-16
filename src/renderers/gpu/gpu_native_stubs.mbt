// Native-target stubs for WebGPU binding externs without a real
// native twin yet (see gpu_native_api.mbt for the @gpu-backed
// implementations). Calling these on native is a bug.

///|
#cfg(target = "native")
fn ffi_gpu_request_adapter( o : GPU, options : @core.JsValue, ) -> @core.JsValue {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPU::get_preferred_canvas_format(self : GPU) -> String {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
fn ffi_gpu_wgsl_language_features(o : GPU) -> @core.JsValue {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn WGSLLanguageFeatures::has( self : WGSLLanguageFeatures, name : String, ) -> Bool {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
fn ffi_gpu_adapter_request_device( o : GPUAdapter, descriptor : @core.JsValue, ) -> @core.JsValue {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUAdapter::features( self : GPUAdapter, ) -> GPUSupportedFeatures {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUAdapter::limits(self : GPUAdapter) -> GPUSupportedLimits {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUAdapter::info(self : GPUAdapter) -> GPUAdapterInfo {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUAdapterInfo::vendor(self : GPUAdapterInfo) -> String {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUAdapterInfo::architecture( self : GPUAdapterInfo, ) -> String {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUAdapterInfo::device(self : GPUAdapterInfo) -> String {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUAdapterInfo::description(self : GPUAdapterInfo) -> String {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUSupportedFeatures::has( self : GPUSupportedFeatures, name : String, ) -> Bool {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUSupportedLimits::max_texture_dimension1d( self : GPUSupportedLimits, ) -> Double {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUSupportedLimits::max_texture_dimension2d( self : GPUSupportedLimits, ) -> Double {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUSupportedLimits::max_texture_dimension3d( self : GPUSupportedLimits, ) -> Double {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUSupportedLimits::max_texture_array_layers( self : GPUSupportedLimits, ) -> Double {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUSupportedLimits::max_bind_groups( self : GPUSupportedLimits, ) -> Double {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUSupportedLimits::max_bind_groups_plus_vertex_buffers( self : GPUSupportedLimits, ) -> Double {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUSupportedLimits::max_bindings_per_bind_group( self : GPUSupportedLimits, ) -> Double {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUSupportedLimits::max_dynamic_uniform_buffers_per_pipeline_layout( self : GPUSupportedLimits, ) -> Double {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUSupportedLimits::max_dynamic_storage_buffers_per_pipeline_layout( self : GPUSupportedLimits, ) -> Double {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUSupportedLimits::max_sampled_textures_per_shader_stage( self : GPUSupportedLimits, ) -> Double {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUSupportedLimits::max_samplers_per_shader_stage( self : GPUSupportedLimits, ) -> Double {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUSupportedLimits::max_storage_buffers_per_shader_stage( self : GPUSupportedLimits, ) -> Double {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUSupportedLimits::max_storage_textures_per_shader_stage( self : GPUSupportedLimits, ) -> Double {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUSupportedLimits::max_uniform_buffers_per_shader_stage( self : GPUSupportedLimits, ) -> Double {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUSupportedLimits::max_uniform_buffer_binding_size( self : GPUSupportedLimits, ) -> Double {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUSupportedLimits::max_storage_buffer_binding_size( self : GPUSupportedLimits, ) -> Double {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUSupportedLimits::min_uniform_buffer_offset_alignment( self : GPUSupportedLimits, ) -> Double {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUSupportedLimits::min_storage_buffer_offset_alignment( self : GPUSupportedLimits, ) -> Double {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUSupportedLimits::max_vertex_buffers( self : GPUSupportedLimits, ) -> Double {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUSupportedLimits::max_buffer_size( self : GPUSupportedLimits, ) -> Double {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUSupportedLimits::max_vertex_attributes( self : GPUSupportedLimits, ) -> Double {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUSupportedLimits::max_vertex_buffer_array_stride( self : GPUSupportedLimits, ) -> Double {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUSupportedLimits::max_inter_stage_shader_variables( self : GPUSupportedLimits, ) -> Double {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUSupportedLimits::max_color_attachments( self : GPUSupportedLimits, ) -> Double {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUSupportedLimits::max_color_attachment_bytes_per_sample( self : GPUSupportedLimits, ) -> Double {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUSupportedLimits::max_compute_workgroup_storage_size( self : GPUSupportedLimits, ) -> Double {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUSupportedLimits::max_compute_invocations_per_workgroup( self : GPUSupportedLimits, ) -> Double {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUSupportedLimits::max_compute_workgroup_size_x( self : GPUSupportedLimits, ) -> Double {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUSupportedLimits::max_compute_workgroup_size_y( self : GPUSupportedLimits, ) -> Double {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUSupportedLimits::max_compute_workgroup_size_z( self : GPUSupportedLimits, ) -> Double {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUSupportedLimits::max_compute_workgroups_per_dimension( self : GPUSupportedLimits, ) -> Double {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUDevice::destroy(self : GPUDevice) -> Unit {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
fn ffi_gpu_device_create_buffer( o : GPUDevice, descriptor : @core.JsValue, ) -> GPUBuffer {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
fn ffi_gpu_device_create_texture( o : GPUDevice, descriptor : @core.JsValue, ) -> GPUTexture {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
fn ffi_gpu_device_create_sampler( o : GPUDevice, descriptor : @core.JsValue, ) -> GPUSampler {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
fn ffi_gpu_device_import_external_texture( o : GPUDevice, descriptor : @core.JsValue, ) -> GPUExternalTexture {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
fn ffi_gpu_device_create_bind_group_layout( o : GPUDevice, descriptor : @core.JsValue, ) -> GPUBindGroupLayout {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
fn ffi_gpu_device_create_pipeline_layout( o : GPUDevice, descriptor : @core.JsValue, ) -> GPUPipelineLayout {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
fn ffi_gpu_device_create_bind_group( o : GPUDevice, descriptor : @core.JsValue, ) -> GPUBindGroup {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
fn ffi_gpu_device_create_shader_module( o : GPUDevice, descriptor : @core.JsValue, ) -> GPUShaderModule {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
fn ffi_gpu_device_create_compute_pipeline( o : GPUDevice, descriptor : @core.JsValue, ) -> GPUComputePipeline {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
fn ffi_gpu_device_create_render_pipeline( o : GPUDevice, descriptor : @core.JsValue, ) -> GPURenderPipeline {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
fn ffi_gpu_device_create_compute_pipeline_async( o : GPUDevice, descriptor : @core.JsValue, ) -> @core.JsValue {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
fn ffi_gpu_device_create_render_pipeline_async( o : GPUDevice, descriptor : @core.JsValue, ) -> @core.JsValue {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
fn ffi_gpu_device_create_command_encoder( o : GPUDevice, descriptor : @core.JsValue, ) -> GPUCommandEncoder {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
fn ffi_gpu_device_create_render_bundle_encoder( o : GPUDevice, descriptor : @core.JsValue, ) -> GPURenderBundleEncoder {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
fn ffi_gpu_device_create_query_set( o : GPUDevice, descriptor : @core.JsValue, ) -> GPUQuerySet {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUDevice::push_error_scope( self : GPUDevice, filter : String, ) -> Unit {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
fn ffi_gpu_device_pop_error_scope(o : GPUDevice) -> @core.JsValue {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUDevice::features( self : GPUDevice, ) -> GPUSupportedFeatures {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUDevice::limits(self : GPUDevice) -> GPUSupportedLimits {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUDevice::queue(self : GPUDevice) -> GPUQueue {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
fn ffi_gpu_device_lost(o : GPUDevice) -> @core.JsValue {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUDevice::set_onuncapturederror( self : GPUDevice, handler : (GPUUncapturedErrorEvent) -> Unit, ) -> Unit {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUDevice::label(self : GPUDevice) -> String {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUDevice::set_label( self : GPUDevice, value : String, ) -> Unit {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
fn ffi_gpu_queue_submit( o : GPUQueue, command_buffers : @core.JsValue, ) -> Unit {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
fn ffi_gpu_queue_on_submitted_work_done( o : GPUQueue, ) -> @core.JsValue {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
fn ffi_gpu_queue_write_buffer( o : GPUQueue, buffer : GPUBuffer, buffer_offset : Int32, data : @core.JsValue, data_offset : @core.JsValue, size : @core.JsValue, ) -> Unit {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
fn ffi_gpu_queue_write_texture( o : GPUQueue, destination : @core.JsValue, data : @core.JsValue, data_layout : @core.JsValue, size : @core.JsValue, ) -> Unit {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
fn ffi_gpu_queue_copy_external_image_to_texture( o : GPUQueue, source : @core.JsValue, destination : @core.JsValue, copy_size : @core.JsValue, ) -> Unit {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
fn ffi_gpu_buffer_map_async( o : GPUBuffer, mode : Int32, offset : @core.JsValue, size : @core.JsValue, ) -> @core.JsValue {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
fn ffi_gpu_buffer_get_mapped_range( o : GPUBuffer, offset : @core.JsValue, size : @core.JsValue, ) -> @core.ArrayBuffer {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUBuffer::unmap(self : GPUBuffer) -> Unit {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUBuffer::destroy(self : GPUBuffer) -> Unit {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUBuffer::size(self : GPUBuffer) -> Int32 {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUBuffer::usage(self : GPUBuffer) -> Int32 {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUBuffer::map_state(self : GPUBuffer) -> String {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUBuffer::label(self : GPUBuffer) -> String {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUBuffer::set_label( self : GPUBuffer, value : String, ) -> Unit {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
fn ffi_gpu_texture_create_view( o : GPUTexture, descriptor : @core.JsValue, ) -> GPUTextureView {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUTexture::create_view_js( self : GPUTexture, descriptor : @core.JsValue, ) -> GPUTextureView {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUTexture::destroy(self : GPUTexture) -> Unit {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUTexture::width(self : GPUTexture) -> Int32 {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUTexture::height(self : GPUTexture) -> Int32 {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUTexture::depth_or_array_layers( self : GPUTexture, ) -> Int32 {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUTexture::mip_level_count(self : GPUTexture) -> Int32 {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUTexture::sample_count(self : GPUTexture) -> Int32 {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUTexture::dimension(self : GPUTexture) -> String {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUTexture::format(self : GPUTexture) -> String {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUTexture::usage(self : GPUTexture) -> Int32 {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
fn ffi_gpu_texture_texture_binding_view_dimension( o : GPUTexture, ) -> @core.JsValue {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUTexture::label(self : GPUTexture) -> String {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUTexture::set_label( self : GPUTexture, value : String, ) -> Unit {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
fn ffi_gpu_shader_module_get_compilation_info( o : GPUShaderModule, ) -> @core.JsValue {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
fn ffi_gpu_compilation_info_messages( o : GPUCompilationInfo, ) -> @core.JsValue {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUCompilationMessage::message( self : GPUCompilationMessage, ) -> String {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUCompilationMessage::type_( self : GPUCompilationMessage, ) -> String {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUCompilationMessage::line_num( self : GPUCompilationMessage, ) -> Int32 {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUCompilationMessage::line_pos( self : GPUCompilationMessage, ) -> Int32 {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUCompilationMessage::offset( self : GPUCompilationMessage, ) -> Int32 {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUCompilationMessage::length( self : GPUCompilationMessage, ) -> Int32 {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPURenderPipeline::get_bind_group_layout( self : GPURenderPipeline, index : Int32, ) -> GPUBindGroupLayout {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUComputePipeline::get_bind_group_layout( self : GPUComputePipeline, index : Int32, ) -> GPUBindGroupLayout {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
fn ffi_gpu_command_encoder_begin_render_pass( o : GPUCommandEncoder, descriptor : @core.JsValue, ) -> GPURenderPassEncoder {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
fn ffi_gpu_command_encoder_begin_compute_pass( o : GPUCommandEncoder, descriptor : @core.JsValue, ) -> GPUComputePassEncoder {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUCommandEncoder::copy_buffer_to_buffer( self : GPUCommandEncoder, source : GPUBuffer, source_offset : Int32, destination : GPUBuffer, destination_offset : Int32, size : Int32, ) -> Unit {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
fn ffi_gpu_command_encoder_copy_buffer_to_texture( o : GPUCommandEncoder, source : @core.JsValue, destination : @core.JsValue, copy_size : @core.JsValue, ) -> Unit {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
fn ffi_gpu_command_encoder_copy_texture_to_buffer( o : GPUCommandEncoder, source : @core.JsValue, destination : @core.JsValue, copy_size : @core.JsValue, ) -> Unit {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
fn ffi_gpu_command_encoder_copy_texture_to_texture( o : GPUCommandEncoder, source : @core.JsValue, destination : @core.JsValue, copy_size : @core.JsValue, ) -> Unit {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
fn ffi_gpu_command_encoder_clear_buffer( o : GPUCommandEncoder, buffer : GPUBuffer, offset : @core.JsValue, size : @core.JsValue, ) -> Unit {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUCommandEncoder::resolve_query_set( self : GPUCommandEncoder, query_set : GPUQuerySet, first_query : Int32, query_count : Int32, destination : GPUBuffer, destination_offset : Int32, ) -> Unit {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
fn ffi_gpu_command_encoder_finish( o : GPUCommandEncoder, descriptor : @core.JsValue, ) -> GPUCommandBuffer {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPURenderPassEncoder::set_viewport( self : GPURenderPassEncoder, x : Double, y : Double, width : Double, height : Double, min_depth : Double, max_depth : Double, ) -> Unit {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPURenderPassEncoder::set_scissor_rect( self : GPURenderPassEncoder, x : Int32, y : Int32, width : Int32, height : Int32, ) -> Unit {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
fn ffi_gpu_render_pass_encoder_set_blend_constant( o : GPURenderPassEncoder, color : @core.JsValue, ) -> Unit {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
fn ffi_gpu_render_pass_encoder_set_stencil_reference( o : GPURenderPassEncoder, reference : @core.JsValue, ) -> Unit {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPURenderPassEncoder::begin_occlusion_query( self : GPURenderPassEncoder, query_index : Int32, ) -> Unit {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPURenderPassEncoder::end_occlusion_query( self : GPURenderPassEncoder, ) -> Unit {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
fn ffi_gpu_render_pass_encoder_execute_bundles( o : GPURenderPassEncoder, bundles : @core.JsValue, ) -> Unit {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPURenderPassEncoder::end( self : GPURenderPassEncoder, ) -> Unit {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPURenderPassEncoder::set_pipeline( self : GPURenderPassEncoder, pipeline : GPURenderPipeline, ) -> Unit {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPURenderPassEncoder::set_bind_group( self : GPURenderPassEncoder, index : Int32, bind_group : GPUBindGroup, ) -> Unit {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
fn ffi_gpu_render_pass_encoder_set_index_buffer( o : GPURenderPassEncoder, buffer : GPUBuffer, index_format : String, offset : @core.JsValue, size : @core.JsValue, ) -> Unit {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
fn ffi_gpu_render_pass_encoder_set_vertex_buffer( o : GPURenderPassEncoder, slot : Int32, buffer : GPUBuffer, offset : @core.JsValue, size : @core.JsValue, ) -> Unit {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
fn ffi_gpu_render_pass_encoder_draw( o : GPURenderPassEncoder, vertex_count : Int32, instance_count : @core.JsValue, first_vertex : @core.JsValue, first_instance : @core.JsValue, ) -> Unit {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
fn ffi_gpu_render_pass_encoder_draw_indexed( o : GPURenderPassEncoder, index_count : Int32, instance_count : @core.JsValue, first_index : @core.JsValue, base_vertex : @core.JsValue, first_instance : @core.JsValue, ) -> Unit {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPURenderPassEncoder::draw_indirect( self : GPURenderPassEncoder, indirect_buffer : GPUBuffer, indirect_offset : Int32, ) -> Unit {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPURenderPassEncoder::draw_indexed_indirect( self : GPURenderPassEncoder, indirect_buffer : GPUBuffer, indirect_offset : Int32, ) -> Unit {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUComputePassEncoder::set_pipeline( self : GPUComputePassEncoder, pipeline : GPUComputePipeline, ) -> Unit {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUComputePassEncoder::set_bind_group( self : GPUComputePassEncoder, index : Int32, bind_group : GPUBindGroup, ) -> Unit {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
fn ffi_gpu_compute_pass_encoder_dispatch_workgroups( o : GPUComputePassEncoder, workgroup_count_x : Int32, workgroup_count_y : @core.JsValue, workgroup_count_z : @core.JsValue, ) -> Unit {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUComputePassEncoder::dispatch_workgroups_indirect( self : GPUComputePassEncoder, indirect_buffer : GPUBuffer, indirect_offset : Int32, ) -> Unit {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUComputePassEncoder::end( self : GPUComputePassEncoder, ) -> Unit {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPURenderBundleEncoder::set_pipeline( self : GPURenderBundleEncoder, pipeline : GPURenderPipeline, ) -> Unit {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPURenderBundleEncoder::set_bind_group( self : GPURenderBundleEncoder, index : Int32, bind_group : GPUBindGroup, ) -> Unit {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
fn ffi_gpu_render_bundle_encoder_set_index_buffer( o : GPURenderBundleEncoder, buffer : GPUBuffer, index_format : String, offset : @core.JsValue, size : @core.JsValue, ) -> Unit {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
fn ffi_gpu_render_bundle_encoder_set_vertex_buffer( o : GPURenderBundleEncoder, slot : Int32, buffer : GPUBuffer, offset : @core.JsValue, size : @core.JsValue, ) -> Unit {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
fn ffi_gpu_render_bundle_encoder_draw( o : GPURenderBundleEncoder, vertex_count : Int32, instance_count : @core.JsValue, first_vertex : @core.JsValue, first_instance : @core.JsValue, ) -> Unit {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
fn ffi_gpu_render_bundle_encoder_draw_indexed( o : GPURenderBundleEncoder, index_count : Int32, instance_count : @core.JsValue, first_index : @core.JsValue, base_vertex : @core.JsValue, first_instance : @core.JsValue, ) -> Unit {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPURenderBundleEncoder::draw_indirect( self : GPURenderBundleEncoder, indirect_buffer : GPUBuffer, indirect_offset : Int32, ) -> Unit {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPURenderBundleEncoder::draw_indexed_indirect( self : GPURenderBundleEncoder, indirect_buffer : GPUBuffer, indirect_offset : Int32, ) -> Unit {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
fn ffi_gpu_render_bundle_encoder_finish( o : GPURenderBundleEncoder, descriptor : @core.JsValue, ) -> GPURenderBundle {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUQuerySet::destroy(self : GPUQuerySet) -> Unit {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUQuerySet::type_(self : GPUQuerySet) -> String {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUQuerySet::count(self : GPUQuerySet) -> Int32 {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
fn ffi_gpu_canvas_context_configure( o : GPUCanvasContext, configuration : @core.JsValue, ) -> Unit {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUCanvasContext::unconfigure( self : GPUCanvasContext, ) -> Unit {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUCanvasContext::get_current_texture( self : GPUCanvasContext, ) -> GPUTexture {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUCanvasContext::canvas( self : GPUCanvasContext, ) -> @core.JsValue {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUDeviceLostInfo::reason( self : GPUDeviceLostInfo, ) -> String {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUDeviceLostInfo::message( self : GPUDeviceLostInfo, ) -> String {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUError::message(self : GPUError) -> String {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUUncapturedErrorEvent::error( self : GPUUncapturedErrorEvent, ) -> GPUError {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
fn ffi_promise_then( p : @core.JsValue, ok : (@core.JsValue) -> Unit, err : @core.JsValue, ) -> Unit {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
fn ffi_navigator_gpu() -> @core.JsValue {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
fn ffi_get_webgpu_context(canvas : @core.JsValue) -> @core.JsValue {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn is_render_bundle_encoder(value : @core.JsValue) -> Bool {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn has_set_blend_constant(pass : @core.JsValue) -> Bool {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn has_texture_usage_transient_attachment() -> Bool {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUQueue::has_copy_element_image_to_texture( self : GPUQueue, ) -> Bool {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUQueue::copy_element_image_to_texture_length( self : GPUQueue, ) -> Int32 {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUQueue::copy_element_image_to_texture( self : GPUQueue, source : @core.JsValue, destination : @core.JsValue, ) -> Unit {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUQueue::copy_element_image_to_texture_sized( self : GPUQueue, image : @core.JsValue, width : Int32, height : Int32, destination : @core.JsValue, ) -> Unit {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUError::type_name(self : GPUError) -> String {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
fn ffi_error_message(err : @core.JsValue) -> @core.JsValue {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn big_uint64_is_zero( buffer : @core.ArrayBuffer, index : Int32, ) -> Bool {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn big_uint64_difference( buffer : @core.ArrayBuffer, start : Int32, end : Int32, ) -> Double {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn json_stringify(value : @core.JsValue) -> String {
  abort("three: this WebGPU binding has no native twin yet")
}
