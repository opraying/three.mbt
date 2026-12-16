// Real native twins for trivial Math/JS helpers (JS bodies are the
// corresponding Math.* calls).

///|
#cfg(target = "native")
fn nnum_str(x : Double) -> String {
  if x != x {
    return "NaN"
  }
  if x == 1.0 / 0.0 {
    return "Infinity"
  }
  if x == -1.0 / 0.0 {
    return "-Infinity"
  }
  if x == x.trunc() && x.abs() < 1.0e21 {
    x.to_int64().to_string()
  } else {
    x.to_string()
  }
}

///|
#cfg(target = "native")
fn addon_try_raw(f : () -> Unit) -> JsValue {
  try {
      f()
      @core.JsValue::Undefined
    } catch {
      _ => {
        let obj : Map[String, @core.JsValue] = Map([])
        obj["error"] = @core.JsValue::StrV("error")
        @core.JsValue::ObjV(obj)
      }
    }
}

///|
#cfg(target = "native")
fn bgu_math_max(a : Double, b : Double) -> Double {
  if a != a || b != b { 0.0 / 0.0 } else if a > b { a } else { b }
}

///|
#cfg(target = "native")
fn bgu_math_min(a : Double, b : Double) -> Double {
  if a != a || b != b { 0.0 / 0.0 } else if a < b { a } else { b }
}

///|
#cfg(target = "native")
fn bgu_math_trunc(x : Double) -> Double {
  x.trunc()
}

///|
#cfg(target = "native")
fn bgu_math_log10(x : Double) -> Double {
  @cmath.ln(x) / @cmath.ln(10.0)
}

///|
#cfg(target = "native")
fn bgu_math_pow(x : Double, y : Double) -> Double {
  @cmath.pow(x, y)
}

///|
#cfg(target = "native")
fn bgu_math_cos(x : Double) -> Double {
  @cmath.cos(x)
}

///|
#cfg(target = "native")
fn bgu_math_sqrt(x : Double) -> Double {
  x.sqrt()
}

///|
#cfg(target = "native")
fn bgu_math_imul(a : Double, b : Double) -> Int32 {
  ((a.to_int64() * b.to_int64()) & 0xFFFFFFFFL).to_int()
}

///|
#cfg(target = "native")
fn bgu_number_string(x : Double) -> String {
  nnum_str(x)
}

///|
#cfg(target = "native")
fn bgu_nan() -> Double {
  0.0 / 0.0
}

///|
#cfg(target = "native")
fn bgu_infinity() -> Double {
  1.0 / 0.0
}

///|
#cfg(target = "native")
fn camera_utils_js_atan(x : Double) -> Double {
  @cmath.atan2(x, 1.0)
}

///|
#cfg(target = "native")
fn camera_utils_js_min(a : Double, b : Double) -> Double {
  if a != a || b != b { 0.0 / 0.0 } else if a < b { a } else { b }
}

///|
#cfg(target = "native")
fn color_utils_pow(a : Double, b : Double) -> Double {
  @cmath.pow(a, b)
}

///|
#cfg(target = "native")
fn color_utils_log(x : Double) -> Double {
  @cmath.ln(x)
}

///|
#cfg(target = "native")
fn geometry_utils_cos(x : Double) -> Double {
  @cmath.cos(x)
}

///|
#cfg(target = "native")
fn geometry_utils_sin(x : Double) -> Double {
  @cmath.sin(x)
}

///|
#cfg(target = "native")
fn sku_math_round(x : Double) -> Double {
  (x + 0.5).floor()
}

///|
#cfg(target = "native")
fn sku_math_min(a : Double, b : Double) -> Double {
  if a != a || b != b { 0.0 / 0.0 } else if a < b { a } else { b }
}

///|
#cfg(target = "native")
fn sku_math_max(a : Double, b : Double) -> Double {
  if a != a || b != b { 0.0 / 0.0 } else if a > b { a } else { b }
}

///|
#cfg(target = "native")
fn sku_neg_infinity() -> Double {
  -1.0 / 0.0
}

///|
#cfg(target = "native")
fn sort_utils_ushr(x : Double, s : Int32) -> Double {
  (x.to_uint() >> (s & 31)).to_double()
}

///|
#cfg(target = "native")
fn sort_utils_digit(x : Double, s : Int32) -> Int32 {
  ((x.to_uint() >> (s & 31)) & 255U).to_int()
}

///|
#cfg(target = "native")
fn web_gpu_texture_utils_create_canvas() -> @core.JsValue {
  {
      let obj : Map[String, @core.JsValue] = Map([])
      obj["style"] = @core.JsValue::ObjV(Map([]))
      obj["width"] = @core.JsValue::NumV(300.0)
      obj["height"] = @core.JsValue::NumV(150.0)
      @core.JsValue::ObjV(obj)
    }
}

///|
#cfg(target = "native")
fn web_gpu_texture_utils_get_context_2d(canvas : @core.JsValue) -> @core.JsValue {
  {
      let obj : Map[String, @core.JsValue] = Map([])
      obj["canvas"] = canvas
      @core.JsValue::ObjV(obj)
    }
}

///|
#cfg(target = "native")
fn web_gpu_texture_utils_set_size(canvas : @core.JsValue, width : Double, height : Double) -> Unit {
  match canvas {
      @core.JsValue::ObjV(m) => {
        m["width"] = @core.JsValue::NumV(width)
        m["height"] = @core.JsValue::NumV(height)
      }
      _ => ()
    }
}

///|
#cfg(target = "native")
fn web_gpu_texture_utils_draw_image(context : @core.JsValue, image : @core.JsValue, width : Double, height : Double) -> Unit {
  match context {
      @core.JsValue::ObjV(m) => {
        m["__image"] = image
        m["__drawn_width"] = @core.JsValue::NumV(width)
        m["__drawn_height"] = @core.JsValue::NumV(height)
      }
      _ => ()
    }
}

///|
#cfg(target = "native")
fn web_gpu_texture_utils_get_number(object : @core.JsValue, key : String) -> Double {
  match object.get(key) {
      @core.JsValue::NumV(v) => v
      _ => 0.0 / 0.0
    }
}

///|
#cfg(target = "native")
fn web_gpu_texture_utils_after_ticks(ticks : Int32, f : () -> Unit, ) -> Unit {
  f()
}

///|
#cfg(target = "native")
fn web_gpu_texture_utils_math_min(a : Double, b : Double) -> Double {
  if a != a || b != b { 0.0 / 0.0 } else if a < b { a } else { b }
}
