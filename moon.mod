name = "opraying/three"

version = "0.2.0"

readme = "README.md"

repository = "https://github.com/opraying/three.mbt"

license = "MIT"

keywords = [ "3d", "webgl", "webgpu", "tsl", "graphics", "threejs" ]

description = "A faithful port of three.js (r187) to MoonBit (JS + native over opraying/webgpu): WebGLRenderer, WebGPURenderer and TSL, and add-ons, verified against upstream"

source = "src"

preferred_target = "js"

supported_targets = "native+js"

import {
  "opraying/webgpu@0.6.7",
}
