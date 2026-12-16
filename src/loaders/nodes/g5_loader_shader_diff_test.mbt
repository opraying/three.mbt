// The G5 loader records (`g5_json_*`): NodeMaterial.toJSON, then NodeMaterialLoader /
// NodeObjectLoader parse and toJSON again, compared with harness/shader_diff/
// upstream_g5.mjs by run.mjs (uuids normalized to their order of appearance).
// The JS externs have pure-MoonBit native twins, so these records also run
// (and emit, with SHADER_DIFF=1) under `--target native`.

///|
#cfg(target = "js")
extern "js" fn g5_enabled() -> Bool = "() => typeof process !== 'undefined' && process.env.SHADER_DIFF === '1'"

///|
#cfg(target = "native")
fn g5_enabled() -> Bool {
  @env.get_env_var("SHADER_DIFF") == Some("1")
}

///|
#cfg(target = "js")
extern "js" fn g5_json3(
  code : String,
  result : String,
  vars : String,
) -> String = "(code, result, vars) => JSON.stringify({ code, result, vars })"

///|
#cfg(target = "js")
extern "js" fn g5_json_code_result(code : String, result : String) -> String = "(code, result) => JSON.stringify({ code, result })"

///|
#cfg(target = "js")
extern "js" fn g5_normalize(text : String) -> String =
  #|(s) => {
  #|  const ids = new Map();
  #|  s = s.replace( /"version":\d+,"shared"/g, '"version":#,"shared"' );
  #|  return s.replace( /[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}/gi, ( u ) => {
  #|    if ( ! ids.has( u ) ) ids.set( u, '#' + ids.size );
  #|    return ids.get( u );
  #|  } );
  #|}

///|
#cfg(target = "native")
fn g5_json_escape(s : String) -> String {
  let b = StringBuilder()
  let digits : Array[Char] = [
    '0', '1', '2', '3', '4', '5', '6', '7', '8', '9', 'a', 'b', 'c', 'd', 'e', 'f',
  ]
  for c in s.iter() {
    match c {
      '"' => b.write_string("\\\"")
      '\\' => b.write_string("\\\\")
      '\n' => b.write_string("\\n")
      '\r' => b.write_string("\\r")
      '\t' => b.write_string("\\t")
      _ => {
        let n = c.to_int()
        if n == 8 {
          b.write_string("\\b")
        } else if n == 12 {
          b.write_string("\\f")
        } else if n < 0x20 {
          b.write_string("\\u00")
          b.write_char(digits[(n >> 4) & 15])
          b.write_char(digits[n & 15])
        } else {
          b.write_char(c)
        }
      }
    }
  }
  b.to_string()
}

///|
#cfg(target = "native")
fn g5_json3(code : String, result : String, vars : String) -> String {
  "{\"code\":\"" +
  g5_json_escape(code) +
  "\",\"result\":\"" +
  g5_json_escape(result) +
  "\",\"vars\":\"" +
  g5_json_escape(vars) +
  "\"}"
}

///|
#cfg(target = "native")
fn g5_json_code_result(code : String, result : String) -> String {
  "{\"code\":\"" +
  g5_json_escape(code) +
  "\",\"result\":\"" +
  g5_json_escape(result) +
  "\"}"
}

///|
#cfg(target = "native")
fn g5_is_hex(c : Char) -> Bool {
  let n = c.to_int()
  (48 <= n && n <= 57) || (97 <= n && n <= 102) || (65 <= n && n <= 70)
}

///|
#cfg(target = "native")
fn g5_starts_with(cs : Array[Char], i : Int32, pat : Array[Char]) -> Bool {
  let mut ok = i + pat.length() <= cs.length()
  let mut k = 0
  while ok && k < pat.length() {
    if cs[i + k] != pat[k] {
      ok = false
    }
    k += 1
  }
  ok
}

///|
#cfg(target = "native")
fn g5_uuid_end(cs : Array[Char], i : Int32) -> Int32 {
  let lens : Array[Int32] = [8, 4, 4, 4, 12]
  let mut pos = i
  let mut ok = true
  let mut seg = 0
  while ok && seg < 5 {
    let mut k = 0
    while ok && k < lens[seg] {
      if pos >= cs.length() || !g5_is_hex(cs[pos]) {
        ok = false
      } else {
        pos += 1
      }
      k += 1
    }
    if ok && seg < 4 {
      if pos >= cs.length() || cs[pos] != '-' {
        ok = false
      } else {
        pos += 1
      }
    }
    seg += 1
  }
  if ok {
    pos
  } else {
    -1
  }
}

///|
#cfg(target = "native")
fn g5_normalize(text : String) -> String {
  let cs : Array[Char] = text.iter().collect()
  let version_pat : Array[Char] = "\"version\":".iter().collect()
  let shared_pat : Array[Char] = ",\"shared\"".iter().collect()
  let stage : Array[Char] = []
  let mut i = 0
  while i < cs.length() {
    let mut replaced = false
    if g5_starts_with(cs, i, version_pat) {
      let mut j = i + version_pat.length()
      let dstart = j
      while j < cs.length() && cs[j].to_int() >= 48 && cs[j].to_int() <= 57 {
        j += 1
      }
      if j > dstart && g5_starts_with(cs, j, shared_pat) {
        for c in "\"version\":#,\"shared\"".iter() {
          stage.push(c)
        }
        i = j + shared_pat.length()
        replaced = true
      }
    }
    if !replaced {
      stage.push(cs[i])
      i += 1
    }
  }
  let out = StringBuilder()
  let ids : Map[String, String] = Map([])
  let mut next = 0
  let mut m = 0
  while m < stage.length() {
    let end = g5_uuid_end(stage, m)
    if end > m {
      let kb = StringBuilder()
      let mut k = m
      while k < end {
        kb.write_char(stage[k])
        k += 1
      }
      let key = kb.to_string()
      let id = match ids.get(key) {
        Some(v) => v
        None => {
          let v = "#" + next.to_string()
          ids[key] = v
          next += 1
          v
        }
      }
      out.write_string(id)
      m = end
    } else {
      out.write_char(stage[m])
      m += 1
    }
  }
  out.to_string()
}

///|
fn g5_emit(name : String, record : String) -> Unit {
  if g5_enabled() {
    println("@@SHADER \{name} \{record}")
  }
}

///|
fn g5_nm(m : @core.Material) -> @tsl.NodeMaterial {
  @tsl.NodeMaterial::of(m).unwrap()
}

///|
fn g5_parse_node_material(json : Json) -> @core.Material {
  let loader = @nodes.NodeMaterialLoader::new()
  loader.set_node_materials(@tsl.node_materials()) |> ignore
  loader.parse(json)
}

///|
/// The error upstream's `NodeLoader` throws for any node (`node.uuid` has only a
/// getter); the MoonBit loader aborts with it, so these records do not run it.
let g5_uuid_error : String = "TypeError: Cannot set property uuid of #<Node> which has only a getter"

///|
fn g5_has_nodes(json : Json) -> Bool {
  match json {
    Object(o) => o.get("nodes") is Some(Array(a)) && a.length() > 0
    _ => false
  }
}

///|
test "g5 JSON records" {
  let cases : Array[(String, () -> @core.Material)] = [
    (
      "standard",
      fn() {
        let m = @tsl.MeshStandardNodeMaterial::new()
        m.name = "std"
        m.roughness = Some(0.25)
        m.color.unwrap().set_hex(0x123456) |> ignore
        g5_nm(m).color_node = Some(
          @tsl.uniform(@math.Color::from_hex(0xff0000)),
        )
        g5_nm(m).opacity_node = Some(@tsl.float(0.5))
        @tsl.MeshStandardNodeMaterial::of(m).unwrap().roughness_node = Some(
          @tsl.uniform(0.75),
        )
        m
      },
    ),
    (
      "physical",
      fn() {
        let m = @tsl.MeshPhysicalNodeMaterial::new()
        m.set_clearcoat(1)
        m.sheen_color.unwrap().set_hex(0x00ff00) |> ignore
        @tsl.MeshPhysicalNodeMaterial::of(m).unwrap().clearcoat_node = Some(
          @tsl.float(0.25),
        )
        let map = @core.Texture::new()
        m.map = Some(map)
        @tsl.MeshPhysicalNodeMaterial::of(m).unwrap().standard.emissive_node = Some(
          @tsl.texture(map),
        )
        m
      },
    ),
    ("basic_empty", @tsl.MeshBasicNodeMaterial::new),
    (
      "line_dashed",
      fn() {
        let m = @tsl.LineDashedNodeMaterial::new()
        let p = @tsl.LineDashedNodeMaterial::of(m).unwrap()
        p.dash_offset = 3
        p.dash_size_node = Some(@tsl.float(2))
        m
      },
    ),
    (
      "points",
      fn() {
        let m = @tsl.PointsNodeMaterial::new()
        @tsl.PointsNodeMaterial::of(m).unwrap().size_node = Some(
          @tsl.uniform(4),
        )
        m.size = Some(2)
        m
      },
    ),
  ]
  for entry in cases {
    let material = (entry.1)()
    let json = @tsl.NodeMaterial::to_json(material)
    let first = g5_normalize(json.stringify())
    if g5_has_nodes(json) {
      g5_emit("g5_json_" + entry.0, g5_json3(first, g5_uuid_error, ""))
      continue
    }
    let parsed = g5_parse_node_material(json)
    g5_emit(
      "g5_json_" + entry.0,
      g5_json3(
        first,
        g5_normalize(@tsl.NodeMaterial::to_json(parsed).stringify()),
        parsed.type_ + ",0",
      ),
    )
  }
}

///|
test "g5 object loader records" {
  // a scene whose node material has node slots: upstream's NodeLoader throws
  let m = @tsl.MeshPhongNodeMaterial::new()
  g5_nm(m).color_node = Some(@tsl.uniform(@math.Color::from_hex(0x00ff00)))
  @tsl.MeshPhongNodeMaterial::of(m).unwrap().shininess_node = Some(
    @tsl.float(8),
  )
  let mesh = @core.Mesh::new(
    geometry=@geometries.BoxGeometry::new(),
    material=Single(m),
  )
  mesh.name = "box"
  let scene = @core.Scene::new()
  scene.add(mesh) |> ignore
  let json = scene.to_json()
  g5_emit(
    "g5_json_object_loader",
    g5_json_code_result(g5_normalize(json.stringify()), g5_uuid_error),
  )
  // a scene whose node material has no node slots parses
  let plain = @core.Scene::new()
  plain.add(
    @core.Mesh::new(
      geometry=@geometries.BoxGeometry::new(),
      material=Single(@tsl.MeshToonNodeMaterial::new()),
    ),
  )
  |> ignore
  let plain_json = plain.to_json()
  let loader = @nodes.NodeObjectLoader::new()
  loader.set_node_materials(@tsl.node_materials()) |> ignore
  let parsed = loader.parse(plain_json)
  let material = match parsed.children[0].get_material() {
    Some(Single(m)) => m
    _ => abort("no material")
  }
  g5_emit(
    "g5_json_object_loader_plain",
    g5_json3(
      g5_normalize(plain_json.stringify()),
      g5_normalize(parsed.to_json().stringify()),
      material.type_,
    ),
  )
}
