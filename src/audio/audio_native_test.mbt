// Native-target smoke test for the WebAudio stub (no rendering/decoding on
// native; graph values round-trip through the JsValue object graph).

///|
#cfg(target = "native")
test "native audio stub: context and gain param round-trip" {
  @audio.AudioContext::set_context(
    @audio.AudioContext::of_js(@core.JsValue::undefined()),
  )
  let ctx = @audio.AudioContext::get_context()
  let gain = ctx.create_gain()
  assert_eq(gain.gain().value(), 1.0)
  gain.gain().set_target_at_time(0.5, 0.0, 0.1)
  assert_eq(gain.gain().value(), 0.5)
  let analyser = ctx.create_analyser()
  ignore(analyser)
}
