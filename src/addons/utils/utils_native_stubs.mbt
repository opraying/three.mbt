// Native-target aborting twins for JS externs in this package.

///|
#cfg(target="native")
fn bgu_mikktspace_is_ready(_mikktspace : @core.JsValue) -> Bool {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn bgu_mikktspace_generate_tangents(
  _mikktspace : @core.JsValue,
  _position : @core.TypedArray,
  _normal : @core.TypedArray,
  _uv : @core.TypedArray,
) -> @core.TypedArray {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn worker_pool_new_worker(_url : String) -> Worker {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn worker_pool_post_message(
  _worker : Worker,
  _msg : JsValue,
  _transfer : JsValue,
) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn worker_pool_add_event_listener(
  _worker : Worker,
  _type_ : String,
  _listener : (JsValue) -> Unit,
) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target="native")
fn worker_pool_terminate(_worker : Worker) -> Unit {
  abort("three: this JS-interop helper has no native twin yet")
}
