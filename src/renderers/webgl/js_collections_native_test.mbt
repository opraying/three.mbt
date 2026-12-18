// Native-target smoke tests for the JS-collection twins (WeakMap over a
// typed side table, strong WeakRef registry, never-firing
// FinalizationRegistry).

///|
#cfg(target="native")
test "native WeakMap round-trip" {
  let m : @webgl.WeakMap[@core.Object3D, Int32] = @webgl.WeakMap::new()
  let key = @core.Object3D::new()
  assert_eq(m.has(key), false)
  m.set(key, 42)
  assert_eq(m.has(key), true)
  assert_eq(m.get(key), Some(42))
  assert_eq(m.get(@core.Object3D::new()), None)
  m.delete(key)
  assert_eq(m.has(key), false)
}

///|
#cfg(target="native")
test "native WeakRef deref returns the target" {
  let target = @core.Object3D::new()
  let r = @webgl.WeakRef::new(target)
  assert_true(r.deref() is Some(_))
}

///|
#cfg(target="native")
test "native FinalizationRegistry records without firing" {
  let reg : @webgl.FinalizationRegistry[String] = @webgl.FinalizationRegistry::new(held => {
      ignore(held)
    },
  )
  let target = @core.Object3D::new()
  reg.register(target, "held-value", "token-1")
  reg.unregister("token-1")
}
