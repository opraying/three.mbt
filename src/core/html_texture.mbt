// Upstream src/textures/HTMLTexture.js. `dispose` dispatches from texture.mbt.

///|
#cfg(target = "js")
#external
pub type HTMLTexture

#cfg(target = "native")
pub struct HTMLTexture {
  dummy : Int32
}

///|
#cfg(target = "js")
extern "js" fn html_texture_request_paint(
  element : JsValue,
  on_paint : () -> Unit,
) -> Unit =
  #|(element, onPaint) => {
  #|  const parent = element ? element.parentNode : null;
  #|  if (parent !== null && 'requestPaint' in parent) {
  #|    parent.onpaint = () => {
  #|      onPaint();
  #|    };
  #|    parent.requestPaint();
  #|  }
  #|}

///|
#cfg(target = "native")
fn html_texture_request_paint(element : JsValue, on_paint : () -> Unit) -> Unit {
  // Native stand-in for the DOM `requestPaint` walk: the element
  // is a JsValue object graph; record the handler on its
  // `parentNode` and bump the `painted` counter like the mock.
  match element {
    ObjV(m) =>
      match m.get("parentNode") {
        Some(ObjV(pm)) => {
          pm["onpaint"] = UnitFnV(on_paint)
          let painted = match pm.get("painted") {
            Some(NumV(n)) => n
            _ => 0.0
          }
          pm["painted"] = NumV(painted + 1.0)
        }
        _ => ()
      }
    _ => ()
  }
}

#cfg(target = "js")
extern "js" fn html_texture_clear_paint(image : JsValue) -> Unit =
  #|(image) => {
  #|  const parent = image ? image.parentNode : null;
  #|  if (parent !== null && 'onpaint' in parent) {
  #|    parent.onpaint = null;
  #|  }
  #|}

///|
pub fn HTMLTexture::new(
  element? : JsValue,
  mapping? : Int32,
  wrap_s? : Int32,
  wrap_t? : Int32,
  mag_filter? : Int32,
  min_filter? : Int32,
  format? : Int32,
  type_? : Int32,
  anisotropy? : Int32,
) -> Texture {
  let texture = Texture::new(
    image?=element.map(TextureImage::from_js),
    mapping?,
    wrap_s?,
    wrap_t?,
    mag_filter?,
    min_filter?,
    format?,
    type_?,
    anisotropy?,
  )
  texture.texture_type = HTMLTexture
  texture.generate_mipmaps = false
  texture.set_needs_update(true)
  html_texture_request_paint(element.unwrap_or(JsValue::undefined()), () => {
    texture.set_needs_update(true)
  })
  texture
}

///|
fn html_texture_dispose(texture : Texture) -> Unit {
  html_texture_clear_paint(texture.image().to_js())
}

///|
#cfg(target = "native")
fn html_texture_clear_paint(image : JsValue) -> Unit {
  match image {
    ObjV(m) =>
      match m.get("parentNode") {
        Some(ObjV(pm)) => pm["onpaint"] = Null
        _ => ()
      }
    _ => ()
  }
}
