// Native runtime smoke: a directional light with PCF shadows over a
// ground plane — proves lights + shadow-map rendering on the real GPU
// (coverage audit row: lights/shadows were compile-only before).

///|
#cfg(target = "native")
test "native WebGPURenderer casts shadows" {
  let exec = try {
    @WebGPUNative.WgpuExecutor::new()
  } catch {
    _ => abort("smoke: no native GPU executor available")
  }
  defer exec.destroy()
  let device = @gpu.GPUDevice::from_native(@webgpu_api.GpuDevice::new(exec))
  let renderer = @webgpu.WebGPURenderer::new(device=device)
  renderer.shadow_map.enabled = true
  let init_error : Ref[String?] = Ref(Some("pending"))
  renderer.init(
    on_done=e => {
      init_error.val = e
    },
  )
  assert_eq(init_error.val, None)

  let scene = @core.Scene::new()

  let ground_material = @core.MeshStandardMaterial::new()
  match ground_material.color {
    Some(color) => ignore(color.set(0.9, 0.9, 0.9))
    None => abort("smoke: ground material has no color")
  }
  ground_material.roughness = Some(1.0)
  ground_material.metalness = Some(0.0)
  let ground = @core.Mesh::new(
    geometry=@geometries.PlaneGeometry::new(width=30.0, height=30.0),
    material=@core.MaterialSlot::Single(ground_material),
  )
  ignore(ground.rotation.set(-3.141592653589793 / 2.0, 0.0, 0.0))
  ground.receive_shadow = true
  ignore(scene.add(ground))

  let ball_material = @core.MeshStandardMaterial::new()
  match ball_material.color {
    Some(color) => ignore(color.set(0.85, 0.25, 0.1))
    None => abort("smoke: ball material has no color")
  }
  ball_material.roughness = Some(0.6)
  let ball = @core.Mesh::new(
    geometry=@geometries.SphereGeometry::new(radius=1.0),
    material=@core.MaterialSlot::Single(ball_material),
  )
  ignore(ball.position.set(0.0, 1.2, 0.0))
  ball.cast_shadow = true
  ball.receive_shadow = true
  ignore(scene.add(ball))

  let sun = @core.DirectionalLight::new(
    color=@math.Color::new(1.0, 1.0, 1.0),
    intensity=3.0,
  )
  ignore(sun.position.set(3.0, 6.0, 2.0))
  sun.cast_shadow = true
  let shadow = sun.as_light().shadow.unwrap()
  shadow.bias = -0.0004
  shadow.normal_bias = 0.03
  sun.as_light().shadow = Some(shadow)
  ignore(scene.add(sun))

  let ambient = @core.AmbientLight::new(
    color=@math.Color::new(0.4, 0.45, 0.55),
    intensity=0.5,
  )
  ignore(scene.add(ambient))

  let camera = @core.PerspectiveCamera::new(
    fov=55.0, aspect=1.0, near=0.1, far=100.0,
  )
  ignore(camera.position.set(0.0, 3.4, 7.0))
  camera.look_at(@math.Vector3::new(0.0, 0.6, 0.0))

  let target = @core.RenderTarget::new(width=256, height=256)
  renderer.set_render_target(Some(target))
  renderer.render(scene, camera)

  let captured : Ref[@core.TypedArray?] = Ref(None)
  renderer.read_render_target_pixels_async(
    target,
    0,
    0,
    256,
    256,
    ta => {
      captured.val = ta
    },
  )
  let pixels = match captured.val {
    Some(ta) => ta
    None => abort("smoke: no shadow readback")
  }
  // Luminance scan: lit ground/sphere must be bright; the cast shadow
  // (ambient only) must be markedly darker somewhere near the centre.
  let luminance : (Int32, Int32) -> Double = (x, y) => {
    let i = (y * 256 + x) * 4
    pixels.get(i) * 0.3 + pixels.get(i + 1) * 0.59 + pixels.get(i + 2) * 0.11
  }
  let mut brightest = 0.0
  let mut darkest_centre = 255.0
  for y in 0..<256 {
    for x in 0..<256 {
      let lum = luminance(x, y)
      if lum > brightest {
        brightest = lum
      }
      if x >= 72 && x < 184 && y >= 110 && y < 210 && lum < darkest_centre {
        darkest_centre = lum
      }
    }
  }
  assert_true(brightest > 160.0)
  assert_true(darkest_centre < brightest * 0.62)
}
