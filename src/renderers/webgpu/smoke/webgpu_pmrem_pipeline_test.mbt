// Native-target runtime tests for PMREM environment baking and
// RenderPipeline output: a RoomEnvironment bake must produce a
// direction-dependent PMREM that a metal sphere reflects non-uniformly,
// and a pass+bloom RenderPipeline must render its input (not black).

///|
#cfg(target="native")
fn pmrem_test_renderer() -> (@nodes.Renderer, @WebGPUNative.WgpuExecutor) {
  let exec = @WebGPUNative.WgpuExecutor::new() catch {
    _ => abort("smoke: no native GPU executor available")
  }
  let api_device = @webgpu_api.GpuDevice::new(exec)
  let canvas_context = api_device.get_canvas_context(
    0,
    width=64U,
    height=64U,
    format=@webgpu_api.BGRA8Unorm,
  ) catch {
    e => abort("smoke: cannot create a canvas context: " + e.message())
  }
  let canvas = @core.JsValue::object()
  canvas.set("width", @core.JsValue::NumV(64.0))
  canvas.set("height", @core.JsValue::NumV(64.0))
  canvas.set("style", @core.JsValue::object())
  let device = @gpu.GPUDevice::from_native(api_device)
  let renderer = @webgpu.WebGPURenderer::new(
    canvas~,
    context=@gpu.GPUCanvasContext::from_native(canvas_context),
    device~,
  )
  let init_error : Ref[String?] = Ref(Some("pending"))
  renderer.init(on_done=e => init_error.val = e)
  match init_error.val {
    Some(e) => abort("smoke: renderer init failed: " + e)
    None => ()
  }
  (renderer, exec)
}

///|
#cfg(target="native")
fn pmrem_test_read(
  renderer : @nodes.Renderer,
  target : @core.RenderTarget,
  x : Int32,
  y : Int32,
  w : Int32,
  h : Int32,
  face~ : Int32 = 0,
) -> @core.TypedArray {
  let captured : Ref[@core.TypedArray?] = Ref(None)
  renderer.read_render_target_pixels_async(
    target,
    x,
    y,
    w,
    h,
    face_index=face,
    ta => captured.val = ta,
  )
  match captured.val {
    Some(ta) => ta
    None => abort("smoke: no pixel readback")
  }
}

///|
/// Half-float bit pattern (as read back from a HalfFloatType target) to Double.
#cfg(target="native")
fn pmrem_test_half(bits : Int32) -> Double {
  let sign = if ((bits >> 15) & 1) == 1 { -1.0 } else { 1.0 }
  let exp = (bits >> 10) & 0x1f
  let frac = bits & 0x3ff
  if exp == 0 {
    sign * frac.to_double() * 5.960464477539063e-8
  } else if exp == 31 {
    if frac == 0 {
      sign * 65504.0
    } else {
      0.0
    }
  } else {
    let mut scale = 1.0
    let e = exp - 15
    if e >= 0 {
      for _ in 0..<e {
        scale *= 2.0
      }
    } else {
      for _ in 0..<-e {
        scale /= 2.0
      }
    }
    sign * (1.0 + frac.to_double() / 1024.0) * scale
  }
}

///|
#cfg(target="native")
test "native PMREM RoomEnvironment reflects non-uniformly on a metal sphere" {
  let (renderer, exec) = pmrem_test_renderer()
  defer exec.destroy()
  let pmrem = @nodes.PMREMGenerator::new(renderer)
  let room = @environments.RoomEnvironment::new()
  let target = pmrem.from_scene(room, sigma=0.04, near=0.1, far=100.0, size=256)
  let texture = target.texture()
  assert_eq(target.width, 256)
  assert_true(texture.is_pmrem_texture)
  // log2(256) - lodMin(3) + 1 prefiltered levels.
  assert_eq(texture.mipmaps.length(), 6)
  // Every face center must be lit and the faces must differ from each
  // other: a flat/black-averaged bake would read one constant everywhere.
  let mut face_min = 1000000.0
  let mut face_max = -1000000.0
  for face in 0..<6 {
    let px = pmrem_test_read(renderer, target, 128, 128, 1, 1, face~)
    let v = pmrem_test_half(px.get(0).to_int())
    assert_true(v > 0.01)
    if v < face_min {
      face_min = v
    }
    if v > face_max {
      face_max = v
    }
  }
  assert_true(face_max - face_min > 0.05)

  // A chrome sphere must mirror that variation directionally.
  let scene = @core.Scene::new()
  scene.as_scene().environment = Some(texture)
  let chrome = @core.MeshStandardMaterial::new()
  chrome.roughness = Some(0.05)
  chrome.metalness = Some(1.0)
  match chrome.color {
    Some(c) => ignore(c.set(1.0, 1.0, 1.0))
    None => abort("smoke: material has no color")
  }
  let sphere = @core.Mesh::new(
    geometry=@geometries.SphereGeometry::new(
      radius=1.0,
      width_segments=32.0,
      height_segments=16.0,
    ),
    material=@core.MaterialSlot::Single(chrome),
  )
  ignore(scene.add(sphere))
  let camera = @core.PerspectiveCamera::new(
    fov=50.0,
    aspect=1.0,
    near=0.1,
    far=100.0,
  )
  camera.position.z = 3.0
  camera.look_at(@math.Vector3::new(0.0, 0.0, 0.0))
  let rt = @core.RenderTarget::new(width=64, height=64)
  renderer.set_render_target(Some(rt))
  renderer.render(scene, camera)
  renderer.set_render_target(None)
  let px = pmrem_test_read(renderer, rt, 0, 0, 64, 64)
  let mut mn = 1000.0
  let mut mx = -1.0
  let mut sum = 0.0
  let mut n = 0
  for y in 0..<64 {
    for x in 0..<64 {
      let dx = (x - 32).to_double()
      let dy = (y - 32).to_double()
      if dx * dx + dy * dy < 400.0 {
        let r = px.get((y * 64 + x) * 4)
        if r < mn {
          mn = r
        }
        if r > mx {
          mx = r
        }
        sum += r
        n += 1
      }
    }
  }
  assert_true(n > 1000)
  // Direction-dependent reflection: wide range, neither saturated nor black.
  assert_true(mx - mn > 40.0)
  assert_true(mx > 100.0)
  assert_true(sum / n.to_double() > 20.0)
  assert_true(sum / n.to_double() < 235.0)
  // The lit top of the sphere (toward the room's ceiling panel) must
  // reflect far more than the left limb.
  let top = px.get((20 * 64 + 32) * 4)
  let left = px.get((32 * 64 + 20) * 4)
  assert_true(top > left + 30.0)
}

///|
#cfg(target="native")
test "native RenderPipeline pass and bloom output is not black" {
  let (renderer, exec) = pmrem_test_renderer()
  defer exec.destroy()
  let scene = @core.Scene::new()
  let geometry = @core.BufferGeometry::new()
  ignore(
    geometry.set_attribute(
      "position",
      @core.Float32BufferAttribute::new(
        [-0.5, -0.5, 0.0, 0.5, -0.5, 0.0, 0.0, 0.5, 0.0],
        3,
      ),
    ),
  )
  let material = @core.MeshBasicMaterial::new()
  match material.color {
    Some(c) => ignore(c.set(1.0, 0.0, 0.0))
    None => abort("smoke: material has no color")
  }
  let mesh = @core.Mesh::new(
    geometry~,
    material=@core.MaterialSlot::Single(material),
  )
  ignore(scene.add(mesh))
  let camera = @core.PerspectiveCamera::new(
    fov=60.0,
    aspect=1.0,
    near=0.1,
    far=100.0,
  )
  camera.position.z = 3.0
  camera.look_at(@math.Vector3::new(0.0, 0.0, 0.0))
  @tsl.load_display_bloom_node()
  let pass_node = @nodes.pass(scene, camera)
  let pipeline = @nodes.RenderPipeline::new(renderer)
  let scene_color = pass_node.get_texture_node()
  pipeline.output_node = scene_color.add(
    @tsl.bloom(scene_color, strength=0.18, radius=0.2, threshold=0.0),
  )
  let out_rt = @core.RenderTarget::new(width=64, height=64)
  renderer.set_render_target(Some(out_rt))
  pipeline.render()
  renderer.set_render_target(None)
  let px = pmrem_test_read(renderer, out_rt, 0, 0, 64, 64)
  let center = (32 * 64 + 32) * 4
  assert_true(px.get(center) > 200.0)
  assert_true(px.get(center + 1) < 80.0)
  assert_true(px.get(center + 2) < 80.0)
  // Bloom must bleed past the triangle edge: some red left of it.
  let mut bleed = -1.0
  for y in 0..<64 {
    for x in 0..<12 {
      let r = px.get((y * 64 + x) * 4)
      if r > bleed {
        bleed = r
      }
    }
  }
  assert_true(bleed > 0.0)
}
