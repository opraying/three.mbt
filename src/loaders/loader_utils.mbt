// Upstream src/loaders/LoaderUtils.js.

///|
/// Upstream `LoaderUtils`, a class of static helpers.
#cfg(target = "js")
#external
pub type LoaderUtils

#cfg(target = "native")
pub struct LoaderUtils {
  dummy : Int32
}

///|
/// The part of `url` up to and including the last `/`, or `./`.
pub fn LoaderUtils::extract_url_base(url : String) -> String {
  let index = js_last_index_of_slash(url)
  if index == -1 {
    return "./"
  }
  js_slice_string(url, 0, index + 1)
}

///|
#cfg(target = "js")
extern "js" fn js_last_index_of_slash(url : String) -> Int32 = "(u) => u.lastIndexOf('/')"

#cfg(target = "native")
fn js_last_index_of_slash(url : String) -> Int32 {
  let cs : Array[Char] = url.iter().collect()
  let mut i = cs.length() - 1
  while i >= 0 {
    if cs[i] == '/' {
      return i
    }
    i -= 1
  }
  -1
}

///|
#cfg(target = "js")
extern "js" fn js_slice_string(
  value : String,
  start : Int32,
  end : Int32,
) -> String = "(s, a, b) => s.slice(a, b)"

#cfg(target = "native")
fn js_slice_string(value : String, start : Int32, end : Int32) -> String {
  let cs : Array[Char] = value.iter().collect()
  let len = cs.length()
  let rel = fn(v : Int32) -> Int32 {
    if v < 0 {
      let r = len + v
      if r < 0 { 0 } else { r }
    } else if v > len {
      len
    } else {
      v
    }
  }
  let lo = rel(start)
  let hi = rel(end)
  let b = StringBuilder()
  let mut i = lo
  while i < hi {
    b.write_char(cs[i])
    i += 1
  }
  b.to_string()
}

///|
/// Resolves `url` against `path`; an empty `url` gives `''`.
pub fn LoaderUtils::resolve_url(url : String, path : String) -> String {
  js_loader_utils_resolve_url(js_from_string(url), path)
}
