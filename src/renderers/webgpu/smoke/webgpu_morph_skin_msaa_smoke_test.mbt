// Native-target (Metal) smoke sweep for three vertex-stage features that
// previously had compile-only coverage on the WebGPU node-material path:
//
// 1. Morph targets: a segmented plane with an absolute morph position
//    attribute (plus a tilted morph normal) rendered at influence 0 vs 1
//    must move pixels (wide plane vs tall narrow plane).
// 2. Skinning: a minimal 2-bone SkinnedMesh (plane strip, smooth
//    bone0->bone1 weights across the middle column) with a standard
//    material; rotating the child bone about Z and calling
//    skeleton.update() must visibly bend the strip vs the bind pose.
// 3. MSAA: a RenderTarget created with samples=4 (the path
//    WebGPUUtils.get_texture_sample_data / WebGPUBackend honour via
//    render_target.samples) must render and resolve to non-black pixels,
//    with partially-covered (intermediate) edge pixels along a triangle
//    diagonal. The renderer-level antialias=true flag reports
//    samples()==4 on native: the native GPUSupportedFeatures twin reports
//    the "core-features-and-limits" umbrella (which wgpu-native device
//    creation never mints as a string, even though native devices are
//    always created at full core limits), so WebGPUBackend no longer
//    resets _samples to 0 in compatibility mode.
//
// All scenes are 64x64 and read back through pmrem_test_read.

///|
#cfg(target = "native")
fn mss_count_diff(
  a : @core.TypedArray,
  b : @core.TypedArray,
  threshold : Double,
) -> Int32 {
  let mut diff = 0
  for i in 0..<(64 * 64) {
    let o = i * 4
    if a.get(o) - b.get(o) > threshold ||
      b.get(o) - a.get(o) > threshold ||
      a.get(o + 1) - b.get(o + 1) > threshold ||
      b.get(o + 1) - a.get(o + 1) > threshold ||
      a.get(o + 2) - b.get(o + 2) > threshold ||
      b.get(o + 2) - a.get(o + 2) > threshold {
      diff += 1
    }
  }
  diff
}

///|
#cfg(target = "native")
fn mss_lit_count(px : @core.TypedArray) -> Int32 {
  let mut lit = 0
  for i in 0..<(64 * 64) {
    let o = i * 4
    if px.get(o) + px.get(o + 1) + px.get(o + 2) > 90.0 {
      lit += 1
    }
  }
  lit
}

///|
#cfg(target = "native")
fn mss_max(px : @core.TypedArray) -> Double {
  let mut mx = -1.0
  for i in 0..<(64 * 64) {
    let o = i * 4
    for c in 0..<3 {
      let v = px.get(o + c)
      if v > mx {
        mx = v
      }
    }
  }
  mx
}

///|
#cfg(target = "native")
fn mss_render(
  renderer : @nodes.Renderer,
  scene : @core.Object3D,
  camera : @core.Object3D,
) -> @core.TypedArray {
  let rt = @core.RenderTarget::new(width=64, height=64)
  renderer.set_render_target(Some(rt))
  renderer.render(scene, camera)
  renderer.set_render_target(None)
  pmrem_test_read(renderer, rt, 0, 0, 64, 64)
}

///|
#cfg(target = "native")
fn mss_camera() -> @core.Object3D {
  let camera = @core.PerspectiveCamera::new(
    fov=60.0, aspect=1.0, near=0.1, far=100.0
  )
  camera.position.z = 3.0
  camera.look_at(@math.Vector3::new(0.0, 0.0, 0.0))
  camera
}

///|
#cfg(target = "native")
fn mss_standard(r : Double, g : Double, b : Double) -> @core.Material {
  let material = @core.MeshStandardMaterial::new()
  match material.color {
    Some(c) => ignore(c.set(r, g, b))
    None => abort("smoke: material has no color")
  }
  material.roughness = Some(0.85)
  material.metalness = Some(0.0)
  material
}

///|
#cfg(target = "native")
fn mss_lights(scene : @core.Object3D) -> Unit {
  let sun = @core.DirectionalLight::new(
    color=@math.Color::new(1.0, 1.0, 1.0), intensity=3.0
  )
  ignore(sun.position.set(0.5, 1.5, 2.0))
  ignore(scene.add(sun))
  let ambient = @core.AmbientLight::new(
    color=@math.Color::new(0.5, 0.5, 0.55), intensity=0.6
  )
  ignore(scene.add(ambient))
}

///|
#cfg(target = "native")
test "native morph target influence 1 vs 0 moves pixels" {
  let (renderer, exec) = pmrem_test_renderer()
  defer exec.destroy()

  let geometry = @geometries.PlaneGeometry::new(
    width=2.0, height=1.0, width_segments=8.0, height_segments=8.0
  )
  let position = match geometry.get_attribute("position") {
    Some(@core.GeometryAttribute::Buffer(a)) => a
    _ => abort("smoke: plane has no position attribute")
  }
  let count = position.count
  // Absolute morph target (morph_targets_relative=false): a tall narrow
  // plane, plus a morph normal tilted toward +X so the normal path is
  // packed into the morph texture too.
  let morph_positions : Array[Double] = []
  let morph_normals : Array[Double] = []
  for i in 0..<count {
    morph_positions.push(position.get_x(i) * 0.35)
    morph_positions.push(position.get_y(i) * 1.7)
    morph_positions.push(0.0)
    morph_normals.push(0.7071)
    morph_normals.push(0.0)
    morph_normals.push(0.7071)
  }
  geometry.morph_attributes.set(
    "position",
    [
      @core.GeometryAttribute::Buffer(
        @core.Float32BufferAttribute::new(morph_positions, 3),
      )
    ]
  )
  geometry.morph_attributes.set(
    "normal",
    [
      @core.GeometryAttribute::Buffer(
        @core.Float32BufferAttribute::new(morph_normals, 3),
      )
    ]
  )

  let mesh = @core.Mesh::new(
    geometry=geometry,
    material=@core.MaterialSlot::Single(mss_standard(0.85, 0.25, 0.1))
  )
  let scene = @core.Scene::new()
  ignore(scene.add(mesh))
  mss_lights(scene)
  let camera = mss_camera()

  let influences = match mesh.morph_targets() {
    (_, Some(a)) => a
    _ => abort("smoke: mesh has no morphTargetInfluences")
  }
  assert_eq(influences.length(), 1)

  influences[0] = 0.0
  let base = mss_render(renderer, scene, camera)
  influences[0] = 1.0
  let morphed = mss_render(renderer, scene, camera)

  assert_true(mss_max(base) > 100.0)
  assert_true(mss_max(morphed) > 100.0)
  assert_true(mss_lit_count(base) > 300)
  assert_true(mss_lit_count(morphed) > 150)
  // The wide plane's side bands must be vacated by the narrow morph:
  // a large fraction of pixels changes between influence 0 and 1.
  let diff = mss_count_diff(base, morphed, 25.0)
  assert_true(diff > 100)
  // Centre stays covered in both poses.
  let centre = (32 * 64 + 32) * 4
  assert_true(base.get(centre) + base.get(centre + 1) > 60.0)
  assert_true(morphed.get(centre) + morphed.get(centre + 1) > 60.0)
}

///|
#cfg(target = "native")
test "native skinned mesh bone rotation bends pixels" {
  let (renderer, exec) = pmrem_test_renderer()
  defer exec.destroy()

  // Plane strip along X: left vertices follow bone 0, right vertices
  // follow bone 1, the centre column blends 50/50.
  let geometry = @geometries.PlaneGeometry::new(
    width=2.0, height=0.6, width_segments=4.0, height_segments=1.0
  )
  let position = match geometry.get_attribute("position") {
    Some(@core.GeometryAttribute::Buffer(a)) => a
    _ => abort("smoke: plane has no position attribute")
  }
  let skin_index : Array[Double] = []
  let skin_weight : Array[Double] = []
  for i in 0..<position.count {
    let x = position.get_x(i)
    let mut w1 = x + 0.5
    if w1 < 0.0 {
      w1 = 0.0
    }
    if w1 > 1.0 {
      w1 = 1.0
    }
    skin_index.push(0.0)
    skin_index.push(1.0)
    skin_index.push(0.0)
    skin_index.push(0.0)
    skin_weight.push(1.0 - w1)
    skin_weight.push(w1)
    skin_weight.push(0.0)
    skin_weight.push(0.0)
  }
  ignore(
    geometry.set_attribute(
      "skinIndex", @core.Uint16BufferAttribute::new(skin_index, 4)
    )
  )
  ignore(
    geometry.set_attribute(
      "skinWeight", @core.Float32BufferAttribute::new(skin_weight, 4)
    )
  )

  let root = @core.Bone::new()
  let child = @core.Bone::new()
  ignore(root.add(child))
  let mesh = @core.SkinnedMesh::new(
    geometry=geometry,
    material=@core.MaterialSlot::Single(mss_standard(0.9, 0.35, 0.1))
  )
  ignore(mesh.add(root))
  mesh.update_matrix_world(force=true)
  let skeleton = @core.Skeleton::new(bones=[root, child])
  mesh.bind(skeleton)
  mesh.normalize_skin_weights()

  let scene = @core.Scene::new()
  ignore(scene.add(mesh))
  mss_lights(scene)
  let camera = mss_camera()

  let bind_pose = mss_render(renderer, scene, camera)

  // Bend the strip: rotate the child bone ~57 degrees about Z (pivot at
  // the strip centre, where the weights blend), then push the new bone
  // matrices through the skeleton exactly as an animation update would.
  ignore(child.rotation.set(0.0, 0.0, 1.0))
  mesh.update_matrix_world(force=true)
  skeleton.update()
  let posed = mss_render(renderer, scene, camera)

  assert_true(mss_max(bind_pose) > 100.0)
  assert_true(mss_max(posed) > 100.0)
  assert_true(mss_lit_count(bind_pose) > 200)
  assert_true(mss_lit_count(posed) > 200)
  // The right half swings up out of its bind-pose band (and vice versa):
  // many pixels change, while the left half (bone 0, unrotated) stays.
  let diff = mss_count_diff(bind_pose, posed, 25.0)
  assert_true(diff > 80)
  // Left-of-centre pixel is lit in both poses (bone 0 did not move).
  let left = (32 * 64 + 14) * 4
  assert_true(bind_pose.get(left) + bind_pose.get(left + 1) > 60.0)
  assert_true(posed.get(left) + posed.get(left + 1) > 60.0)
}

///|
#cfg(target = "native")
fn mss_triangle_scene() -> (@core.Object3D, @core.Object3D) {
  let geometry = @core.BufferGeometry::new()
  ignore(
    geometry.set_attribute(
      "position",
      @core.Float32BufferAttribute::new(
        [-0.5, -0.5, 0.0, 0.5, -0.5, 0.0, 0.0, 0.5, 0.0], 3
      )
    )
  )
  let material = @core.MeshBasicMaterial::new()
  match material.color {
    Some(c) => ignore(c.set(1.0, 0.0, 0.0))
    None => abort("smoke: material has no color")
  }
  let mesh = @core.Mesh::new(
    geometry=geometry, material=@core.MaterialSlot::Single(material)
  )
  let scene = @core.Scene::new()
  ignore(scene.add(mesh))
  (scene, mss_camera())
}

///|
#cfg(target = "native")
test "native MSAA render target samples=4 resolves non-black" {
  let (renderer, exec) = pmrem_test_renderer()
  defer exec.destroy()
  let (scene, camera) = mss_triangle_scene()

  let rt = @core.RenderTarget::new(width=64, height=64, samples=4)
  assert_eq(rt.samples, 4)
  renderer.set_render_target(Some(rt))
  assert_eq(renderer.current_samples(), 4)
  renderer.render(scene, camera)
  renderer.set_render_target(None)
  let px = pmrem_test_read(renderer, rt, 0, 0, 64, 64)

  // Centre of the triangle: solid resolved red.
  let centre = (40 * 64 + 32) * 4
  assert_true(px.get(centre) > 200.0)
  assert_true(px.get(centre + 1) < 60.0)
  assert_true(px.get(centre + 2) < 60.0)
  assert_true(mss_lit_count(px) > 120)
  // MSAA resolve leaves partially-covered edge pixels: purely red-ish
  // pixels strictly between background (black) and full red must exist
  // along the diagonal edges.
  let mut partial = 0
  for i in 0..<(64 * 64) {
    let o = i * 4
    let r = px.get(o)
    if r > 25.0 && r < 225.0 && px.get(o + 1) < 60.0 {
      partial += 1
    }
  }
  assert_true(partial > 0)
}

///|
#cfg(target = "native")
test "native renderer antialias keeps samples=4, MSAA target resolves" {
  let exec = try {
    @WebGPUNative.WgpuExecutor::new()
  } catch {
    _ => abort("smoke: no native GPU executor available")
  }
  defer exec.destroy()
  let device = @gpu.GPUDevice::from_native(@webgpu_api.GpuDevice::new(exec))
  let renderer = @webgpu.WebGPURenderer::new(device=device, antialias=true)
  let init_error : Ref[String?] = Ref(Some("pending"))
  renderer.init(on_done=e => { init_error.val = e })
  match init_error.val {
    Some(e) => abort("smoke: renderer init failed: " + e)
    None => ()
  }
  // antialias=true reports samples()==4 (Renderer::new sets _samples=4
  // for antialias, common_renderer.mbt). Regression pin: WebGPUBackend
  // init computes compatibility_mode =
  // !device.features().has("core-features-and-limits")
  // (web_gpu_backend.mbt) and resets renderer._samples = 0 in
  // compatibility mode. The wgpu-native feature list never contains that
  // browser umbrella string (WebGPUNative's conversion drops the
  // CoreFeaturesAndLimits bit), but native devices are always created at
  // full core limits, so the native GPUSupportedFeatures twin
  // (gpu_native_api.mbt) reports the umbrella as present and
  // compatibility_mode is false on native. Flipping the flag also moves
  // the audited depth-texture branches (binding sample type, WGSL
  // texture_depth_2d type and textureLoad) and MRT blending from their
  // compatibility fallbacks to the core paths.
  assert_eq(renderer.samples(), 4)

  let (scene, camera) = mss_triangle_scene()
  let rt = @core.RenderTarget::new(width=64, height=64, samples=4)
  renderer.set_render_target(Some(rt))
  assert_eq(renderer.current_samples(), 4)
  renderer.render(scene, camera)
  renderer.set_render_target(None)
  let px = pmrem_test_read(renderer, rt, 0, 0, 64, 64)
  let centre = (40 * 64 + 32) * 4
  assert_true(px.get(centre) > 200.0)
  assert_true(px.get(centre + 1) < 60.0)
}
