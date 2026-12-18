// Native-target runtime sweep for materials, lights and basic
// geometries on the real WebGPURenderer (Metal backend): each case
// renders at 64x64 into a render target and reads pixels back
// (helpers `pmrem_test_renderer` / `pmrem_test_read` from the PMREM
// smoke file). Assertions pin lit-vs-unlit differences, channel
// ordering and non-black coverage rather than exact color values.
// SpotLight note: the spot path aborted on native in
// `spot_light_node_cos` (native stub was an abort instead of the
// `Math.cos` twin); fixed to `@cmath.cos(x)` in
// `src/nodes/nodes_native_stubs.mbt` (same pattern as
// `material_node_cos`), after which the spot case renders lit.

///|
#cfg(target="native")
fn ml_set_color(
  material : @core.Material,
  r : Double,
  g : Double,
  b : Double,
) -> Unit {
  match material.color {
    Some(c) => ignore(c.set(r, g, b))
    None => abort("smoke: material has no color")
  }
}

///|
#cfg(target="native")
fn ml_sphere_geometry() -> @core.BufferGeometry {
  @geometries.SphereGeometry::new(
    radius=1.0,
    width_segments=32.0,
    height_segments=16.0,
  )
}

///|
#cfg(target="native")
fn ml_render_mesh(
  renderer : @nodes.Renderer,
  geometry : @core.BufferGeometry,
  material : @core.Material,
  lights : Array[@core.Object3D],
  env : @core.Texture?,
) -> @core.TypedArray {
  let scene = @core.Scene::new()
  scene.as_scene().environment = env
  let mesh = @core.Mesh::new(
    geometry~,
    material=@core.MaterialSlot::Single(material),
  )
  ignore(scene.add(mesh))
  for light in lights {
    ignore(scene.add(light))
    match light.as_light().kind {
      @core.LightKind::DirectionalLight(_) =>
        ignore(scene.add(light.light_target()))
      @core.LightKind::SpotLight(_) => ignore(scene.add(light.light_target()))
      _ => ()
    }
  }
  let camera = @core.PerspectiveCamera::new(
    fov=50.0,
    aspect=1.0,
    near=0.1,
    far=100.0,
  )
  ignore(camera.position.set(0.0, 0.0, 3.0))
  camera.look_at(@math.Vector3::new(0.0, 0.0, 0.0))
  let target = @core.RenderTarget::new(width=64, height=64)
  renderer.set_render_target(Some(target))
  renderer.render(scene, camera)
  renderer.set_render_target(None)
  pmrem_test_read(renderer, target, 0, 0, 64, 64)
}

///|
#cfg(target="native")
fn ml_render_sphere(
  renderer : @nodes.Renderer,
  material : @core.Material,
  lights : Array[@core.Object3D],
  env : @core.Texture?,
) -> @core.TypedArray {
  ml_render_mesh(renderer, ml_sphere_geometry(), material, lights, env)
}

///|
#cfg(target="native")
fn ml_pixel(
  px : @core.TypedArray,
  x : Int32,
  y : Int32,
) -> (Double, Double, Double) {
  let i = (y * 64 + x) * 4
  (px.get(i), px.get(i + 1), px.get(i + 2))
}

///|
#cfg(target="native")
fn ml_lum(px : @core.TypedArray, x : Int32, y : Int32) -> Double {
  let (r, g, b) = ml_pixel(px, x, y)
  r * 0.299 + g * 0.587 + b * 0.114
}

///|
#cfg(target="native")
fn ml_mean_disc(px : @core.TypedArray) -> (Double, Double, Double) {
  let mut sr = 0.0
  let mut sg = 0.0
  let mut sb = 0.0
  let mut n = 0
  for y in 0..<64 {
    for x in 0..<64 {
      let dx = (x - 32).to_double()
      let dy = (y - 32).to_double()
      if dx * dx + dy * dy < 324.0 {
        let (r, g, b) = ml_pixel(px, x, y)
        sr += r
        sg += g
        sb += b
        n += 1
      }
    }
  }
  (sr / n.to_double(), sg / n.to_double(), sb / n.to_double())
}

///|
#cfg(target="native")
fn ml_disc_range(px : @core.TypedArray) -> (Double, Double) {
  let mut mn = 1000000.0
  let mut mx = -1.0
  for y in 0..<64 {
    for x in 0..<64 {
      let dx = (x - 32).to_double()
      let dy = (y - 32).to_double()
      if dx * dx + dy * dy < 324.0 {
        let lum = ml_lum(px, x, y)
        if lum < mn {
          mn = lum
        }
        if lum > mx {
          mx = lum
        }
      }
    }
  }
  (mn, mx)
}

///|
#cfg(target="native")
fn ml_max_channel(px : @core.TypedArray) -> Double {
  let mut mx = -1.0
  for y in 0..<64 {
    for x in 0..<64 {
      let (r, g, b) = ml_pixel(px, x, y)
      if r > mx {
        mx = r
      }
      if g > mx {
        mx = g
      }
      if b > mx {
        mx = b
      }
    }
  }
  mx
}

///|
#cfg(target="native")
fn ml_nonblack(px : @core.TypedArray) -> Int32 {
  let mut count = 0
  for y in 0..<64 {
    for x in 0..<64 {
      let (r, g, b) = ml_pixel(px, x, y)
      if r > 30.0 || g > 30.0 || b > 30.0 {
        count += 1
      }
    }
  }
  count
}

///|
#cfg(target="native")
fn ml_dir_light() -> @core.Object3D {
  ml_dir_light_intensity(2.5)
}

///|
#cfg(target="native")
fn ml_dir_light_intensity(intensity : Double) -> @core.Object3D {
  let light = @core.DirectionalLight::new(
    color=@math.Color::new(1.0, 1.0, 1.0),
    intensity~,
  )
  ignore(light.position.set(2.0, 3.0, 4.0))
  light
}

///|
#cfg(target="native")
fn ml_point_light() -> @core.Object3D {
  let light = @core.PointLight::new(
    color=@math.Color::new(1.0, 1.0, 1.0),
    intensity=30.0,
    distance=0.0,
    decay=2.0,
  )
  ignore(light.position.set(1.5, 2.0, 4.0))
  light
}

///|
#cfg(target="native")
fn ml_spot_light() -> @core.Object3D {
  let light = @core.SpotLight::new(
    color=@math.Color::new(1.0, 1.0, 1.0),
    intensity=50.0,
    distance=0.0,
    angle=0.7,
    penumbra=0.4,
    decay=2.0,
  )
  ignore(light.position.set(0.0, 2.5, 4.5))
  ignore(light.light_target().position.set(0.0, 0.0, 0.0))
  light
}

///|
#cfg(target="native")
fn ml_hemi_light() -> @core.Object3D {
  @core.HemisphereLight::new(
    sky_color=@math.Color::new(1.0, 1.0, 1.0),
    ground_color=@math.Color::new(0.08, 0.08, 0.1),
    intensity=2.0,
  )
}

///|
#cfg(target="native")
fn ml_grey_standard() -> @core.Material {
  let material = @core.MeshStandardMaterial::new()
  ml_set_color(material, 0.85, 0.85, 0.85)
  material.roughness = Some(0.9)
  material.metalness = Some(0.0)
  material
}

///|
#cfg(target="native")
test "native MeshBasicMaterial is unlit red-dominant" {
  let (renderer, exec) = pmrem_test_renderer()
  defer exec.destroy()
  let make_red = () => {
    let material = @core.MeshBasicMaterial::new()
    ml_set_color(material, 1.0, 0.0, 0.0)
    material
  }
  let unlit = ml_render_sphere(renderer, make_red(), [], None)
  let (cr, cg, cb) = ml_pixel(unlit, 32, 32)
  assert_true(cr > 170.0)
  assert_true(cr > cg + 80.0)
  assert_true(cr > cb + 80.0)
  assert_true(ml_nonblack(unlit) > 500)
  // A directional light must not change a basic material.
  let lit = ml_render_sphere(renderer, make_red(), [ml_dir_light()], None)
  let (mr0, _, _) = ml_mean_disc(unlit)
  let (mr1, _, _) = ml_mean_disc(lit)
  assert_true(mr0 > 120.0)
  assert_true(mr1 - mr0 < 15.0 && mr0 - mr1 < 15.0)
}

///|
#cfg(target="native")
test "native MeshLambertMaterial is lit green-dominant and dark unlit" {
  let (renderer, exec) = pmrem_test_renderer()
  defer exec.destroy()
  let make = () => {
    let material = @core.MeshLambertMaterial::new()
    ml_set_color(material, 0.1, 0.9, 0.2)
    material
  }
  let lit = ml_render_sphere(renderer, make(), [ml_dir_light()], None)
  let (mr, mg, mb) = ml_mean_disc(lit)
  assert_true(mg > 70.0)
  assert_true(mg > mr + 30.0)
  assert_true(mg > mb + 20.0)
  assert_true(ml_nonblack(lit) > 300)
  let unlit = ml_render_sphere(renderer, make(), [], None)
  let (ur, ug, ub) = ml_mean_disc(unlit)
  assert_true(ur < 20.0 && ug < 20.0 && ub < 20.0)
  assert_true(mg > ug + 40.0)
}

///|
#cfg(target="native")
test "native MeshPhongMaterial is lit blue-dominant and dark unlit" {
  let (renderer, exec) = pmrem_test_renderer()
  defer exec.destroy()
  let make = () => {
    let material = @core.MeshPhongMaterial::new()
    ml_set_color(material, 0.15, 0.25, 0.85)
    material.specular = Some(@math.Color::new(1.0, 1.0, 1.0))
    material.shininess = Some(80.0)
    material
  }
  let lit = ml_render_sphere(renderer, make(), [ml_dir_light()], None)
  let (mr, _, mb) = ml_mean_disc(lit)
  let (mn, mx) = ml_disc_range(lit)
  assert_true(mb > 60.0)
  assert_true(mb > mr + 20.0)
  assert_true(mx - mn > 35.0)
  assert_true(ml_nonblack(lit) > 300)
  let unlit = ml_render_sphere(renderer, make(), [], None)
  let (ur, ug, ub) = ml_mean_disc(unlit)
  assert_true(ur < 20.0 && ug < 20.0 && ub < 20.0)
  assert_true(mb > ub + 40.0)
}

///|
#cfg(target="native")
test "native MeshStandardMaterial extremes and envmap" {
  let (renderer, exec) = pmrem_test_renderer()
  defer exec.destroy()
  let pmrem = @nodes.PMREMGenerator::new(renderer)
  let room = @environments.RoomEnvironment::new()
  let env = pmrem.from_scene(room, sigma=0.04, near=0.1, far=100.0).texture()
  let make_diffuse = () => {
    let material = @core.MeshStandardMaterial::new()
    ml_set_color(material, 0.85, 0.3, 0.15)
    material.roughness = Some(1.0)
    material.metalness = Some(0.0)
    material
  }
  let diffuse = ml_render_sphere(
    renderer,
    make_diffuse(),
    [ml_dir_light()],
    None,
  )
  let (dr, dg, _) = ml_mean_disc(diffuse)
  assert_true(dr > 70.0)
  assert_true(dr > dg + 20.0)
  let make_chrome = () => {
    let material = @core.MeshStandardMaterial::new()
    ml_set_color(material, 1.0, 1.0, 1.0)
    material.roughness = Some(0.0)
    material.metalness = Some(1.0)
    material
  }
  let with_env = ml_render_sphere(renderer, make_chrome(), [], Some(env))
  let (er, eg, eb) = ml_mean_disc(with_env)
  let env_mean = (er + eg + eb) / 3.0
  assert_true(env_mean > 30.0)
  assert_true(ml_max_channel(with_env) > 100.0)
  assert_true(ml_nonblack(with_env) > 300)
  let without_env = ml_render_sphere(renderer, make_chrome(), [], None)
  let (nr, ng, nb) = ml_mean_disc(without_env)
  let noenv_mean = (nr + ng + nb) / 3.0
  assert_true(env_mean > noenv_mean + 20.0)
  assert_true(noenv_mean < 25.0)
  // Opposite extreme corner: fully rough metal must still image the env.
  let make_rough_metal = () => {
    let material = @core.MeshStandardMaterial::new()
    ml_set_color(material, 0.9, 0.9, 0.9)
    material.roughness = Some(1.0)
    material.metalness = Some(1.0)
    material
  }
  let rough_metal = ml_render_sphere(
    renderer,
    make_rough_metal(),
    [ml_dir_light()],
    Some(env),
  )
  assert_true(ml_nonblack(rough_metal) > 200)
  assert_true(ml_max_channel(rough_metal) > 70.0)
}

///|
#cfg(target="native")
test "native MeshPhysicalMaterial clearcoat renders non-black" {
  let (renderer, exec) = pmrem_test_renderer()
  defer exec.destroy()
  let make = (clearcoat : Double) => {
    let material = @core.MeshPhysicalMaterial::new()
    ml_set_color(material, 0.75, 0.2, 0.12)
    material.roughness = Some(0.35)
    material.metalness = Some(0.0)
    material.set_clearcoat(clearcoat)
    material.clearcoat_roughness = Some(0.08)
    material
  }
  let coated = ml_render_sphere(
    renderer,
    make(1.0),
    [ml_dir_light_intensity(1.5)],
    None,
  )
  let (mr, mg, _) = ml_mean_disc(coated)
  let (mn, mx) = ml_disc_range(coated)
  assert_true(ml_nonblack(coated) > 300)
  assert_true(mr > 35.0)
  assert_true(mr > mg + 20.0)
  assert_true(mx - mn > 30.0)
  let plain = ml_render_sphere(
    renderer,
    make(0.0),
    [ml_dir_light_intensity(1.5)],
    None,
  )
  assert_true(ml_nonblack(plain) > 300)
  // Measured on Metal: cc1 max channel 255 vs cc0 143 — the sharp
  // clearcoat highlight must clearly beat the plain physical base.
  assert_true(ml_max_channel(coated) > ml_max_channel(plain) + 30.0)
}

///|
#cfg(target="native")
test "native MeshNormalMaterial encodes view normals" {
  let (renderer, exec) = pmrem_test_renderer()
  defer exec.destroy()
  let material = @core.MeshNormalMaterial::new()
  let px = ml_render_sphere(renderer, material, [], None)
  let (cr, cg, cb) = ml_pixel(px, 32, 32)
  let (lr, _, _) = ml_pixel(px, 20, 32)
  let (rr, _, _) = ml_pixel(px, 44, 32)
  // Center normal faces the camera: blue channel dominates.
  assert_true(cb > 140.0)
  assert_true(cb > cr + 25.0)
  assert_true(cb > cg + 25.0)
  assert_true(ml_nonblack(px) > 800)
  // Normals tilt across the limb, so the red channel must vary.
  let span = if rr > lr { rr - lr } else { lr - rr }
  assert_true(span > 20.0)
}

///|
#cfg(target="native")
test "native lights brighten a standard sphere vs unlit" {
  let (renderer, exec) = pmrem_test_renderer()
  defer exec.destroy()
  let lights : Array[@core.Object3D] = [
    ml_dir_light(),
    ml_point_light(),
    ml_spot_light(),
    ml_hemi_light(),
  ]
  let mut index = 0
  for light in lights {
    let lit = ml_render_sphere(renderer, ml_grey_standard(), [light], None)
    let (lr, lg, lb) = ml_mean_disc(lit)
    let lit_mean = (lr + lg + lb) / 3.0
    let unlit = ml_render_sphere(renderer, ml_grey_standard(), [], None)
    let (ur, ug, ub) = ml_mean_disc(unlit)
    let unlit_mean = (ur + ug + ub) / 3.0
    assert_true(unlit_mean < 15.0)
    assert_true(lit_mean > 25.0)
    assert_true(lit_mean > unlit_mean + 20.0)
    assert_true(ml_max_channel(lit) > 80.0)
    assert_true(ml_nonblack(lit) > 300)
    if index == 3 {
      // Hemisphere: sky-lit top of the sphere beats ground-lit bottom.
      let top = ml_lum(lit, 32, 18)
      let bottom = ml_lum(lit, 32, 46)
      assert_true(top > bottom + 12.0)
    }
    index += 1
  }
}

///|
#cfg(target="native")
test "native directional shadow darkens lit ground at 64x64" {
  let exec = @WebGPUNative.WgpuExecutor::new() catch {
    _ => abort("smoke: no native GPU executor available")
  }
  defer exec.destroy()
  let device = @gpu.GPUDevice::from_native(@webgpu_api.GpuDevice::new(exec))
  let renderer = @webgpu.WebGPURenderer::new(device~)
  renderer.shadow_map.enabled = true
  let init_error : Ref[String?] = Ref(Some("pending"))
  renderer.init(on_done=e => init_error.val = e)
  assert_eq(init_error.val, None)
  let build = (cast_shadow : Bool) => {
    let scene = @core.Scene::new()
    let ground_material = @core.MeshStandardMaterial::new()
    ml_set_color(ground_material, 0.9, 0.9, 0.9)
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
    ml_set_color(ball_material, 0.85, 0.25, 0.1)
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
    sun.cast_shadow = cast_shadow
    ignore(scene.add(sun))
    ignore(scene.add(sun.light_target()))
    let ambient = @core.AmbientLight::new(
      color=@math.Color::new(0.4, 0.45, 0.55),
      intensity=0.5,
    )
    ignore(scene.add(ambient))
    let camera = @core.PerspectiveCamera::new(
      fov=55.0,
      aspect=1.0,
      near=0.1,
      far=100.0,
    )
    ignore(camera.position.set(0.0, 3.4, 7.0))
    camera.look_at(@math.Vector3::new(0.0, 0.6, 0.0))
    (scene, camera)
  }
  let region_stats = (px : @core.TypedArray) => {
    let mut brightest = 0.0
    let mut darkest = 255.0
    let mut sum = 0.0
    let mut n = 0
    for y in 27..<53 {
      for x in 18..<46 {
        let lum = ml_lum(px, x, y)
        if lum > brightest {
          brightest = lum
        }
        if lum < darkest {
          darkest = lum
        }
        sum += lum
        n += 1
      }
    }
    (brightest, darkest, sum / n.to_double())
  }
  let render_one = (cast_shadow : Bool) => {
    let (scene, camera) = build(cast_shadow)
    let target = @core.RenderTarget::new(width=64, height=64)
    renderer.set_render_target(Some(target))
    renderer.render(scene, camera)
    renderer.set_render_target(None)
    pmrem_test_read(renderer, target, 0, 0, 64, 64)
  }
  let on_px = render_one(true)
  let (on_bright, on_dark, on_mean) = region_stats(on_px)
  let off_px = render_one(false)
  let (off_bright, _, off_mean) = region_stats(off_px)
  assert_true(on_bright > 140.0)
  assert_true(off_bright > 140.0)
  assert_true(on_dark < on_bright * 0.65)
  assert_true(off_mean > on_mean + 3.0)
}

///|
#cfg(target="native")
test "native basic geometries render non-black" {
  let (renderer, exec) = pmrem_test_renderer()
  defer exec.destroy()
  let make = () => {
    let material = @core.MeshBasicMaterial::new()
    ml_set_color(material, 0.9, 0.5, 0.1)
    material
  }
  let geometries : Array[@core.BufferGeometry] = [
    @geometries.BoxGeometry::new(width=1.4, height=1.4, depth=1.4),
    @geometries.CylinderGeometry::new(
      radius_top=0.8,
      radius_bottom=0.8,
      height=1.6,
    ),
    @geometries.TorusGeometry::new(radius=0.8, tube=0.32),
    @geometries.PlaneGeometry::new(width=2.0, height=2.0),
    @geometries.CircleGeometry::new(radius=1.0),
  ]
  for geometry in geometries {
    let px = ml_render_mesh(renderer, geometry, make(), [], None)
    assert_true(ml_nonblack(px) > 80)
    assert_true(ml_max_channel(px) > 150.0)
  }
}
