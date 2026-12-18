// Native-target stubs for WebGPU binding externs without a real
// native twin yet (see gpu_native_api.mbt for the @gpu-backed
// implementations). Calling these on native is a bug.

///|
#cfg(target="native")
fn ffi_gpu_device_import_external_texture(
  _o : GPUDevice,
  _descriptor : @core.JsValue,
) -> GPUExternalTexture {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target="native")
fn ffi_gpu_queue_copy_external_image_to_texture(
  _o : GPUQueue,
  _source : @core.JsValue,
  _destination : @core.JsValue,
  _copy_size : @core.JsValue,
) -> Unit {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target="native")
pub fn GPUCanvasContext::canvas(_self : GPUCanvasContext) -> @core.JsValue {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target="native")
fn ffi_navigator_gpu() -> @core.JsValue {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target="native")
fn ffi_get_webgpu_context(_canvas : @core.JsValue) -> @core.JsValue {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target="native")
pub fn GPUQueue::copy_element_image_to_texture(
  _self : GPUQueue,
  _source : @core.JsValue,
  _destination : @core.JsValue,
) -> Unit {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target="native")
pub fn GPUQueue::copy_element_image_to_texture_sized(
  _self : GPUQueue,
  _image : @core.JsValue,
  _width : Int32,
  _height : Int32,
  _destination : @core.JsValue,
) -> Unit {
  abort("three: this WebGPU binding has no native twin yet")
}
