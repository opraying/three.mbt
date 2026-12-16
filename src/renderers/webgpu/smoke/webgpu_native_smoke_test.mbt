// Native-target runtime smoke test: a real WebGPURenderer (over the
// @gpu-backed bindings) renders a red triangle into a render target on
// a real GPU (wgpu-native/Metal), and the center pixel reads back red.

///|
#cfg(target = "native")
test "native WebGPURenderer renders a triangle to a render target" {
  let exec = try {
    @WebGPUNative.WgpuExecutor::new()
  } catch {
    _ => abort("smoke: no native GPU executor available")
  }
  defer exec.destroy()
  let api_device = @webgpu_api.GpuDevice::new(exec)
  let canvas_context = try {
    api_device.get_canvas_context(
      0, width=64U, height=64U, format?=Some(@webgpu_api.BGRA8Unorm),
    )
  } catch {
    e => abort("smoke: cannot create a canvas context: " + e.message())
  }
  let canvas = @core.JsValue::object()
  canvas.set("width", @core.JsValue::NumV(64.0))
  canvas.set("height", @core.JsValue::NumV(64.0))
  canvas.set("style", @core.JsValue::object())
  let device = @gpu.GPUDevice::from_native(api_device)
  let renderer = @webgpu.WebGPURenderer::new(
    canvas=canvas,
    context=@gpu.GPUCanvasContext::from_native(canvas_context),
    device=device,
  )
  let init_error : Ref[String?] = Ref(Some("pending"))
  renderer.init(
    on_done=e => {
      init_error.val = e
    },
  )
  assert_eq(init_error.val, None)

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
    Some(color) => ignore(color.set(1.0, 0.0, 0.0))
    None => abort("smoke: material has no color")
  }
  let mesh = @core.Mesh::new(
    geometry=geometry,
    material=@core.MaterialSlot::Single(material),
  )
  let scene = @core.Scene::new()
  ignore(scene.add(mesh))

  let camera = @core.PerspectiveCamera::new(
    fov=60.0, aspect=1.0, near=0.1, far=100.0,
  )
  camera.position.z = 3.0
  camera.look_at(@math.Vector3::new(0.0, 0.0, 0.0))

  let target = @core.RenderTarget::new(width=64, height=64)
  renderer.set_render_target(Some(target))
  renderer.render(scene, camera)

  let captured : Ref[@core.TypedArray?] = Ref(None)
  renderer.read_render_target_pixels_async(
    target,
    32,
    32,
    1,
    1,
    ta => {
      captured.val = ta
    },
  )
  let pixels = match captured.val {
    Some(ta) => ta
    None => abort("smoke: no pixel readback")
  }
  // Center pixel: red triangle (srgb-encoded), alpha opaque; allow
  // off-by-a-few quantization from the pipeline.
  assert_true(pixels.get(0) > 200.0)
  assert_true(pixels.get(1) < 60.0)
  assert_true(pixels.get(2) < 60.0)
  assert_true(pixels.get(3) > 200.0)
}
