// Upstream src/extras/ImageUtils.js. `get_data_url` lives in `core`, which needs it for
// serialization. A type from `core` cannot gain methods here, so this is a type of its own
// that forwards it.

///|
#external
pub type ImageUtils

///|
/// Returns a data URI containing a representation of the given image.
pub fn ImageUtils::get_data_url(
  image : @core.JsValue,
  type_~ : String = "image/png",
) -> String {
  @core.ImageUtils::get_data_url(image, type_~)
}

///|
#cfg(target="js")
extern "js" fn image_utils_srgb_to_linear(
  image : @core.JsValue,
  srgb_to_linear : (Double) -> Double,
  warn : (String) -> Unit,
) -> @core.JsValue =
  #|(image, SRGBToLinear, warn) => {
  #|  if ( ( typeof HTMLImageElement !== 'undefined' && image instanceof HTMLImageElement ) ||
  #|    ( typeof HTMLCanvasElement !== 'undefined' && image instanceof HTMLCanvasElement ) ||
  #|    ( typeof ImageBitmap !== 'undefined' && image instanceof ImageBitmap ) ) {
  #|    const canvas = document.createElementNS( 'http://www.w3.org/1999/xhtml', 'canvas' );
  #|    canvas.width = image.width;
  #|    canvas.height = image.height;
  #|    const context = canvas.getContext( '2d' );
  #|    context.drawImage( image, 0, 0, image.width, image.height );
  #|    const imageData = context.getImageData( 0, 0, image.width, image.height );
  #|    const data = imageData.data;
  #|    for ( let i = 0; i < data.length; i ++ ) {
  #|      data[ i ] = SRGBToLinear( data[ i ] / 255 ) * 255;
  #|    }
  #|    context.putImageData( imageData, 0, 0 );
  #|    return canvas;
  #|  } else if ( image.data ) {
  #|    const data = image.data.slice( 0 );
  #|    for ( let i = 0; i < data.length; i ++ ) {
  #|      if ( data instanceof Uint8Array || data instanceof Uint8ClampedArray ) {
  #|        data[ i ] = Math.floor( SRGBToLinear( data[ i ] / 255 ) * 255 );
  #|      } else {
  #|        // assuming float
  #|        data[ i ] = SRGBToLinear( data[ i ] );
  #|      }
  #|    }
  #|    return {
  #|      data: data,
  #|      width: image.width,
  #|      height: image.height
  #|    };
  #|  } else {
  #|    warn( 'ImageUtils.sRGBToLinear(): Unsupported image type. No color space conversion applied.' );
  #|    return image;
  #|  }
  #|}

///|
/// Converts the given sRGB image data to linear color space.
pub fn ImageUtils::srgb_to_linear(image : @core.JsValue) -> @core.JsValue {
  image_utils_srgb_to_linear(image, @math.srgb_to_linear, @core.warn)
}

///|
#cfg(target="native")
fn image_utils_srgb_to_linear(
  image : @core.JsValue,
  srgb_to_linear : (Double) -> Double,
  warn : (String) -> Unit,
) -> @core.JsValue {
  // DOM-image branch (canvas conversion) has no native analog;
  // the data branch mirrors upstream on the JsValue object graph.
  match image {
    @core.JsValue::ObjV(m) =>
      match m.get("data") {
        Some(@core.JsValue::ArrV(data)) => {
          let converted : Array[@core.JsValue] = data.map(e => {
            match e {
              @core.JsValue::NumV(v) =>
                if v == v.trunc() && v >= 0.0 && v <= 255.0 {
                  @core.JsValue::NumV(
                    (srgb_to_linear(v / 255.0) * 255.0).floor(),
                  )
                } else {
                  // Float32Array storage rounding, as in JS.
                  @core.JsValue::NumV(
                    Float::from_double(srgb_to_linear(v)).to_double(),
                  )
                }
              other => other
            }
          })
          let obj : Map[String, @core.JsValue] = Map([])
          obj["data"] = @core.JsValue::ArrV(converted)
          match m.get("width") {
            Some(w) => obj["width"] = w
            None => ()
          }
          match m.get("height") {
            Some(h) => obj["height"] = h
            None => ()
          }
          @core.JsValue::ObjV(obj)
        }
        _ => {
          warn(
            "ImageUtils.sRGBToLinear(): Unsupported image type. " +
            "No color space conversion applied.",
          )
          image
        }
      }
    _ => {
      warn(
        "ImageUtils.sRGBToLinear(): Unsupported image type. " +
        "No color space conversion applied.",
      )
      image
    }
  }
}
