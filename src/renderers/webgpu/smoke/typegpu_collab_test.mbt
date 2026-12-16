// TypeGPU <-> three collaboration smoke (native target).
//
// How upstream TypeGPU (TypeScript) + three.js collaboration works:
//   * Both libraries sit on ONE shared `GPUDevice`. TypeGPU kernels
//     (`tgpu.fn(...).toCompute(...)`, built from WGSL strings / `wgsl` atoms)
//     dispatch on that device and write storage buffers
//     (`tgpu.buffer(...).$use('storage')`); the same `GPUDevice` is handed to
//     three's `WebGPURenderer({ device })`, which renders those buffers with no
//     CPU round-trip. Three's WebGPU backend stores each attribute's GPU buffer
//     in its backend data under the key `"buffer"`
//     (`WebGPUAttributeUtils.createAttribute` returns early when that key is
//     already set), and storage attributes (`instancedArray` /
//     `StorageInstancedBufferAttribute`) bind exactly that buffer - so an
//     externally produced `GPUBuffer` can be injected as an attribute's buffer.
//   * The canonical flow is therefore: external compute kernel -[storage
//     buffer]-> three render (e.g. an `InstancedMesh` whose `instanceMatrix`
//     storage buffer was filled by the kernel), entirely on one device/queue.
//
// How this MoonBit stack mirrors it:
//   * `opraying/typegpu` (MoonBit TypeGPU) sits on `@opraying/webgpu`'s
//     `GpuDevice`; three.mbt's `@gpu.GPUDevice::from_native` wraps that same
//     device handle, and `WebGPURenderer::new(device=...)` runs three's backend
//     on it. The shared-device meeting point is identical to upstream.
//   * This test deliberately does NOT import `opraying/typegpu` (three.mbt must
//     not depend on it). Instead it hand-writes the WGSL + `@gpu` compute
//     pipeline that a TypeGPU kernel lowers to, dispatched on the shared
//     device into a storage buffer, and injects that buffer zero-copy as the
//     `instanceMatrix` attribute's backend `"buffer"` (the early-return in
//     `WebGPUAttributeUtils::create_attribute`). A real `opraying/typegpu`
//     program would produce the identical buffer/pipeline; only the authoring
//     surface differs.
//   * Discriminator: the CPU-side `instanceMatrix` array is all zeros (every
//     instance degenerate at the origin), so red pixels can only appear if
//     three actually renders the compute-written buffer.
//
// Limitations / trade-offs:
//   * Ownership transfers: three destroys the injected buffer when the
//     attribute is disposed (`destroyAttribute`); the external owner must not
//     assume it outlives the mesh/attribute.
//   * The attribute must stay static: bumping its version or marking it
//     `DynamicDrawUsage` makes `updateAttribute` overwrite the external buffer
//     from the (here zero) CPU array via `queue.writeBuffer`. Per-frame compute
//     still works - re-dispatch the kernel into the same buffer each frame and
//     three picks the new contents up in place, with no CPU touch - as long as
//     the compute submission is queued before the render submission.
//   * Injection relies on the backend-data `"buffer"` contract above; there is
//     no typed public setter yet. If that contract disappeared, the fallback
//     would be a per-frame `mapRead` -> `Float32BufferAttribute` bridge, which
//     costs a GPU->CPU->GPU round-trip per frame and a pipeline stall.

///|
#cfg(target = "native")
test "native TypeGPU-style compute feeds three InstancedMesh (zero-copy)" {
  let exec = try {
    @WebGPUNative.WgpuExecutor::new()
  } catch {
    _ => abort("smoke collab: no native GPU executor available")
  }
  defer exec.destroy()
  let api_device = @webgpu_api.GpuDevice::new(exec)
  let canvas_context = try {
    api_device.get_canvas_context(
      0, width=64U, height=64U, format=@webgpu_api.BGRA8Unorm,
    )
  } catch {
    e => abort("smoke collab: cannot create a canvas context: " + e.message())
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

  // --- External (TypeGPU-style) compute: wave-motion seeds -> instance matrices.
  let count = 3
  let seeds = device.create_buffer(
    @gpu.GPUBufferDescriptor::new(
      label="collab-seeds",
      size=count * 16,
      usage=@gpu.GPU_BUFFER_USAGE_STORAGE | @gpu.GPU_BUFFER_USAGE_COPY_DST,
    ),
  )
  device.queue().write_buffer(
    seeds, 0,
    @core.TypedArray::float32([
      -0.35, -0.15, 0.0, 0.0,
      0.35, -0.15, 0.0, 1.3,
      0.0, 0.35, 0.0, 2.6,
    ]),
    data_offset=0,
  )
  let matrices_out = device.create_buffer(
    @gpu.GPUBufferDescriptor::new(
      label="collab-instance-matrices",
      size=count * 64,
      usage=@gpu.GPU_BUFFER_USAGE_STORAGE |
        @gpu.GPU_BUFFER_USAGE_VERTEX |
        @gpu.GPU_BUFFER_USAGE_COPY_SRC |
        @gpu.GPU_BUFFER_USAGE_COPY_DST,
    ),
  )
  let wgsl : String =
    #|struct Seed { pos : vec3<f32>, phase : f32 }
    #|@group(0) @binding(0) var<storage, read> seeds : array<Seed>;
    #|@group(0) @binding(1) var<storage, read_write> mats : array<mat4x4<f32>>;
    #|@compute @workgroup_size(64)
    #|fn main(@builtin(global_invocation_id) id : vec3<u32>) {
    #|  let i = id.x;
    #|  if (i >= 3u) { return; }
    #|  let s = seeds[i];
    #|  let wave = vec3<f32>(sin(s.phase) * 0.08, cos(s.phase * 1.7) * 0.08, 0.0);
    #|  let t = s.pos + wave;
    #|  let sc = 0.45;
    #|  mats[i] = mat4x4<f32>(
    #|    vec4<f32>(sc, 0.0, 0.0, 0.0),
    #|    vec4<f32>(0.0, sc, 0.0, 0.0),
    #|    vec4<f32>(0.0, 0.0, 1.0, 0.0),
    #|    vec4<f32>(t.x, t.y, t.z, 1.0));
    #|}
  let shader = device.create_shader_module(
    @gpu.GPUShaderModuleDescriptor::new(label="collab-wave", code=wgsl),
  )
  let pipeline = device.create_compute_pipeline(
    @gpu.GPUComputePipelineDescriptor::new(
      label="collab-wave",
      layout=@gpu.GPUPipelineLayoutOrAuto::Auto,
      compute=@gpu.GPUProgrammableStage::new(
        module_=shader, entry_point="main",
      ),
    ),
  )
  let bind_group = device.create_bind_group(
    @gpu.GPUBindGroupDescriptor::new(
      label="collab-wave",
      layout=pipeline.get_bind_group_layout(0),
      entries=[
        @gpu.GPUBindGroupEntry::new(
          binding=0,
          resource=@gpu.GPUBindingResource::BufferBinding(
            @gpu.GPUBufferBinding::new(buffer=seeds),
          ),
        ),
        @gpu.GPUBindGroupEntry::new(
          binding=1,
          resource=@gpu.GPUBindingResource::BufferBinding(
            @gpu.GPUBufferBinding::new(buffer=matrices_out),
          ),
        ),
      ],
    ),
  )
  let encoder = device.create_command_encoder(
    descriptor=@gpu.GPUCommandEncoderDescriptor::new(label="collab-compute"),
  )
  let pass = encoder.begin_compute_pass()
  pass.set_pipeline(pipeline)
  pass.set_bind_group(0, bind_group)
  pass.dispatch_workgroups(1)
  pass.end()
  device.queue().submit([encoder.finish()])

  // --- three side: an InstancedMesh whose instanceMatrix CPU array is all
  // zeros; the real matrices live only in the compute-written GPU buffer.
  let geometry = @core.BufferGeometry::new()
  ignore(
    geometry.set_attribute(
      "position",
      @core.Float32BufferAttribute::new(
        [-0.9, -0.9, 0.0, 0.9, -0.9, 0.0, 0.0, 0.9, 0.0],
        3,
      ),
    ),
  )
  let material = @core.MeshBasicMaterial::new()
  match material.color {
    Some(color) => ignore(color.set(1.0, 0.0, 0.0))
    None => abort("smoke collab: material has no color")
  }
  let mesh = @core.InstancedMesh::new(
    geometry=geometry,
    material=@core.MaterialSlot::Single(material),
    count,
  )
  mesh.frustum_culled = false
  // Promote the mesh's instanceMatrix to a storage attribute (the state
  // `StorageInstancedBufferAttribute::from_array` produces) and zero its CPU
  // array, so the GPU buffer is the only source of instance transforms.
  let instance_attr = match mesh.kind {
    Mesh({ kind: InstancedMesh(m), .. }) => m.instance_matrix
    _ => abort("smoke collab: not an InstancedMesh")
  }
  instance_attr.kind = @core.BufferAttributeKind::StorageInstancedAttribute
  instance_attr.array.fill(0.0)
  match instance_attr.kind {
    @core.BufferAttributeKind::StorageInstancedAttribute => ()
    _ => abort("smoke collab: instance attribute is not storage-kind")
  }

  // Zero-copy injection: pre-seed the backend data `"buffer"` for this
  // attribute; `create_attribute` then keeps the external compute buffer.
  let payload = match @webgpu.WebGPUBackend::of(renderer.backend) {
    Some(p) => p
    None => abort("smoke collab: renderer backend is not a WebGPUBackend")
  }
  // `AttributeBuffer::key()` for a plain buffer attribute is the attribute
  // itself as a JS identity value.
  let key = @core.JsValue::of(instance_attr)
  payload.get(key).set("buffer", @core.JsValue::of(matrices_out))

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
    None => abort("smoke collab: no pixel readback")
  }
  assert_true(pixels.length() > 0)
  // Non-background (red) pixels exist only if the compute-written instance
  // matrices reached the render: the CPU instance array is all zeros.
  let mut red_count = 0
  for i = 0; i + 2 < pixels.length(); i = i + 4 {
    if pixels.get(i) > 150.0 && pixels.get(i + 1) < 100.0 &&
      pixels.get(i + 2) < 100.0 {
      red_count += 1
    }
  }
  assert_true(red_count > 16)
}
