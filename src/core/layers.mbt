// Upstream src/core/Layers.js. The bit operations are the upstream JS expressions: they
// mix signed and unsigned results, which `mask` keeps as a Double.

///|
#cfg(target="js")
extern "js" fn layers_set_mask(layer : Int32) -> Double = "(l) => ( 1 << l | 0 ) >>> 0"

///|
#cfg(target="native")
fn layers_set_mask(layer : Int32) -> Double {
  (1UL << (layer & 31)).to_double()
}

///|
#cfg(target="js")
extern "js" fn layers_enable_mask(mask : Double, layer : Int32) -> Double = "(m, l) => m | ( 1 << l | 0 )"

///|
#cfg(target="native")
fn layers_u32_of(x : Double) -> UInt64 {
  let t = x.trunc()
  let m = t % 4294967296.0
  if m < 0.0 {
    (m + 4294967296.0).to_uint64()
  } else {
    m.to_uint64()
  }
}

///|
#cfg(target="native")
fn layers_from_u32(v : UInt64) -> Double {
  if v >= 0x80000000UL {
    (v.reinterpret_as_int64() - 4294967296L).to_double()
  } else {
    v.to_double()
  }
}

///|
#cfg(target="native")
fn layers_enable_mask(mask : Double, layer : Int32) -> Double {
  layers_from_u32(layers_u32_of(mask) | (1UL << (layer & 31)))
}

///|
#cfg(target="js")
extern "js" fn layers_toggle_mask(mask : Double, layer : Int32) -> Double = "(m, l) => m ^ ( 1 << l | 0 )"

///|
#cfg(target="native")
fn layers_toggle_mask(mask : Double, layer : Int32) -> Double {
  layers_from_u32(layers_u32_of(mask) ^ (1UL << (layer & 31)))
}

///|
#cfg(target="js")
extern "js" fn layers_disable_mask(mask : Double, layer : Int32) -> Double = "(m, l) => m & ~ ( 1 << l | 0 )"

///|
#cfg(target="native")
fn layers_disable_mask(mask : Double, layer : Int32) -> Double {
  layers_from_u32(layers_u32_of(mask) & (0xFFFFFFFFUL ^ (1UL << (layer & 31))))
}

///|
#cfg(target="js")
extern "js" fn layers_masks_overlap(a : Double, b : Double) -> Bool = "(a, b) => ( a & b ) !== 0"

///|
#cfg(target="native")
fn layers_masks_overlap(a : Double, b : Double) -> Bool {
  (layers_u32_of(a) & layers_u32_of(b)) != 0UL
}

///|
pub fn Layers::new() -> Layers {
  { mask: 1, }
}

///|
pub fn Layers::set(self : Layers, layer : Int32) -> Unit {
  self.mask = layers_set_mask(layer)
}

///|
pub fn Layers::enable(self : Layers, layer : Int32) -> Unit {
  self.mask = layers_enable_mask(self.mask, layer)
}

///|
pub fn Layers::enable_all(self : Layers) -> Unit {
  self.mask = -1
}

///|
pub fn Layers::toggle(self : Layers, layer : Int32) -> Unit {
  self.mask = layers_toggle_mask(self.mask, layer)
}

///|
pub fn Layers::disable(self : Layers, layer : Int32) -> Unit {
  self.mask = layers_disable_mask(self.mask, layer)
}

///|
pub fn Layers::disable_all(self : Layers) -> Unit {
  self.mask = 0
}

///|
/// Upstream `test`, which is a keyword here.
pub fn Layers::test_(self : Layers, layers : Layers) -> Bool {
  layers_masks_overlap(self.mask, layers.mask)
}

///|
pub fn Layers::is_enabled(self : Layers, layer : Int32) -> Bool {
  layers_masks_overlap(self.mask, layers_enable_mask(0, layer))
}
