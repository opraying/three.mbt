// Native-target stubs for WebGPU binding externs without a real
// native twin yet (see gpu_native_api.mbt for the @gpu-backed
// implementations). Calling these on native is a bug.

















































///|
#cfg(target = "native")
fn ffi_gpu_device_import_external_texture( o : GPUDevice, descriptor : @core.JsValue, ) -> GPUExternalTexture {
  abort("three: this WebGPU binding has no native twin yet")
}

























///|
#cfg(target = "native")
fn ffi_gpu_queue_copy_external_image_to_texture( o : GPUQueue, source : @core.JsValue, destination : @core.JsValue, copy_size : @core.JsValue, ) -> Unit {
  abort("three: this WebGPU binding has no native twin yet")
}















































































///|
#cfg(target = "native")
pub fn GPUCanvasContext::canvas( self : GPUCanvasContext, ) -> @core.JsValue {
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
pub fn GPUQueue::copy_element_image_to_texture( self : GPUQueue, source : @core.JsValue, destination : @core.JsValue, ) -> Unit {
  abort("three: this WebGPU binding has no native twin yet")
}

///|
#cfg(target = "native")
pub fn GPUQueue::copy_element_image_to_texture_sized( self : GPUQueue, image : @core.JsValue, width : Int32, height : Int32, destination : @core.JsValue, ) -> Unit {
  abort("three: this WebGPU binding has no native twin yet")
}





