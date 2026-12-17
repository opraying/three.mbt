// Native-target meshopt GLTF buffer decoder: a MoonBit port of
// meshoptimizer's `decodeGltfBuffer` dispatcher (MIT, Arseny Kapoulkine),
// following the scalar `meshopt_decodeVertexBuffer` /
// `meshopt_decodeIndexBuffer` / `meshopt_decodeIndexSequence` implementations
// in `vertexcodec.cpp` / `indexcodec.cpp` and the vertex filters in
// `vertexfilter.cpp`. Error codes mirror upstream: -1 invalid header or
// version, -2 truncated / out-of-bounds input, -3 trailing-byte mismatch.
// The JS decoder reports those as `Error('Malformed buffer data: ' + code)`
// (thrown by the sync entry point, rejected by the async one); parameter
// validation failures that upstream asserts on use `Assertion failed`.
// Filter rounding is round-to-nearest-even, matching the SIMD/WASM filter
// builds the JS decoder ships; scalar C++ builds differ only on exact .5
// ties. Malformed-input garbage output may differ in fifo-initialisation
// details from the JS reference decoder (this port follows C++, whose
// fifos start at 0xFFFFFFFF); valid streams decode identically.

///|
#cfg(target = "native")
fn meshopt_error_message(code : Int32) -> String {
  if code == -100 {
    "Assertion failed"
  } else {
    "Malformed buffer data: " + code.to_string()
  }
}

///|
#cfg(target = "native")
fn meshopt_js_int(value : JsValue) -> Int32 {
  let n = gltf_to_number_value(value)
  if n != n {
    0
  } else {
    n.to_int()
  }
}

///|
#cfg(target = "native")
fn meshopt_js_string(value : JsValue) -> String? {
  match value {
    JsValue::StrV(s) => Some(s)
    _ => None
  }
}

///|
/// Zigzag-decode a non-negative integer held in `Int64` (already masked to
/// its bit width): `(v >> 1) ^ -(v & 1)`.
#cfg(target = "native")
fn meshopt_dezig(v : Int64) -> Int64 {
  let mag = v >> 1
  if (v & 1L) == 1L {
    -mag - 1L
  } else {
    mag
  }
}

///|
/// Decode a LEB128-style varint (up to 5 bytes, upstream `decodeVByte`)
/// starting at `offs`, masked to 32 bits. Returns `(-1, offs)` when the
/// bytes run past the end of `source` (unreachable for callers that
/// pre-check against their safe-end bound).
#cfg(target = "native")
fn meshopt_read_vbyte(
  source : Array[Int32],
  offs : Int32,
) -> (Int64, Int32) {
  if offs < 0 || offs >= source.length() {
    return (-1L, offs)
  }
  let lead = source[offs]
  let mut result = (lead & 127).to_int64()
  let mut pos = offs + 1
  if lead < 128 {
    return (result, pos)
  }
  let mut shift = 7
  let mut steps = 0
  while steps < 4 {
    if pos >= source.length() {
      return (-1L, pos)
    }
    let group = source[pos]
    result = result | ((group & 127).to_int64() << shift)
    pos += 1
    shift += 7
    steps += 1
    if group < 128 {
      break
    }
  }
  (result & 4294967295L, pos)
}

///|
#cfg(target = "native")
fn meshopt_write_index(
  target : Array[Int32],
  offs : Int32,
  stride : Int32,
  value : Int64,
) -> Int32 {
  let v = value & 4294967295L
  target[offs] = (v & 255L).to_int()
  if stride == 4 {
    target[offs + 1] = ((v >> 8) & 255L).to_int()
    target[offs + 2] = ((v >> 16) & 255L).to_int()
    target[offs + 3] = ((v >> 24) & 255L).to_int()
  } else {
    target[offs + 1] = ((v >> 8) & 255L).to_int()
  }
  offs + stride
}

///|
/// Round to nearest, ties to even (the SIMD/WASM filter rounding).
#cfg(target = "native")
fn meshopt_round_nearest_even(x : Double) -> Int64 {
  if x != x {
    return 0L
  }
  let clamped = if x > 1000000000000.0 {
    1000000000000.0
  } else if x < -1000000000000.0 {
    -1000000000000.0
  } else {
    x
  }
  let f = clamped.floor()
  let diff = clamped - f
  let base = f.to_int64()
  if diff < 0.5 {
    base
  } else if diff > 0.5 {
    base + 1L
  } else if (base % 2L) == 0L {
    base
  } else {
    base + 1L
  }
}

///|
#cfg(target = "native")
fn meshopt_write_u16(
  target : Array[Int32],
  offs : Int32,
  value : Int64,
) -> Unit {
  target[offs] = (value & 255L).to_int()
  target[offs + 1] = ((value >> 8) & 255L).to_int()
}

///|
#cfg(target = "native")
fn meshopt_read_s16(target : Array[Int32], offs : Int32) -> Int64 {
  let v = target[offs] | (target[offs + 1] << 8)
  if v >= 32768 {
    v.to_int64() - 65536L
  } else {
    v.to_int64()
  }
}

///|
#cfg(target = "native")
fn meshopt_read_u16(target : Array[Int32], offs : Int32) -> Int64 {
  (target[offs] | (target[offs + 1] << 8)).to_int64()
}

///|
#cfg(target = "native")
fn meshopt_sign_extend_byte(b : Int32) -> Int64 {
  if b >= 128 {
    b.to_int64() - 256L
  } else {
    b.to_int64()
  }
}

///|
/// `meshopt_decodeFilterOct` (scalar form): `z` is reconstructed from the
/// stored 1.0 component, the octahedral fixup applies for `z < 0`, and the
/// result is renormalised to the component's max int. W is preserved.
#cfg(target = "native")
fn meshopt_filter_oct(
  target : Array[Int32],
  count : Int32,
  stride : Int32,
) -> Unit {
  let max_int = if stride == 4 { 127.0 } else { 32767.0 }
  let mut elem = 0
  while elem < count {
    let base = elem * stride
    let x_raw : Int64 = if stride == 4 {
      meshopt_sign_extend_byte(target[base])
    } else {
      meshopt_read_s16(target, base)
    }
    let mut x = x_raw.to_double()
    let y_raw : Int64 = if stride == 4 {
      meshopt_sign_extend_byte(target[base + 1])
    } else {
      meshopt_read_s16(target, base + 2)
    }
    let mut y = y_raw.to_double()
    let one_raw : Int64 = if stride == 4 {
      meshopt_sign_extend_byte(target[base + 2])
    } else {
      meshopt_read_s16(target, base + 4)
    }
    let one = one_raw.to_double()
    let z = one - x.abs() - y.abs()
    if z < 0.0 {
      x += if x >= 0.0 { z } else { -z }
      y += if y >= 0.0 { z } else { -z }
    }
    let len = (x * x + y * y + z * z).sqrt()
    let scale = if len == 0.0 { 0.0 } else { max_int / len }
    let xf = meshopt_round_nearest_even(x * scale)
    let yf = meshopt_round_nearest_even(y * scale)
    let zf = meshopt_round_nearest_even(z * scale)
    if stride == 4 {
      target[base] = (xf & 255L).to_int()
      target[base + 1] = (yf & 255L).to_int()
      target[base + 2] = (zf & 255L).to_int()
    } else {
      meshopt_write_u16(target, base, xf)
      meshopt_write_u16(target, base + 2, yf)
      meshopt_write_u16(target, base + 4, zf)
    }
    elem += 1
  }
}

///|
/// `meshopt_decodeFilterQuat`: the largest component is reconstructed from
/// the unit-length constraint; its index rides in the low two bits of the
/// fourth component.
#cfg(target = "native")
fn meshopt_filter_quat(target : Array[Int32], count : Int32) -> Unit {
  let scale = 32767.0 / 2.0.sqrt()
  let mut elem = 0
  while elem < count {
    let base = elem * 8
    let w_in = meshopt_read_s16(target, base + 6)
    let sf = (w_in | 3L).to_double()
    let x = meshopt_read_s16(target, base).to_double()
    let y = meshopt_read_s16(target, base + 2).to_double()
    let z = meshopt_read_s16(target, base + 4).to_double()
    let ww = 2.0 * sf * sf - x * x - y * y - z * z
    let w = if ww >= 0.0 { ww.sqrt() } else { 0.0 }
    let ss = scale / sf
    let comps = [
      meshopt_round_nearest_even(x * ss),
      meshopt_round_nearest_even(y * ss),
      meshopt_round_nearest_even(z * ss),
      meshopt_round_nearest_even(w * ss),
    ]
    let qc = (w_in & 3L).to_int()
    meshopt_write_u16(target, base + ((qc + 1) & 3) * 2, comps[0])
    meshopt_write_u16(target, base + ((qc + 2) & 3) * 2, comps[1])
    meshopt_write_u16(target, base + ((qc + 3) & 3) * 2, comps[2])
    meshopt_write_u16(target, base + qc * 2, comps[3])
    elem += 1
  }
}

///|
/// Exact power of two for `e` in the range float32 exponents can name.
#cfg(target = "native")
fn meshopt_pow2i(e : Int32) -> Double {
  let mut value = 1.0
  let mut k = if e < 0 { -e } else { e }
  while k > 0 {
    value = if e < 0 { value / 2.0 } else { value * 2.0 }
    k -= 1
  }
  value
}

///|
/// `meshopt_decodeFilterExp`: each word is `2^E * M` with a signed 24-bit
/// mantissa `M`; the exponent byte is sign-extended and the float32
/// exponent field wraps exactly as upstream's bit construction does.
#cfg(target = "native")
fn meshopt_filter_exp(target : Array[Int32], count : Int32, stride : Int32) -> Unit {
  let words = count * (stride / 4)
  let mut i = 0
  while i < words {
    let offs = i * 4
    let word = target[offs].to_int64() |
      (target[offs + 1].to_int64() << 8) |
      (target[offs + 2].to_int64() << 16) |
      (target[offs + 3].to_int64() << 24)
    let exp_byte = ((word >> 24) & 255L).to_int()
    let exp = if exp_byte >= 128 { exp_byte - 256 } else { exp_byte }
    let mant_raw = word & 16777215L
    let mant = if mant_raw >= 8388608L {
      mant_raw - 16777216L
    } else {
      mant_raw
    }
    let field_source = exp + 127
    let field = field_source & 255
    let sign = if ((field_source >> 8) & 1) == 1 { -1.0 } else { 1.0 }
    let base = if field == 0 {
      0.0
    } else if field == 255 {
      1.0 / 0.0
    } else {
      meshopt_pow2i(field - 127)
    }
    let value = Float::from_double(sign * base * mant.to_double())
    let bits = value.reinterpret_as_uint().to_int64()
    target[offs] = (bits & 255L).to_int()
    target[offs + 1] = ((bits >> 8) & 255L).to_int()
    target[offs + 2] = ((bits >> 16) & 255L).to_int()
    target[offs + 3] = ((bits >> 24) & 255L).to_int()
    i += 1
  }
}

///|
/// `meshopt_decodeFilterColor`: YCoCg(+A) to RGBA. The scale is recovered
/// from the highest set bit of alpha (upstream's bit-smear of the stored
/// alpha payload).
#cfg(target = "native")
fn meshopt_filter_color(
  target : Array[Int32],
  count : Int32,
  stride : Int32,
) -> Unit {
  let max_int = if stride == 4 { 255.0 } else { 65535.0 }
  let mut elem = 0
  while elem < count {
    let base = elem * stride
    let y = if stride == 4 {
      target[base].to_int64()
    } else {
      meshopt_read_u16(target, base)
    }
    let co = if stride == 4 {
      meshopt_sign_extend_byte(target[base + 1])
    } else {
      meshopt_read_s16(target, base + 2)
    }
    let cg = if stride == 4 {
      meshopt_sign_extend_byte(target[base + 2])
    } else {
      meshopt_read_s16(target, base + 4)
    }
    let alpha = if stride == 4 {
      target[base + 3].to_int64()
    } else {
      meshopt_read_u16(target, base + 6)
    }
    let mut smear = alpha
    smear = smear | (smear >> 1)
    smear = smear | (smear >> 2)
    smear = smear | (smear >> 4)
    smear = smear | (smear >> 8)
    let r = y + co - cg
    let g = y + cg
    let b = y - co - cg
    let a = ((alpha << 1) & smear) | (alpha & 1L)
    let ss = if smear == 0L {
      0.0
    } else {
      max_int / smear.to_double()
    }
    let rf = meshopt_round_nearest_even(r.to_double() * ss)
    let gf = meshopt_round_nearest_even(g.to_double() * ss)
    let bf = meshopt_round_nearest_even(b.to_double() * ss)
    let af = meshopt_round_nearest_even(a.to_double() * ss)
    if stride == 4 {
      target[base] = (rf & 255L).to_int()
      target[base + 1] = (gf & 255L).to_int()
      target[base + 2] = (bf & 255L).to_int()
      target[base + 3] = (af & 255L).to_int()
    } else {
      meshopt_write_u16(target, base, rf)
      meshopt_write_u16(target, base + 2, gf)
      meshopt_write_u16(target, base + 4, bf)
      meshopt_write_u16(target, base + 6, af)
    }
    elem += 1
  }
}

///|
/// `meshopt_decodeVertexBuffer` (versions 0 and 1). Returns an upstream
/// error code: 0 on success, -1 bad header/version, -2 truncated input,
/// -3 trailing-byte mismatch, -100 parameter assertion.
#cfg(target = "native")
fn meshopt_decode_vertex(
  target : Array[Int32],
  count : Int32,
  stride : Int32,
  source : Array[Int32],
) -> Int32 {
  if source.length() < 1 {
    return -2
  }
  let header = source[0]
  if (header & 240) != 160 {
    return -1
  }
  let version = header & 15
  if version > 1 {
    return -1
  }
  if stride <= 0 || stride > 256 || stride % 4 != 0 {
    return -100
  }
  let tail_size = stride + (if version == 0 { 0 } else { stride / 4 })
  let tail_min = if version == 0 { 32 } else { 24 }
  let tail_pad = if tail_size < tail_min { tail_min } else { tail_size }
  let len = source.length()
  if len - 1 < tail_pad {
    return -2
  }
  let tail_offs = len - tail_size
  let temp_data : Array[Int32] = Array::make(source.length() - tail_offs, 0)
  let mut ti = 0
  while ti < stride {
    temp_data[ti] = source[tail_offs + ti]
    ti += 1
  }
  let channels : Array[Int32] = if version == 0 {
    []
  } else {
    let chs : Array[Int32] = Array::make(stride / 4, 0)
    let mut ci = 0
    while ci < stride / 4 {
      chs[ci] = source[tail_offs + stride + ci]
      ci += 1
    }
    chs
  }
  let max_block_want = (8192 / stride) & -16
  let max_block = if max_block_want < 256 { max_block_want } else { 256 }
  let deltas : Array[Int32] = Array::make(max_block * stride, 0)
  let mut src_offs = 1
  let mut dst_base = 0
  while dst_base < count {
    let mut attr_count = count - dst_base
    if attr_count > max_block {
      attr_count = max_block
    }
    let group_count = ((attr_count + 15) & -16) >> 4
    let header_bytes = ((group_count + 3) & -4) >> 2
    let control_offs = src_offs
    let control_size = if version == 0 { 0 } else { stride / 4 }
    if control_offs + control_size > len {
      return -2
    }
    src_offs += control_size
    let mut di = 0
    while di < deltas.length() {
      deltas[di] = 0
      di += 1
    }
    let mut byte = 0
    while byte < stride {
      let delta_base = byte * attr_count
      let control_mode = if version == 0 {
        0
      } else {
        (source[control_offs + (byte >> 2)] >> ((byte & 3) << 1)) & 3
      }
      if control_mode == 2 {
        byte += 1
        continue
      }
      if control_mode == 3 {
        if src_offs + attr_count > len {
          return -2
        }
        let mut m = 0
        while m < attr_count {
          deltas[delta_base + m] = source[src_offs + m]
          m += 1
        }
        src_offs += attr_count
        byte += 1
        continue
      }
      if src_offs + header_bytes > len {
        return -2
      }
      let header_offs = src_offs
      src_offs += header_bytes
      let mut group = 0
      while group < group_count {
        if len - src_offs < 24 {
          return -2
        }
        let hdr_mode =
          (source[header_offs + (group >> 2)] >> ((group & 3) << 1)) & 3
        let mode_bits = if version == 0 {
          [0, 2, 4, 8][hdr_mode]
        } else if control_mode == 0 {
          [0, 1, 2, 4][hdr_mode]
        } else {
          [1, 2, 4, 8][hdr_mode]
        }
        let delta_offs = delta_base + (group << 4)
        if mode_bits == 0 {
          ()
        } else if mode_bits == 1 {
          let src_base = src_offs
          src_offs += 2
          let mut m = 0
          while m < 16 {
            let mut delta =
              (source[src_base + (m >> 3)] >> (m & 7)) & 1
            if delta == 1 {
              if src_offs >= len {
                return -2
              }
              delta = source[src_offs]
              src_offs += 1
            }
            deltas[delta_offs + m] = delta
            m += 1
          }
        } else if mode_bits == 2 {
          let src_base = src_offs
          src_offs += 4
          let mut m = 0
          while m < 16 {
            let shift = 6 - ((m & 3) << 1)
            let mut delta =
              (source[src_base + (m >> 2)] >> shift) & 3
            if delta == 3 {
              if src_offs >= len {
                return -2
              }
              delta = source[src_offs]
              src_offs += 1
            }
            deltas[delta_offs + m] = delta
            m += 1
          }
        } else if mode_bits == 4 {
          let src_base = src_offs
          src_offs += 8
          let mut m = 0
          while m < 16 {
            let shift = 4 - ((m & 1) << 2)
            let mut delta =
              (source[src_base + (m >> 1)] >> shift) & 15
            if delta == 15 {
              if src_offs >= len {
                return -2
              }
              delta = source[src_offs]
              src_offs += 1
            }
            deltas[delta_offs + m] = delta
            m += 1
          }
        } else {
          let mut m = 0
          while m < 16 {
            if src_offs + m >= len {
              return -2
            }
            deltas[delta_offs + m] = source[src_offs + m]
            m += 1
          }
          src_offs += 16
        }
        group += 1
      }
      byte += 1
    }
    let mut elem = 0
    while elem < attr_count {
      let dst_elem = dst_base + elem
      let mut byte_group = 0
      while byte_group < stride {
        let channel_mode = if version == 0 {
          0
        } else {
          channels[byte_group >> 2] & 3
        }
        if channel_mode == 3 {
          return -2
        } else if channel_mode == 0 {
          let mut byte = byte_group
          while byte < byte_group + 4 {
            let delta = meshopt_dezig(
              deltas[byte * attr_count + elem].to_int64(),
            )
            let temp = ((temp_data[byte].to_int64() + delta) & 255L).to_int()
            target[dst_elem * stride + byte] = temp
            temp_data[byte] = temp
            byte += 1
          }
        } else if channel_mode == 1 {
          let mut byte = byte_group
          while byte < byte_group + 4 {
            let assembled = deltas[byte * attr_count + elem].to_int64() |
              (deltas[(byte + 1) * attr_count + elem].to_int64() << 8)
            let delta = meshopt_dezig(assembled)
            let prev = (temp_data[byte] | (temp_data[byte + 1] << 8)).to_int64()
            let temp = (prev + delta) & 65535L
            target[dst_elem * stride + byte] = (temp & 255L).to_int()
            target[dst_elem * stride + byte + 1] = ((temp >> 8) & 255L).to_int()
            temp_data[byte] = (temp & 255L).to_int()
            temp_data[byte + 1] = ((temp >> 8) & 255L).to_int()
            byte += 2
          }
        } else {
          let rot = channels[byte_group >> 2] >> 4
          let delta = deltas[byte_group * attr_count + elem].to_int64() |
            (deltas[(byte_group + 1) * attr_count + elem].to_int64() << 8) |
            (deltas[(byte_group + 2) * attr_count + elem].to_int64() << 16) |
            (deltas[(byte_group + 3) * attr_count + elem].to_int64() << 24)
          let rotated = if rot == 0 {
            delta
          } else {
            ((delta >> rot) | (delta << (32 - rot))) & 4294967295L
          }
          let prev = temp_data[byte_group].to_int64() |
            (temp_data[byte_group + 1].to_int64() << 8) |
            (temp_data[byte_group + 2].to_int64() << 16) |
            (temp_data[byte_group + 3].to_int64() << 24)
          let temp = (prev ^ rotated) & 4294967295L
          let mut j = 0
          while j < 4 {
            let b = ((temp >> (j * 8)) & 255L).to_int()
            target[dst_elem * stride + byte_group + j] = b
            temp_data[byte_group + j] = b
            j += 1
          }
        }
        byte_group += 4
      }
      elem += 1
    }
    dst_base += attr_count
  }
  if src_offs != len - tail_pad {
    return -3
  }
  0
}

///|
/// `meshopt_decodeIndexBuffer` (versions 0 and 1, triangle lists).
#cfg(target = "native")
fn meshopt_decode_index(
  target : Array[Int32],
  count : Int32,
  stride : Int32,
  source : Array[Int32],
) -> Int32 {
  if stride != 2 && stride != 4 {
    return -100
  }
  if count % 3 != 0 {
    return -100
  }
  let tri_count = count / 3
  let len = source.length()
  if len < 1 + tri_count + 16 {
    return -2
  }
  let header = source[0]
  if (header & 240) != 224 {
    return -1
  }
  let version = header & 15
  if version > 1 {
    return -1
  }
  let fecmax = if version >= 1 { 13 } else { 15 }
  let edgefifo : Array[Int64] = Array::make(32, 4294967295L)
  let vertexfifo : Array[Int64] = Array::make(16, 4294967295L)
  let mut edge_off = 0
  let mut vert_off = 0
  let mut next : Int64 = 0L
  let mut last : Int64 = 0L
  let mut code_offs = 1
  let mut data_offs = 1 + tri_count
  let data_safe_end = len - 16
  let codeaux_offs = data_safe_end
  let mut dst_offs = 0
  let mut tri = 0
  while tri < tri_count {
    let code = source[code_offs]
    code_offs += 1
    if code < 240 {
      let fe = (code >> 4) & 15
      let eidx = (edge_off - 1 - fe) & 15
      let a = edgefifo[eidx * 2]
      let b = edgefifo[eidx * 2 + 1]
      let fec = code & 15
      let c : Int64 = if fec < fecmax {
        if fec == 0 {
          let v = next
          next = (next + 1L) & 4294967295L
          vertexfifo[vert_off] = v
          vert_off = (vert_off + 1) & 15
          v
        } else {
          vertexfifo[(vert_off - 1 - fec) & 15]
        }
      } else {
        if data_offs > data_safe_end {
          return -2
        }
        if fec == 15 {
          let (value, new_offs) = meshopt_read_vbyte(source, data_offs)
          if value < 0L {
            return -2
          }
          data_offs = new_offs
          last = (last + meshopt_dezig(value)) & 4294967295L
        } else {
          last = (last + (fec * 2 - 27).to_int64()) & 4294967295L
        }
        vertexfifo[vert_off] = last
        vert_off = (vert_off + 1) & 15
        last
      }
      edgefifo[edge_off * 2] = c
      edgefifo[edge_off * 2 + 1] = b
      edge_off = (edge_off + 1) & 15
      edgefifo[edge_off * 2] = a
      edgefifo[edge_off * 2 + 1] = c
      edge_off = (edge_off + 1) & 15
      dst_offs = meshopt_write_index(target, dst_offs, stride, a)
      dst_offs = meshopt_write_index(target, dst_offs, stride, b)
      dst_offs = meshopt_write_index(target, dst_offs, stride, c)
    } else if code < 254 {
      let e = source[codeaux_offs + (code & 15)]
      let feb = (e >> 4) & 15
      let fec = e & 15
      let a = next
      next = (next + 1L) & 4294967295L
      let b : Int64 = if feb == 0 {
        let v = next
        next = (next + 1L) & 4294967295L
        v
      } else {
        vertexfifo[(vert_off - feb) & 15]
      }
      let c : Int64 = if fec == 0 {
        let v = next
        next = (next + 1L) & 4294967295L
        v
      } else {
        vertexfifo[(vert_off - fec) & 15]
      }
      dst_offs = meshopt_write_index(target, dst_offs, stride, a)
      dst_offs = meshopt_write_index(target, dst_offs, stride, b)
      dst_offs = meshopt_write_index(target, dst_offs, stride, c)
      vertexfifo[vert_off] = a
      vert_off = (vert_off + 1) & 15
      if feb == 0 {
        vertexfifo[vert_off] = b
        vert_off = (vert_off + 1) & 15
      }
      if fec == 0 {
        vertexfifo[vert_off] = c
        vert_off = (vert_off + 1) & 15
      }
      edgefifo[edge_off * 2] = b
      edgefifo[edge_off * 2 + 1] = a
      edge_off = (edge_off + 1) & 15
      edgefifo[edge_off * 2] = c
      edgefifo[edge_off * 2 + 1] = b
      edge_off = (edge_off + 1) & 15
      edgefifo[edge_off * 2] = a
      edgefifo[edge_off * 2 + 1] = c
      edge_off = (edge_off + 1) & 15
    } else {
      if data_offs > data_safe_end {
        return -2
      }
      let e = source[data_offs]
      data_offs += 1
      let feb = (e >> 4) & 15
      let fec = e & 15
      if e == 0 {
        next = 0L
      }
      let a : Int64 = if code == 254 {
        let v = next
        next = (next + 1L) & 4294967295L
        v
      } else {
        let (value, new_offs) = meshopt_read_vbyte(source, data_offs)
        if value < 0L {
          return -2
        }
        data_offs = new_offs
        last = (last + meshopt_dezig(value)) & 4294967295L
        last
      }
      let b : Int64 = if feb == 0 {
        let v = next
        next = (next + 1L) & 4294967295L
        v
      } else if feb == 15 {
        let (value, new_offs) = meshopt_read_vbyte(source, data_offs)
        if value < 0L {
          return -2
        }
        data_offs = new_offs
        last = (last + meshopt_dezig(value)) & 4294967295L
        last
      } else {
        vertexfifo[(vert_off - feb) & 15]
      }
      let c : Int64 = if fec == 0 {
        let v = next
        next = (next + 1L) & 4294967295L
        v
      } else if fec == 15 {
        let (value, new_offs) = meshopt_read_vbyte(source, data_offs)
        if value < 0L {
          return -2
        }
        data_offs = new_offs
        last = (last + meshopt_dezig(value)) & 4294967295L
        last
      } else {
        vertexfifo[(vert_off - fec) & 15]
      }
      dst_offs = meshopt_write_index(target, dst_offs, stride, a)
      dst_offs = meshopt_write_index(target, dst_offs, stride, b)
      dst_offs = meshopt_write_index(target, dst_offs, stride, c)
      vertexfifo[vert_off] = a
      vert_off = (vert_off + 1) & 15
      if feb == 0 || feb == 15 {
        vertexfifo[vert_off] = b
        vert_off = (vert_off + 1) & 15
      }
      if fec == 0 || fec == 15 {
        vertexfifo[vert_off] = c
        vert_off = (vert_off + 1) & 15
      }
      edgefifo[edge_off * 2] = b
      edgefifo[edge_off * 2 + 1] = a
      edge_off = (edge_off + 1) & 15
      edgefifo[edge_off * 2] = c
      edgefifo[edge_off * 2 + 1] = b
      edge_off = (edge_off + 1) & 15
      edgefifo[edge_off * 2] = a
      edgefifo[edge_off * 2 + 1] = c
      edge_off = (edge_off + 1) & 15
    }
    tri += 1
  }
  if data_offs != data_safe_end {
    return -3
  }
  0
}

///|
/// `meshopt_decodeIndexSequence` (versions 0 and 1).
#cfg(target = "native")
fn meshopt_decode_sequence(
  target : Array[Int32],
  count : Int32,
  stride : Int32,
  source : Array[Int32],
) -> Int32 {
  if stride != 2 && stride != 4 {
    return -100
  }
  let len = source.length()
  if len < 1 + count + 4 {
    return -2
  }
  let header = source[0]
  if (header & 240) != 208 {
    return -1
  }
  let version = header & 15
  if version > 1 {
    return -1
  }
  let mut data_offs = 1
  let safe_end = len - 4
  let lasts : Array[Int64] = [0L, 0L]
  let mut i = 0
  while i < count {
    if data_offs >= safe_end {
      return -2
    }
    let (value, new_offs) = meshopt_read_vbyte(source, data_offs)
    if value < 0L {
      return -2
    }
    data_offs = new_offs
    let which = (value & 1L).to_int()
    let updated = (lasts[which] + meshopt_dezig(value >> 1)) & 4294967295L
    lasts[which] = updated
    ignore(meshopt_write_index(target, i * stride, stride, updated))
    i += 1
  }
  if data_offs != safe_end {
    return -3
  }
  0
}

///|
/// Shared core for the sync/async twins: validates the glTF dispatch
/// parameters (unknown mode is upstream's table-lookup assertion),
/// allocates `count * stride` zeroed bytes and decodes into them.
/// Returns the bytes plus an upstream error code (0 on success).
#cfg(target = "native")
fn meshopt_decode_gltf(
  count_v : JsValue,
  stride_v : JsValue,
  source : JsValue,
  mode_v : JsValue,
  filter_v : JsValue,
) -> (Array[Int32], Int32) {
  let mode = meshopt_js_string(mode_v)
  let filter = meshopt_js_string(filter_v)
  let known_mode = match mode {
    Some("ATTRIBUTES") => true
    Some("TRIANGLES") => true
    Some("INDICES") => true
    _ => false
  }
  if !known_mode {
    return ([], -100)
  }
  let count = meshopt_js_int(count_v)
  let stride = meshopt_js_int(stride_v)
  if count < 0 || stride < 0 {
    return ([], -100)
  }
  let total = count.to_int64() * stride.to_int64()
  if total > 2147483647L {
    return ([], -100)
  }
  let source_bytes = gltf_native_buffer_bytes(source)
  let target : Array[Int32] = Array::make(total.to_int(), 0)
  let code = match mode {
    Some("ATTRIBUTES") => {
      let vc = meshopt_decode_vertex(target, count, stride, source_bytes)
      if vc != 0 {
        vc
      } else {
        let fstr = match filter {
          Some(s) => s
          None => ""
        }
        if fstr == "OCTAHEDRAL" {
          if stride != 4 && stride != 8 {
            -100
          } else {
            meshopt_filter_oct(target, count, stride)
            0
          }
        } else if fstr == "QUATERNION" {
          if stride != 8 {
            -100
          } else {
            meshopt_filter_quat(target, count)
            0
          }
        } else if fstr == "EXPONENTIAL" {
          if stride % 4 != 0 {
            -100
          } else {
            meshopt_filter_exp(target, count, stride)
            0
          }
        } else if fstr == "COLOR" {
          if stride != 4 && stride != 8 {
            -100
          } else {
            meshopt_filter_color(target, count, stride)
            0
          }
        } else {
          // NONE, missing, or an unknown filter name: upstream's JS
          // table lookup yields no filter function and decoding proceeds
          // unfiltered.
          0
        }
      }
    }
    Some("TRIANGLES") => meshopt_decode_index(target, count, stride, source_bytes)
    Some("INDICES") => meshopt_decode_sequence(target, count, stride, source_bytes)
    _ => -100
  }
  (target, code)
}

///|
/// `decoder.decodeGltfBufferAsync( count, stride, source, mode, filter )`:
/// the native decoder is built in, so the decoder argument is ignored and
/// the promise settles immediately (rejected with upstream's
/// `Malformed buffer data: <code>` error on malformed input, as the JS
/// decoder's promise rejects when its worker/decode step throws).
#cfg(target = "native")
fn gltf_meshopt_decode_async(
  decoder : JsValue,
  count : JsValue,
  stride : JsValue,
  source : JsValue,
  mode : JsValue,
  filter : JsValue,
) -> AddonPromise {
  ignore(decoder)
  let (bytes, code) = meshopt_decode_gltf(count, stride, source, mode, filter)
  if code != 0 {
    @utils.AddonPromise::reject(
      @utils.addon_new_error(meshopt_error_message(code)),
    )
  } else {
    @utils.AddonPromise::resolve(
      JsValue::of(@core.TypedArray::uint8(bytes)),
    )
  }
}

///|
/// `decoder.ready`: the native decoder needs no initialisation, so this
/// is an already-resolved promise, as the JS decoder's `ready` is once its
/// WASM instance has loaded.
#cfg(target = "native")
fn gltf_meshopt_ready(decoder : JsValue) -> AddonPromise {
  ignore(decoder)
  @utils.AddonPromise::resolve(JsValue::Undefined)
}

///|
/// `new ArrayBuffer( count * stride )` filled by
/// `decoder.decodeGltfBuffer( ... )`. Throws (aborts) with upstream's
/// error text on malformed input, mirroring the JS decoder.
#cfg(target = "native")
fn gltf_meshopt_decode_sync(
  decoder : JsValue,
  count : JsValue,
  stride : JsValue,
  source : JsValue,
  mode : JsValue,
  filter : JsValue,
) -> JsValue {
  ignore(decoder)
  let (bytes, code) = meshopt_decode_gltf(count, stride, source, mode, filter)
  if code != 0 {
    abort(meshopt_error_message(code))
  }
  gltf_native_buffer_value(bytes)
}
