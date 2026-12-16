// Upstream examples/jsm/loaders/RGBELoader.js: deprecated (r180) alias of HDRLoader.

///|
/// Deprecated: use `HDRLoader`. `RGBELoader::new` returns an `HDRLoader`.
#cfg(target = "js")
#external
pub type RGBELoader

#cfg(target = "native")
pub struct RGBELoader {
  handle : @core.JsValue
}

///|
#cfg(target = "js")
extern "js" fn rgbe_console_warn(message : String) -> Unit = "(m) => console.warn(m)"

///|
pub fn RGBELoader::new(manager? : @base_loaders.LoadingManager) -> HDRLoader {
  rgbe_console_warn(
    "RGBELoader has been deprecated. Please use HDRLoader instead.",
  )
  HDRLoader::new(manager?)
}
