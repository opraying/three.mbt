// Upstream has no test file for ImageUtils. Node has no DOM, so this covers the data path.

///|
#cfg(target="js")
extern "js" fn image_with_data(values : @core.JsValue) -> @core.JsValue =
  #|(values) => ({ data: new Float32Array( values ), width: values.length, height: 1 })

///|
#cfg(target="native")
fn image_with_data(values : @core.JsValue) -> @core.JsValue {
  match values {
    @core.JsValue::ArrV(a) => {
      let obj : Map[String, @core.JsValue] = Map([])
      obj["data"] = @core.JsValue::ArrV(a.copy())
      obj["width"] = @core.JsValue::NumV(a.length().to_double())
      obj["height"] = @core.JsValue::NumV(1.0)
      @core.JsValue::ObjV(obj)
    }
    _ => abort("image_with_data: expected array values")
  }
}

///|
#cfg(target="js")
extern "js" fn image_first_value(image : @core.JsValue) -> Double = "(image) => image.data[ 0 ]"

///|
#cfg(target="native")
fn image_first_value(image : @core.JsValue) -> Double {
  match image.get("data") {
    @core.JsValue::ArrV(a) =>
      match a[0] {
        @core.JsValue::NumV(n) => n
        _ => abort("image_first_value: data[0] is not a number")
      }
    _ => abort("image_first_value: image has no data array")
  }
}

///|
#cfg(target="js")
extern "js" fn fround(x : Double) -> Double = "Math.fround"

///|
#cfg(target="native")
fn fround(x : Double) -> Double {
  Float::from_double(x).to_double()
}

///|
test "ImageUtils srgb_to_linear converts data images into a new object" {
  let image = image_with_data(
    @core.JsValue::of(([0.5, 1.0] : FixedArray[Double])),
  )
  let result = @extras.ImageUtils::srgb_to_linear(image)
  assert_false(result.strict_equal(image))
  assert_eq(image_first_value(result), fround(@math.srgb_to_linear(0.5)))
  assert_eq(image_first_value(image), 0.5)
}

///|
test "ImageUtils srgb_to_linear returns an unsupported image unchanged" {
  let image = @core.JsValue::object()
  assert_true(@extras.ImageUtils::srgb_to_linear(image).strict_equal(image))
}

///|
test "ImageUtils get_data_url forwards core's data URL case" {
  let image = @core.JsValue::object()
  image.set("src", @core.JsValue::of("data:image/png;base64,AAAA"))
  assert_eq(
    @extras.ImageUtils::get_data_url(image),
    "data:image/png;base64,AAAA",
  )
}
