///|
/// Native blob URL registry and host http fetcher hook: blob bytes
/// round-trip through `js_create_object_url` / `native_do_fetch`
/// (and the ImageLoader path), revoking drops the entry, and
/// http(s) URLs resolve only through a registered host fetcher.

///|
#cfg(target = "native")
fn blob_url_test_blob(bytes : Array[Double]) -> JsValue {
  let blob : Map[String, JsValue] = Map([])
  blob["__bytes"] = JsValue::ArrV(bytes.map(b => JsValue::NumV(b)))
  blob["type"] = JsValue::StrV("application/octet-stream")
  blob["size"] = JsValue::NumV(bytes.length().to_double())
  JsValue::ObjV(blob)
}

///|
#cfg(target = "native")
fn blob_url_test_fetch(url : String) -> JsPromise {
  let signal_obj : Map[String, JsValue] = Map([])
  signal_obj["aborted"] = JsValue::BoolV(false)
  native_do_fetch(url, JsValue::ObjV(signal_obj))
}

///|
#cfg(target = "native")
fn blob_url_test_fetch_bytes(url : String) -> Array[Double]? {
  match blob_url_test_fetch(url).state.val {
    Fulfilled(response) => Some(native_response_bytes(response))
    Rejected(_) => None
    Pending => None
  }
}

///|
#cfg(target = "native")
test "native blob URLs round-trip bytes and revoke removes them" {
  let bytes : Array[Double] = [0.0, 1.0, 2.0, 250.0, 137.0, 80.0]
  let url = js_create_object_url(blob_url_test_blob(bytes))
  assert_true(url.has_prefix("blob:three-"))
  assert_eq(blob_url_test_fetch_bytes(url), Some(bytes))
  js_revoke_object_url(url)
  assert_true(blob_url_test_fetch_bytes(url) is None)
  assert_true(
    blob_url_test_fetch_bytes("blob:three-never-registered") is None,
  )
}

///|
#cfg(target = "native")
test "native ImageLoader loads a PNG through a blob URL" {
  // 1x1 gray+alpha PNG (the canonical transparent-pixel fixture).
  let png : Array[Double] = [
    137.0, 80.0, 78.0, 71.0, 13.0, 10.0, 26.0, 10.0, 0.0, 0.0, 0.0, 13.0,
    73.0, 72.0, 68.0, 82.0, 0.0, 0.0, 0.0, 1.0, 0.0, 0.0, 0.0, 1.0, 8.0, 4.0,
    0.0, 0.0, 0.0, 181.0, 28.0, 12.0, 2.0, 0.0, 0.0, 0.0, 11.0, 73.0, 68.0,
    65.0, 84.0, 120.0, 218.0, 99.0, 252.0, 95.0, 15.0, 0.0, 3.0, 3.0, 2.0, 0.0,
    239.0, 162.0, 167.0, 91.0, 0.0, 0.0, 0.0, 0.0, 73.0, 69.0, 78.0, 68.0,
    174.0, 66.0, 96.0, 130.0,
  ]
  let url = js_create_object_url(blob_url_test_blob(png))
  let loaded : Ref[JsValue?] = Ref(None)
  let failed : Ref[Bool] = Ref(false)
  ImageLoader::new().load(
    url,
    on_load=image => {
      loaded.val = Some(image)
    },
    on_error=_ => {
      failed.val = true
    },
  ) |> ignore
  assert_false(failed.val)
  guard loaded.val is Some(image) else {
    fail("expected ImageLoader to load through the blob URL")
  }
  let num_field = fn(key : String) -> Double {
    match image.get(key) {
      JsValue::NumV(n) => n
      _ => -1.0
    }
  }
  assert_eq(num_field("width"), 1.0)
  assert_eq(num_field("height"), 1.0)
  assert_true(
    match image.get("__rgba8") {
      JsValue::BoolV(b) => b
      _ => false
    },
  )
}

///|
#cfg(target = "native")
test "native http fetch rejects without a host fetcher and uses one when registered" {
  // Isolate from any fetcher an earlier test may have registered.
  _host_fetcher.val = None
  assert_true(
    blob_url_test_fetch_bytes("https://example.test/x") is None,
  )
  register_host_fetcher(url => {
    if url == "https://example.test/x" {
      Some([104.0, 105.0])
    } else {
      None
    }
  })
  assert_eq(
    blob_url_test_fetch_bytes("https://example.test/x"),
    Some([104.0, 105.0]),
  )
  // A fetcher that declines (None) rejects like no fetcher at all.
  assert_true(
    blob_url_test_fetch_bytes("https://example.test/other") is None,
  )
  _host_fetcher.val = None
}
