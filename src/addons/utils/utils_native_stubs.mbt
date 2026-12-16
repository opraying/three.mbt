// Native-target aborting twins for JS externs in this package.























///|
#cfg(target = "native")
fn bgu_mikktspace_is_ready(mikktspace : @core.JsValue) -> Bool {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn bgu_mikktspace_generate_tangents( mikktspace : @core.JsValue, position : @core.TypedArray, normal : @core.TypedArray, uv : @core.TypedArray, ) -> @core.TypedArray {
  abort("three: this JS-interop helper has no native twin yet")
}




















///|
#cfg(target = "native")
fn worker_pool_new_worker(url : String) -> Worker {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn worker_pool_post_message( worker : Worker, msg : JsValue, transfer : JsValue, ) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn worker_pool_add_event_listener( worker : Worker, type_ : String, listener : (JsValue) -> Unit, ) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn worker_pool_terminate(worker : Worker) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}
