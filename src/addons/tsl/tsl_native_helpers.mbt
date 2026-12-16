// Real native twins for the tsl add-ons' Math/JS helpers (generated
// from the stub signatures; bodies mirror the JS externs).

///|
#cfg(target = "native")
fn anaglyph_pass_node_math_tan(x : Double) -> Double {
  @cmath.tan(x)
}

///|
#cfg(target = "native")
fn bilateral_blur_node_math_exp(x : Double) -> Double {
  @cmath.exp(x)
}

///|
#cfg(target = "native")
fn bilateral_blur_node_math_round(x : Double) -> Double {
  (x + 0.5).floor()
}

///|
#cfg(target = "native")
fn bloom_node_math_exp(x : Double) -> Double {
  @cmath.exp(x)
}

///|
#cfg(target = "native")
fn denoise_node_math_cos(x : Double) -> Double {
  @cmath.cos(x)
}

///|
#cfg(target = "native")
fn denoise_node_math_sin(x : Double) -> Double {
  @cmath.sin(x)
}

///|
#cfg(target = "native")
fn depth_of_field_node_math_round(x : Double) -> Double {
  (x + 0.5).floor()
}

///|
#cfg(target = "native")
fn depth_of_field_node_math_sqrt(x : Double) -> Double {
  x.sqrt()
}

///|
#cfg(target = "native")
fn depth_of_field_node_math_cos(x : Double) -> Double {
  @cmath.cos(x)
}

///|
#cfg(target = "native")
fn depth_of_field_node_math_sin(x : Double) -> Double {
  @cmath.sin(x)
}

///|
#cfg(target = "native")
fn gaussian_blur_node_math_round(x : Double) -> Double {
  (x + 0.5).floor()
}

///|
#cfg(target = "native")
fn gaussian_blur_node_math_exp(x : Double) -> Double {
  @cmath.exp(x)
}

///|
#cfg(target = "native")
fn godrays_node_math_round(x : Double) -> Double {
  (x + 0.5).floor()
}

///|
#cfg(target = "native")
fn gtao_node_math_round(x : Double) -> Double {
  (x + 0.5).floor()
}

///|
#cfg(target = "native")
fn gtao_node_math_ceil(x : Double) -> Double {
  @cmath.ceil(x)
}

///|
#cfg(target = "native")
fn gtao_node_math_floor(x : Double) -> Double {
  @cmath.floor(x)
}

///|
#cfg(target = "native")
fn gtao_node_math_cos(x : Double) -> Double {
  @cmath.cos(x)
}

///|
#cfg(target = "native")
fn gtao_node_math_sin(x : Double) -> Double {
  @cmath.sin(x)
}

///|
#cfg(target = "native")
fn lensflare_node_math_round(x : Double) -> Double {
  (x + 0.5).floor()
}

///|
#cfg(target = "native")
fn outline_node_math_round(x : Double) -> Double {
  (x + 0.5).floor()
}

///|
#cfg(target = "native")
fn smaa_node_new_image() -> @core.JsValue {
  {
      let obj : Map[String, @core.JsValue] = Map([])
      obj["src"] = @core.JsValue::StrV("")
      @core.JsValue::ObjV(obj)
    }
}

///|
#cfg(target = "native")
fn smaa_node_set_image_src(image : @core.JsValue, src : String) -> Unit {
  match image {
    @core.JsValue::ObjV(m) => m["src"] = @core.JsValue::StrV(src)
    _ => ()
  }
}

///|
#cfg(target = "native")
fn smaa_node_set_image_onload(image : @core.JsValue, f : () -> Unit, ) -> Unit {
  f()
}

///|
#cfg(target = "native")
fn ssao_node_math_round(x : Double) -> Double {
  (x + 0.5).floor()
}

///|
#cfg(target = "native")
fn ssgi_node_math_round(x : Double) -> Double {
  (x + 0.5).floor()
}

///|
#cfg(target = "native")
fn ssgi_node_console_error(message : String) -> Unit {
  eprintln(message)
}

///|
#cfg(target = "native")
fn ssgi_node_nan() -> Double {
  0.0 / 0.0
}

///|
#cfg(target = "native")
fn ssgi_node_math_tan(x : Double) -> Double {
  @cmath.tan(x)
}

///|
#cfg(target = "native")
fn ssr_node_math_round(x : Double) -> Double {
  (x + 0.5).floor()
}

///|
#cfg(target = "native")
fn ssr_node_js_mod(a : Double, b : Double) -> Double {
  a - (a / b).trunc() * b
}

///|
#cfg(target = "native")
fn sss_node_math_round(x : Double) -> Double {
  (x + 0.5).floor()
}

///|
#cfg(target = "native")
fn clustered_lights_node_math_cos(x : Double) -> Double {
  @cmath.cos(x)
}

///|
#cfg(target = "native")
fn clustered_lights_node_math_sin(x : Double) -> Double {
  @cmath.sin(x)
}

///|
#cfg(target = "native")
fn clustered_lights_node_math_min(a : Double, b : Double) -> Double {
  if a != a || b != b { 0.0 / 0.0 } else if a < b { a } else { b }
}

///|
#cfg(target = "native")
fn clustered_lights_node_math_max(a : Double, b : Double) -> Double {
  if a != a || b != b { 0.0 / 0.0 } else if a > b { a } else { b }
}

///|
#cfg(target = "native")
fn clustered_lights_node_math_pow(a : Double, b : Double) -> Double {
  @cmath.pow(a, b)
}

///|
#cfg(target = "native")
fn clustered_lights_node_math_ceil(x : Double) -> Double {
  @cmath.ceil(x)
}

///|
#cfg(target = "native")
fn clustered_lights_node_math_floor(x : Double) -> Double {
  @cmath.floor(x)
}

///|
#cfg(target = "native")
fn spot_light_data_node_math_cos(x : Double) -> Double {
  @cmath.cos(x)
}

///|
#cfg(target = "native")
fn dynamic_lights_node_js_compare(a : String, b : String) -> Int32 {
  {
      let ac : Array[Char] = a.iter().collect()
      let bc : Array[Char] = b.iter().collect()
      let mut i = 0
      while i < ac.length() && i < bc.length() {
        if ac[i] != bc[i] {
          return if ac[i].to_int() < bc[i].to_int() { -1 } else { 1 }
        }
        i += 1
      }
      if ac.length() < bc.length() {
        -1
      } else if ac.length() > bc.length() {
        1
      } else {
        0
      }
    }
}

///|
#cfg(target = "native")
fn tile_shadow_node_js_and(a : Double, b : Double) -> Double {
  if a != 0.0 && a == a { b } else { a }
}

///|
#cfg(target = "native")
fn tile_shadow_node_js_or(a : Double, b : Double) -> Double {
  if a != 0.0 && a == a { a } else { b }
}

///|
#cfg(target = "native")
fn tile_shadow_node_helper_math_floor(x : Double) -> Double {
  @cmath.floor(x)
}

///|
#cfg(target = "native")
pub fn addon_js_pow(a : Double, b : Double) -> Double {
  @cmath.pow(a, b)
}

///|
#cfg(target = "native")
fn webgl_nodes_handler_js_string(x : Double) -> String {
  if x != x {
      "NaN"
    } else if x == x.trunc() && x.abs() < 1.0e21 {
      x.to_int64().to_string()
    } else {
      x.to_string()
    }
}

///|
#cfg(target = "native")
fn webgl_nodes_handler_queue_microtask(f : () -> Unit) -> Unit {
  f()
}

///|
#cfg(target = "native")
fn webgl_nodes_handler_is_typed_array(x : @core.JsValue) -> Bool {
  match x {
    @core.JsValue::TaV(_) => true
    _ => false
  }
}

///|
#cfg(target = "native")
fn webgl_nodes_handler_stub_canvas() -> @core.JsValue {
  {
      let obj : Map[String, @core.JsValue] = Map([])
      obj["style"] = @core.JsValue::ObjV(Map([]))
      obj["width"] = @core.JsValue::NumV(300.0)
      obj["height"] = @core.JsValue::NumV(150.0)
      @core.JsValue::ObjV(obj)
    }
}
