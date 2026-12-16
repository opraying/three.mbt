// Native image-texture smoke: a PNG loaded through TextureLoader
// (ImageLoader + the native PNG decoder) reaches the GPU via the
// decoded-RGBA `writeTexture` path and renders with the expected
// quadrant colors. Decoder-only tests below cover RGB/gray/palette,
// packed 1-bit gray, and Sub/Up scanline filters without the GPU.

///|
#cfg(target = "native")
fn wgpu_image_test_rgba(url : String) -> (Double, Double, Array[Double]) {
  let texture = @loaders.TextureLoader::new().load(url)
  let data = match texture.image() {
    @core.TextureImage::DomImage(js) =>
      match js.get("data") {
        @core.JsValue::ArrV(a) =>
          a.map(v =>
            match v {
              @core.JsValue::NumV(n) => n
              _ => abort("smoke: non-numeric image data")
            }
          )
        _ => abort("smoke: image has no data array")
      }
    _ => abort("smoke: texture image is not a DOM image")
  }
  (texture.width(), texture.height(), data)
}

///|
#cfg(target = "native")
test "native PNG decoder handles RGB, gray, palette and filters" {
  // 2x1 RGB8: (10,20,30) (200,210,220)
  let (_, _, rgb) = wgpu_image_test_rgba(
    "data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAAIAAAABCAIAAAB7QOjdAAAAEklEQVR4AQEHAPj/AAoUHsjS3AX3ArNT7gfEAAAAAElFTkSuQmCC",
  )
  assert_eq(rgb, [10.0, 20.0, 30.0, 255.0, 200.0, 210.0, 220.0, 255.0])
  // 2x1 gray8: 77, 200
  let (_, _, gray) = wgpu_image_test_rgba(
    "data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAAIAAAABCAAAAADRSSBWAAAADklEQVR4AQEDAPz/AE3IAWUBFq6KOycAAAAASUVORK5CYII=",
  )
  assert_eq(gray, [77.0, 77.0, 77.0, 255.0, 200.0, 200.0, 200.0, 255.0])
  // 2x1 palette8 PLTE [(255,128,0),(0,128,255)], tRNS alpha [128]
  let (_, _, pal) = wgpu_image_test_rgba(
    "data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAAIAAAABCAMAAADD/I+4AAAABlBMVEX/gAAAgP/mxNVXAAAAAXRSTlOArV5bRgAAAA5JREFUeAEBAwD8/wAAAQAEAAILIYtxAAAAAElFTkSuQmCC",
  )
  assert_eq(pal, [255.0, 128.0, 0.0, 128.0, 0.0, 128.0, 255.0, 255.0])
  // 8x1 gray1 packed bits 01011010 scaled to 0/255
  let (_, _, packed) = wgpu_image_test_rgba(
    "data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAAgAAAABAQAAAADLe9LuAAAADUlEQVR4AQECAP3/AFoAXABb4Tph6AAAAABJRU5ErkJggg==",
  )
  assert_eq(packed.length(), 32)
  assert_eq(packed[0], 0.0)
  assert_eq(packed[4], 255.0)
  assert_eq(packed[8], 0.0)
  assert_eq(packed[12], 255.0)
  assert_eq(packed[16], 255.0)
  assert_eq(packed[20], 0.0)
  assert_eq(packed[24], 255.0)
  assert_eq(packed[28], 0.0)
  assert_eq(packed[3], 255.0)
  // 2x1 RGBA8 with Sub filter: (100,0,0,255) (150,50,0,255)
  let (_, _, sub) = wgpu_image_test_rgba(
    "data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAAIAAAABCAYAAAD0In+KAAAAFElEQVR4AQEJAPb/AWQAAP8yMgAACYsBydHddigAAAAASUVORK5CYII=",
  )
  assert_eq(sub, [100.0, 0.0, 0.0, 255.0, 150.0, 50.0, 0.0, 255.0])
  // 1x2 gray8 with Up filter on row 1: 10, 20
  let (_, _, up) = wgpu_image_test_rgba(
    "data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAAEAAAACCAAAAAC86un7AAAAD0lEQVR4AQEEAPv/AAoCCgAwABcR992ZAAAAAElFTkSuQmCC",
  )
  assert_eq(up, [10.0, 10.0, 10.0, 255.0, 20.0, 20.0, 20.0, 255.0])
}

///|
#cfg(target = "native")
test "native WebGPURenderer renders a PNG image texture" {
  let exec = try {
    @WebGPUNative.WgpuExecutor::new()
  } catch {
    _ => abort("smoke: no native GPU executor available")
  }
  defer exec.destroy()
  let device = @gpu.GPUDevice::from_native(@webgpu_api.GpuDevice::new(exec))
  let renderer = @webgpu.WebGPURenderer::new(device=device)
  let init_error : Ref[String?] = Ref(Some("pending"))
  renderer.init(
    on_done=e => {
      init_error.val = e
    },
  )
  assert_eq(init_error.val, None)

  // 2x2 RGBA PNG (stored zlib blocks): top row red/green, bottom
  // row blue/white.
  let texture = @loaders.TextureLoader::new().load(
    "data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAAIAAAACCAYAAABytg0kAAAAHUlEQVR4AQESAO3/AP8AAP8A/wD/AAAA////////ScgJ962rVhsAAAAASUVORK5CYII=",
  )
  assert_eq(texture.width(), 2.0)
  assert_eq(texture.height(), 2.0)
  texture.min_filter = @core.NearestFilter
  texture.mag_filter = @core.NearestFilter
  texture.color_space = @core.SRGBColorSpace

  let material = @core.MeshBasicMaterial::new()
  material.map = Some(texture)
  let mesh = @core.Mesh::new(
    geometry=@geometries.PlaneGeometry::new(width=2.0, height=2.0),
    material=@core.MaterialSlot::Single(material),
  )
  let scene = @core.Scene::new()
  ignore(scene.add(mesh))

  let camera = @core.OrthographicCamera::new(
    left=-1.0,
    right=1.0,
    top=1.0,
    bottom=-1.0,
    near=0.1,
    far=10.0,
  )
  ignore(camera.position.set(0.0, 0.0, 5.0))
  camera.look_at(@math.Vector3::new(0.0, 0.0, 0.0))

  let target = @core.RenderTarget::new(width=64, height=64)
  renderer.set_render_target(Some(target))
  renderer.render(scene, camera)

  let captured : Ref[@core.TypedArray?] = Ref(None)
  renderer.read_render_target_pixels_async(
    target,
    0,
    0,
    64,
    64,
    ta => {
      captured.val = ta
    },
  )
  let pixels = match captured.val {
    Some(ta) => ta
    None => abort("smoke: no image texture readback")
  }
  let pixel : (Int32, Int32) -> (Double, Double, Double) = (x, y) => {
    let i = (y * 64 + x) * 4
    (pixels.get(i), pixels.get(i + 1), pixels.get(i + 2))
  }
  // Quadrant centres of the plane filling the 64x64 target.
  let (tr, tg, tb) = pixel(16, 16)
  assert_true(tr > 150.0 && tr > tg + 80.0 && tr > tb + 80.0)
  let (gr, gg, gb) = pixel(48, 16)
  assert_true(gg > 150.0 && gg > gr + 80.0 && gg > gb + 80.0)
  let (br, bg, bb) = pixel(16, 48)
  assert_true(bb > 150.0 && bb > br + 80.0 && bb > bg + 80.0)
  let (wr, wg, wb) = pixel(48, 48)
  assert_true(wr > 180.0 && wg > 180.0 && wb > 180.0)
}
