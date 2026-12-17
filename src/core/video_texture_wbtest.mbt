///|
/// Native host-video provider wiring: `VideoTexture` marks its
/// element `__host_video` when a provider is registered, and
/// `host_video_frame` routes the element to that provider (the
/// upload path pulls frames through it in the WebGPU backend).
#cfg(target = "native")
test "host video provider marks texture and routes frames" {
  register_host_video_provider(video => {
    match video {
      ObjV(m) =>
        match m.get("handle") {
          Some(NumV(n)) if n.to_int() == 7 =>
            Some((
              2,
              1,
              [255.0, 0.0, 0.0, 255.0, 0.0, 255.0, 0.0, 255.0],
            ))
          _ => None
        }
      _ => None
    }
  })
  assert_true(has_host_video_provider())

  let m : Map[String, JsValue] = Map([])
  m["handle"] = NumV(7.0)
  let video = ObjV(m)
  let texture = VideoTexture::new(video)
  match texture.image().to_js() {
    ObjV(img) =>
      assert_true(match img.get("__host_video") {
        Some(BoolV(true)) => true
        _ => false
      })
    _ => assert_true(false)
  }
  match host_video_frame(video) {
    Some((w, h, rgba)) => {
      assert_eq(w, 2)
      assert_eq(h, 1)
      assert_eq(rgba[4], 0.0)
      assert_eq(rgba[5], 255.0)
    }
    None => assert_true(false)
  }
  // Unknown handles decline instead of crashing.
  let other : Map[String, JsValue] = Map([])
  other["handle"] = NumV(99.0)
  assert_true(host_video_frame(ObjV(other)) is None)
}
