// Native-target aborting twins for JS externs in this package.

///|
#cfg(target = "native")
fn simplex_noise_math_random() -> Double {
  abort("three: this JS-interop helper has no native twin yet")
}

///|
#cfg(target = "native")
fn simplex_noise_and255(x : Double) -> Int32 {
  abort("three: this JS-interop helper has no native twin yet")
}
