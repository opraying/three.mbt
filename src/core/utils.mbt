// The parts of upstream src/utils.js that core needs. Logging stays on `println`
// (see PORTING.md) so that one file changes when a real `utils` exists.

///|
#cfg(target="js")
extern "js" fn utils_math_max(a : Double, b : Double) -> Double = "Math.max"

///|
#cfg(target="native")
fn utils_math_max(a : Double, b : Double) -> Double {
  @math.js_max_semantics(a, b)
}

///|
#cfg(target="js")
extern "js" fn utils_math_round(a : Double) -> Double = "Math.round"

///|
#cfg(target="native")
fn utils_math_round(a : Double) -> Double {
  if a != a || a == 1.0 / 0.0 || a == -1.0 / 0.0 {
    return a
  }
  let r = (a + 0.5).floor()
  if r == 0.0 && a < 0.0 {
    -0.0
  } else {
    r
  }
}

///|
#cfg(target="js")
extern "js" fn utils_is_finite(a : Double) -> Bool = "isFinite"

///|
#cfg(target="native")
fn utils_is_finite(a : Double) -> Bool {
  a == a && a != 1.0 / 0.0 && a != -1.0 / 0.0
}

///|
#cfg(target="js")
extern "js" fn utils_performance_now() -> Double = "() => performance.now()"

///|
#cfg(target="native")
extern "C" fn three_perf_now_ms() -> Double = "mbt_three_perf_now_ms"

///|
#cfg(target="native")
let _perf_mock_now : Ref[Double?] = Ref(None)

///|
#cfg(target="native")
pub fn utils_performance_set_mock(now : Double?) -> Unit {
  _perf_mock_now.val = now
}

///|
#cfg(target="native")
pub fn utils_performance_advance_mock(delta : Double) -> Unit {
  match _perf_mock_now.val {
    Some(t) => _perf_mock_now.val = Some(t + delta)
    None => ()
  }
}

///|
#cfg(target="native")
fn utils_performance_now() -> Double {
  match _perf_mock_now.val {
    Some(t) => t
    None => three_perf_now_ms()
  }
}

///|
/// Upstream `log`.
pub fn log(message : String) -> Unit {
  println("THREE." + message)
}

///|
/// Upstream `warn`.
pub fn warn(message : String) -> Unit {
  println("THREE." + message)
}

///|
/// Upstream `error`.
pub fn error(message : String) -> Unit {
  println("THREE." + message)
}

///|
let utils_warned : Map[String, Bool] = Map([])

///|
/// Upstream `warnOnce`.
pub fn warn_once(message : String) -> Unit {
  if utils_warned.contains(message) {
    return
  }
  utils_warned[message] = true
  warn(message)
}

///|
/// Upstream `arrayNeedsUint32`: true if any value is `>= 65535`.
pub fn array_needs_uint32(array : Array[Double]) -> Bool {
  // assumes larger values usually on last
  for i = array.length() - 1; i >= 0; i = i - 1 {
    if array[i] >= 65535.0 {
      return true // account for PRIMITIVE_RESTART_FIXED_INDEX, #24565
    }
  }
  false
}

///|
fn json_numbers(values : Array[Double]) -> Json {
  @math.json_numbers(values)
}

///|
fn json_int(value : Int32) -> Json {
  Json::number(value.to_double())
}

///|
/// Monotonic clock in milliseconds (the `performance.now()` twin shared
/// by packages that measure time on native targets).
pub fn performance_now() -> Double {
  utils_performance_now()
}
