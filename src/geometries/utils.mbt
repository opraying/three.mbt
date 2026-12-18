// Shared by the geometry classes. No upstream file.

///|
let _geometry_pi : Double = 3.141592653589793

///|
let _geometry_two_pi : Double = _geometry_pi * 2.0

///|
#cfg(target="js")
extern "js" fn js_math_max(a : Double, b : Double) -> Double = "Math.max"

///|
#cfg(target="native")
fn js_math_max(a : Double, b : Double) -> Double {
  @math.js_max_semantics(a, b)
}

///|
#cfg(target="js")
extern "js" fn js_math_min(a : Double, b : Double) -> Double = "Math.min"

///|
#cfg(target="native")
fn js_math_min(a : Double, b : Double) -> Double {
  @math.js_min_semantics(a, b)
}

///|
#cfg(target="js")
extern "js" fn js_math_round(x : Double) -> Double = "Math.round"

///|
#cfg(target="native")
fn js_math_round(x : Double) -> Double {
  if x != x || x == 1.0 / 0.0 || x == -1.0 / 0.0 {
    return x
  }
  let r = (x + 0.5).floor()
  if r == 0.0 && x < 0.0 {
    -0.0
  } else {
    r
  }
}

///|
#cfg(target="js")
extern "js" fn js_math_sign(x : Double) -> Double = "Math.sign"

///|
#cfg(target="native")
fn js_math_sign(x : Double) -> Double {
  if x != x {
    x
  } else if x > 0.0 {
    1.0
  } else if x < 0.0 {
    -1.0
  } else if 1.0 / x < 0.0 {
    -0.0
  } else {
    0.0
  }
}

///|
/// JS number-to-string conversion, for the string hashes of upstream.
#cfg(target="js")
extern "js" fn js_number_string(x : Double) -> String = "String"

///|
#cfg(target="native")
fn js_number_string(x : Double) -> String {
  if x == x && x == x.trunc() && x.abs() < 1.0e21 {
    x.to_int64().to_string()
  } else {
    x.to_string()
  }
}

///|
fn push2(array : Array[Double], a : Double, b : Double) -> Unit {
  array.push(a)
  array.push(b)
}

///|
fn push3(array : Array[Double], a : Double, b : Double, c : Double) -> Unit {
  array.push(a)
  array.push(b)
  array.push(c)
}

///|
/// What every constructor starts with: `super()`, `this.type`, `this.parameters`.
/// `lazy_values` hold the parameters upstream keeps by reference, each with a
/// `lazy_placeholder` in `values`. `to_json_hook` is the class's `toJSON` override.
fn new_geometry(
  type_ : String,
  values : Map[String, Json],
  shapes~ : Array[&@core.SerializableResource] = [],
  lazy_values~ : Map[String, () -> Json] = Map([]),
  to_json_hook? : (@core.BufferGeometry, Map[String, Json]) -> Unit,
) -> @core.BufferGeometry {
  let geometry = @core.BufferGeometry::new()
  geometry.type_ = type_
  let parameters : @core.GeometryParameters = { values, shapes, }
  for key, value in lazy_values {
    parameters.set_lazy(key, value)
  }
  geometry.parameters = Some(parameters)
  if to_json_hook is Some(hook) {
    geometry.set_to_json_hook(hook)
  }
  geometry
}

///|
/// Holds the place in `values` of a key in `lazy_values`, which fixes the key order.
let lazy_placeholder : Json = Json::null()

///|
/// `this.parameters`, which a geometry class always has; `copy` keeps it set.
fn geometry_parameters(
  geometry : @core.BufferGeometry,
) -> @core.GeometryParameters {
  match geometry.parameters {
    Some(parameters) => parameters
    None => abort("toJSON: Cannot read properties of undefined (parameters)")
  }
}

///|
fn BufferGeometryBuffers::apply(
  self : BufferGeometryBuffers,
  geometry : @core.BufferGeometry,
) -> Unit {
  geometry.set_index(self.indices) |> ignore
  geometry.set_attribute(
    "position",
    @core.Float32BufferAttribute::new(self.vertices, 3),
  )
  |> ignore
  geometry.set_attribute(
    "normal",
    @core.Float32BufferAttribute::new(self.normals, 3),
  )
  |> ignore
  geometry.set_attribute("uv", @core.Float32BufferAttribute::new(self.uvs, 2))
  |> ignore
}

///|
/// The four buffers most constructors fill.
priv struct BufferGeometryBuffers {
  indices : Array[Double]
  vertices : Array[Double]
  normals : Array[Double]
  uvs : Array[Double]
}

///|
fn BufferGeometryBuffers::new() -> BufferGeometryBuffers {
  { indices: [], vertices: [], normals: [], uvs: [], }
}

///|
/// `data[ key ]` for the numeric arguments of `fromJSON`; `None` selects the default.
/// Upstream passes `null` (a non-finite number written by `JSON.stringify`) on, so it
/// reads as NaN and is written back as `null`.
fn json_number(data : Json, key : String) -> Double? {
  match data {
    Object(fields) =>
      match fields.get(key) {
        Some(value) => @math.json_to_number(value)
        None => None
      }
    _ => None
  }
}

///|
/// `data[ key ]` for the boolean arguments of `fromJSON`.
fn json_bool(data : Json, key : String) -> Bool? {
  match data {
    Object(fields) =>
      match fields.get(key) {
        Some(True) => Some(true)
        Some(False) => Some(false)
        _ => None
      }
    _ => None
  }
}

///|
/// `data[ key ]`.
fn json_field(data : Json, key : String) -> Json? {
  match data {
    Object(fields) => fields.get(key)
    _ => None
  }
}

///|
/// `data[ key ]` for the number-array arguments of `fromJSON`.
fn json_numbers(data : Json, key : String) -> Array[Double]? {
  match json_field(data, key) {
    Some(Array(values)) =>
      Some(
        values.map(value => {
          match @math.json_to_number(value) {
            Some(number) => number
            None => abort("fromJSON: \{key} must hold numbers")
          }
        }),
      )
    _ => None
  }
}

///|
/// `parameters.geometry` of `EdgesGeometry` and `WireframeGeometry`, which upstream holds
/// by reference. Without a source the placeholder is upstream's default, `null`.
fn source_geometry_parameter(
  geometry : @core.BufferGeometry?,
) -> Map[String, () -> Json] {
  match geometry {
    Some(geometry) => { "geometry": () => geometry.to_json() }
    None => Map([])
  }
}
