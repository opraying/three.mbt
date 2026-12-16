// Web Audio API bindings. The member list is derived from upstream src/audio with JSDoc
// and lib.dom.d.ts types (audio_diff harness, tools/web_audio_usage.mjs): 63 members.
// Each binding touches the JS object exactly as the upstream expression does, so a
// recording mock sees the same reads, writes and calls.

///|
/// A native `AudioContext` (`BaseAudioContext` members included).
#cfg(target = "js")
#external
pub type AudioContext

#cfg(target = "native")
pub struct AudioContext {
  handle : @core.JsValue
}

///|
/// Any native `AudioNode`.
#cfg(target = "js")
#external
pub type AudioNode

#cfg(target = "native")
pub struct AudioNode {
  handle : @core.JsValue
}

///|
#cfg(target = "js")
#external
pub type GainNode

#cfg(target = "native")
pub struct GainNode {
  handle : @core.JsValue
}

///|
#cfg(target = "js")
#external
pub type PannerNode

#cfg(target = "native")
pub struct PannerNode {
  handle : @core.JsValue
}

///|
#cfg(target = "js")
#external
pub type AnalyserNode

#cfg(target = "native")
pub struct AnalyserNode {
  handle : @core.JsValue
}

///|
#cfg(target = "js")
#external
pub type AudioBufferSourceNode

#cfg(target = "native")
pub struct AudioBufferSourceNode {
  handle : @core.JsValue
}

///|
#cfg(target = "js")
#external
pub type AudioParam

#cfg(target = "native")
pub struct AudioParam {
  handle : @core.JsValue
}

///|
#cfg(target = "js")
#external
pub type AudioBuffer

#cfg(target = "native")
pub struct AudioBuffer {
  handle : @core.JsValue
}

///|
/// The native `AudioListener` of a context; `AudioListener` is three's class.
#cfg(target = "js")
#external
pub type WebAudioListener

#cfg(target = "native")
pub struct WebAudioListener {
  handle : @core.JsValue
}

// ---- conversions

///|
#cfg(target = "js")
pub fn AudioContext::of_js(value : @core.JsValue) -> AudioContext = "%identity"

///|
#cfg(target = "js")
pub fn AudioContext::to_js(self : AudioContext) -> @core.JsValue = "%identity"

///|
#cfg(target = "js")
pub fn AudioNode::of_js(value : @core.JsValue) -> AudioNode = "%identity"

///|
#cfg(target = "js")
pub fn AudioNode::to_js(self : AudioNode) -> @core.JsValue = "%identity"

///|
/// Unchecked: upstream uses `source` as an `AudioBufferSourceNode` once it plays.
#cfg(target = "js")
pub fn AudioNode::as_buffer_source(self : AudioNode) -> AudioBufferSourceNode = "%identity"

///|
#cfg(target = "js")
pub fn AudioBuffer::of_js(value : @core.JsValue) -> AudioBuffer = "%identity"

///|
#cfg(target = "js")
pub fn AudioBuffer::to_js(self : AudioBuffer) -> @core.JsValue = "%identity"

///|
#cfg(target = "js")
pub fn GainNode::as_node(self : GainNode) -> AudioNode = "%identity"

///|
#cfg(target = "js")
pub fn PannerNode::as_node(self : PannerNode) -> AudioNode = "%identity"

///|
#cfg(target = "js")
pub fn AnalyserNode::as_node(self : AnalyserNode) -> AudioNode = "%identity"

///|
#cfg(target = "js")
pub fn AudioBufferSourceNode::as_node(
  self : AudioBufferSourceNode,
) -> AudioNode = "%identity"

///|
#cfg(target = "js")
pub fn AudioParam::to_js(self : AudioParam) -> @core.JsValue = "%identity"

// ---- window

///|
/// `new ( window.AudioContext || window.webkitAudioContext )()`.
#cfg(target = "js")
extern "js" fn web_audio_new_context() -> AudioContext = "() => new ( window.AudioContext || window.webkitAudioContext )()"

// ---- BaseAudioContext

///|
#cfg(target = "js")
pub extern "js" fn AudioContext::create_gain(self : AudioContext) -> GainNode = "(c) => c.createGain()"

///|
#cfg(target = "js")
pub extern "js" fn AudioContext::create_panner(
  self : AudioContext,
) -> PannerNode = "(c) => c.createPanner()"

///|
#cfg(target = "js")
pub extern "js" fn AudioContext::create_buffer_source(
  self : AudioContext,
) -> AudioBufferSourceNode = "(c) => c.createBufferSource()"

///|
#cfg(target = "js")
pub extern "js" fn AudioContext::create_analyser(
  self : AudioContext,
) -> AnalyserNode = "(c) => c.createAnalyser()"

///|
/// `media_element` is an `HTMLMediaElement`.
#cfg(target = "js")
pub extern "js" fn AudioContext::create_media_element_source(
  self : AudioContext,
  media_element : @core.JsValue,
) -> AudioNode = "(c, e) => c.createMediaElementSource( e )"

///|
/// `media_stream` is a `MediaStream`.
#cfg(target = "js")
pub extern "js" fn AudioContext::create_media_stream_source(
  self : AudioContext,
  media_stream : @core.JsValue,
) -> AudioNode = "(c, s) => c.createMediaStreamSource( s )"

///|
#cfg(target = "js")
pub extern "js" fn AudioContext::current_time(self : AudioContext) -> Double = "(c) => c.currentTime"

///|
#cfg(target = "js")
pub extern "js" fn AudioContext::destination(self : AudioContext) -> AudioNode = "(c) => c.destination"

///|
#cfg(target = "js")
pub extern "js" fn AudioContext::listener(
  self : AudioContext,
) -> WebAudioListener = "(c) => c.listener"

// ---- AudioNode

///|
#cfg(target = "js")
pub extern "js" fn AudioNode::connect(
  self : AudioNode,
  destination : AudioNode,
) -> Unit = "(n, d) => { n.connect( d ); }"

///|
#cfg(target = "js")
pub extern "js" fn AudioNode::disconnect(
  self : AudioNode,
  destination : AudioNode,
) -> Unit = "(n, d) => { n.disconnect( d ); }"

// ---- AudioParam

///|
#cfg(target = "js")
pub extern "js" fn AudioParam::value(self : AudioParam) -> Double = "(p) => p.value"

///|
#cfg(target = "js")
pub extern "js" fn AudioParam::set_target_at_time(
  self : AudioParam,
  target : Double,
  start_time : Double,
  time_constant : Double,
) -> Unit = "(p, v, t, c) => { p.setTargetAtTime( v, t, c ); }"

///|
#cfg(target = "js")
pub extern "js" fn AudioParam::linear_ramp_to_value_at_time(
  self : AudioParam,
  value : Double,
  end_time : Double,
) -> Unit = "(p, v, t) => { p.linearRampToValueAtTime( v, t ); }"

// ---- GainNode

///|
#cfg(target = "js")
pub extern "js" fn GainNode::gain(self : GainNode) -> AudioParam = "(n) => n.gain"

// ---- AudioListener (native)

///|
/// `if ( listener.positionX )`: the AudioParam path (Chrome, see three.js #14393).
#cfg(target = "js")
pub extern "js" fn WebAudioListener::has_position_x(
  self : WebAudioListener,
) -> Bool = "(l) => l.positionX ? true : false"

///|
#cfg(target = "js")
pub extern "js" fn WebAudioListener::position_x(
  self : WebAudioListener,
) -> AudioParam = "(l) => l.positionX"

///|
#cfg(target = "js")
pub extern "js" fn WebAudioListener::position_y(
  self : WebAudioListener,
) -> AudioParam = "(l) => l.positionY"

///|
#cfg(target = "js")
pub extern "js" fn WebAudioListener::position_z(
  self : WebAudioListener,
) -> AudioParam = "(l) => l.positionZ"

///|
#cfg(target = "js")
pub extern "js" fn WebAudioListener::forward_x(
  self : WebAudioListener,
) -> AudioParam = "(l) => l.forwardX"

///|
#cfg(target = "js")
pub extern "js" fn WebAudioListener::forward_y(
  self : WebAudioListener,
) -> AudioParam = "(l) => l.forwardY"

///|
#cfg(target = "js")
pub extern "js" fn WebAudioListener::forward_z(
  self : WebAudioListener,
) -> AudioParam = "(l) => l.forwardZ"

///|
#cfg(target = "js")
pub extern "js" fn WebAudioListener::up_x(
  self : WebAudioListener,
) -> AudioParam = "(l) => l.upX"

///|
#cfg(target = "js")
pub extern "js" fn WebAudioListener::up_y(
  self : WebAudioListener,
) -> AudioParam = "(l) => l.upY"

///|
#cfg(target = "js")
pub extern "js" fn WebAudioListener::up_z(
  self : WebAudioListener,
) -> AudioParam = "(l) => l.upZ"

///|
#cfg(target = "js")
pub extern "js" fn WebAudioListener::set_position(
  self : WebAudioListener,
  x : Double,
  y : Double,
  z : Double,
) -> Unit = "(l, x, y, z) => { l.setPosition( x, y, z ); }"

///|
#cfg(target = "js")
pub extern "js" fn WebAudioListener::set_orientation(
  self : WebAudioListener,
  x : Double,
  y : Double,
  z : Double,
  x_up : Double,
  y_up : Double,
  z_up : Double,
) -> Unit = "(l, x, y, z, ux, uy, uz) => { l.setOrientation( x, y, z, ux, uy, uz ); }"

// ---- PannerNode

///|
#cfg(target = "js")
pub extern "js" fn PannerNode::set_panning_model(
  self : PannerNode,
  value : String,
) -> Unit = "(p, v) => { p.panningModel = v; }"

///|
#cfg(target = "js")
pub extern "js" fn PannerNode::ref_distance(self : PannerNode) -> Double = "(p) => p.refDistance"

///|
#cfg(target = "js")
pub extern "js" fn PannerNode::set_ref_distance(
  self : PannerNode,
  value : Double,
) -> Unit = "(p, v) => { p.refDistance = v; }"

///|
#cfg(target = "js")
pub extern "js" fn PannerNode::rolloff_factor(self : PannerNode) -> Double = "(p) => p.rolloffFactor"

///|
#cfg(target = "js")
pub extern "js" fn PannerNode::set_rolloff_factor(
  self : PannerNode,
  value : Double,
) -> Unit = "(p, v) => { p.rolloffFactor = v; }"

///|
#cfg(target = "js")
pub extern "js" fn PannerNode::distance_model(self : PannerNode) -> String = "(p) => p.distanceModel"

///|
#cfg(target = "js")
pub extern "js" fn PannerNode::set_distance_model(
  self : PannerNode,
  value : String,
) -> Unit = "(p, v) => { p.distanceModel = v; }"

///|
#cfg(target = "js")
pub extern "js" fn PannerNode::max_distance(self : PannerNode) -> Double = "(p) => p.maxDistance"

///|
#cfg(target = "js")
pub extern "js" fn PannerNode::set_max_distance(
  self : PannerNode,
  value : Double,
) -> Unit = "(p, v) => { p.maxDistance = v; }"

///|
#cfg(target = "js")
pub extern "js" fn PannerNode::set_cone_inner_angle(
  self : PannerNode,
  value : Double,
) -> Unit = "(p, v) => { p.coneInnerAngle = v; }"

///|
#cfg(target = "js")
pub extern "js" fn PannerNode::set_cone_outer_angle(
  self : PannerNode,
  value : Double,
) -> Unit = "(p, v) => { p.coneOuterAngle = v; }"

///|
#cfg(target = "js")
pub extern "js" fn PannerNode::set_cone_outer_gain(
  self : PannerNode,
  value : Double,
) -> Unit = "(p, v) => { p.coneOuterGain = v; }"

///|
/// `if ( panner.positionX )`: the AudioParam path (Chrome and Firefox, see #14393).
#cfg(target = "js")
pub extern "js" fn PannerNode::has_position_x(self : PannerNode) -> Bool = "(p) => p.positionX ? true : false"

///|
#cfg(target = "js")
pub extern "js" fn PannerNode::position_x(self : PannerNode) -> AudioParam = "(p) => p.positionX"

///|
#cfg(target = "js")
pub extern "js" fn PannerNode::position_y(self : PannerNode) -> AudioParam = "(p) => p.positionY"

///|
#cfg(target = "js")
pub extern "js" fn PannerNode::position_z(self : PannerNode) -> AudioParam = "(p) => p.positionZ"

///|
#cfg(target = "js")
pub extern "js" fn PannerNode::orientation_x(self : PannerNode) -> AudioParam = "(p) => p.orientationX"

///|
#cfg(target = "js")
pub extern "js" fn PannerNode::orientation_y(self : PannerNode) -> AudioParam = "(p) => p.orientationY"

///|
#cfg(target = "js")
pub extern "js" fn PannerNode::orientation_z(self : PannerNode) -> AudioParam = "(p) => p.orientationZ"

///|
#cfg(target = "js")
pub extern "js" fn PannerNode::set_position(
  self : PannerNode,
  x : Double,
  y : Double,
  z : Double,
) -> Unit = "(p, x, y, z) => { p.setPosition( x, y, z ); }"

///|
#cfg(target = "js")
pub extern "js" fn PannerNode::set_orientation(
  self : PannerNode,
  x : Double,
  y : Double,
  z : Double,
) -> Unit = "(p, x, y, z) => { p.setOrientation( x, y, z ); }"

// ---- AudioBufferSourceNode (with AudioScheduledSourceNode)

///|
#cfg(target = "js")
extern "js" fn web_audio_set_buffer(
  source : AudioBufferSourceNode,
  buffer : @core.JsValue,
) -> Unit = "(s, b) => { s.buffer = b; }"

///|
/// `source.buffer = buffer`; `None` is `null`.
pub fn AudioBufferSourceNode::set_buffer(
  self : AudioBufferSourceNode,
  buffer : AudioBuffer?,
) -> Unit {
  web_audio_set_buffer(
    self,
    match buffer {
      Some(buffer) => buffer.to_js()
      None => @core.JsValue::null()
    },
  )
}

///|
#cfg(target = "js")
pub extern "js" fn AudioBufferSourceNode::set_loop(
  self : AudioBufferSourceNode,
  value : Bool,
) -> Unit = "(s, v) => { s.loop = v; }"

///|
#cfg(target = "js")
pub extern "js" fn AudioBufferSourceNode::set_loop_start(
  self : AudioBufferSourceNode,
  value : Double,
) -> Unit = "(s, v) => { s.loopStart = v; }"

///|
#cfg(target = "js")
pub extern "js" fn AudioBufferSourceNode::set_loop_end(
  self : AudioBufferSourceNode,
  value : Double,
) -> Unit = "(s, v) => { s.loopEnd = v; }"

///|
/// `source.onended = handler`.
#cfg(target = "js")
pub extern "js" fn AudioBufferSourceNode::set_onended(
  self : AudioBufferSourceNode,
  handler : () -> Unit,
) -> Unit = "(s, f) => { s.onended = f; }"

///|
/// `source.onended = null`.
#cfg(target = "js")
pub extern "js" fn AudioBufferSourceNode::clear_onended(
  self : AudioBufferSourceNode,
) -> Unit = "(s) => { s.onended = null; }"

///|
#cfg(target = "js")
extern "js" fn web_audio_start(
  source : AudioBufferSourceNode,
  when_ : Double,
  offset : Double,
  duration : @core.JsValue,
) -> Unit = "(s, w, o, d) => { s.start( w, o, d ); }"

///|
/// `source.start( when, offset, duration )`; a missing `duration` is passed as `undefined`.
pub fn AudioBufferSourceNode::start(
  self : AudioBufferSourceNode,
  when_ : Double,
  offset : Double,
  duration? : Double,
) -> Unit {
  web_audio_start(
    self,
    when_,
    offset,
    match duration {
      Some(duration) => @core.JsValue::of(duration)
      None => @core.JsValue::undefined()
    },
  )
}

///|
#cfg(target = "js")
extern "js" fn web_audio_stop(source : AudioBufferSourceNode) -> Unit = "(s) => { s.stop(); }"

///|
#cfg(target = "js")
extern "js" fn web_audio_stop_at(
  source : AudioBufferSourceNode,
  when_ : Double,
) -> Unit = "(s, w) => { s.stop( w ); }"

///|
/// `source.stop()`, or `source.stop( when )`.
pub fn AudioBufferSourceNode::stop(
  self : AudioBufferSourceNode,
  when_? : Double,
) -> Unit {
  match when_ {
    Some(when_) => web_audio_stop_at(self, when_)
    None => web_audio_stop(self)
  }
}

///|
/// `source.detune !== undefined`.
#cfg(target = "js")
pub extern "js" fn AudioBufferSourceNode::has_detune(
  self : AudioBufferSourceNode,
) -> Bool = "(s) => s.detune !== undefined"

///|
#cfg(target = "js")
pub extern "js" fn AudioBufferSourceNode::detune(
  self : AudioBufferSourceNode,
) -> AudioParam = "(s) => s.detune"

///|
#cfg(target = "js")
pub extern "js" fn AudioBufferSourceNode::playback_rate(
  self : AudioBufferSourceNode,
) -> AudioParam = "(s) => s.playbackRate"

// ---- AnalyserNode

///|
#cfg(target = "js")
pub extern "js" fn AnalyserNode::set_fft_size(
  self : AnalyserNode,
  value : Int32,
) -> Unit = "(a, v) => { a.fftSize = v; }"

///|
#cfg(target = "js")
pub extern "js" fn AnalyserNode::frequency_bin_count(
  self : AnalyserNode,
) -> Int32 = "(a) => a.frequencyBinCount"

///|
#cfg(target = "js")
pub extern "js" fn AnalyserNode::get_byte_frequency_data(
  self : AnalyserNode,
  array : @core.TypedArray,
) -> Unit = "(a, d) => { a.getByteFrequencyData( d ); }"

// ---- AudioBuffer

///|
#cfg(target = "js")
pub extern "js" fn AudioBuffer::duration(self : AudioBuffer) -> Double = "(b) => b.duration"

// ---- JS operators upstream relies on

///|
/// JS `Math.max`, which propagates NaN.
#cfg(target = "js")
extern "js" fn web_audio_math_max(a : Double, b : Double) -> Double = "Math.max"

///|
/// JS `%` on numbers.
#cfg(target = "js")
extern "js" fn web_audio_remainder(a : Double, b : Double) -> Double = "(a, b) => a % b"

///|
/// JS truthiness of a number: false for `0`, `-0` and `NaN`.
fn web_audio_truthy(value : Double) -> Bool {
  value == value && value != 0.0
}

///|
/// Native WebAudio stub implementations: node state lives in
/// `JsValue` object graphs (params as `{value}` objects, edges in
/// `__outs`), mirroring the JS object shapes the port's logic
/// reads/writes. No audio is rendered; automation jumps to its
/// target value (documented stub semantics).
#cfg(target = "native")
fn wa_map(v : @core.JsValue) -> Map[String, @core.JsValue] {
  match v {
    @core.JsValue::ObjV(m) => m
    _ => abort("WebAudio stub: node handle is not an object")
  }
}

///|
#cfg(target = "native")
fn wa_new_node(kind : String) -> @core.JsValue {
  let obj : Map[String, @core.JsValue] = Map([])
  obj["__kind"] = @core.JsValue::StrV(kind)
  obj["__outs"] = @core.JsValue::ArrV([])
  @core.JsValue::ObjV(obj)
}

///|
#cfg(target = "native")
fn wa_param(parent : Map[String, @core.JsValue], key : String) -> Map[String, @core.JsValue] {
  match parent.get(key) {
    Some(@core.JsValue::ObjV(pm)) => pm
    _ => {
      let pm : Map[String, @core.JsValue] = Map([])
      pm["value"] = @core.JsValue::NumV(0.0)
      parent[key] = @core.JsValue::ObjV(pm)
      pm
    }
  }
}

///|
#cfg(target = "native")
fn wa_param_of(node : @core.JsValue, key : String) -> AudioParam {
  { handle: @core.JsValue::ObjV(wa_param(wa_map(node), key)), }
}

///|
#cfg(target = "native")
pub fn AudioContext::of_js(value : @core.JsValue) -> AudioContext {
  { handle: value, }
}

///|
#cfg(target = "native")
pub fn AudioContext::to_js(self : AudioContext) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub fn AudioNode::of_js(value : @core.JsValue) -> AudioNode {
  { handle: value, }
}

///|
#cfg(target = "native")
pub fn AudioNode::to_js(self : AudioNode) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub fn AudioNode::as_buffer_source(self : AudioNode) -> AudioBufferSourceNode {
  { handle: self.handle, }
}

///|
#cfg(target = "native")
pub fn AudioBuffer::of_js(value : @core.JsValue) -> AudioBuffer {
  { handle: value, }
}

///|
#cfg(target = "native")
pub fn AudioBuffer::to_js(self : AudioBuffer) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub fn GainNode::as_node(self : GainNode) -> AudioNode {
  { handle: self.handle, }
}

///|
#cfg(target = "native")
pub fn PannerNode::as_node(self : PannerNode) -> AudioNode {
  { handle: self.handle, }
}

///|
#cfg(target = "native")
pub fn AnalyserNode::as_node(self : AnalyserNode) -> AudioNode {
  { handle: self.handle, }
}

///|
#cfg(target = "native")
pub fn AudioBufferSourceNode::as_node(self : AudioBufferSourceNode) -> AudioNode {
  { handle: self.handle, }
}

///|
#cfg(target = "native")
pub fn AudioParam::to_js(self : AudioParam) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
fn web_audio_new_context() -> AudioContext {
  let ctx : Map[String, @core.JsValue] = Map([])
  ctx["currentTime"] = @core.JsValue::NumV(0.0)
  ctx["sampleRate"] = @core.JsValue::NumV(44100.0)
  ctx["state"] = @core.JsValue::StrV("running")
  let destination : Map[String, @core.JsValue] = Map([])
  destination["__kind"] = @core.JsValue::StrV("AudioDestinationNode")
  destination["__outs"] = @core.JsValue::ArrV([])
  ctx["destination"] = @core.JsValue::ObjV(destination)
  let listener : Map[String, @core.JsValue] = Map([])
  for key in ["positionX", "positionY", "positionZ", "forwardX", "forwardY", "forwardZ", "upX", "upY", "upZ"] {
    let pm : Map[String, @core.JsValue] = Map([])
    pm["value"] = @core.JsValue::NumV(0.0)
    listener[key] = @core.JsValue::ObjV(pm)
  }
  ctx["listener"] = @core.JsValue::ObjV(listener)
  { handle: @core.JsValue::ObjV(ctx), }
}

///|
#cfg(target = "native")
pub fn AudioContext::create_gain(self : AudioContext) -> GainNode {
  let node = wa_new_node("GainNode")
  let gain_param : Map[String, @core.JsValue] = Map([])
  gain_param["value"] = @core.JsValue::NumV(1.0)
  wa_map(node)["gain"] = @core.JsValue::ObjV(gain_param)
  { handle: node, }
}

///|
#cfg(target = "native")
pub fn AudioContext::create_panner(self : AudioContext) -> PannerNode {
  let node = wa_new_node("PannerNode")
  let m = wa_map(node)
  m["refDistance"] = @core.JsValue::NumV(1.0)
  m["rolloffFactor"] = @core.JsValue::NumV(1.0)
  m["distanceModel"] = @core.JsValue::StrV("inverse")
  m["maxDistance"] = @core.JsValue::NumV(10000.0)
  m["coneInnerAngle"] = @core.JsValue::NumV(360.0)
  m["coneOuterAngle"] = @core.JsValue::NumV(360.0)
  m["coneOuterGain"] = @core.JsValue::NumV(0.0)
  m["panningModel"] = @core.JsValue::StrV("HRTF")
  for key in ["positionX", "positionY", "positionZ", "orientationX", "orientationY", "orientationZ"] {
    ignore(wa_param(m, key))
  }
  { handle: node, }
}

///|
#cfg(target = "native")
pub fn AudioContext::create_buffer_source(self : AudioContext) -> AudioBufferSourceNode {
  let node = wa_new_node("AudioBufferSourceNode")
  let m = wa_map(node)
  m["buffer"] = @core.JsValue::Null
  m["loop"] = @core.JsValue::BoolV(false)
  m["loopStart"] = @core.JsValue::NumV(0.0)
  m["loopEnd"] = @core.JsValue::NumV(0.0)
  ignore(wa_param(m, "playbackRate"))
  wa_map(node)["detune"] = @core.JsValue::ObjV(wa_param(m, "detune"))
  { handle: node, }
}

///|
#cfg(target = "native")
pub fn AudioContext::create_analyser(self : AudioContext) -> AnalyserNode {
  let node = wa_new_node("AnalyserNode")
  let m = wa_map(node)
  m["fftSize"] = @core.JsValue::NumV(2048.0)
  m["frequencyBinCount"] = @core.JsValue::NumV(1024.0)
  { handle: node, }
}

///|
#cfg(target = "native")
pub fn AudioContext::create_media_element_source(
  self : AudioContext,
  media_element : @core.JsValue,
) -> AudioNode {
  let node = wa_new_node("MediaElementAudioSourceNode")
  wa_map(node)["mediaElement"] = media_element
  { handle: node, }
}

///|
#cfg(target = "native")
pub fn AudioContext::create_media_stream_source(
  self : AudioContext,
  media_stream : @core.JsValue,
) -> AudioNode {
  let node = wa_new_node("MediaStreamAudioSourceNode")
  wa_map(node)["mediaStream"] = media_stream
  { handle: node, }
}

///|
#cfg(target = "native")
pub fn AudioContext::current_time(self : AudioContext) -> Double {
  match wa_map(self.handle).get("currentTime") {
    Some(@core.JsValue::NumV(n)) => n
    _ => 0.0
  }
}

///|
#cfg(target = "native")
pub fn AudioContext::destination(self : AudioContext) -> AudioNode {
  match wa_map(self.handle).get("destination") {
    Some(dest) => { handle: dest, }
    None => abort("WebAudio stub: context has no destination")
  }
}

///|
#cfg(target = "native")
pub fn AudioContext::listener(self : AudioContext) -> WebAudioListener {
  match wa_map(self.handle).get("listener") {
    Some(l) => { handle: l, }
    None => abort("WebAudio stub: context has no listener")
  }
}

///|
#cfg(target = "native")
pub fn AudioNode::connect(self : AudioNode, destination : AudioNode) -> Unit {
  let m = wa_map(self.handle)
  match m.get("__outs") {
    Some(@core.JsValue::ArrV(outs)) => outs.push(destination.handle)
    _ => ()
  }
}

///|
#cfg(target = "native")
pub fn AudioNode::disconnect(self : AudioNode, destination : AudioNode) -> Unit {
  let m = wa_map(self.handle)
  match m.get("__outs") {
    Some(@core.JsValue::ArrV(outs)) => {
      let mut i = 0
      while i < outs.length() {
        if outs[i].strict_equal(destination.handle) {
          ignore(outs.remove(i))
        } else {
          i += 1
        }
      }
    }
    _ => ()
  }
}

///|
#cfg(target = "native")
pub fn AudioParam::value(self : AudioParam) -> Double {
  match wa_map(self.handle).get("value") {
    Some(@core.JsValue::NumV(n)) => n
    _ => 0.0
  }
}

///|
#cfg(target = "native")
pub fn AudioParam::set_target_at_time(
  self : AudioParam,
  target : Double,
  _start_time : Double,
  _time_constant : Double,
) -> Unit {
  wa_map(self.handle)["value"] = @core.JsValue::NumV(target)
}

///|
#cfg(target = "native")
pub fn AudioParam::linear_ramp_to_value_at_time(
  self : AudioParam,
  value : Double,
  _end_time : Double,
) -> Unit {
  wa_map(self.handle)["value"] = @core.JsValue::NumV(value)
}

///|
#cfg(target = "native")
pub fn GainNode::gain(self : GainNode) -> AudioParam {
  let node = wa_map(self.handle)
  if !node.contains("gain") {
    let pm : Map[String, @core.JsValue] = Map([])
    pm["value"] = @core.JsValue::NumV(1.0)
    node["gain"] = @core.JsValue::ObjV(pm)
  }
  wa_param_of(self.handle, "gain")
}

///|
#cfg(target = "native")
pub fn WebAudioListener::has_position_x(self : WebAudioListener) -> Bool {
  wa_map(self.handle).contains("positionX")
}

///|
#cfg(target = "native")
pub fn WebAudioListener::position_x(self : WebAudioListener) -> AudioParam {
  wa_param_of(self.handle, "positionX")
}

///|
#cfg(target = "native")
pub fn WebAudioListener::position_y(self : WebAudioListener) -> AudioParam {
  wa_param_of(self.handle, "positionY")
}

///|
#cfg(target = "native")
pub fn WebAudioListener::position_z(self : WebAudioListener) -> AudioParam {
  wa_param_of(self.handle, "positionZ")
}

///|
#cfg(target = "native")
pub fn WebAudioListener::forward_x(self : WebAudioListener) -> AudioParam {
  wa_param_of(self.handle, "forwardX")
}

///|
#cfg(target = "native")
pub fn WebAudioListener::forward_y(self : WebAudioListener) -> AudioParam {
  wa_param_of(self.handle, "forwardY")
}

///|
#cfg(target = "native")
pub fn WebAudioListener::forward_z(self : WebAudioListener) -> AudioParam {
  wa_param_of(self.handle, "forwardZ")
}

///|
#cfg(target = "native")
pub fn WebAudioListener::up_x(self : WebAudioListener) -> AudioParam {
  wa_param_of(self.handle, "upX")
}

///|
#cfg(target = "native")
pub fn WebAudioListener::up_y(self : WebAudioListener) -> AudioParam {
  wa_param_of(self.handle, "upY")
}

///|
#cfg(target = "native")
pub fn WebAudioListener::up_z(self : WebAudioListener) -> AudioParam {
  wa_param_of(self.handle, "upZ")
}

///|
#cfg(target = "native")
fn wa_set_param_values(
  node : @core.JsValue,
  keys : Array[String],
  x : Double,
  y : Double,
  z : Double,
) -> Unit {
  let m = wa_map(node)
  let vals = [x, y, z]
  for i in 0..<3 {
    wa_param(m, keys[i])["value"] = @core.JsValue::NumV(vals[i])
  }
}

///|
#cfg(target = "native")
pub fn WebAudioListener::set_position(
  self : WebAudioListener,
  x : Double,
  y : Double,
  z : Double,
) -> Unit {
  wa_set_param_values(self.handle, ["positionX", "positionY", "positionZ"], x, y, z)
}

///|
#cfg(target = "native")
pub fn WebAudioListener::set_orientation(
  self : WebAudioListener,
  x : Double,
  y : Double,
  z : Double,
  up_x : Double,
  up_y : Double,
  up_z : Double,
) -> Unit {
  wa_set_param_values(self.handle, ["forwardX", "forwardY", "forwardZ"], x, y, z)
  wa_set_param_values(self.handle, ["upX", "upY", "upZ"], up_x, up_y, up_z)
}

///|
#cfg(target = "native")
pub fn PannerNode::set_panning_model(self : PannerNode, value : String) -> Unit {
  wa_map(self.handle)["panningModel"] = @core.JsValue::StrV(value)
}

///|
#cfg(target = "native")
pub fn PannerNode::ref_distance(self : PannerNode) -> Double {
  match wa_map(self.handle).get("refDistance") {
    Some(@core.JsValue::NumV(n)) => n
    _ => 1.0
  }
}

///|
#cfg(target = "native")
pub fn PannerNode::set_ref_distance(self : PannerNode, value : Double) -> Unit {
  wa_map(self.handle)["refDistance"] = @core.JsValue::NumV(value)
}

///|
#cfg(target = "native")
pub fn PannerNode::rolloff_factor(self : PannerNode) -> Double {
  match wa_map(self.handle).get("rolloffFactor") {
    Some(@core.JsValue::NumV(n)) => n
    _ => 1.0
  }
}

///|
#cfg(target = "native")
pub fn PannerNode::set_rolloff_factor(self : PannerNode, value : Double) -> Unit {
  wa_map(self.handle)["rolloffFactor"] = @core.JsValue::NumV(value)
}

///|
#cfg(target = "native")
pub fn PannerNode::distance_model(self : PannerNode) -> String {
  match wa_map(self.handle).get("distanceModel") {
    Some(@core.JsValue::StrV(s)) => s
    _ => "inverse"
  }
}

///|
#cfg(target = "native")
pub fn PannerNode::set_distance_model(self : PannerNode, value : String) -> Unit {
  wa_map(self.handle)["distanceModel"] = @core.JsValue::StrV(value)
}

///|
#cfg(target = "native")
pub fn PannerNode::max_distance(self : PannerNode) -> Double {
  match wa_map(self.handle).get("maxDistance") {
    Some(@core.JsValue::NumV(n)) => n
    _ => 10000.0
  }
}

///|
#cfg(target = "native")
pub fn PannerNode::set_max_distance(self : PannerNode, value : Double) -> Unit {
  wa_map(self.handle)["maxDistance"] = @core.JsValue::NumV(value)
}

///|
#cfg(target = "native")
pub fn PannerNode::set_cone_inner_angle(self : PannerNode, value : Double) -> Unit {
  wa_map(self.handle)["coneInnerAngle"] = @core.JsValue::NumV(value)
}

///|
#cfg(target = "native")
pub fn PannerNode::set_cone_outer_angle(self : PannerNode, value : Double) -> Unit {
  wa_map(self.handle)["coneOuterAngle"] = @core.JsValue::NumV(value)
}

///|
#cfg(target = "native")
pub fn PannerNode::set_cone_outer_gain(self : PannerNode, value : Double) -> Unit {
  wa_map(self.handle)["coneOuterGain"] = @core.JsValue::NumV(value)
}

///|
#cfg(target = "native")
pub fn PannerNode::has_position_x(self : PannerNode) -> Bool {
  wa_map(self.handle).contains("positionX")
}

///|
#cfg(target = "native")
pub fn PannerNode::position_x(self : PannerNode) -> AudioParam {
  wa_param_of(self.handle, "positionX")
}

///|
#cfg(target = "native")
pub fn PannerNode::position_y(self : PannerNode) -> AudioParam {
  wa_param_of(self.handle, "positionY")
}

///|
#cfg(target = "native")
pub fn PannerNode::position_z(self : PannerNode) -> AudioParam {
  wa_param_of(self.handle, "positionZ")
}

///|
#cfg(target = "native")
pub fn PannerNode::orientation_x(self : PannerNode) -> AudioParam {
  wa_param_of(self.handle, "orientationX")
}

///|
#cfg(target = "native")
pub fn PannerNode::orientation_y(self : PannerNode) -> AudioParam {
  wa_param_of(self.handle, "orientationY")
}

///|
#cfg(target = "native")
pub fn PannerNode::orientation_z(self : PannerNode) -> AudioParam {
  wa_param_of(self.handle, "orientationZ")
}

///|
#cfg(target = "native")
pub fn PannerNode::set_position(self : PannerNode, x : Double, y : Double, z : Double) -> Unit {
  wa_set_param_values(self.handle, ["positionX", "positionY", "positionZ"], x, y, z)
}

///|
#cfg(target = "native")
pub fn PannerNode::set_orientation(
  self : PannerNode,
  x : Double,
  y : Double,
  z : Double,
) -> Unit {
  wa_set_param_values(self.handle, ["orientationX", "orientationY", "orientationZ"], x, y, z)
}

///|
#cfg(target = "native")
fn web_audio_set_buffer(source : AudioBufferSourceNode, buffer : @core.JsValue) -> Unit {
  wa_map(source.handle)["buffer"] = buffer
}

///|
#cfg(target = "native")
pub fn AudioBufferSourceNode::set_loop(self : AudioBufferSourceNode, value : Bool) -> Unit {
  wa_map(self.handle)["loop"] = @core.JsValue::BoolV(value)
}

///|
#cfg(target = "native")
pub fn AudioBufferSourceNode::set_loop_start(self : AudioBufferSourceNode, value : Double) -> Unit {
  wa_map(self.handle)["loopStart"] = @core.JsValue::NumV(value)
}

///|
#cfg(target = "native")
pub fn AudioBufferSourceNode::set_loop_end(self : AudioBufferSourceNode, value : Double) -> Unit {
  wa_map(self.handle)["loopEnd"] = @core.JsValue::NumV(value)
}

///|
#cfg(target = "native")
pub fn AudioBufferSourceNode::set_onended(
  self : AudioBufferSourceNode,
  handler : () -> Unit,
) -> Unit {
  wa_map(self.handle)["onended"] = @core.JsValue::UnitFnV(handler)
}

///|
#cfg(target = "native")
pub fn AudioBufferSourceNode::clear_onended(self : AudioBufferSourceNode) -> Unit {
  wa_map(self.handle)["onended"] = @core.JsValue::Null
}

///|
#cfg(target = "native")
fn web_audio_start(
  source : AudioBufferSourceNode,
  when_ : Double,
  offset : Double,
  duration : @core.JsValue,
) -> Unit {
  let m = wa_map(source.handle)
  m["__started"] = @core.JsValue::BoolV(true)
  m["__when"] = @core.JsValue::NumV(when_)
  m["__offset"] = @core.JsValue::NumV(offset)
  m["__duration"] = duration
}

///|
#cfg(target = "native")
fn web_audio_stop(_source : AudioBufferSourceNode) -> Unit {
}

///|
#cfg(target = "native")
fn web_audio_stop_at(_source : AudioBufferSourceNode, _when_ : Double) -> Unit {
}

///|
#cfg(target = "native")
pub fn AudioBufferSourceNode::has_detune(self : AudioBufferSourceNode) -> Bool {
  wa_map(self.handle).contains("detune")
}

///|
#cfg(target = "native")
pub fn AudioBufferSourceNode::detune(self : AudioBufferSourceNode) -> AudioParam {
  wa_param_of(self.handle, "detune")
}

///|
#cfg(target = "native")
pub fn AudioBufferSourceNode::playback_rate(self : AudioBufferSourceNode) -> AudioParam {
  wa_param_of(self.handle, "playbackRate")
}

///|
#cfg(target = "native")
pub fn AnalyserNode::set_fft_size(self : AnalyserNode, value : Int32) -> Unit {
  let m = wa_map(self.handle)
  m["fftSize"] = @core.JsValue::NumV(value.to_double())
  m["frequencyBinCount"] = @core.JsValue::NumV((value / 2).to_double())
}

///|
#cfg(target = "native")
pub fn AnalyserNode::frequency_bin_count(self : AnalyserNode) -> Int32 {
  match wa_map(self.handle).get("frequencyBinCount") {
    Some(@core.JsValue::NumV(n)) => n.to_int()
    _ => 1024
  }
}

///|
#cfg(target = "native")
pub fn AnalyserNode::get_byte_frequency_data(self : AnalyserNode, array : @core.TypedArray) -> Unit {
  // Stub analyser: silence (zeros).
  array.fill(0.0)
}

///|
#cfg(target = "native")
pub fn AudioBuffer::duration(self : AudioBuffer) -> Double {
  match wa_map(self.handle).get("duration") {
    Some(@core.JsValue::NumV(n)) => n
    _ => 0.0
  }
}

///|
#cfg(target = "native")
fn web_audio_math_max(a : Double, b : Double) -> Double {
  @math.js_max_semantics(a, b)
}

///|
#cfg(target = "native")
fn web_audio_remainder(a : Double, b : Double) -> Double {
  a % b
}

///|
#cfg(target = "native")
pub impl @core.JsBox for AudioNode with fn js_box(self : AudioNode) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for AudioNode with fn js_unbox(v : @core.JsValue) -> AudioNode {
  { handle: v, }
}

///|
#cfg(target = "native")
pub impl @core.JsBox for GainNode with fn js_box(self : GainNode) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for GainNode with fn js_unbox(v : @core.JsValue) -> GainNode {
  { handle: v, }
}

///|
#cfg(target = "native")
pub impl @core.JsBox for PannerNode with fn js_box(self : PannerNode) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for PannerNode with fn js_unbox(v : @core.JsValue) -> PannerNode {
  { handle: v, }
}

///|
#cfg(target = "native")
pub impl @core.JsBox for AnalyserNode with fn js_box(
  self : AnalyserNode,
) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for AnalyserNode with fn js_unbox(
  v : @core.JsValue,
) -> AnalyserNode {
  { handle: v, }
}

///|
#cfg(target = "native")
pub impl @core.JsBox for AudioBufferSourceNode with fn js_box(
  self : AudioBufferSourceNode,
) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for AudioBufferSourceNode with fn js_unbox(
  v : @core.JsValue,
) -> AudioBufferSourceNode {
  { handle: v, }
}
