// Scene-scale RenderPipeline regression (native): the cocos ocean demo
// rendered black through `RenderPipeline` (pass + bloom) at 960x640 with
// ACES tone mapping, while direct rendering and the 64x64 NoToneMapping
// smoke test looked fine. Root cause: the default tone-mapping exposure
// node (`toneMappingExposure` renderer reference) read `Undefined` on the
// native target — `reference_object_value` looked the field up through a
// boxed `JsValue` — so the ACES exposure uniform was 0 and every
// tone-mapped pipeline output was `ACES(color * 0) = black`. These tests
// pin the fixed behavior at 256x256 with a PMREM-lit standard material:
// plain pipeline output is visible and exposure-sensitive, a reused
// pipeline picks up exposure changes, bloom adds energy, and the
// device-only renderer shape of the demo (no canvas, 300x150 stub
// drawing buffer) works too.

///|
#cfg(target = "native")
fn scene_scale_stats(
  px : @core.TypedArray,
  w : Int32,
  h : Int32,
) -> (Double, Double, Double) {
  // (center red, mean red, max red)
  let mut mx = -1.0
  let mut sum = 0.0
  let mut n = 0
  for y in 0..<h {
    for x in 0..<w {
      let r = px.get((y * w + x) * 4)
      if r > mx {
        mx = r
      }
      sum += r
      n += 1
    }
  }
  let center = px.get((h / 2 * w + w / 2) * 4)
  (center, sum / n.to_double(), mx)
}

///|
#cfg(target = "native")
fn scene_scale_scene(env : @core.Texture) -> (@core.Object3D, @core.Object3D) {
  let scene : @core.Object3D = @core.Scene::new()
  scene.as_scene().environment = Some(env)
  let chrome = @core.MeshStandardMaterial::new()
  chrome.roughness = Some(0.05)
  chrome.metalness = Some(1.0)
  match chrome.color {
    Some(c) => ignore(c.set(0.8, 0.8, 0.85))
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
  let camera : @core.Object3D = @core.PerspectiveCamera::new(
    fov=50.0,
    aspect=1.0,
    near=0.1,
    far=100.0,
  )
  camera.position.z = 3.0
  camera.look_at(@math.Vector3::new(0.0, 0.0, 0.0))
  (scene, camera)
}

///|
#cfg(target = "native")
fn scene_scale_env(renderer : @nodes.Renderer) -> @core.Texture {
  let pmrem = @nodes.PMREMGenerator::new(renderer)
  let room = @environments.RoomEnvironment::new()
  pmrem.from_scene(room, sigma=0.04, near=0.1, far=100.0).texture()
}

///|
/// Renders one fresh pass(+bloom) pipeline at ACES `exposure` into a
/// 256x256 target and returns readback stats.
#cfg(target = "native")
fn scene_scale_pipeline(
  renderer : @nodes.Renderer,
  env : @core.Texture,
  exposure : Double,
  use_bloom : Bool,
) -> (Double, Double, Double) {
  @tsl.load_display_bloom_node()
  renderer.tone_mapping = @core.ACESFilmicToneMapping
  renderer.tone_mapping_exposure = exposure
  let (scene, camera) = scene_scale_scene(env)
  let pass_node = @nodes.pass(scene, camera)
  let pipeline = @nodes.RenderPipeline::new(renderer)
  let scene_color = pass_node.get_texture_node()
  pipeline.output_node = if use_bloom {
    scene_color.add(
      @tsl.bloom(scene_color, strength=0.18, radius=0.2, threshold=0.0),
    )
  } else {
    scene_color
  }
  let out_rt = @core.RenderTarget::new(width=256, height=256)
  renderer.set_render_target(Some(out_rt))
  pipeline.render()
  renderer.set_render_target(None)
  let px = pmrem_test_read(renderer, out_rt, 0, 0, 256, 256)
  scene_scale_stats(px, 256, 256)
}

///|
#cfg(target = "native")
test "native RenderPipeline ACES exposure at scene scale is not black" {
  let (renderer, exec) = pmrem_test_renderer()
  defer exec.destroy()
  let env = scene_scale_env(renderer)

  // Plain pipeline at exposure 1.0: the chrome sphere must be brightly
  // visible (pre-fix this readback was pure black).
  let (center1, _mean1, max1) = scene_scale_pipeline(renderer, env, 1.0, false)
  assert_true(center1 > 100.0)
  assert_true(max1 > 200.0)

  // A reused pipeline must honor an exposure change across frames:
  // exposure 0.12 dims the same frame substantially but not to black.
  renderer.tone_mapping = @core.ACESFilmicToneMapping
  renderer.tone_mapping_exposure = 1.0
  let (scene, camera) = scene_scale_scene(env)
  let pipeline = @nodes.RenderPipeline::new(renderer)
  pipeline.output_node = @nodes.pass(scene, camera).get_texture_node()
  let out_rt = @core.RenderTarget::new(width=256, height=256)
  renderer.set_render_target(Some(out_rt))
  pipeline.render()
  renderer.set_render_target(None)
  let before = pmrem_test_read(renderer, out_rt, 0, 0, 256, 256)
  let (center_before, _m, _x) = scene_scale_stats(before, 256, 256)
  renderer.tone_mapping_exposure = 0.12
  renderer.set_render_target(Some(out_rt))
  pipeline.render()
  renderer.set_render_target(None)
  let after = pmrem_test_read(renderer, out_rt, 0, 0, 256, 256)
  let (center_after, mean_after, _x2) = scene_scale_stats(after, 256, 256)
  assert_true(center_before > 100.0)
  assert_true(center_after > 10.0)
  assert_true(center_after < center_before * 0.6)

  // Pass + bloom at the demo's exposure 0.12: bloom must add energy over
  // the plain pass at the same exposure.
  let (bloom_center, bloom_mean, _bx) = scene_scale_pipeline(
    renderer, env, 0.12, true,
  )
  assert_true(bloom_center > 50.0)
  assert_true(bloom_mean > mean_after)
}

///|
#cfg(target = "native")
test "native RenderPipeline device-only renderer ACES bloom is not black" {
  // The demo's renderer shape: device only, no canvas/context (the
  // native stub canvas fixes the drawing buffer at 300x150 while the
  // output target is 256x256).
  let exec = try {
    @WebGPUNative.WgpuExecutor::new()
  } catch {
    _ => abort("smoke: no native GPU executor available")
  }
  defer exec.destroy()
  let api_device = @webgpu_api.GpuDevice::new(exec)
  let device = @gpu.GPUDevice::from_native(api_device)
  let renderer = @webgpu.WebGPURenderer::new(device=device)
  let init_error : Ref[String?] = Ref(Some("pending"))
  renderer.init(on_done=e => { init_error.val = e })
  match init_error.val {
    Some(e) => abort("smoke: renderer init failed: " + e)
    None => ()
  }
  let env = scene_scale_env(renderer)
  let (center, mean, max_) = scene_scale_pipeline(renderer, env, 0.12, true)
  assert_true(center > 60.0)
  assert_true(mean > 15.0)
  assert_true(max_ > 200.0)
}
