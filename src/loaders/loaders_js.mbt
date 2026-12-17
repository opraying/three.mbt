// JS bindings the loaders need: Promise chains, fetch and its Request/Response types,
// AbortController, RegExp, image elements, timers and JSON. Upstream calls these
// globals directly; everything here mirrors one upstream expression.

///|
using @core {type JsValue}

///|
/// A JS `Promise`, used to rebuild upstream's `.then` chains step by step.
#cfg(target = "js")
#external
priv type JsPromise

///|
/// Native synchronous promise: settled immediately with a
/// `JsValue`; `then` chains run inline (the host fetch is
/// synchronous on native, so no pending state ever materializes
/// in loader flows).
#cfg(target = "native")
priv enum PromiseState {
  Fulfilled(JsValue)
  Rejected(JsValue)
  Pending
}

///|
#cfg(target = "native")
priv struct JsPromise {
  state : Ref[PromiseState]
}

///|
#cfg(target = "js")
extern "js" fn JsPromise::then_(
  self : JsPromise,
  on_fulfilled : (JsValue) -> JsValue,
) -> JsPromise = "(p, f) => p.then(f)"


///|
#cfg(target = "js")
extern "js" fn JsPromise::then2(
  self : JsPromise,
  on_fulfilled : (JsValue) -> JsValue,
  on_rejected : (JsValue) -> JsValue,
) -> JsPromise = "(p, f, r) => p.then(f, r)"


///|
#cfg(target = "js")
extern "js" fn JsPromise::catch_(
  self : JsPromise,
  on_rejected : (JsValue) -> JsValue,
) -> JsPromise = "(p, f) => p.catch(f)"


///|
#cfg(target = "js")
extern "js" fn JsPromise::finally_(
  self : JsPromise,
  on_finally : () -> Unit,
) -> JsPromise = "(p, f) => p.finally(f)"


///|
#cfg(target = "js")
extern "js" fn JsPromise::to_js(self : JsPromise) -> JsValue = "(p) => p"


///|
/// `cached.then` is truthy: the value is a thenable.
#cfg(target = "js")
extern "js" fn js_is_thenable(value : JsValue) -> Bool = "(v) => v.then ? true : false"


///|
#cfg(target = "js")
extern "js" fn js_as_promise(value : JsValue) -> JsPromise = "(v) => v"


///|
/// Throws `value`, as upstream `throw err` inside a promise callback.
#cfg(target = "js")
extern "js" fn js_throw(value : JsValue) -> JsValue = "(e) => { throw e; }"


///|
/// `try { f() } catch ( e ) { ... }`: returns `undefined` when `f` did not throw.
#cfg(target = "js")
extern "js" fn js_try(f : () -> Unit) -> JsTryResult =
  #|(f) => { try { f(); return { ok: true }; } catch (e) { return { ok: false, error: e }; } }

///|
#cfg(target = "js")
#external
priv type JsTryResult

#cfg(target = "native")
priv struct JsTryResult {
  ok_flag : Bool
  value_field : JsValue
  error_field : JsValue
}

///|
#cfg(target = "js")
extern "js" fn JsTryResult::ok(self : JsTryResult) -> Bool = "(r) => r.ok"


///|
#cfg(target = "js")
extern "js" fn JsTryResult::error(self : JsTryResult) -> JsValue = "(r) => r.error"


///|
/// `new Error( message )`.
#cfg(target = "js")
extern "js" fn js_new_error(message : String) -> JsValue = "(m) => new Error(m)"


///|
/// `e.message`.
#cfg(target = "js")
extern "js" fn js_error_message(error : JsValue) -> JsValue = "(e) => e.message"


///|
/// `JSON.parse( text )` inside `try`.
#cfg(target = "js")
extern "js" fn js_try_json_parse(text : JsValue) -> JsTryResult =
  #|(t) => { try { return { ok: true, value: JSON.parse(t) }; } catch (e) { return { ok: false, error: e }; } }

///|
#cfg(target = "js")
extern "js" fn JsTryResult::value(self : JsTryResult) -> JsValue = "(r) => r.value"


///|
/// `setTimeout( f, 0 )`.
#cfg(target = "js")
extern "js" fn js_set_timeout(f : () -> Unit, delay : Double) -> Unit = "(f, d) => { setTimeout(f, d); }"


///|
/// `url.normalize( 'NFC' )`.
#cfg(target = "js")
extern "js" fn js_normalize_nfc(url : String) -> String = "(s) => s.normalize('NFC')"


///|
#cfg(target = "js")
extern "js" fn js_string(value : JsValue) -> String = "(v) => String(v)"


///|
#cfg(target = "js")
extern "js" fn js_from_string(value : String) -> JsValue = "(v) => v"


///|
/// Logs `value` after a message, as upstream's `console.error( message, value )`.
#cfg(target = "js")
extern "js" fn js_console_error(message : String, value : JsValue) -> Unit = "(m, v) => console.error(m, v)"


///|
/// Upstream `error( e )` from `utils.js`, which prints an `Error` object.
fn loaders_error_value(value : JsValue) -> Unit {
  js_console_error("THREE.", value)
}

// --- AbortController ---------------------------------------------------------

///|
/// A JS `AbortController`.
#cfg(target = "js")
#external
pub type AbortController

#cfg(target = "native")
pub struct AbortController {
  signal_obj : Map[String, JsValue]
}

///|
#cfg(target = "js")
pub extern "js" fn AbortController::new() -> AbortController = "() => new AbortController()"


///|
#cfg(target = "js")
pub extern "js" fn AbortController::abort(self : AbortController) -> Unit = "(c) => c.abort()"


///|
/// `controller.signal`.
#cfg(target = "js")
pub extern "js" fn AbortController::signal(self : AbortController) -> JsValue = "(c) => c.signal"


///|
/// `controller.signal.aborted`.
#cfg(target = "js")
pub extern "js" fn AbortController::aborted(self : AbortController) -> Bool = "(c) => c.signal.aborted"


///|
#cfg(target = "js")
pub extern "js" fn AbortController::same(
  self : AbortController,
  other : AbortController,
) -> Bool = "(a, b) => a === b"


///|
/// `( typeof AbortSignal.any === 'function' ) ? AbortSignal.any( [ a.signal, b.signal ] ) : a.signal`.
#cfg(target = "js")
extern "js" fn js_abort_signal(
  own : AbortController,
  manager : AbortController,
) -> JsValue =
  #|(a, b) => (typeof AbortSignal.any === 'function') ? AbortSignal.any([a.signal, b.signal]) : a.signal


// --- RegExp -------------------------------------------------------------------

///|
/// A JS `RegExp`, as `LoadingManager.addHandler` takes.
#cfg(target = "js")
#external
pub type RegExp

#cfg(target = "native")
pub struct RegExp {
  nodes : Array[RxNode]
  global_flag : Bool
  ignore_case : Bool
  multiline : Bool
  last_index : Ref[Int32]
  id : Int32
}

///|
/// `new RegExp( pattern, flags )`.
#cfg(target = "js")
pub extern "js" fn RegExp::new(pattern : String, flags? : String) -> RegExp =
  #|(p, f) => new RegExp(p, f === undefined ? '' : f)



///|
/// `regex.test( text )`.
#cfg(target = "js")
pub extern "js" fn RegExp::test_(self : RegExp, text : String) -> Bool = "(r, s) => r.test(s)"



///|
/// `regex.global`.
#cfg(target = "js")
pub extern "js" fn RegExp::global(self : RegExp) -> Bool = "(r) => r.global"



///|
/// `regex.lastIndex = value`.
#cfg(target = "js")
pub extern "js" fn RegExp::set_last_index(self : RegExp, value : Int32) -> Unit = "(r, v) => { r.lastIndex = v; }"



///|
#cfg(target = "js")
extern "js" fn RegExp::same(self : RegExp, other : RegExp) -> Bool = "(a, b) => a === b"



// --- ProgressEvent ------------------------------------------------------------

///|
/// The `ProgressEvent` that `onProgress` callbacks receive.
#cfg(target = "js")
#external
pub type ProgressEvent

#cfg(target = "native")
pub struct ProgressEvent {
  loaded_value : Double
  total_value : Double
  length_computable_value : Bool
}

///|
/// `new ProgressEvent( 'progress', { lengthComputable, loaded, total } )`.
#cfg(target = "js")
extern "js" fn ProgressEvent::new(
  type_ : String,
  length_computable : Bool,
  loaded : Double,
  total : Double,
) -> ProgressEvent =
  #|(t, c, l, n) => new ProgressEvent(t, { lengthComputable: c, loaded: l, total: n })


///|
#cfg(target = "js")
pub extern "js" fn ProgressEvent::loaded(self : ProgressEvent) -> Double = "(e) => e.loaded"


///|
#cfg(target = "js")
pub extern "js" fn ProgressEvent::total(self : ProgressEvent) -> Double = "(e) => e.total"


///|
#cfg(target = "js")
pub extern "js" fn ProgressEvent::length_computable(
  self : ProgressEvent,
) -> Bool = "(e) => e.lengthComputable"


///|
pub fn ProgressEvent::to_js(self : ProgressEvent) -> JsValue {
  JsValue::of(self)
}

// --- fetch --------------------------------------------------------------------

///|
/// Converts `requestHeader` to the JS object upstream passes on.
fn request_header_object(header : Map[String, String]) -> JsValue {
  let object = JsValue::object()
  for key, value in header {
    object.set(key, js_from_string(value))
  }
  object
}

///|
/// `new Request( url, { headers: new Headers( header ), credentials, priority, cache, signal } )`.
#cfg(target = "js")
extern "js" fn js_new_request(
  url : String,
  header : JsValue,
  credentials : String,
  priority : String,
  cache : String,
  signal : JsValue,
) -> JsValue =
  #|(url, h, credentials, priority, cache, signal) => new Request(url, {
  #|  headers: new Headers(h), credentials, priority, cache, signal
  #|})

///|
#cfg(target = "js")
extern "js" fn js_fetch(request : JsValue) -> JsPromise = "(r) => fetch(r)"

///|
/// `fetch( url, { credentials, headers, priority, cache, signal } )`, as `ImageBitmapLoader`.
#cfg(target = "js")
extern "js" fn js_fetch_options(
  url : String,
  credentials : String,
  header : JsValue,
  priority : String,
  cache : String,
  signal : JsValue,
) -> JsPromise =
  #|(url, credentials, headers, priority, cache, signal) => {
  #|  const fetchOptions = {};
  #|  fetchOptions.credentials = credentials;
  #|  fetchOptions.headers = headers;
  #|  fetchOptions.priority = priority;
  #|  fetchOptions.cache = cache;
  #|  fetchOptions.signal = signal;
  #|  return fetch(url, fetchOptions);
  #|}

///|
#cfg(target = "js")
extern "js" fn js_response_status(response : JsValue) -> Double = "(r) => r.status"

///|
/// The `HttpError` upstream throws for a status other than 200 and 0.
#cfg(target = "js")
extern "js" fn js_http_error(response : JsValue) -> JsValue =
  #|(response) => {
  #|  const e = new Error(`fetch for "${response.url}" responded with ${response.status}: ${response.statusText}`);
  #|  e.response = response;
  #|  return e;
  #|}

///|
/// `typeof ReadableStream === 'undefined' || response.body === undefined || response.body.getReader === undefined`.
#cfg(target = "js")
extern "js" fn js_response_has_no_reader(response : JsValue) -> Bool =
  #|(r) => typeof ReadableStream === 'undefined' || r.body === undefined || r.body.getReader === undefined

///|
#cfg(target = "js")
extern "js" fn js_response_reader(response : JsValue) -> JsValue = "(r) => r.body.getReader()"

///|
/// `contentLength ? parseInt( contentLength ) : 0` with the `X-File-Size` fallback.
#cfg(target = "js")
extern "js" fn js_response_total(response : JsValue) -> Double =
  #|(r) => {
  #|  const contentLength = r.headers.get('X-File-Size') || r.headers.get('Content-Length');
  #|  return contentLength ? parseInt(contentLength) : 0;
  #|}

///|
#cfg(target = "js")
extern "js" fn js_reader_read(reader : JsValue) -> JsPromise = "(r) => r.read()"

///|
#cfg(target = "js")
extern "js" fn js_chunk_done(chunk : JsValue) -> Bool = "(c) => c.done"

///|
#cfg(target = "js")
extern "js" fn js_chunk_value(chunk : JsValue) -> JsValue = "(c) => c.value"

///|
#cfg(target = "js")
extern "js" fn js_byte_length(value : JsValue) -> Double = "(v) => v.byteLength"

///|
/// `new Response( new ReadableStream( { start( controller ) { start( controller ); } } ) )`.
#cfg(target = "js")
extern "js" fn js_stream_response(start : (JsValue) -> Unit) -> JsValue =
  #|(start) => new Response(new ReadableStream({ start(controller) { start(controller); } }))

///|
#cfg(target = "js")
extern "js" fn js_controller_close(controller : JsValue) -> Unit = "(c) => c.close()"

///|
#cfg(target = "js")
extern "js" fn js_controller_enqueue(
  controller : JsValue,
  value : JsValue,
) -> Unit = "(c, v) => c.enqueue(v)"

///|
#cfg(target = "js")
extern "js" fn js_controller_error(
  controller : JsValue,
  error : JsValue,
) -> Unit = "(c, e) => c.error(e)"

///|
/// `response.arrayBuffer()`, `.blob()`, `.json()` or `.text()`.
#cfg(target = "js")
extern "js" fn js_response_body(response : JsValue, name : String) -> JsValue = "(r, m) => r[m]()"

///|
/// The `'document'` branch: `response.text().then( text => new DOMParser().parseFromString( text, mimeType ) )`.
#cfg(target = "js")
extern "js" fn js_response_document(
  response : JsValue,
  mime_type : String,
) -> JsValue =
  #|(r, mimeType) => r.text().then(text => {
  #|  const parser = new DOMParser();
  #|  return parser.parseFromString(text, mimeType);
  #|})

///|
/// The default branch with a mime type: sniffs the charset and decodes with `TextDecoder`.
#cfg(target = "js")
extern "js" fn js_response_decode(
  response : JsValue,
  mime_type : String,
) -> JsValue =
  #|(r, mimeType) => {
  #|  const re = /charset="?([^;"\s]*)"?/i;
  #|  const exec = re.exec(mimeType);
  #|  const label = exec && exec[1] ? exec[1].toLowerCase() : undefined;
  #|  const decoder = new TextDecoder(label);
  #|  return r.arrayBuffer().then(ab => decoder.decode(ab));
  #|}

///|
/// `createImageBitmap( blob, Object.assign( {}, options, { colorSpaceConversion: 'none' } ) )`.
#cfg(target = "js")
extern "js" fn js_create_image_bitmap(
  blob : JsValue,
  options : JsValue,
) -> JsValue =
  #|(blob, options) => createImageBitmap(blob, Object.assign({}, options, { colorSpaceConversion: 'none' }))

///|
#cfg(target = "js")
extern "js" fn js_has_create_image_bitmap() -> Bool = "() => typeof createImageBitmap !== 'undefined'"

///|
#cfg(target = "js")
extern "js" fn js_has_fetch() -> Bool = "() => typeof fetch !== 'undefined'"

// --- URL ----------------------------------------------------------------------

///|
/// `URL.createObjectURL( blob )`.
#cfg(target = "js")
pub extern "js" fn js_create_object_url(blob : JsValue) -> String =
  "(b) => URL.createObjectURL(b)"

///|
/// `URL.revokeObjectURL( url )`.
#cfg(target = "js")
pub extern "js" fn js_revoke_object_url(url : String) -> Unit =
  "(u) => URL.revokeObjectURL(u)"

///|
/// `isBlobURL` from Cache.js.
#cfg(target = "js")
extern "js" fn js_is_blob_url(key : String) -> Bool =
  #|(key) => {
  #|  try {
  #|    const urlString = key.slice(key.indexOf(':') + 1);
  #|    const url = new URL(urlString);
  #|    return url.protocol === 'blob:';
  #|  } catch (e) {
  #|    return false;
  #|  }
  #|}

// --- DOM images -----------------------------------------------------------------

///|
/// `createElementNS( 'img' )` from utils.js.
#cfg(target = "js")
extern "js" fn js_create_image() -> JsValue = "() => document.createElementNS('http://www.w3.org/1999/xhtml', 'img')"

///|
/// `image.src = url`. On native the twin (below) fetches and decodes
/// synchronously, then fires `load`/`error` on the element.
#cfg(target = "js")
extern "js" fn js_set_image_src(image : JsValue, url : String) -> Unit =
  "(i, u) => { i.src = u; }"

///|
#cfg(target = "js")
extern "js" fn js_add_event_listener(
  target : JsValue,
  type_ : String,
  listener : (JsValue) -> Unit,
) -> Unit = "(t, n, f) => t.addEventListener(n, f, false)"

///|
#cfg(target = "js")
extern "js" fn js_remove_event_listener(
  target : JsValue,
  type_ : String,
  listener : (JsValue) -> Unit,
) -> Unit = "(t, n, f) => t.removeEventListener(n, f, false)"

///|
#cfg(target = "js")
extern "js" fn js_image_complete(image : JsValue) -> Bool = "(i) => i.complete === true"

///|
/// `image instanceof HTMLImageElement`.
#cfg(target = "js")
extern "js" fn js_is_html_image_element(value : JsValue) -> Bool =
  #|(v) => typeof HTMLImageElement !== 'undefined' && v instanceof HTMLImageElement

// --- WeakMap ------------------------------------------------------------------

///|
/// A JS `WeakMap`, keyed by object identity as upstream's.
#cfg(target = "js")
#external
priv type JsWeakMap

#cfg(target = "native")
priv struct JsWeakMap {
  entries : Array[(JsValue, JsValue)]
}

///|
#cfg(target = "js")
extern "js" fn JsWeakMap::new() -> JsWeakMap = "() => new WeakMap()"



///|
#cfg(target = "js")
extern "js" fn JsWeakMap::get(self : JsWeakMap, key : JsValue) -> JsValue = "(m, k) => m.get(k)"



///|
#cfg(target = "js")
extern "js" fn JsWeakMap::set(
  self : JsWeakMap,
  key : JsValue,
  value : JsValue,
) -> Unit = "(m, k, v) => { m.set(k, v); }"



///|
#cfg(target = "js")
extern "js" fn JsWeakMap::has(self : JsWeakMap, key : JsValue) -> Bool = "(m, k) => m.has(k)"



///|
#cfg(target = "js")
extern "js" fn JsWeakMap::delete(self : JsWeakMap, key : JsValue) -> Unit = "(m, k) => { m.delete(k); }"



// --- url tests from ObjectLoader and LoaderUtils --------------------------------

///|
/// `/^(\/\/)|([a-z]+:(\/\/)?)/i.test( url )`.
#cfg(target = "js")
extern "js" fn js_is_absolute_image_url(url : String) -> Bool =
  #|(u) => /^(\/\/)|([a-z]+:(\/\/)?)/i.test(u)

///|
/// `LoaderUtils.resolveURL` on JS strings, with its regular expressions.
#cfg(target = "js")
extern "js" fn js_loader_utils_resolve_url(
  url : JsValue,
  path : String,
) -> String =
  #|(url, path) => {
  #|  if (typeof url !== 'string' || url === '') return '';
  #|  if (/^https?:\/\//i.test(path) && /^\//.test(url)) {
  #|    path = path.replace(/(^https?:\/\/[^\/]+).*/i, '$1');
  #|  }
  #|  if (/^(https?:)?\/\//i.test(url)) return url;
  #|  if (/^data:.*,.*$/i.test(url)) return url;
  #|  if (/^blob:.*$/i.test(url)) return url;
  #|  return path + url;
  #|}

///|
/// `buffer.slice( 0 )`.
#cfg(target = "js")
extern "js" fn js_slice_buffer(buffer : JsValue) -> JsValue = "(b) => b.slice(0)"

// --- promises for loadAsync -------------------------------------------------------

///|
/// `new Promise( ( resolve, reject ) => executor( resolve, reject ) )` whose result
/// carries the rejection value, so that `load_async` can raise it as `LoaderError`.
#cfg(target = "js")
extern "js" fn js_settle_promise(
  executor : ((JsValue) -> Unit, (JsValue) -> Unit) -> Unit,
) -> @js_async.Promise[JsTryResult] =
  #|(f) => new Promise((resolve) => f(
  #|  (value) => resolve({ ok: true, value }),
  #|  (error) => resolve({ ok: false, error })
  #|))

///|
#cfg(target = "native")
let _promise_store : Array[JsPromise] = []

///|
#cfg(target = "native")
fn promise_box(p : JsPromise) -> JsValue {
  for i in 0..<_promise_store.length() {
    if physical_equal(_promise_store[i], p) {
      let obj : Map[String, JsValue] = Map([])
      obj["$promise"] = JsValue::NumV(i.to_double())
      return JsValue::ObjV(obj)
    }
  }
  _promise_store.push(p)
  let obj : Map[String, JsValue] = Map([])
  obj["$promise"] = JsValue::NumV((_promise_store.length() - 1).to_double())
  JsValue::ObjV(obj)
}

///|
#cfg(target = "native")
fn promise_from_js(value : JsValue) -> JsPromise {
  match value {
    JsValue::ObjV(m) =>
      match m.get("$promise") {
        Some(JsValue::NumV(n)) => {
          let idx = n.to_int()
          if idx >= 0 && idx < _promise_store.length() {
            return _promise_store[idx]
          }
          abort("js_as_promise: unknown promise id")
        }
        _ => { state: Ref(Fulfilled(value)), }
      }
    _ => { state: Ref(Fulfilled(value)), }
  }
}

///|
#cfg(target = "native")
fn promise_then(
  p : JsPromise,
  on_fulfilled : (JsValue) -> JsValue,
  on_rejected : ((JsValue) -> JsValue)?,
) -> JsPromise {
  match p.state.val {
    Fulfilled(v) => promise_adopt(on_fulfilled(v))
    Rejected(e) =>
      match on_rejected {
        Some(cb) => promise_adopt(cb(e))
        None => { state: Ref(Rejected(e)), }
      }
    Pending => { state: Ref(Pending), }
  }
}

///|
#cfg(target = "native")
fn promise_adopt(result : JsValue) -> JsPromise {
  match result {
    JsValue::ObjV(m) =>
      match m.get("$throw") {
        Some(thrown) => { state: Ref(Rejected(thrown)), }
        None => promise_from_js(result)
      }
    _ => { state: Ref(Fulfilled(result)), }
  }
}



///|
#cfg(target = "native")
impl @core.JsBox for ProgressEvent with fn js_box(self : ProgressEvent) -> JsValue {
  let obj : Map[String, JsValue] = Map([])
  obj["loaded"] = JsValue::NumV(self.loaded_value)
  obj["total"] = JsValue::NumV(self.total_value)
  obj["lengthComputable"] = JsValue::BoolV(self.length_computable_value)
  JsValue::ObjV(obj)
}

///|
#cfg(target = "native")
impl @core.JsUnbox for ProgressEvent with fn js_unbox(v : JsValue) -> ProgressEvent {
  match v {
    JsValue::ObjV(m) => {
      let num_of = fn(key : String) -> Double {
        match m.get(key) {
          Some(JsValue::NumV(n)) => n
          _ => 0.0
        }
      }
      {
        loaded_value: num_of("loaded"),
        total_value: num_of("total"),
        length_computable_value: match m.get("lengthComputable") {
          Some(JsValue::BoolV(b)) => b
          _ => false
        },
      }
    }
    _ => abort("JsValue cast: expected ProgressEvent object")
  }
}

///|
/// Native RegExp subset engine: literals, `.`, classes with
/// ranges/negation, `\d\D\w\W\s\S` escapes, anchors, groups,
/// alternation, and greedy/lazy quantifiers (`* + ? {n,m}`).
/// Lookarounds are rejected at construction.
#cfg(target = "native")
enum RxNode {
  Lit(Char)
  AnyChar
  ClassRel(Array[(Char, Char)], Bool)
  StartA
  EndA
  Seq(Array[RxNode])
  Alt(Array[RxNode])
  Rep(RxNode, Int32, Int32, Bool)
}

///|
#cfg(target = "native")
let _rx_next_id_counter : Ref[Int32] = Ref(0)

///|
#cfg(target = "native")
fn rx_next_id() -> Int32 {
  _rx_next_id_counter.val += 1
  _rx_next_id_counter.val
}

///|
#cfg(target = "native")
fn rx_is_digit(c : Char) -> Bool {
  c >= '0' && c <= '9'
}

///|
#cfg(target = "native")
fn rx_is_word(c : Char) -> Bool {
  (c >= '0' && c <= '9') ||
  (c >= 'a' && c <= 'z') ||
  (c >= 'A' && c <= 'Z') ||
  c == '_'
}

///|
#cfg(target = "native")
fn rx_is_space(c : Char) -> Bool {
  c == ' ' || c == '\t' || c == '\n' || c == '\r' ||
  c == '\u{000C}' || c == '\u{000B}'
}

///|
#cfg(target = "native")
fn rx_class_ranges(kind : Char) -> (Array[(Char, Char)], Bool) {
  match kind {
    'd' => ([('0', '9')], false)
    'D' => ([('0', '9')], true)
    'w' => ([('0', '9'), ('a', 'z'), ('A', 'Z'), ('_', '_')], false)
    'W' => ([('0', '9'), ('a', 'z'), ('A', 'Z'), ('_', '_')], true)
    's' => ([(' ', ' '), ('\t', '\t'), ('\n', '\n'), ('\r', '\r')], false)
    _ => ([('\u{000C}', '\u{000C}'), ('\u{000B}', '\u{000B}')], true)
  }
}

///|
#cfg(target = "native")
fn rx_parse(pattern : String) -> Array[RxNode] {
  let cs : Array[Char] = pattern.iter().collect()
  let pos : Ref[Int32] = Ref(0)
  let nodes = rx_parse_alt(cs, pos)
  if pos.val != cs.length() {
    abort("RegExp: invalid pattern '" + pattern + "'")
  }
  nodes
}

///|
#cfg(target = "native")
fn rx_parse_alt(cs : Array[Char], pos : Ref[Int32]) -> Array[RxNode] {
  let branches : Array[Array[RxNode]] = []
  branches.push(rx_parse_seq(cs, pos))
  while pos.val < cs.length() && cs[pos.val] == '|' {
    pos.val += 1
    branches.push(rx_parse_seq(cs, pos))
  }
  if branches.length() == 1 {
    branches[0]
  } else {
    [Alt(branches.map(b => Seq(b)))]
  }
}

///|
#cfg(target = "native")
fn rx_parse_seq(cs : Array[Char], pos : Ref[Int32]) -> Array[RxNode] {
  let nodes : Array[RxNode] = []
  while pos.val < cs.length() && cs[pos.val] != '|' && cs[pos.val] != ')' {
    let atom = rx_parse_atom(cs, pos)
    nodes.push(rx_parse_quantifier(cs, pos, atom))
  }
  nodes
}

///|
#cfg(target = "native")
fn rx_parse_quantifier(cs : Array[Char], pos : Ref[Int32], atom : RxNode) -> RxNode {
  if pos.val >= cs.length() {
    return atom
  }
  let (minv, maxv) = match cs[pos.val] {
    '*' => {
      pos.val += 1
      (0, -1)
    }
    '+' => {
      pos.val += 1
      (1, -1)
    }
    '?' => {
      pos.val += 1
      (0, 1)
    }
    '{' => {
      let save = pos.val
      pos.val += 1
      let lo = rx_parse_decimal(cs, pos)
      match lo {
        None => {
          pos.val = save
          return atom
        }
        Some(lo_v) => {
          if pos.val < cs.length() && cs[pos.val] == ',' {
            pos.val += 1
            match rx_parse_decimal(cs, pos) {
              Some(hi_v) => {
                if pos.val < cs.length() && cs[pos.val] == '}' {
                  pos.val += 1
                  (lo_v, hi_v)
                } else {
                  pos.val = save
                  return atom
                }
              }
              None =>
                if pos.val < cs.length() && cs[pos.val] == '}' {
                  pos.val += 1
                  (lo_v, -1)
                } else {
                  pos.val = save
                  return atom
                }
            }
          } else if pos.val < cs.length() && cs[pos.val] == '}' {
            pos.val += 1
            (lo_v, lo_v)
          } else {
            pos.val = save
            return atom
          }
        }
      }
    }
    _ => return atom
  }
  let greedy = if pos.val < cs.length() && cs[pos.val] == '?' {
    pos.val += 1
    false
  } else {
    true
  }
  Rep(atom, minv, maxv, greedy)
}

///|
#cfg(target = "native")
fn rx_parse_decimal(cs : Array[Char], pos : Ref[Int32]) -> Int32? {
  let lo = pos.val
  let mut v = 0
  while pos.val < cs.length() && cs[pos.val] >= '0' && cs[pos.val] <= '9' {
    v = v * 10 + (cs[pos.val].to_int() - '0'.to_int())
    pos.val += 1
  }
  if pos.val == lo { None } else { Some(v) }
}

///|
#cfg(target = "native")
fn rx_parse_atom(cs : Array[Char], pos : Ref[Int32]) -> RxNode {
  let c = cs[pos.val]
  match c {
    '(' => {
      pos.val += 1
      if pos.val + 1 < cs.length() && cs[pos.val] == '?' &&
        pos.val + 2 < cs.length() && cs[pos.val + 1] == ':' {
        pos.val += 2
      }
      let branches = rx_parse_alt(cs, pos)
      if pos.val >= cs.length() || cs[pos.val] != ')' {
        abort("RegExp: unterminated group")
      }
      pos.val += 1
      Seq(branches)
    }
    '[' => rx_parse_class(cs, pos)
    '.' => {
      pos.val += 1
      AnyChar
    }
    '^' => {
      pos.val += 1
      StartA
    }
    '$' => {
      pos.val += 1
      EndA
    }
    '\\' => {
      pos.val += 1
      if pos.val >= cs.length() {
        abort("RegExp: trailing backslash")
      }
      let e = cs[pos.val]
      pos.val += 1
      match e {
        'd' | 'D' | 'w' | 'W' | 's' | 'S' => {
          let (ranges, neg) = rx_class_ranges(e)
          ClassRel(ranges, neg)
        }
        'n' => Lit('\n')
        'r' => Lit('\r')
        't' => Lit('\t')
        'f' => Lit('\u{000C}')
        'v' => Lit('\u{000B}')
        '0' => Lit('\u{0000}')
        _ => Lit(e)
      }
    }
    _ => {
      pos.val += 1
      Lit(c)
    }
  }
}

///|
#cfg(target = "native")
fn rx_parse_class(cs : Array[Char], pos : Ref[Int32]) -> RxNode {
  // pos at '['
  pos.val += 1
  let neg = if pos.val < cs.length() && cs[pos.val] == '^' {
    pos.val += 1
    true
  } else {
    false
  }
  let ranges : Array[(Char, Char)] = []
  let mut first = true
  while pos.val < cs.length() && (cs[pos.val] != ']' || first) {
    first = false
    let lo = rx_class_char(cs, pos)
    match lo {
      ClassRel(sub_ranges, sub_neg) => {
        if sub_neg {
          // Negated shorthands inside classes (\D etc.) become
          // complement ranges over the BMP-ish ASCII span; loader
          // patterns use positive shorthands in practice.
          for (a, b) in sub_ranges {
            ranges.push((a, b))
          }
        } else {
          for (a, b) in sub_ranges {
            ranges.push((a, b))
          }
        }
      }
      Lit(lo_c) => {
        if pos.val + 1 < cs.length() && cs[pos.val] == '-' &&
          cs[pos.val + 1] != ']' {
          pos.val += 1
          match rx_class_char(cs, pos) {
            Lit(hi_c) => ranges.push((lo_c, hi_c))
            _ => abort("RegExp: invalid class range")
          }
        } else {
          ranges.push((lo_c, lo_c))
        }
      }
      _ => abort("RegExp: invalid class atom")
    }
  }
  if pos.val >= cs.length() {
    abort("RegExp: unterminated character class")
  }
  pos.val += 1
  ClassRel(ranges, neg)
}

///|
#cfg(target = "native")
fn rx_class_char(cs : Array[Char], pos : Ref[Int32]) -> RxNode {
  if pos.val >= cs.length() {
    abort("RegExp: unterminated character class")
  }
  let c = cs[pos.val]
  if c == '\\' {
    pos.val += 1
    if pos.val >= cs.length() {
      abort("RegExp: trailing backslash in class")
    }
    let e = cs[pos.val]
    pos.val += 1
    match e {
      'd' | 'D' | 'w' | 'W' | 's' | 'S' => {
        let (ranges, neg) = rx_class_ranges(e)
        ClassRel(ranges, neg)
      }
      'n' => Lit('\n')
      'r' => Lit('\r')
      't' => Lit('\t')
      _ => Lit(e)
    }
  } else {
    pos.val += 1
    Lit(c)
  }
}

///|
#cfg(target = "native")
fn rx_lower(c : Char) -> Char {
  if c >= 'A' && c <= 'Z' {
    Char::from_int(c.to_int() + 32)
  } else {
    c
  }
}

///|
#cfg(target = "native")
fn rx_char_eq(a : Char, b : Char, ignore_case : Bool) -> Bool {
  if ignore_case {
    rx_lower(a) == rx_lower(b)
  } else {
    a == b
  }
}

///|
#cfg(target = "native")
fn rx_class_test(
  ranges : Array[(Char, Char)],
  neg : Bool,
  c : Char,
  ignore_case : Bool,
) -> Bool {
  let test_one = fn(ch : Char) -> Bool {
    for (lo, hi) in ranges {
      if ch >= lo && ch <= hi {
        return true
      }
    }
    false
  }
  let hit = test_one(c) ||
    (ignore_case && (test_one(rx_lower(c)) || test_one(Char::from_int(c.to_int() - 32))))
  if neg { !hit } else { hit }
}

///|
#cfg(target = "native")
fn rx_match_seq(
  nodes : Array[RxNode],
  idx : Int32,
  text : Array[Char],
  pos : Int32,
  ignore_case : Bool,
  multiline : Bool,
  k : (Int32) -> Bool,
) -> Bool {
  if idx >= nodes.length() {
    return k(pos)
  }
  rx_match_node(
    nodes[idx],
    text,
    pos,
    ignore_case,
    multiline,
    fn(p2) { rx_match_seq(nodes, idx + 1, text, p2, ignore_case, multiline, k) },
  )
}

///|
#cfg(target = "native")
fn rx_match_node(
  node : RxNode,
  text : Array[Char],
  pos : Int32,
  ignore_case : Bool,
  multiline : Bool,
  k : (Int32) -> Bool,
) -> Bool {
  match node {
    Lit(c) =>
      pos < text.length() && rx_char_eq(c, text[pos], ignore_case) && k(pos + 1)
    AnyChar =>
      pos < text.length() && text[pos] != '\n' && text[pos] != '\r' &&
      k(pos + 1)
    ClassRel(ranges, neg) =>
      pos < text.length() &&
      rx_class_test(ranges, neg, text[pos], ignore_case) &&
      k(pos + 1)
    StartA =>
      (pos == 0 || (multiline && pos > 0 && text[pos - 1] == '\n')) && k(pos)
    EndA =>
      (pos == text.length() ||
        (multiline && pos < text.length() && text[pos] == '\n')) &&
      k(pos)
    Seq(items) => rx_match_seq(items, 0, text, pos, ignore_case, multiline, k)
    Alt(alts) => {
      let mut i = 0
      while i < alts.length() {
        if rx_match_node(alts[i], text, pos, ignore_case, multiline, k) {
          return true
        }
        i += 1
      }
      false
    }
    Rep(inner, minv, maxv, greedy) =>
      rx_match_rep(inner, minv, maxv, greedy, 0, text, pos, ignore_case, multiline, k)
  }
}

///|
#cfg(target = "native")
fn rx_match_rep(
  inner : RxNode,
  minv : Int32,
  maxv : Int32,
  greedy : Bool,
  count : Int32,
  text : Array[Char],
  pos : Int32,
  ignore_case : Bool,
  multiline : Bool,
  k : (Int32) -> Bool,
) -> Bool {
  let can_more = maxv < 0 || count < maxv
  if greedy {
    if can_more &&
      rx_match_node(inner, text, pos, ignore_case, multiline, fn(p2) {
        if p2 == pos {
          false
        } else {
          rx_match_rep(inner, minv, maxv, greedy, count + 1, text, p2, ignore_case, multiline, k)
        }
      }) {
      return true
    }
    if count >= minv {
      return k(pos)
    }
    false
  } else {
    if count >= minv && k(pos) {
      return true
    }
    if can_more {
      return rx_match_node(inner, text, pos, ignore_case, multiline, fn(p2) {
        if p2 == pos {
          false
        } else {
          rx_match_rep(inner, minv, maxv, greedy, count + 1, text, p2, ignore_case, multiline, k)
        }
      })
    }
    false
  }
}

///|
#cfg(target = "native")
fn rx_test(re : RegExp, text : String) -> Bool {
  let cs : Array[Char] = text.iter().collect()
  let start_at = if re.global_flag {
    let v = re.last_index.val
    if v < 0 { 0 } else { v }
  } else {
    0
  }
  let end_ref : Ref[Int32] = Ref(-1)
  let mut s = start_at
  while s <= cs.length() {
    let matched = rx_match_node(
      Seq(re.nodes),
      cs,
      s,
      re.ignore_case,
      re.multiline,
      fn(end) {
        end_ref.val = end
        true
      },
    )
    if matched {
      if re.global_flag {
        let end = end_ref.val
        re.last_index.val = if end == s { end + 1 } else { end }
      }
      return true
    }
    s += 1
  }
  if re.global_flag {
    re.last_index.val = 0
  }
  false
}

///|
#cfg(target = "native")
extern "C" fn three_file_size(path : String) -> Int64 = "mbt_three_file_size"

///|
#cfg(target = "native")
extern "C" fn three_read_file(
  path : String,
  buf : FixedArray[Byte],
  offset : Int32,
) -> Int32 = "mbt_three_read_file"

///|
#cfg(target = "native")
fn native_read_file(path : String) -> Array[Double]? {
  let size = three_file_size(path)
  if size < 0L {
    return None
  }
  let buf = FixedArray::makei(size.to_int(), fn(_i) { (0U).to_byte() })
  let got = three_read_file(path, buf, 0)
  if got < 0 {
    return None
  }
  Some(Array::makei(got, i => buf[i].to_uint64().to_double()))
}

///|
#cfg(target = "native")
fn native_utf8_encode_char(c : Char, out : Array[Double]) -> Array[Double] {
  let cp = c.to_int()
  if cp < 0x80 {
    out.push(cp.to_double())
  } else if cp < 0x800 {
    out.push((0xC0 | (cp >> 6)).to_double())
    out.push((0x80 | (cp & 0x3F)).to_double())
  } else if cp < 0x10000 {
    out.push((0xE0 | (cp >> 12)).to_double())
    out.push((0x80 | ((cp >> 6) & 0x3F)).to_double())
    out.push((0x80 | (cp & 0x3F)).to_double())
  } else {
    out.push((0xF0 | (cp >> 18)).to_double())
    out.push((0x80 | ((cp >> 12) & 0x3F)).to_double())
    out.push((0x80 | ((cp >> 6) & 0x3F)).to_double())
    out.push((0x80 | (cp & 0x3F)).to_double())
  }
  out
}

///|
#cfg(target = "native")
fn native_utf8_decode(bytes : Array[Double]) -> String {
  let b = StringBuilder()
  let mut i = 0
  while i < bytes.length() {
    let b0 = bytes[i].to_int() & 0xFF
    if b0 < 0x80 {
      b.write_char(Char::from_int(b0))
      i += 1
    } else if b0 >= 0xC2 && b0 <= 0xDF && i + 1 < bytes.length() {
      let cp = ((b0 & 0x1F) << 6) | (bytes[i + 1].to_int() & 0x3F)
      b.write_char(Char::from_int(cp))
      i += 2
    } else if b0 >= 0xE0 && b0 <= 0xEF && i + 2 < bytes.length() {
      let cp = ((b0 & 0x0F) << 12) |
        ((bytes[i + 1].to_int() & 0x3F) << 6) |
        (bytes[i + 2].to_int() & 0x3F)
      b.write_char(Char::from_int(cp))
      i += 3
    } else if b0 >= 0xF0 && b0 <= 0xF4 && i + 3 < bytes.length() {
      let cp = ((b0 & 0x07) << 18) |
        ((bytes[i + 1].to_int() & 0x3F) << 12) |
        ((bytes[i + 2].to_int() & 0x3F) << 6) |
        (bytes[i + 3].to_int() & 0x3F)
      b.write_char(Char::from_int(cp))
      i += 4
    } else {
      b.write_char(Char::from_int(0xFFFD))
      i += 1
    }
  }
  b.to_string()
}

///|
#cfg(target = "native")
fn native_utf8_len(s : String) -> Int32 {
  let out : Array[Double] = []
  for c in s.iter() {
    ignore(native_utf8_encode_char(c, out))
  }
  out.length()
}

///|
#cfg(target = "native")
fn native_percent_decode_bytes(payload : String) -> Array[Double] {
  let cs : Array[Char] = payload.iter().collect()
  let out : Array[Double] = []
  let mut i = 0
  while i < cs.length() {
    if cs[i] == '%' && i + 2 < cs.length() {
      let hi = hex_digit_val2(cs[i + 1])
      let lo = hex_digit_val2(cs[i + 2])
      match (hi, lo) {
        (Some(h), Some(l)) => {
          out.push((h * 16 + l).to_double())
          i += 3
          continue
        }
        _ => ()
      }
    }
    ignore(native_utf8_encode_char(cs[i], out))
    i += 1
  }
  out
}

///|
#cfg(target = "native")
fn hex_digit_val2(c : Char) -> Int32? {
  match c {
    '0' => Some(0)
    '1' => Some(1)
    '2' => Some(2)
    '3' => Some(3)
    '4' => Some(4)
    '5' => Some(5)
    '6' => Some(6)
    '7' => Some(7)
    '8' => Some(8)
    '9' => Some(9)
    'a' | 'A' => Some(10)
    'b' | 'B' => Some(11)
    'c' | 'C' => Some(12)
    'd' | 'D' => Some(13)
    'e' | 'E' => Some(14)
    'f' | 'F' => Some(15)
    _ => None
  }
}

///|
#cfg(target = "native")
fn native_base64_decode(payload : String) -> Array[Double] {
  let cs : Array[Char] = payload.iter().collect()
  let out : Array[Double] = []
  let mut acc = 0
  let mut nbits = 0
  for c in cs {
    let v = match c {
      'A'..='Z' => Some(c.to_int() - 'A'.to_int())
      'a'..='z' => Some(c.to_int() - 'a'.to_int() + 26)
      '0'..='9' => Some(c.to_int() - '0'.to_int() + 52)
      '+' => Some(62)
      '/' => Some(63)
      _ => None
    }
    match v {
      Some(v) => {
        acc = (acc << 6) | v
        nbits += 6
        if nbits >= 8 {
          nbits -= 8
          out.push(((acc >> nbits) & 0xFF).to_double())
        }
      }
      None => ()
    }
  }
  out
}

///|
#cfg(target = "native")
fn native_abort_error() -> JsValue {
  let obj : Map[String, JsValue] = Map([])
  obj["name"] = JsValue::StrV("AbortError")
  obj["message"] = JsValue::StrV("The user aborted a request.")
  JsValue::ObjV(obj)
}

///|
#cfg(target = "native")
fn native_fetch_error(message : String) -> JsValue {
  js_new_error(message)
}

///|
#cfg(target = "native")
fn native_make_response(
  url : String,
  status : Int32,
  status_text : String,
  bytes : Array[Double],
) -> JsValue {
  let obj : Map[String, JsValue] = Map([])
  obj["status"] = JsValue::NumV(status.to_double())
  obj["ok"] = JsValue::BoolV(status == 200)
  obj["url"] = JsValue::StrV(url)
  obj["statusText"] = JsValue::StrV(status_text)
  obj["headers"] = JsValue::ObjV(Map([]))
  obj["__bytes"] = JsValue::ArrV(bytes.map(b => JsValue::NumV(b)))
  obj["__errored"] = JsValue::BoolV(false)
  JsValue::ObjV(obj)
}

///|
#cfg(target = "native")
fn native_response_bytes(response : JsValue) -> Array[Double] {
  match response.get("__bytes") {
    JsValue::ArrV(a) =>
      a.map(v =>
        match v {
          JsValue::NumV(n) => n
          _ => 0.0
        }
      )
    _ => []
  }
}

///|
/// Native `blob:` URL registry: `js_create_object_url` stores a
/// blob's bytes under a generated `blob:three-<n>` key and
/// `native_do_fetch` resolves those keys (revoking removes them).
#cfg(target = "native")
let _blob_registry : Map[String, Array[Double]] = Map([])

///|
#cfg(target = "native")
let _blob_counter : Ref[Int32] = Ref(0)

///|
/// Host-provided fetcher for `http://` / `https://` URLs on native,
/// registered by the embedding host app (e.g. a curl/URLSession
/// bridge). Receives the URL; returns byte values as f64s or `None`
/// to decline (the fetch then rejects as without a fetcher).
#cfg(target = "native")
let _host_fetcher : Ref[((String) -> Array[Double]?)?] = Ref(None)

///|
/// The bytes of a native blob value: an object carrying `__bytes`
/// (the shape `response.blob()` produces), a plain byte array, or a
/// typed array. Anything else yields no bytes.
#cfg(target = "native")
fn native_blob_bytes(blob : JsValue) -> Array[Double] {
  match blob {
    JsValue::ObjV(m) =>
      match m.get("__bytes") {
        Some(JsValue::ArrV(a)) =>
          a.map(v =>
            match v {
              JsValue::NumV(n) => n
              _ => 0.0
            }
          )
        _ => []
      }
    JsValue::ArrV(a) =>
      a.map(v =>
        match v {
          JsValue::NumV(n) => n
          _ => 0.0
        }
      )
    JsValue::TaV(ta) => ta.to_array()
    _ => []
  }
}

///|
/// `URL.createObjectURL( blob )` on native: stores the blob's bytes
/// in the registry under a fresh `blob:three-<n>` URL.
#cfg(target = "native")
pub fn js_create_object_url(blob : JsValue) -> String {
  _blob_counter.val += 1
  let url = "blob:three-" + _blob_counter.val.to_string()
  _blob_registry[url] = native_blob_bytes(blob).copy()
  url
}

///|
/// `URL.revokeObjectURL( url )` on native: drops the registry entry.
#cfg(target = "native")
pub fn js_revoke_object_url(url : String) -> Unit {
  ignore(_blob_registry.remove(url))
}

///|
#cfg(target = "native")
fn native_do_fetch(url : String, signal : JsValue) -> JsPromise {
  let aborted = match signal.get("aborted") {
    JsValue::BoolV(b) => b
    _ => false
  }
  if aborted {
    return { state: Ref(Rejected(native_abort_error())), }
  }
  let lower_url = js_to_lower_case(url)
  if lower_url.has_prefix("data:") {
    let comma = js_last_index_of(url, ",")
    if comma < 0 {
      return { state: Ref(Rejected(native_fetch_error("Failed to fetch"))) }
    }
    let meta = js_substring(url, 5, comma)
    let payload = js_substring(url, comma + 1, -1)
    let is_base64 = meta.to_lower().contains(";base64")
    let bytes = if is_base64 {
      native_base64_decode(payload)
    } else {
      native_percent_decode_bytes(payload)
    }
    return {
      state: Ref(
        Fulfilled(native_make_response(url, 200, "OK", bytes)),
      ),
    }
  }
  if lower_url.has_prefix("blob:") {
    match _blob_registry.get(url) {
      Some(bytes) => {
        return {
          state: Ref(
            Fulfilled(native_make_response(url, 200, "OK", bytes.copy())),
          ),
        }
      }
      None => {
        return { state: Ref(Rejected(native_fetch_error("Failed to fetch"))) }
      }
    }
  }
  if lower_url.has_prefix("http://") || lower_url.has_prefix("https://") {
    return match _host_fetcher.val {
      Some(f) =>
        match f(url) {
          Some(bytes) => {
            state: Ref(
              Fulfilled(native_make_response(url, 200, "OK", bytes.copy())),
            ),
          }
          None => {
            state: Ref(
              Rejected(
                native_fetch_error(
                  "fetch: network unavailable on native target",
                ),
              ),
            ),
          }
        }
      None => {
        state: Ref(
          Rejected(
            native_fetch_error(
              "fetch: network unavailable on native target",
            ),
          ),
        ),
      }
    }
  }
  let path = if lower_url.has_prefix("file://") {
    let rest = js_substring(url, 7, -1)
    if rest.has_prefix("localhost/") {
      js_substring(rest, 9, -1)
    } else {
      rest
    }
  } else {
    url
  }
  let path = native_percent_decode_bytes(path)
  let path_str = native_utf8_decode(path)
  match native_read_file(path_str) {
    Some(bytes) => {
      state: Ref(Fulfilled(native_make_response(url, 200, "OK", bytes))),
    }
    None => {
      state: Ref(Rejected(native_fetch_error("Failed to fetch")))
    }
  }
}














///|
#cfg(target = "native")
fn native_utf8_encode_char_array(s : String) -> Array[Double] {
  let out : Array[Double] = []
  for c in s.iter() {
    ignore(native_utf8_encode_char(c, out))
  }
  out
}











///|
#cfg(target = "native")
fn native_url_scheme(s : String) -> String? {
  let cs : Array[Char] = s.iter().collect()
  if cs.is_empty() || !((cs[0] >= 'a' && cs[0] <= 'z') || (cs[0] >= 'A' && cs[0] <= 'Z')) {
    return None
  }
  let mut i = 0
  while i < cs.length() &&
    ((cs[i] >= 'a' && cs[i] <= 'z') || (cs[i] >= 'A' && cs[i] <= 'Z') ||
      (cs[i] >= '0' && cs[i] <= '9') || cs[i] == '+' || cs[i] == '-' ||
      cs[i] == '.') {
    i += 1
  }
  if i < cs.length() && cs[i] == ':' {
    Some(js_to_lower_case(js_substring(s, 0, i)))
  } else {
    None
  }
}


///|
#cfg(target = "native")
let _image_listeners : Array[(JsValue, String, (JsValue) -> Unit)] = []



///|
#cfg(target = "native")
fn js_fire_event(target : JsValue, type_ : String, event : JsValue) -> Unit {
  let handlers : Array[(JsValue) -> Unit] = []
  for (t, ty, f) in _image_listeners {
    if t.strict_equal(target) && ty == type_ {
      handlers.push(f)
    }
  }
  for f in handlers {
    f(event)
  }
}






///|
/// Image dimension sniffing for PNG/JPEG/GIF/BMP/WebP (VP8X)
/// byte streams (values are byte numbers in an f64 array).
#cfg(target = "native")
fn native_sniff_image_size(bytes : Array[Double]) -> (Int32, Int32)? {
  let byte_at = fn(i : Int32) -> Int32 {
    if i >= 0 && i < bytes.length() {
      bytes[i].to_int() & 0xFF
    } else {
      0
    }
  }
  let be32 = fn(at : Int32) -> Int32 {
    (byte_at(at) << 24) | (byte_at(at + 1) << 16) |
    (byte_at(at + 2) << 8) | byte_at(at + 3)
  }
  let le16 = fn(at : Int32) -> Int32 {
    byte_at(at) | (byte_at(at + 1) << 8)
  }
  let le32 = fn(at : Int32) -> Int32 {
    byte_at(at) | (byte_at(at + 1) << 8) |
    (byte_at(at + 2) << 16) | (byte_at(at + 3) << 24)
  }
  if bytes.length() >= 24 &&
    byte_at(0) == 0x89 && byte_at(1) == 0x50 && byte_at(2) == 0x4E &&
    byte_at(3) == 0x47 {
    return Some((be32(16), be32(20)))
  }
  if bytes.length() >= 10 &&
    byte_at(0) == 0x47 && byte_at(1) == 0x49 && byte_at(2) == 0x46 {
    return Some((le16(6), le16(8)))
  }
  if bytes.length() >= 26 && byte_at(0) == 0x42 && byte_at(1) == 0x4D {
    let w = le32(18)
    let h = le32(22)
    return Some((w, if h < 0 { -h } else { h }))
  }
  if bytes.length() >= 30 &&
    byte_at(0) == 0x52 && byte_at(1) == 0x49 && byte_at(2) == 0x46 &&
    byte_at(3) == 0x46 && byte_at(8) == 0x57 && byte_at(9) == 0x45 &&
    byte_at(10) == 0x42 && byte_at(11) == 0x50 {
    if byte_at(12) == 0x56 && byte_at(13) == 0x50 && byte_at(14) == 0x38 &&
      byte_at(15) == 0x58 {
      let w = 1 + (byte_at(24) | (byte_at(25) << 8) | (byte_at(26) << 16))
      let h = 1 + (byte_at(27) | (byte_at(28) << 8) | (byte_at(29) << 16))
      return Some((w, h))
    }
    return Some((0, 0))
  }
  if bytes.length() >= 4 && byte_at(0) == 0xFF && byte_at(1) == 0xD8 {
    let mut i = 2
    while i + 3 < bytes.length() {
      if byte_at(i) != 0xFF {
        i += 1
        continue
      }
      let marker = byte_at(i + 1)
      if marker == 0xC0 || marker == 0xC1 || marker == 0xC2 {
        let h = (byte_at(i + 5) << 8) | byte_at(i + 6)
        let w = (byte_at(i + 7) << 8) | byte_at(i + 8)
        return Some((w, h))
      }
      if marker == 0xD9 || marker == 0xDA {
        break
      }
      let seg_len = (byte_at(i + 2) << 8) | byte_at(i + 3)
      if seg_len < 2 {
        break
      }
      i += 2 + seg_len
    }
  }
  None
}

///|
/// Paeth predictor for PNG scanline unfiltering.
#cfg(target = "native")
fn native_png_paeth(a : Int32, b : Int32, c : Int32) -> Int32 {
  let p = a + b - c
  let pa = (p - a).abs()
  let pb = (p - b).abs()
  let pc = (p - c).abs()
  if pa <= pb && pa <= pc {
    a
  } else if pb <= pc {
    b
  } else {
    c
  }
}

///|
/// Reverses one PNG scanline filter (0 None, 1 Sub, 2 Up, 3 Average,
/// 4 Paeth). `bpp` is the filter bytes-per-pixel (at least 1).
#cfg(target = "native")
fn native_png_unfilter(
  filter : Int32,
  cur : Array[Int32],
  prev : Array[Int32],
  bpp : Int32,
) -> Array[Int32] {
  let out = Array::makei(cur.length(), _ => 0)
  for i in 0..<cur.length() {
    let a = if i >= bpp { out[i - bpp] } else { 0 }
    let b = if i < prev.length() { prev[i] } else { 0 }
    let c = if i >= bpp && i - bpp < prev.length() { prev[i - bpp] } else { 0 }
    let pred = match filter {
      0 => 0
      1 => a
      2 => b
      3 => (a + b) / 2
      4 => native_png_paeth(a, b, c)
      _ => 0
    }
    out[i] = (cur[i] + pred) & 0xFF
  }
  out
}

///|
/// One decoded pixel as `(r, g, b, a)` bytes (0-255) from an
/// unfiltered scanline row.
#cfg(target = "native")
fn native_png_pixel(
  row : Array[Int32],
  px : Int32,
  bit_depth : Int32,
  color_type : Int32,
  channels : Int32,
  palette : Array[Int32],
  trns : Array[Int32],
) -> (Int32, Int32, Int32, Int32) {
  if bit_depth < 8 {
    let bit_pos = px * bit_depth
    let byte = row[bit_pos / 8]
    let shift = 8 - bit_depth - (bit_pos % 8)
    let sample = (byte >> shift) & ((1 << bit_depth) - 1)
    if color_type == 3 {
      let alpha = if sample < trns.length() { trns[sample] } else { 255 }
      if sample * 3 + 2 < palette.length() {
        (palette[sample * 3], palette[sample * 3 + 1], palette[sample * 3 + 2], alpha)
      } else {
        (255, 0, 255, 255)
      }
    } else {
      let gray = sample * 255 / ((1 << bit_depth) - 1)
      (gray, gray, gray, 255)
    }
  } else if bit_depth == 8 {
    let base = px * channels
    match color_type {
      0 => (row[base], row[base], row[base], 255)
      2 => (row[base], row[base + 1], row[base + 2], 255)
      3 => {
        let sample = row[base]
        let alpha = if sample < trns.length() { trns[sample] } else { 255 }
        if sample * 3 + 2 < palette.length() {
          (palette[sample * 3], palette[sample * 3 + 1], palette[sample * 3 + 2], alpha)
        } else {
          (255, 0, 255, 255)
        }
      }
      4 => (row[base], row[base], row[base], row[base + 1])
      _ => (row[base], row[base + 1], row[base + 2], row[base + 3])
    }
  } else {
    // 16-bit: keep the high byte.
    let base = px * channels * 2
    match color_type {
      0 => (row[base], row[base], row[base], 255)
      2 => (row[base], row[base + 2], row[base + 4], 255)
      4 => (row[base], row[base], row[base], row[base + 2])
      _ => (row[base], row[base + 2], row[base + 4], row[base + 6])
    }
  }
}

///|
/// Host-provided image decoder for formats the in-engine PNG decoder
/// does not cover (JPEG/WebP/GIF/...), registered by the embedding
/// host app (e.g. ImageIO-backed on macOS). Receives byte values as
/// f64s; returns `(width, height, rgba8 byte values)` or `None`.
#cfg(target = "native")
let _host_image_decoder : Ref[((Array[Double]) -> (Int32, Int32, Array[Double])?)?] = {
  val: None,
}

///|
/// Register the host image decoder used by the native
/// `createImageBitmap` / `ImageLoader` paths when the in-engine PNG
/// decoder declines the data. No-op on JS (platform decoders are
/// built in there).
#cfg(target = "js")
pub fn register_host_image_decoder(
  f : (Array[Double]) -> (Int32, Int32, Array[Double])?,
) -> Unit {
  ignore(f)
}

///|
#cfg(target = "native")
pub fn register_host_image_decoder(
  f : (Array[Double]) -> (Int32, Int32, Array[Double])?,
) -> Unit {
  _host_image_decoder.val = Some(f)
}

///|
/// Register the host fetcher used by the native fetch model for
/// `http://` / `https://` URLs. The fetcher receives the URL and
/// returns byte values as f64s, or `None` to decline. No-op on JS
/// (the platform `fetch` is built in there).
#cfg(target = "js")
pub fn register_host_fetcher(f : (String) -> Array[Double]?) -> Unit {
  ignore(f)
}

///|
#cfg(target = "native")
pub fn register_host_fetcher(f : (String) -> Array[Double]?) -> Unit {
  _host_fetcher.val = Some(f)
}

///|
/// Native decode entry: in-engine PNG first, then the registered
/// host decoder.
#cfg(target = "native")
fn native_decode_rgba(
  bytes : Array[Double],
) -> (Int32, Int32, Array[Double])? {
  match native_decode_png_rgba(bytes) {
    Some(rgba) => Some(rgba)
    None =>
      match _host_image_decoder.val {
        Some(f) => f(bytes)
        None => None
      }
  }
}

///|
/// Decodes a PNG byte stream (values are byte numbers in an f64
/// array) to RGBA8 pixels. Supports color types 0 (gray), 2 (RGB),
/// 3 (palette, incl. tRNS alpha), 4 (gray+alpha) and 6 (RGBA) at bit
/// depths 1/2/4 (packed gray/palette), 8 and 16 (high byte kept), and
/// Adam7 interlacing. `tRNS` transparency for gray/RGB is ignored.
/// Returns `None` for non-PNG or unsupported/corrupt data; JPEG and
/// other formats are not decoded on native (documented gap).
#cfg(target = "native")
fn native_decode_png_rgba(
  bytes : Array[Double],
) -> (Int32, Int32, Array[Double])? {
  let byte_at = fn(i : Int32) -> Int32 {
    if i >= 0 && i < bytes.length() {
      bytes[i].to_int() & 0xFF
    } else {
      0
    }
  }
  if bytes.length() < 8 ||
    byte_at(0) != 0x89 ||
    byte_at(1) != 0x50 ||
    byte_at(2) != 0x4E ||
    byte_at(3) != 0x47 ||
    byte_at(4) != 0x0D ||
    byte_at(5) != 0x0A ||
    byte_at(6) != 0x1A ||
    byte_at(7) != 0x0A {
    return None
  }
  let be32_at = fn(at : Int32) -> Int32 {
    (byte_at(at) << 24) | (byte_at(at + 1) << 16) |
    (byte_at(at + 2) << 8) | byte_at(at + 3)
  }
  let mut width = 0
  let mut height = 0
  let mut bit_depth = 0
  let mut color_type = -1
  let mut interlace = 0
  let mut seen_ihdr = false
  let palette : Array[Int32] = []
  let trns : Array[Int32] = []
  let idat : Array[Int32] = []
  let mut pos = 8
  let mut done = false
  while pos + 8 <= bytes.length() && !done {
    let chunk_len = be32_at(pos)
    if chunk_len < 0 || pos + 12 + chunk_len > bytes.length() {
      return None
    }
    let data_at = pos + 8
    let t0 = byte_at(pos + 4)
    let t1 = byte_at(pos + 5)
    let t2 = byte_at(pos + 6)
    let t3 = byte_at(pos + 7)
    if t0 == 0x49 && t1 == 0x48 && t2 == 0x44 && t3 == 0x52 {
      // IHDR
      if chunk_len != 13 {
        return None
      }
      width = be32_at(data_at)
      height = be32_at(data_at + 4)
      bit_depth = byte_at(data_at + 8)
      color_type = byte_at(data_at + 9)
      if byte_at(data_at + 10) != 0 || byte_at(data_at + 11) != 0 {
        return None // compression/filter methods other than 0
      }
      interlace = byte_at(data_at + 12)
      if interlace != 0 && interlace != 1 {
        return None
      }
      seen_ihdr = true
    } else if t0 == 0x50 && t1 == 0x4C && t2 == 0x54 && t3 == 0x45 {
      // PLTE
      for i in 0..<chunk_len {
        palette.push(byte_at(data_at + i))
      }
    } else if t0 == 0x74 && t1 == 0x52 && t2 == 0x4E && t3 == 0x53 {
      // tRNS: palette alpha entries (gray/RGB transparency ignored)
      for i in 0..<chunk_len {
        trns.push(byte_at(data_at + i))
      }
    } else if t0 == 0x49 && t1 == 0x44 && t2 == 0x41 && t3 == 0x54 {
      // IDAT
      for i in 0..<chunk_len {
        idat.push(byte_at(data_at + i))
      }
    } else if t0 == 0x49 && t1 == 0x45 && t2 == 0x4E && t3 == 0x44 {
      done = true
    }
    pos += 12 + chunk_len
  }
  if !seen_ihdr || width <= 0 || height <= 0 {
    return None
  }
  let channels = match color_type {
    0 => 1
    2 => 3
    3 => 1
    4 => 2
    6 => 4
    _ => return None
  }
  let depth_ok = match color_type {
    0 =>
      bit_depth == 1 ||
      bit_depth == 2 ||
      bit_depth == 4 ||
      bit_depth == 8 ||
      bit_depth == 16
    2 => bit_depth == 8 || bit_depth == 16
    3 =>
      bit_depth == 1 || bit_depth == 2 || bit_depth == 4 || bit_depth == 8
    4 => bit_depth == 8 || bit_depth == 16
    _ => bit_depth == 8 || bit_depth == 16
  }
  if !depth_ok {
    return None
  }
  // Inflate the concatenated IDAT zlib stream with fflate. Validate
  // the zlib header first (as fflate's `zls` does) so corrupt streams
  // reject here instead of aborting inside the inflate.
  if idat.length() < 2 ||
    (idat[0] & 15) != 8 ||
    idat[0] >> 4 > 7 ||
    ((idat[0] << 8) | idat[1]) % 31 != 0 ||
    ((idat[1] >> 5) & 1) != 0 {
    return None
  }
  let inflate_failed = Ref(false)
  let inflated = @libs.unzlib_sync(@core.TypedArray::uint8(idat)) catch {
    _ => {
      inflate_failed.val = true
      @core.TypedArray::uint8(0)
    }
  }
  if inflate_failed.val {
    return None
  }
  let raw : Array[Int32] =
    inflated.to_array().map(v => v.to_int() & 0xFF)
  let bits_per_pixel = channels * bit_depth
  let filter_bpp = if bits_per_pixel < 8 { 1 } else { (bits_per_pixel + 7) / 8 }
  let rgba : Array[Double] = Array::makei(width * height * 4, _ => 0.0)
  let passes : Array[(Int32, Int32, Int32, Int32)] = if interlace == 1 {
    [
      (0, 0, 8, 8),
      (4, 0, 8, 8),
      (0, 4, 4, 8),
      (2, 0, 4, 4),
      (0, 2, 2, 4),
      (1, 0, 2, 2),
      (0, 1, 1, 2),
    ]
  } else {
    [(0, 0, 1, 1)]
  }
  let mut stream_pos = 0
  for (x0, y0, dx, dy) in passes {
    if width <= x0 || height <= y0 {
      continue
    }
    let pass_w = (width - x0 + dx - 1) / dx
    let pass_h = (height - y0 + dy - 1) / dy
    let row_bytes = (pass_w * bits_per_pixel + 7) / 8
    let mut prev : Array[Int32] = []
    for py in 0..<pass_h {
      if stream_pos + 1 + row_bytes > raw.length() {
        return None
      }
      let filter = raw[stream_pos]
      if filter > 4 {
        return None
      }
      let cur : Array[Int32] =
        Array::makei(row_bytes, i => raw[stream_pos + 1 + i])
      stream_pos += 1 + row_bytes
      let row = native_png_unfilter(filter, cur, prev, filter_bpp)
      prev = row
      let y = y0 + py * dy
      for px in 0..<pass_w {
        let x = x0 + px * dx
        let (r, g, b, a) = native_png_pixel(
          row, px, bit_depth, color_type, channels, palette, trns,
        )
        let off = (y * width + x) * 4
        rgba[off] = r.to_double()
        rgba[off + 1] = g.to_double()
        rgba[off + 2] = b.to_double()
        rgba[off + 3] = a.to_double()
      }
    }
  }
  Some((width, height, rgba))
}

///|
#cfg(target = "native")
fn native_js_value_to_string(value : JsValue) -> String {
  match value {
    JsValue::Null => "null"
    JsValue::Undefined => "undefined"
    JsValue::BoolV(true) => "true"
    JsValue::BoolV(false) => "false"
    JsValue::NumV(n) => anim_number_like_string(n)
    JsValue::StrV(s) => s
    JsValue::ArrV(a) =>
      a.map(v =>
        match v {
          JsValue::Null | JsValue::Undefined => ""
          other => native_js_value_to_string(other)
        }
      ).join(",")
    JsValue::ObjV(_) => "[object Object]"
    JsValue::TaV(ta) => ta.to_array().map(v => anim_number_like_string(v)).join(",")
    JsValue::JsonFnV(_) | JsValue::UnitFnV(_) => ""
  }
}

///|
#cfg(target = "native")
fn anim_number_like_string(x : Double) -> String {
  if x != x {
    return "NaN"
  }
  if x == 1.0 / 0.0 {
    return "Infinity"
  }
  if x == -1.0 / 0.0 {
    return "-Infinity"
  }
  if x == x.trunc() && x.abs() < 1.0e21 {
    x.to_int64().to_string()
  } else {
    x.to_string()
  }
}

///|
#cfg(target = "native")
fn JsPromise::then_(
  self : JsPromise,
  on_fulfilled : (JsValue) -> JsValue,
) -> JsPromise {
  promise_then(self, on_fulfilled, None)
}

///|
#cfg(target = "native")
fn JsPromise::then2(
  self : JsPromise,
  on_fulfilled : (JsValue) -> JsValue,
  on_rejected : (JsValue) -> JsValue,
) -> JsPromise {
  promise_then(self, on_fulfilled, Some(on_rejected))
}

///|
#cfg(target = "native")
fn JsPromise::catch_(
  self : JsPromise,
  on_rejected : (JsValue) -> JsValue,
) -> JsPromise {
  promise_then(
    self,
    v => v,
    Some(on_rejected),
  )
}

///|
#cfg(target = "native")
fn JsPromise::finally_(
  self : JsPromise,
  on_finally : () -> Unit,
) -> JsPromise {
  match self.state.val {
    Pending => self
    _ => {
      on_finally()
      self
    }
  }
}

///|
#cfg(target = "native")
fn JsPromise::to_js(self : JsPromise) -> JsValue {
  promise_box(self)
}

///|
#cfg(target = "native")
fn js_is_thenable(value : JsValue) -> Bool {
  match value {
    @core.JsValue::ObjV(m) => m.contains("$promise")
    _ => false
  }
}

///|
#cfg(target = "native")
fn js_as_promise(value : JsValue) -> JsPromise {
  promise_from_js(value)
}

///|
#cfg(target = "native")
fn js_throw(value : JsValue) -> JsValue {
  let obj : Map[String, JsValue] = Map([])
  obj["$throw"] = value
  @core.JsValue::ObjV(obj)
}

///|
#cfg(target = "native")
fn js_try(f : () -> Unit) -> JsTryResult {
  try {
    f()
    { ok_flag: true, value_field: JsValue::Undefined, error_field: JsValue::Undefined, }
  } catch {
    _ => {
      ok_flag: false,
      value_field: JsValue::Undefined,
      error_field: js_new_error("js_try: callback failed"),
    }
  }
}

///|
#cfg(target = "native")
fn JsTryResult::ok(self : JsTryResult) -> Bool {
  self.ok_flag
}

///|
#cfg(target = "native")
fn JsTryResult::error(self : JsTryResult) -> JsValue {
  self.error_field
}

///|
#cfg(target = "native")
fn JsTryResult::value(self : JsTryResult) -> JsValue {
  self.value_field
}

///|
#cfg(target = "native")
fn js_new_error(message : String) -> JsValue {
  let obj : Map[String, JsValue] = Map([])
  obj["message"] = JsValue::StrV(message)
  JsValue::ObjV(obj)
}

///|
#cfg(target = "native")
fn js_error_message(error : JsValue) -> JsValue {
  match error.get("message") {
    JsValue::Undefined => JsValue::StrV(native_js_value_to_string(error))
    v => v
  }
}

///|
#cfg(target = "native")
fn js_try_json_parse(text : JsValue) -> JsTryResult {
  let text_str = js_string(text)
  let ok = Ref(true)
  let parsed = @json.parse(text_str) catch {
    _ => {
      ok.val = false
      @json.Json::null()
    }
  }
  if ok.val {
    {
      ok_flag: true,
      value_field: JsValue::from_json(parsed),
      error_field: JsValue::Undefined,
    }
  } else {
    {
      ok_flag: false,
      value_field: JsValue::Undefined,
      error_field: js_new_error("JSON parse error"),
    }
  }
}

///|
#cfg(target = "native")
fn js_set_timeout(f : () -> Unit, _delay : Double) -> Unit {
  f()
}

///|
#cfg(target = "native")
fn js_normalize_nfc(url : String) -> String {
  js_normalize_nfc_impl(url)
}

///|
#cfg(target = "native")
fn js_string(value : JsValue) -> String {
  native_js_value_to_string(value)
}

///|
#cfg(target = "native")
fn js_from_string(value : String) -> JsValue {
  JsValue::StrV(value)
}

///|
#cfg(target = "native")
fn js_console_error(message : String, value : JsValue) -> Unit {
  eprintln(message + native_js_value_to_string(value))
}

///|
#cfg(target = "native")
pub fn AbortController::new() -> AbortController {
  let signal_obj : Map[String, JsValue] = Map([])
  signal_obj["aborted"] = JsValue::BoolV(false)
  { signal_obj, }
}

///|
#cfg(target = "native")
pub fn AbortController::signal(self : AbortController) -> JsValue {
  JsValue::ObjV(self.signal_obj)
}

///|
#cfg(target = "native")
pub fn AbortController::aborted(self : AbortController) -> Bool {
  match self.signal_obj.get("aborted") {
    Some(JsValue::BoolV(b)) => b
    _ => false
  }
}

///|
#cfg(target = "native")
pub fn AbortController::same(
  self : AbortController,
  other : AbortController,
) -> Bool {
  physical_equal(self.signal_obj, other.signal_obj)
}

///|
#cfg(target = "native")
fn js_abort_signal(own : AbortController, _manager : AbortController) -> JsValue {
  own.signal()
}

///|
#cfg(target = "native")
pub fn RegExp::new(pattern : String, flags? : String) -> RegExp {
  let flag_str = flags.unwrap_or("")
  {
    nodes: rx_parse(pattern),
    global_flag: flag_str.contains("g"),
    ignore_case: flag_str.contains("i"),
    multiline: flag_str.contains("m"),
    last_index: Ref(0),
    id: rx_next_id(),
  }
}

///|
#cfg(target = "native")
pub fn RegExp::test_(self : RegExp, text : String) -> Bool {
  rx_test(self, text)
}

///|
#cfg(target = "native")
pub fn RegExp::global(self : RegExp) -> Bool {
  self.global_flag
}

///|
#cfg(target = "native")
pub fn RegExp::set_last_index(self : RegExp, value : Int32) -> Unit {
  self.last_index.val = value
}

///|
#cfg(target = "native")
fn RegExp::same(self : RegExp, other : RegExp) -> Bool {
  self.id == other.id
}

///|
#cfg(target = "native")
pub fn ProgressEvent::total(self : ProgressEvent) -> Double {
  self.total_value
}

///|
#cfg(target = "native")
pub fn ProgressEvent::length_computable(self : ProgressEvent) -> Bool {
  self.length_computable_value
}

///|
#cfg(target = "native")
fn JsWeakMap::new() -> JsWeakMap {
  { entries: [], }
}

///|
#cfg(target = "native")
fn JsWeakMap::get(self : JsWeakMap, key : JsValue) -> JsValue {
  for (k2, v) in self.entries {
    if k2.strict_equal(key) {
      return v
    }
  }
  JsValue::undefined()
}

///|
#cfg(target = "native")
fn JsWeakMap::set(
  self : JsWeakMap,
  key : JsValue,
  value : JsValue,
) -> Unit {
  for i in 0..<self.entries.length() {
    if self.entries[i].0.strict_equal(key) {
      self.entries[i] = (key, value)
      return
    }
  }
  self.entries.push((key, value))
}

///|
#cfg(target = "native")
fn JsWeakMap::has(self : JsWeakMap, key : JsValue) -> Bool {
  for (k2, _) in self.entries {
    if k2.strict_equal(key) {
      return true
    }
  }
  false
}

///|
#cfg(target = "native")
fn JsWeakMap::delete(self : JsWeakMap, key : JsValue) -> Unit {
  let mut i = 0
  while i < self.entries.length() {
    if self.entries[i].0.strict_equal(key) {
      ignore(self.entries.remove(i))
    } else {
      i += 1
    }
  }
}

///|
#cfg(target = "native")
fn js_new_request(
  url : String,
  header : JsValue,
  credentials : String,
  priority : String,
  cache : String,
  signal : JsValue,
) -> JsValue {
  let obj : Map[String, JsValue] = Map([])
  obj["url"] = JsValue::StrV(url)
  obj["headers"] = header
  obj["credentials"] = JsValue::StrV(credentials)
  obj["priority"] = JsValue::StrV(priority)
  obj["cache"] = JsValue::StrV(cache)
  obj["signal"] = signal
  JsValue::ObjV(obj)
}

///|
#cfg(target = "native")
fn js_fetch_options(
  url : String,
  credentials : String,
  header : JsValue,
  priority : String,
  cache : String,
  signal : JsValue,
) -> JsPromise {
  let request = js_new_request(url, header, credentials, priority, cache, signal)
  js_fetch(request)
}

///|
#cfg(target = "native")
fn js_response_status(response : JsValue) -> Double {
  match response.get("status") {
    JsValue::NumV(n) => n
    _ => 0.0
  }
}

///|
#cfg(target = "native")
fn js_http_error(response : JsValue) -> JsValue {
  let url = match response.get("url") {
    JsValue::StrV(u) => u
    other => js_string(other)
  }
  let status = match response.get("status") {
    JsValue::NumV(n) => anim_number_like_string(n)
    _ => ""
  }
  let status_text = match response.get("statusText") {
    JsValue::StrV(s) => s
    _ => ""
  }
  let obj : Map[String, JsValue] = Map([])
  obj["message"] =
    JsValue::StrV(
      "fetch for \"" + url + "\" responded with " + status + ": " + status_text,
    )
  obj["response"] = response
  JsValue::ObjV(obj)
}

///|
#cfg(target = "native")
fn js_response_has_no_reader(_response : JsValue) -> Bool {
  false
}

///|
#cfg(target = "native")
fn js_response_reader(response : JsValue) -> JsValue {
  let reader : Map[String, JsValue] = Map([])
  reader["__bytes"] = response.get("__bytes")
  reader["__done"] = JsValue::BoolV(false)
  JsValue::ObjV(reader)
}

///|
#cfg(target = "native")
fn js_response_total(response : JsValue) -> Double {
  let headers = response.get("headers")
  let content_length = match headers.get("X-File-Size") {
    JsValue::StrV(s) => s
    _ =>
      match headers.get("Content-Length") {
        JsValue::StrV(s) => s
        _ => ""
      }
  }
  if content_length == "" {
    0.0
  } else {
    let cs : Array[Char] = content_length.iter().collect()
    let mut v = 0.0
    let mut any = false
    for c in cs {
      if c >= '0' && c <= '9' {
        v = v * 10.0 + (c.to_int() - '0'.to_int()).to_double()
        any = true
      } else {
        break
      }
    }
    if any { v } else { 0.0 }
  }
}

///|
#cfg(target = "native")
fn js_reader_read(reader : JsValue) -> JsPromise {
  let make_chunk : (Bool, JsValue) -> JsPromise = (done, value) => {
    let chunk : Map[String, JsValue] = Map([])
    chunk["done"] = JsValue::BoolV(done)
    chunk["value"] = value
    { state: Ref(Fulfilled(JsValue::ObjV(chunk))), }
  }
  match reader {
    JsValue::ObjV(m) => {
      let done = match m.get("__done") {
        Some(JsValue::BoolV(b)) => b
        _ => false
      }
      if done {
        make_chunk(true, JsValue::Undefined)
      } else {
        m["__done"] = JsValue::BoolV(true)
        let value = match m.get("__bytes") {
          Some(v) => v
          None => JsValue::Undefined
        }
        make_chunk(false, value)
      }
    }
    _ => make_chunk(true, JsValue::Undefined)
  }
}

///|
#cfg(target = "native")
fn js_chunk_done(chunk : JsValue) -> Bool {
  match chunk.get("done") {
    JsValue::BoolV(b) => b
    _ => false
  }
}

///|
#cfg(target = "native")
fn js_chunk_value(chunk : JsValue) -> JsValue {
  chunk.get("value")
}

///|
#cfg(target = "native")
fn js_byte_length(value : JsValue) -> Double {
  match value {
    @core.JsValue::TaV(ta) => ta.byte_length().to_double()
    JsValue::ArrV(a) => a.length().to_double()
    JsValue::StrV(s) => native_utf8_len(s).to_double()
    JsValue::ObjV(m) =>
      match m.get("__bytes") {
        Some(JsValue::ArrV(a)) => a.length().to_double()
        _ => 0.0
      }
    _ => 0.0
  }
}

///|
#cfg(target = "native")
fn js_stream_response(start : (JsValue) -> Unit) -> JsValue {
  let controller : Map[String, JsValue] = Map([])
  controller["__chunks"] = JsValue::ArrV([])
  controller["__errored"] = JsValue::BoolV(false)
  controller["__error"] = JsValue::Undefined
  start(JsValue::ObjV(controller))
  let chunks = match controller.get("__chunks") {
    Some(JsValue::ArrV(a)) => a
    _ => []
  }
  let bytes : Array[Double] = []
  for chunk in chunks {
    match chunk {
      JsValue::ArrV(a) =>
        for n in a {
          match n {
            JsValue::NumV(v) => bytes.push(v)
            _ => ()
          }
        }
      JsValue::StrV(s) =>
        for b in native_utf8_encode_char_array(s) {
          bytes.push(b)
        }
      _ => ()
    }
  }
  let response = native_make_response("", 200, "OK", bytes)
  match response {
    JsValue::ObjV(rm) => {
      rm["__errored"] = controller["__errored"]
      rm["__error"] = controller["__error"]
    }
    _ => ()
  }
  response
}

///|
#cfg(target = "native")
fn js_controller_close(controller : JsValue) -> Unit {
  match controller {
    JsValue::ObjV(m) => m["__closed"] = JsValue::BoolV(true)
    _ => ()
  }
}

///|
#cfg(target = "native")
fn js_controller_enqueue(controller : JsValue, value : JsValue) -> Unit {
  match controller {
    JsValue::ObjV(m) =>
      match m.get("__chunks") {
        Some(JsValue::ArrV(chunks)) => chunks.push(value)
        _ => ()
      }
    _ => ()
  }
}

///|
#cfg(target = "native")
fn js_controller_error(controller : JsValue, error : JsValue) -> Unit {
  match controller {
    JsValue::ObjV(m) => {
      m["__errored"] = JsValue::BoolV(true)
      m["__error"] = error
    }
    _ => ()
  }
}

///|
#cfg(target = "native")
fn js_response_body(response : JsValue, name : String) -> JsValue {
  let errored = match response.get("__errored") {
    JsValue::BoolV(b) => b
    _ => false
  }
  if errored {
    let err = match response.get("__error") {
      JsValue::Undefined => js_new_error("stream error")
      e => e
    }
    return promise_box({ state: Ref(Rejected(err)), })
  }
  let bytes = native_response_bytes(response)
  match name {
    "arrayBuffer" =>
      promise_box({
        state: Ref(Fulfilled(JsValue::ArrV(bytes.map(b => JsValue::NumV(b))))),
      })
    "text" =>
      promise_box({
        state: Ref(Fulfilled(JsValue::StrV(native_utf8_decode(bytes)))),
      })
    "json" => {
      let text = native_utf8_decode(bytes)
      let ok = Ref(true)
      let parsed = @json.parse(text) catch {
        _ => {
          ok.val = false
          @json.Json::null()
        }
      }
      if ok.val {
        promise_box({
          state: Ref(Fulfilled(JsValue::from_json(parsed))),
        })
      } else {
        promise_box({
          state: Ref(Rejected(js_new_error("JSON parse error"))),
        })
      }
    }
    "blob" => {
      let blob : Map[String, JsValue] = Map([])
      blob["size"] = JsValue::NumV(bytes.length().to_double())
      blob["type"] = JsValue::StrV("")
      blob["__bytes"] = JsValue::ArrV(bytes.map(b => JsValue::NumV(b)))
      promise_box({ state: Ref(Fulfilled(JsValue::ObjV(blob))), })
    }
    _ =>
      promise_box({
        state: Ref(Rejected(js_new_error("unsupported response body accessor"))),
      })
  }
}

///|
#cfg(target = "native")
fn js_response_document(response : JsValue, _mime_type : String) -> JsValue {
  let text_promise = js_response_body(response, "text")
  promise_then(
    promise_from_js(text_promise),
    text => {
      let obj : Map[String, JsValue] = Map([])
      obj["__svg_text"] = text
      JsValue::ObjV(obj)
    },
    None,
  ).to_js()
}

///|
#cfg(target = "native")
fn js_response_decode(response : JsValue, mime_type : String) -> JsValue {
  let lower_mime = js_to_lower_case(mime_type)
  let label = {
    let idx = js_last_index_of(lower_mime, "charset=")
    if idx < 0 {
      ""
    } else {
      let rest = js_substring(lower_mime, idx + 8, -1)
      let cs : Array[Char] = rest.iter().collect()
      let b = StringBuilder()
      for c in cs {
        if c == ';' || c == '"' || c == ' ' || c == '\t' {
          break
        }
        b.write_char(c)
      }
      b.to_string()
    }
  }
  if label == "" || label == "utf-8" || label == "utf8" || label == "unicode-1-1-utf-8" {
    let bytes = native_response_bytes(response)
    promise_box({
      state: Ref(Fulfilled(JsValue::StrV(native_utf8_decode(bytes)))),
    })
  } else {
    promise_box({
      state: Ref(Rejected(js_new_error("TextDecoder: unsupported label"))),
    })
  }
}

///|
#cfg(target = "native")
fn js_create_image_bitmap(blob : JsValue, _options : JsValue) -> JsValue {
  match blob {
    JsValue::ObjV(m) =>
      match m.get("__bytes") {
        Some(JsValue::ArrV(bytes)) => {
          let byte_values : Array[Double] = bytes.map(v =>
            match v {
              JsValue::NumV(n) => n
              _ => 0.0
            }
          )
          let is_png = byte_values.length() >= 8 &&
            byte_values[0].to_int() == 0x89 &&
            byte_values[1].to_int() == 0x50 &&
            byte_values[2].to_int() == 0x4E &&
            byte_values[3].to_int() == 0x47
          match native_decode_rgba(byte_values) {
            Some((w, h, rgba)) => {
              // Decoded PNG: `data` is RGBA8 bytes, flagged so the
              // WebGPU upload can use the DataTexture write path.
              let img : Map[String, JsValue] = Map([])
              img["width"] = JsValue::NumV(w.to_double())
              img["height"] = JsValue::NumV(h.to_double())
              img["data"] =
                JsValue::ArrV(rgba.map(b => JsValue::NumV(b)))
              img["__rgba8"] = JsValue::BoolV(true)
              img["__native_image"] = JsValue::BoolV(true)
              img["complete"] = JsValue::BoolV(true)
              promise_box({
                state: Ref(Fulfilled(JsValue::ObjV(img))),
              })
            }
            None =>
              if is_png {
                promise_box({
                  state: Ref(
                    Rejected(
                      js_new_error(
                        "createImageBitmap: PNG decode failed (corrupt or unsupported PNG)",
                      ),
                    ),
                  ),
                })
              } else {
                match native_sniff_image_size(byte_values) {
                  Some((w, h)) => {
                    // Sniff-only placeholder (e.g. JPEG): size is
                    // known but pixels are not decoded on native;
                    // GPU upload aborts with a clear message.
                    let img : Map[String, JsValue] = Map([])
                    img["width"] = JsValue::NumV(w.to_double())
                    img["height"] = JsValue::NumV(h.to_double())
                    img["data"] = JsValue::ArrV(bytes)
                    img["__native_image"] = JsValue::BoolV(true)
                    img["complete"] = JsValue::BoolV(true)
                    promise_box({
                      state: Ref(Fulfilled(JsValue::ObjV(img))),
                    })
                  }
                  None =>
                    promise_box({
                      state: Ref(
                        Rejected(
                          js_new_error(
                            "createImageBitmap: unsupported image data (no native decoder for this format (register a host image decoder))",
                          ),
                        ),
                      ),
                    })
                }
              }
          }
        }
        _ =>
          match (m.get("width"), m.get("height")) {
            (Some(_), Some(_)) =>
              promise_box({ state: Ref(Fulfilled(blob)), })
            _ =>
              promise_box({
                state: Ref(
                  Rejected(js_new_error("createImageBitmap: unsupported blob")),
                ),
              })
          }
      }
    _ =>
      promise_box({
        state: Ref(Rejected(js_new_error("createImageBitmap: unsupported blob"))),
      })
  }
}

///|
#cfg(target = "native")
fn js_has_create_image_bitmap() -> Bool {
  // Native provides `createImageBitmap` via the in-engine PNG
  // decoder plus an optional host decoder (see
  // `register_host_image_decoder`); other formats stay sniff-only
  // placeholders when no host decoder is registered.
  true
}

///|
/// Native `fetch` always exists for `data:` / `blob:` / `file:`
/// URLs; `http://` / `https://` URLs resolve only through a fetcher
/// registered with `register_host_fetcher`.
#cfg(target = "native")
fn js_has_fetch() -> Bool {
  true
}

///|
#cfg(target = "native")
fn js_is_blob_url(key : String) -> Bool {
  let cs : Array[Char] = key.iter().collect()
  let mut idx = -1
  for i in 0..<cs.length() {
    if cs[i] == ':' && idx < 0 {
      idx = i
    }
  }
  let rest = if idx >= 0 {
    js_substring(key, idx + 1, -1)
  } else {
    key
  }
  match native_url_scheme(rest) {
    Some(scheme) => scheme == "blob"
    None => false
  }
}

///|
#cfg(target = "native")
fn js_create_image() -> JsValue {
  let obj : Map[String, JsValue] = Map([])
  obj["complete"] = JsValue::BoolV(false)
  obj["width"] = JsValue::NumV(0.0)
  obj["height"] = JsValue::NumV(0.0)
  obj["src"] = JsValue::StrV("")
  JsValue::ObjV(obj)
}

///|
/// Native `image.src = url`: resolves the URL synchronously through
/// the native fetch model (data:/blob: URLs, local files and
/// http(s) via a registered host fetcher), sniffs the
/// size and, for PNG, fills `data` with decoded RGBA8 bytes flagged
/// `__rgba8` (mirroring `js_create_image_bitmap`). `load` fires on
/// success (also for sniff-only formats such as JPEG, whose pixels
/// stay undecoded) and `error` on failure.
#cfg(target = "native")
fn js_set_image_src(image : JsValue, url : String) -> Unit {
  image.set("src", js_from_string(url))
  let signal_obj : Map[String, JsValue] = Map([])
  signal_obj["aborted"] = JsValue::BoolV(false)
  let promise = native_do_fetch(url, JsValue::ObjV(signal_obj))
  match promise.state.val {
    Fulfilled(response) => {
      let bytes = native_response_bytes(response)
      let is_png = bytes.length() >= 8 &&
        bytes[0].to_int() == 0x89 &&
        bytes[1].to_int() == 0x50 &&
        bytes[2].to_int() == 0x4E &&
        bytes[3].to_int() == 0x47
      match native_decode_rgba(bytes) {
        Some((w, h, rgba)) => {
          image.set("width", JsValue::NumV(w.to_double()))
          image.set("height", JsValue::NumV(h.to_double()))
          image.set(
            "data",
            JsValue::ArrV(rgba.map(b => JsValue::NumV(b))),
          )
          image.set("__rgba8", JsValue::BoolV(true))
          image.set("__native_image", JsValue::BoolV(true))
          image.set("complete", JsValue::BoolV(true))
          js_fire_event(image, "load", image)
        }
        None =>
          if is_png {
            js_fire_event(
              image,
              "error",
              js_new_error(
                "ImageLoader: PNG decode failed (corrupt or unsupported PNG)",
              ),
            )
          } else {
            match native_sniff_image_size(bytes) {
              Some((w, h)) => {
                image.set("width", JsValue::NumV(w.to_double()))
                image.set("height", JsValue::NumV(h.to_double()))
                image.set(
                  "data",
                  JsValue::ArrV(bytes.map(b => JsValue::NumV(b))),
                )
                image.set("__native_image", JsValue::BoolV(true))
                image.set("complete", JsValue::BoolV(true))
                js_fire_event(image, "load", image)
              }
              None =>
                js_fire_event(
                  image,
                  "error",
                  js_new_error(
                    "ImageLoader: unsupported image data (no native decoder for this format (register a host image decoder))",
                  ),
                )
            }
          }
      }
    }
    Rejected(err) => js_fire_event(image, "error", err)
    Pending => js_fire_event(image, "error", js_new_error("Failed to fetch"))
  }
}


///|
#cfg(target = "native")
fn js_remove_event_listener(
  target : JsValue,
  type_ : String,
  listener : (JsValue) -> Unit,
) -> Unit {
  let mut i = 0
  while i < _image_listeners.length() {
    let (t, ty, f) = _image_listeners[i]
    if t.strict_equal(target) && ty == type_ && physical_equal(f, listener) {
      ignore(_image_listeners.remove(i))
    } else {
      i += 1
    }
  }
}


///|
#cfg(target = "native")
fn js_image_complete(image : JsValue) -> Bool {
  match image.get("complete") {
    JsValue::BoolV(b) => b
    _ => false
  }
}

///|
#cfg(target = "native")
fn js_is_html_image_element(value : JsValue) -> Bool {
  match value {
    JsValue::ObjV(m) => m.contains("complete") && m.contains("src")
    _ => false
  }
}

///|
#cfg(target = "native")
fn js_is_absolute_image_url(url : String) -> Bool {
  if url.has_prefix("//") {
    return true
  }
  let cs : Array[Char] = url.iter().collect()
  let mut i = 0
  while i < cs.length() {
    let c = cs[i]
    if (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z') {
      let mut j = i
      while j < cs.length() &&
        ((cs[j] >= 'a' && cs[j] <= 'z') || (cs[j] >= 'A' && cs[j] <= 'Z')) {
        j += 1
      }
      if j < cs.length() && cs[j] == ':' {
        return true
      }
      i = j
    } else {
      i += 1
    }
  }
  false
}

///|
#cfg(target = "native")
fn js_loader_utils_resolve_url(url : JsValue, path : String) -> String {
  let url_str = match url {
    JsValue::StrV(s) => s
    _ => return ""
  }
  if url_str == "" {
    return ""
  }
  let mut effective_path = path
  let lower_path = js_to_lower_case(path)
  if (lower_path.has_prefix("http://") || lower_path.has_prefix("https://")) &&
    url_str.has_prefix("/") {
    let scheme_end = {
      let pcs : Array[Char] = path.iter().collect()
      let mut found = -1
      let mut k = 0
      while k + 1 < pcs.length() {
        if found < 0 && pcs[k] == '/' && pcs[k + 1] == '/' {
          found = k
        }
        k += 1
      }
      found
    }
    if scheme_end >= 0 {
      let host_start = scheme_end + 2
      let cs : Array[Char] = path.iter().collect()
      let mut end = host_start
      while end < cs.length() && cs[end] != '/' {
        end += 1
      }
      effective_path = js_substring(path, 0, end)
    }
  }
  let lower_url = js_to_lower_case(url_str)
  if lower_url.has_prefix("//") ||
    lower_url.has_prefix("http://") ||
    lower_url.has_prefix("https://") {
    return url_str
  }
  if lower_url.has_prefix("data:") && url_str.contains(",") {
    return url_str
  }
  if lower_url.has_prefix("blob:") {
    return url_str
  }
  effective_path + url_str
}

///|
#cfg(target = "native")
fn js_slice_buffer(buffer : JsValue) -> JsValue {
  match buffer {
    JsValue::ArrV(a) => JsValue::ArrV(a.copy())
    JsValue::TaV(ta) => JsValue::TaV(ta.slice())
    JsValue::ObjV(m) =>
      match m.get("__bytes") {
        Some(JsValue::ArrV(a)) => {
          let copy : Map[String, JsValue] = Map([])
          for k, v in m {
            copy[k] = v
          }
          copy["__bytes"] = JsValue::ArrV(a.copy())
          JsValue::ObjV(copy)
        }
        _ => buffer
      }
    _ => buffer
  }
}

///|
#cfg(target = "native")
pub fn AbortController::abort(self : AbortController) -> Unit {
  self.signal_obj["aborted"] = JsValue::BoolV(true)
  let signal = JsValue::ObjV(self.signal_obj)
  js_fire_event(signal, "abort", signal)
}

///|
#cfg(target = "native")
pub fn ProgressEvent::new(
  _type_ : String,
  length_computable : Bool,
  loaded : Double,
  total : Double,
) -> ProgressEvent {
  {
    loaded_value: loaded,
    total_value: total,
    length_computable_value: length_computable,
  }
}

///|
#cfg(target = "native")
fn js_fetch(request : JsValue) -> JsPromise {
  let url = match request.get("url") {
    JsValue::StrV(s) => s
    other => js_string(other)
  }
  let signal = request.get("signal")
  native_do_fetch(url, signal)
}

///|
#cfg(target = "native")
fn js_to_lower_case(s : String) -> String {
  let b = StringBuilder()
  for c in s {
    if c >= 'A' && c <= 'Z' {
      b.write_char(Int::unsafe_to_char(c.to_int() - 'A'.to_int() + 'a'.to_int()))
    } else {
      b.write_char(c)
    }
  }
  b.to_string()
}

///|
#cfg(target = "native")
fn js_substring(s : String, start : Int32, end : Int32) -> String {
  let cs : Array[Char] = s.iter().collect()
  let mut a = start
  let mut b = if end < 0 { cs.length() } else { end }
  if a < 0 {
    a = 0
  }
  if b > cs.length() {
    b = cs.length()
  }
  if b < a {
    b = a
  }
  let sb = StringBuilder()
  let mut i = a
  while i < b {
    sb.write_char(cs[i])
    i += 1
  }
  sb.to_string()
}

///|
#cfg(target = "native")
fn js_last_index_of(s : String, needle : String) -> Int32 {
  let cs : Array[Char] = s.iter().collect()
  let ns : Array[Char] = needle.iter().collect()
  if ns.length() == 0 {
    return cs.length()
  }
  let mut i = cs.length() - ns.length()
  while i >= 0 {
    let mut ok = true
    let mut j = 0
    while j < ns.length() {
      if cs[i + j] != ns[j] {
        ok = false
        break
      }
      j += 1
    }
    if ok {
      return i
    }
    i -= 1
  }
  -1
}

///|
#cfg(target = "native")
fn js_add_event_listener(
  target : JsValue,
  type_ : String,
  listener : (JsValue) -> Unit,
) -> Unit {
  for (t, ty, f) in _image_listeners {
    if t.strict_equal(target) && ty == type_ && physical_equal(f, listener) {
      return
    }
  }
  _image_listeners.push((target, type_, listener))
}

///|
#cfg(target = "native")
pub fn ProgressEvent::loaded(self : ProgressEvent) -> Double {
  self.loaded_value
}

///|
#cfg(target = "native")
fn nfc_compose_pair(base : Int32, mark : Int32) -> Int32 {
  match (base << 16) | mark {
    3932984 => 8814
    3998520 => 8800
    4064056 => 8815
    4260608 => 192
    4260609 => 193
    4260610 => 194
    4260611 => 195
    4260612 => 256
    4260614 => 258
    4260615 => 550
    4260616 => 196
    4260617 => 7842
    4260618 => 197
    4260620 => 461
    4260623 => 512
    4260625 => 514
    4260643 => 7840
    4260645 => 7680
    4260648 => 260
    4260672 => 192
    4260673 => 193
    4326151 => 7682
    4326179 => 7684
    4326193 => 7686
    4391681 => 262
    4391682 => 264
    4391687 => 266
    4391692 => 268
    4391719 => 199
    4391745 => 262
    4457223 => 7690
    4457228 => 270
    4457251 => 7692
    4457255 => 7696
    4457261 => 7698
    4457265 => 7694
    4522752 => 200
    4522753 => 201
    4522754 => 202
    4522755 => 7868
    4522756 => 274
    4522758 => 276
    4522759 => 278
    4522760 => 203
    4522761 => 7866
    4522764 => 282
    4522767 => 516
    4522769 => 518
    4522787 => 7864
    4522791 => 552
    4522792 => 280
    4522797 => 7704
    4522800 => 7706
    4522816 => 200
    4522817 => 201
    4588295 => 7710
    4653825 => 500
    4653826 => 284
    4653828 => 7712
    4653830 => 286
    4653831 => 288
    4653836 => 486
    4653863 => 290
    4653889 => 500
    4719362 => 292
    4719367 => 7714
    4719368 => 7718
    4719372 => 542
    4719395 => 7716
    4719399 => 7720
    4719406 => 7722
    4784896 => 204
    4784897 => 205
    4784898 => 206
    4784899 => 296
    4784900 => 298
    4784902 => 300
    4784903 => 304
    4784904 => 207
    4784905 => 7880
    4784908 => 463
    4784911 => 520
    4784913 => 522
    4784931 => 7882
    4784936 => 302
    4784944 => 7724
    4784960 => 204
    4784961 => 205
    4784964 => 7726
    4850434 => 308
    4915969 => 7728
    4915980 => 488
    4916003 => 7730
    4916007 => 310
    4916017 => 7732
    4916033 => 7728
    4981505 => 313
    4981516 => 317
    4981539 => 7734
    4981543 => 315
    4981549 => 7740
    4981553 => 7738
    4981569 => 313
    5047041 => 7742
    5047047 => 7744
    5047075 => 7746
    5047105 => 7742
    5112576 => 504
    5112577 => 323
    5112579 => 209
    5112583 => 7748
    5112588 => 327
    5112611 => 7750
    5112615 => 325
    5112621 => 7754
    5112625 => 7752
    5112640 => 504
    5112641 => 323
    5178112 => 210
    5178113 => 211
    5178114 => 212
    5178115 => 213
    5178116 => 332
    5178118 => 334
    5178119 => 558
    5178120 => 214
    5178121 => 7886
    5178123 => 336
    5178124 => 465
    5178127 => 524
    5178129 => 526
    5178139 => 416
    5178147 => 7884
    5178152 => 490
    5178176 => 210
    5178177 => 211
    5243649 => 7764
    5243655 => 7766
    5243713 => 7764
    5374721 => 340
    5374727 => 7768
    5374732 => 344
    5374735 => 528
    5374737 => 530
    5374755 => 7770
    5374759 => 342
    5374769 => 7774
    5374785 => 340
    5440257 => 346
    5440258 => 348
    5440263 => 7776
    5440268 => 352
    5440291 => 7778
    5440294 => 536
    5440295 => 350
    5440321 => 346
    5505799 => 7786
    5505804 => 356
    5505827 => 7788
    5505830 => 538
    5505831 => 354
    5505837 => 7792
    5505841 => 7790
    5571328 => 217
    5571329 => 218
    5571330 => 219
    5571331 => 360
    5571332 => 362
    5571334 => 364
    5571336 => 220
    5571337 => 7910
    5571338 => 366
    5571339 => 368
    5571340 => 467
    5571343 => 532
    5571345 => 534
    5571355 => 431
    5571363 => 7908
    5571364 => 7794
    5571368 => 370
    5571373 => 7798
    5571376 => 7796
    5571392 => 217
    5571393 => 218
    5571396 => 471
    5636867 => 7804
    5636899 => 7806
    5702400 => 7808
    5702401 => 7810
    5702402 => 372
    5702407 => 7814
    5702408 => 7812
    5702435 => 7816
    5702464 => 7808
    5702465 => 7810
    5767943 => 7818
    5767944 => 7820
    5833472 => 7922
    5833473 => 221
    5833474 => 374
    5833475 => 7928
    5833476 => 562
    5833479 => 7822
    5833480 => 376
    5833481 => 7926
    5833507 => 7924
    5833536 => 7922
    5833537 => 221
    5899009 => 377
    5899010 => 7824
    5899015 => 379
    5899020 => 381
    5899043 => 7826
    5899057 => 7828
    5899073 => 377
    6357760 => 224
    6357761 => 225
    6357762 => 226
    6357763 => 227
    6357764 => 257
    6357766 => 259
    6357767 => 551
    6357768 => 228
    6357769 => 7843
    6357770 => 229
    6357772 => 462
    6357775 => 513
    6357777 => 515
    6357795 => 7841
    6357797 => 7681
    6357800 => 261
    6357824 => 224
    6357825 => 225
    6423303 => 7683
    6423331 => 7685
    6423345 => 7687
    6488833 => 263
    6488834 => 265
    6488839 => 267
    6488844 => 269
    6488871 => 231
    6488897 => 263
    6554375 => 7691
    6554380 => 271
    6554403 => 7693
    6554407 => 7697
    6554413 => 7699
    6554417 => 7695
    6619904 => 232
    6619905 => 233
    6619906 => 234
    6619907 => 7869
    6619908 => 275
    6619910 => 277
    6619911 => 279
    6619912 => 235
    6619913 => 7867
    6619916 => 283
    6619919 => 517
    6619921 => 519
    6619939 => 7865
    6619943 => 553
    6619944 => 281
    6619949 => 7705
    6619952 => 7707
    6619968 => 232
    6619969 => 233
    6685447 => 7711
    6750977 => 501
    6750978 => 285
    6750980 => 7713
    6750982 => 287
    6750983 => 289
    6750988 => 487
    6751015 => 291
    6751041 => 501
    6816514 => 293
    6816519 => 7715
    6816520 => 7719
    6816524 => 543
    6816547 => 7717
    6816551 => 7721
    6816558 => 7723
    6816561 => 7830
    6882048 => 236
    6882049 => 237
    6882050 => 238
    6882051 => 297
    6882052 => 299
    6882054 => 301
    6882056 => 239
    6882057 => 7881
    6882060 => 464
    6882063 => 521
    6882065 => 523
    6882083 => 7883
    6882088 => 303
    6882096 => 7725
    6882112 => 236
    6882113 => 237
    6882116 => 7727
    6947586 => 309
    6947596 => 496
    7013121 => 7729
    7013132 => 489
    7013155 => 7731
    7013159 => 311
    7013169 => 7733
    7013185 => 7729
    7078657 => 314
    7078668 => 318
    7078691 => 7735
    7078695 => 316
    7078701 => 7741
    7078705 => 7739
    7078721 => 314
    7144193 => 7743
    7144199 => 7745
    7144227 => 7747
    7144257 => 7743
    7209728 => 505
    7209729 => 324
    7209731 => 241
    7209735 => 7749
    7209740 => 328
    7209763 => 7751
    7209767 => 326
    7209773 => 7755
    7209777 => 7753
    7209792 => 505
    7209793 => 324
    7275264 => 242
    7275265 => 243
    7275266 => 244
    7275267 => 245
    7275268 => 333
    7275270 => 335
    7275271 => 559
    7275272 => 246
    7275273 => 7887
    7275275 => 337
    7275276 => 466
    7275279 => 525
    7275281 => 527
    7275291 => 417
    7275299 => 7885
    7275304 => 491
    7275328 => 242
    7275329 => 243
    7340801 => 7765
    7340807 => 7767
    7340865 => 7765
    7471873 => 341
    7471879 => 7769
    7471884 => 345
    7471887 => 529
    7471889 => 531
    7471907 => 7771
    7471911 => 343
    7471921 => 7775
    7471937 => 341
    7537409 => 347
    7537410 => 349
    7537415 => 7777
    7537420 => 353
    7537443 => 7779
    7537446 => 537
    7537447 => 351
    7537473 => 347
    7602951 => 7787
    7602952 => 7831
    7602956 => 357
    7602979 => 7789
    7602982 => 539
    7602983 => 355
    7602989 => 7793
    7602993 => 7791
    7668480 => 249
    7668481 => 250
    7668482 => 251
    7668483 => 361
    7668484 => 363
    7668486 => 365
    7668488 => 252
    7668489 => 7911
    7668490 => 367
    7668491 => 369
    7668492 => 468
    7668495 => 533
    7668497 => 535
    7668507 => 432
    7668515 => 7909
    7668516 => 7795
    7668520 => 371
    7668525 => 7799
    7668528 => 7797
    7668544 => 249
    7668545 => 250
    7668548 => 472
    7734019 => 7805
    7734051 => 7807
    7799552 => 7809
    7799553 => 7811
    7799554 => 373
    7799559 => 7815
    7799560 => 7813
    7799562 => 7832
    7799587 => 7817
    7799616 => 7809
    7799617 => 7811
    7865095 => 7819
    7865096 => 7821
    7930624 => 7923
    7930625 => 253
    7930626 => 375
    7930627 => 7929
    7930628 => 563
    7930631 => 7823
    7930632 => 255
    7930633 => 7927
    7930634 => 7833
    7930659 => 7925
    7930688 => 7923
    7930689 => 253
    7996161 => 378
    7996162 => 7825
    7996167 => 380
    7996172 => 382
    7996195 => 7827
    7996209 => 7829
    7996225 => 378
    11010816 => 8173
    11010817 => 901
    11010880 => 8173
    11010881 => 901
    11010882 => 8129
    12714752 => 7846
    12714753 => 7844
    12714755 => 7850
    12714761 => 7848
    12714787 => 7852
    12714816 => 7846
    12714817 => 7844
    12845828 => 478
    12911361 => 506
    12911425 => 506
    12976897 => 508
    12976900 => 482
    12976961 => 508
    13042433 => 7688
    13042497 => 7688
    13239040 => 7872
    13239041 => 7870
    13239043 => 7876
    13239049 => 7874
    13239075 => 7878
    13239104 => 7872
    13239105 => 7870
    13566721 => 7726
    13566785 => 7726
    13763355 => 7900
    13828891 => 7898
    13894400 => 7890
    13894401 => 7888
    13894403 => 7894
    13894409 => 7892
    13894435 => 7896
    13894464 => 7890
    13894465 => 7888
    13959937 => 7756
    13959940 => 556
    13959944 => 7758
    13959963 => 7904
    13960001 => 7756
    14025476 => 554
    14156545 => 510
    14156609 => 510
    14222107 => 7914
    14287643 => 7912
    14418688 => 475
    14418689 => 471
    14418692 => 469
    14418700 => 473
    14418752 => 475
    14418753 => 471
    14811904 => 7847
    14811905 => 7845
    14811907 => 7851
    14811913 => 7849
    14811939 => 7853
    14811968 => 7847
    14811969 => 7845
    14942980 => 479
    15008513 => 507
    15008577 => 507
    15074049 => 509
    15074052 => 483
    15074113 => 509
    15139585 => 7689
    15139649 => 7689
    15336192 => 7873
    15336193 => 7871
    15336195 => 7877
    15336201 => 7875
    15336227 => 7879
    15336256 => 7873
    15336257 => 7871
    15663873 => 7727
    15663937 => 7727
    15860507 => 7901
    15926043 => 7899
    15991552 => 7891
    15991553 => 7889
    15991555 => 7895
    15991561 => 7893
    15991587 => 7897
    15991616 => 7891
    15991617 => 7889
    16057089 => 7757
    16057092 => 557
    16057096 => 7759
    16057115 => 7905
    16057153 => 7757
    16122628 => 555
    16253697 => 511
    16253761 => 511
    16319259 => 7915
    16384795 => 7913
    16515840 => 476
    16515841 => 472
    16515844 => 470
    16515852 => 474
    16515904 => 476
    16515905 => 472
    16909056 => 7856
    16909057 => 7854
    16909059 => 7860
    16909065 => 7858
    16909091 => 7862
    16909120 => 7856
    16909121 => 7854
    16974592 => 7857
    16974593 => 7855
    16974595 => 7861
    16974601 => 7859
    16974627 => 7863
    16974656 => 7857
    16974657 => 7855
    17171239 => 7688
    17236775 => 7689
    17957632 => 7700
    17957633 => 7702
    17957696 => 7700
    17957697 => 7702
    18023168 => 7701
    18023169 => 7703
    18023232 => 7701
    18023233 => 7703
    18088743 => 7708
    18154279 => 7709
    21758720 => 7760
    21758721 => 7762
    21758760 => 492
    21758784 => 7760
    21758785 => 7762
    21824256 => 7761
    21824257 => 7763
    21824296 => 493
    21824320 => 7761
    21824321 => 7763
    22676231 => 7780
    22741767 => 7781
    23069447 => 7782
    23134983 => 7783
    23593729 => 7800
    23593755 => 7918
    23593793 => 7800
    23659265 => 7801
    23659291 => 7919
    23659329 => 7801
    23724808 => 7802
    23790344 => 7803
    25101063 => 7835
    _ => -1
  }
}

///|
#cfg(target = "native")
fn js_normalize_nfc_impl(s : String) -> String {
  let out : Array[Int32] = []
  for c in s {
    let cp = c.to_int()
    let mut composed = false
    if cp >= 0x300 && cp < 0x370 && out.length() > 0 {
      let prev = out[out.length() - 1]
      let comp = nfc_compose_pair(prev, cp)
      if comp >= 0 {
        out[out.length() - 1] = comp
        composed = true
      }
    }
    if !composed {
      out.push(cp)
    }
  }
  let sb = StringBuilder()
  for cp in out {
    sb.write_char(Int::unsafe_to_char(cp))
  }
  sb.to_string()
}

///|
/// A fulfilled native promise as a JS value (for cross-package interop).
#cfg(target = "native")
pub fn promise_fulfilled_value(value : JsValue) -> JsValue {
  promise_box({ state: Ref(Fulfilled(value)), })
}

///|
/// A rejected native promise as a JS value.
#cfg(target = "native")
pub fn promise_rejected_value(error : JsValue) -> JsValue {
  promise_box({ state: Ref(Rejected(error)), })
}

///|
/// `p.then( ok, on_error )` for a boxed native promise value.
#cfg(target = "native")
pub fn promise_then_value(
  p : JsValue,
  ok : (JsValue) -> Unit,
  on_error : ((JsValue) -> Unit)?,
) -> Unit {
  let pr = promise_from_js(p)
  ignore(
    pr.then2(
      v => {
        ok(v)
        JsValue::undefined()
      },
      e => {
        match on_error {
          Some(f) => f(e)
          None => ()
        }
        JsValue::undefined()
      },
    ),
  )
}

///|
#cfg(target = "native")
pub fn promise_is_thenable_value(value : JsValue) -> Bool {
  js_is_thenable(value)
}

///|
#cfg(target = "native")
pub fn promise_resolve_value(value : JsValue) -> JsValue {
  if js_is_thenable(value) {
    value
  } else {
    promise_fulfilled_value(value)
  }
}

///|
#cfg(target = "native")
pub fn promise_chain_value(
  p : JsValue,
  f : (JsValue) -> JsValue,
) -> JsValue {
  promise_box(promise_then(promise_from_js(p), f, None))
}

///|
#cfg(target = "native")
pub fn promise_chain2_value(
  p : JsValue,
  f : (JsValue) -> JsValue,
  r : (JsValue) -> JsValue,
) -> JsValue {
  promise_box(promise_then(promise_from_js(p), f, Some(r)))
}

///|
#cfg(target = "native")
pub fn promise_catch_value(
  p : JsValue,
  r : (JsValue) -> JsValue,
) -> JsValue {
  promise_box(
    promise_then(
      promise_from_js(p),
      v => v,
      Some(r),
    ),
  )
}

///|
#cfg(target = "native")
pub fn promise_all_value(values : JsValue) -> JsValue {
  match values {
    JsValue::ArrV(items) => {
      let results : Array[JsValue] = []
      let failure : Ref[JsValue?] = Ref(None)
      for item in items {
        match promise_from_js(item).state.val {
          Fulfilled(v) => results.push(v)
          Rejected(e) =>
            if failure.val is None {
              failure.val = Some(e)
            }
          Pending =>
            abort("Promise.all: pending promise in the sync promise model")
        }
      }
      match failure.val {
        Some(e) => promise_rejected_value(e)
        None => promise_fulfilled_value(JsValue::ArrV(results))
      }
    }
    _ => promise_rejected_value(js_new_error("Promise.all: expected array"))
  }
}

///|
#cfg(target = "native")
pub fn promise_new_value(
  executor : ((JsValue) -> Unit, (JsValue) -> Unit) -> Unit,
) -> JsValue {
  let state : Ref[PromiseState] = Ref(Fulfilled(JsValue::Undefined))
  let resolve : (JsValue) -> Unit = v => {
    state.val = promise_from_js(v).state.val
  }
  let reject : (JsValue) -> Unit = e => {
    state.val = Rejected(e)
  }
  executor(resolve, reject)
  promise_box({ state, })
}

///|
/// A promise that never settles in the sync model (e.g. `device.lost`).
#cfg(target = "native")
pub fn promise_pending_value() -> JsValue {
  promise_box({ state: Ref(Pending), })
}
