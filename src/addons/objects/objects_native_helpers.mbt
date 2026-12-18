// Real native twins for trivial Math/JS helpers (JS bodies are the
// corresponding Math.* calls).

///|
#cfg(target="native")
fn objects_math_sign(x : Double) -> Double {
  if x != x {
    0.0 / 0.0
  } else if x > 0.0 {
    1.0
  } else if x < 0.0 {
    -1.0
  } else {
    x
  }
}

///|
#cfg(target="native")
fn objects_math_sqrt(x : Double) -> Double {
  x.sqrt()
}

///|
#cfg(target="native")
fn objects_math_floor(x : Double) -> Double {
  @cmath.floor(x)
}

///|
#cfg(target="native")
fn objects_math_abs(x : Double) -> Double {
  x.abs()
}

///|
#cfg(target="native")
fn objects_math_min(a : Double, b : Double) -> Double {
  if a != a || b != b {
    0.0 / 0.0
  } else if a < b {
    a
  } else {
    b
  }
}
