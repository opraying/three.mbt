// renderers/webgpu/nodes/WGSLNodeFunction.js. The regular expressions run in JS, so
// their semantics (`\s`, the `i`/`g` flags, lazy matching) are upstream's.

///|
/// The WGSL-specific parts of a parsed function, stored as the `NodeFunction` payload.
pub(all) struct WGSLNodeFunction {
  mut inputs_code : String
  mut block_code : String
  mut output_type : String
}

///|
/// `parse( source )` of WGSLNodeFunction.js, verbatim (with its `wgslTypeLib`):
/// `[ type, [ [ type, name ] ], name, inputsCode, blockCode, outputType ]`, or `null`
/// when the source is not a WGSL function. An input type upstream maps to `undefined`
/// is the string `'undefined'`.
#cfg(target="js")
extern "js" fn _wgsl_node_function_parse(source : String) -> @core.JsValue =
  #|( source ) => {
  #|  const declarationRegexp = /^[fn]*\s*([a-z_0-9]+)?\s*\(([\s\S]*?)\)\s*[\-\>]*\s*([a-z_0-9]+(?:<[\s\S]+?>)?)/i;
  #|  const propertiesRegexp = /([a-z_0-9]+)\s*:\s*([a-z_0-9]+(?:<[\s\S]+?>)?)/ig;
  #|  const wgslTypeLib = {
  #|    'f32': 'float', 'i32': 'int', 'u32': 'uint', 'bool': 'bool',
  #|    'vec2<f32>': 'vec2', 'vec2<i32>': 'ivec2', 'vec2<u32>': 'uvec2', 'vec2<bool>': 'bvec2',
  #|    'vec2f': 'vec2', 'vec2i': 'ivec2', 'vec2u': 'uvec2', 'vec2b': 'bvec2',
  #|    'vec3<f32>': 'vec3', 'vec3<i32>': 'ivec3', 'vec3<u32>': 'uvec3', 'vec3<bool>': 'bvec3',
  #|    'vec3f': 'vec3', 'vec3i': 'ivec3', 'vec3u': 'uvec3', 'vec3b': 'bvec3',
  #|    'vec4<f32>': 'vec4', 'vec4<i32>': 'ivec4', 'vec4<u32>': 'uvec4', 'vec4<bool>': 'bvec4',
  #|    'vec4f': 'vec4', 'vec4i': 'ivec4', 'vec4u': 'uvec4', 'vec4b': 'bvec4',
  #|    'mat2x2<f32>': 'mat2', 'mat2x2f': 'mat2',
  #|    'mat3x3<f32>': 'mat3', 'mat3x3f': 'mat3',
  #|    'mat4x4<f32>': 'mat4', 'mat4x4f': 'mat4',
  #|    'sampler': 'sampler', 'sampler_comparison': 'samplerComparison',
  #|    'texture_1d': 'texture',
  #|    'texture_2d': 'texture', 'texture_2d_array': 'texture', 'texture_multisampled_2d': 'cubeTexture',
  #|    'texture_depth_2d': 'depthTexture', 'texture_depth_2d_array': 'depthTexture',
  #|    'texture_depth_multisampled_2d': 'depthTexture', 'texture_depth_cube': 'depthTexture',
  #|    'texture_depth_cube_array': 'depthTexture',
  #|    'texture_3d': 'texture3D',
  #|    'texture_cube': 'cubeTexture', 'texture_cube_array': 'cubeTexture',
  #|    'texture_storage_1d': 'storageTexture', 'texture_storage_2d': 'storageTexture',
  #|    'texture_storage_2d_array': 'storageTexture', 'texture_storage_3d': 'storageTexture'
  #|  };
  #|  source = source.replace( /^(?:\s*\/\/[^\r\n]*|\s*\/\*[\s\S]*?\*\/|\s*)+/, '' );
  #|  const declaration = source.match( declarationRegexp );
  #|  if ( declaration !== null && declaration.length === 4 ) {
  #|    const inputsCode = declaration[ 2 ];
  #|    const propsMatches = [];
  #|    let match = null;
  #|    while ( ( match = propertiesRegexp.exec( inputsCode ) ) !== null ) {
  #|      propsMatches.push( { name: match[ 1 ], type: match[ 2 ] } );
  #|    }
  #|    const inputs = [];
  #|    for ( let i = 0; i < propsMatches.length; i ++ ) {
  #|      const { name, type } = propsMatches[ i ];
  #|      let resolvedType = type;
  #|      if ( resolvedType.startsWith( 'ptr' ) ) {
  #|        resolvedType = 'pointer';
  #|      } else {
  #|        if ( resolvedType.startsWith( 'texture' ) ) {
  #|          resolvedType = type.split( '<' )[ 0 ];
  #|        }
  #|        resolvedType = wgslTypeLib[ resolvedType ];
  #|      }
  #|      inputs.push( [ String( resolvedType ), name ] );
  #|    }
  #|    const blockCode = source.substring( declaration[ 0 ].length );
  #|    const outputType = declaration[ 3 ] || 'void';
  #|    const name = declaration[ 1 ] !== undefined ? declaration[ 1 ] : '';
  #|    const type = wgslTypeLib[ outputType ] || outputType;
  #|    return [ type, inputs, name, inputsCode, blockCode, outputType ];
  #|  }
  #|  return null;
  #|}

///|
#cfg(target="js")
extern "js" fn _wgsl_node_function_get(
  value : @core.JsValue,
  i : Int32,
) -> @core.JsValue = "(a, i) => a[ i ]"

///|
#cfg(target="js")
extern "js" fn _wgsl_node_function_length(value : @core.JsValue) -> Int32 = "(a) => a.length"

///|
#cfg(target="js")
extern "js" fn _wgsl_node_function_trim(s : String) -> String = "(s) => s.trim()"

///|
/// `new WGSLNodeFunction( source )`: parses a WGSL function declaration.
pub fn WGSLNodeFunction::new(source : String) -> @nodes.NodeFunction {
  let parsed = _wgsl_node_function_parse(source)
  if parsed.is_null() {
    abort("THREE.WGSLNodeFunction: Function is not a WGSL code.")
  }
  let get = fn(i : Int32) -> String {
    _wgsl_node_function_get(parsed, i).cast()
  }
  let js_inputs = _wgsl_node_function_get(parsed, 1)
  let inputs = []
  for i in 0..<_wgsl_node_function_length(js_inputs) {
    let input = _wgsl_node_function_get(js_inputs, i)
    inputs.push(
      @nodes.NodeFunctionInput::new(
        _wgsl_node_function_get(input, 0).cast(),
        _wgsl_node_function_get(input, 1).cast(),
      ),
    )
  }
  let f = @nodes.NodeFunction::new(get(0), inputs, name=get(2))
  let payload : WGSLNodeFunction = {
    inputs_code: get(3),
    block_code: get(4),
    output_type: get(5),
  }
  f.payload = @core.JsValue::of(payload)
  f.get_code_impl = Some(WGSLNodeFunction::get_code)
  f
}

///|
/// The WGSL payload of a function parsed by `WGSLNodeFunction::new`.
pub fn WGSLNodeFunction::of(f : @nodes.NodeFunction) -> WGSLNodeFunction {
  f.payload.cast()
}

///|
/// `getCode( name = this.name )`.
fn WGSLNodeFunction::get_code(f : @nodes.NodeFunction, name : String) -> String {
  let self = WGSLNodeFunction::of(f)
  let output_type = if self.output_type != "void" {
    "-> " + self.output_type
  } else {
    ""
  }
  "fn \{name} ( \{_wgsl_node_function_trim(self.inputs_code)} ) \{output_type}" +
  self.block_code
}

///|
#cfg(target="native")
fn _wgsl_node_function_parse(source : String) -> @core.JsValue {
  _wgsl_parse_impl(source)
}

///|
#cfg(target="native")
fn _wgsl_is_word_char(c : Char) -> Bool {
  (c >= 'a' && c <= 'z') ||
  (c >= 'A' && c <= 'Z') ||
  (c >= '0' && c <= '9') ||
  c == '_'
}

///|
#cfg(target="native")
fn _wgsl_parse_type_lib(type_name : String) -> String? {
  match type_name {
    "f32" => Some("float")
    "i32" => Some("int")
    "u32" => Some("uint")
    "bool" => Some("bool")
    "vec2<f32>" | "vec2f" => Some("vec2")
    "vec2<i32>" | "vec2i" => Some("ivec2")
    "vec2<u32>" | "vec2u" => Some("uvec2")
    "vec2<bool>" | "vec2b" => Some("bvec2")
    "vec3<f32>" | "vec3f" => Some("vec3")
    "vec3<i32>" | "vec3i" => Some("ivec3")
    "vec3<u32>" | "vec3u" => Some("uvec3")
    "vec3<bool>" | "vec3b" => Some("bvec3")
    "vec4<f32>" | "vec4f" => Some("vec4")
    "vec4<i32>" | "vec4i" => Some("ivec4")
    "vec4<u32>" | "vec4u" => Some("uvec4")
    "vec4<bool>" | "vec4b" => Some("bvec4")
    "mat2x2<f32>" | "mat2x2f" => Some("mat2")
    "mat3x3<f32>" | "mat3x3f" => Some("mat3")
    "mat4x4<f32>" | "mat4x4f" => Some("mat4")
    "sampler" => Some("sampler")
    "sampler_comparison" => Some("samplerComparison")
    "texture_1d" | "texture_2d" | "texture_2d_array" => Some("texture")
    "texture_multisampled_2d" | "texture_cube" | "texture_cube_array" =>
      Some("cubeTexture")
    "texture_depth_2d"
    | "texture_depth_2d_array"
    | "texture_depth_multisampled_2d"
    | "texture_depth_cube"
    | "texture_depth_cube_array" => Some("depthTexture")
    "texture_3d" => Some("texture3D")
    "texture_storage_1d"
    | "texture_storage_2d"
    | "texture_storage_2d_array"
    | "texture_storage_3d" => Some("storageTexture")
    _ => None
  }
}

///|
#cfg(target="native")
fn _wgsl_parse_impl(source : String) -> @core.JsValue {
  let cs : Array[Char] = source.iter().collect()
  let mut i = 0
  // Strip leading whitespace and comments.
  let mut stripping = true
  while stripping {
    stripping = false
    while i < cs.length() &&
          (
            cs[i] == ' ' ||
            cs[i] == '\t' ||
            cs[i] == '\n' ||
            cs[i] == '\r' ||
            cs[i] == '\u{0C}' ||
            cs[i] == '\u{0B}'
          ) {
      i += 1
      stripping = true
    }
    if i + 1 < cs.length() && cs[i] == '/' && cs[i + 1] == '/' {
      while i < cs.length() && cs[i] != '\n' {
        i += 1
      }
      stripping = true
    } else if i + 1 < cs.length() && cs[i] == '/' && cs[i + 1] == '*' {
      i += 2
      while i + 1 < cs.length() && !(cs[i] == '*' && cs[i + 1] == '/') {
        i += 1
      }
      i += 2
      stripping = true
    }
  }
  // `[fn]*` prefix (upstream quirk: any run of f/n chars).
  while i < cs.length() && (cs[i] == 'f' || cs[i] == 'n') {
    i += 1
  }
  while i < cs.length() &&
        (cs[i] == ' ' || cs[i] == '\t' || cs[i] == '\n' || cs[i] == '\r') {
    i += 1
  }
  let word_at : (Int32) -> (String, Int32) = start => {
    let sb = StringBuilder()
    let mut j = start
    while j < cs.length() && _wgsl_is_word_char(cs[j]) {
      sb.write_char(cs[j])
      j += 1
    }
    (sb.to_string(), j)
  }
  let (name, after_name) = word_at(i)
  i = after_name
  while i < cs.length() &&
        (cs[i] == ' ' || cs[i] == '\t' || cs[i] == '\n' || cs[i] == '\r') {
    i += 1
  }
  if i >= cs.length() || cs[i] != '(' {
    return @core.JsValue::Null
  }
  i += 1
  let inputs_start = i
  while i < cs.length() && cs[i] != ')' {
    i += 1
  }
  if i >= cs.length() {
    return @core.JsValue::Null
  }
  let inputs_code = {
    let sb = StringBuilder()
    for k in inputs_start..<i {
      sb.write_char(cs[k])
    }
    sb.to_string()
  }
  i += 1
  // [\-\>]* then output type
  while i < cs.length() &&
        (
          cs[i] == ' ' ||
          cs[i] == '\t' ||
          cs[i] == '\n' ||
          cs[i] == '\r' ||
          cs[i] == '-' ||
          cs[i] == '>'
        ) {
    i += 1
  }
  let (output_type, after_type) = word_at(i)
  i = after_type
  if i < cs.length() && cs[i] == '<' {
    while i < cs.length() && cs[i] != '>' {
      i += 1
    }
    if i < cs.length() {
      i += 1
    }
  }
  let full_output_type = {
    let sb = StringBuilder()
    let start_type = i - output_type.iter().count()
    ignore(start_type)
    sb.write_string(output_type)
    if i > after_type {
      for k in after_type..<i {
        sb.write_char(cs[k])
      }
    }
    sb.to_string()
  }
  // Inputs: name : type pairs.
  let inputs : Array[@core.JsValue] = []
  let ics : Array[Char] = inputs_code.iter().collect()
  let mut j = 0
  while j < ics.length() {
    if !_wgsl_is_word_char(ics[j]) {
      j += 1
      continue
    }
    let name_sb = StringBuilder()
    while j < ics.length() && _wgsl_is_word_char(ics[j]) {
      name_sb.write_char(ics[j])
      j += 1
    }
    let input_name = name_sb.to_string()
    let mut k = j
    while k < ics.length() &&
          (ics[k] == ' ' || ics[k] == '\t' || ics[k] == '\n' || ics[k] == '\r') {
      k += 1
    }
    if k >= ics.length() || ics[k] != ':' {
      continue
    }
    k += 1
    while k < ics.length() &&
          (ics[k] == ' ' || ics[k] == '\t' || ics[k] == '\n' || ics[k] == '\r') {
      k += 1
    }
    let type_sb = StringBuilder()
    while k < ics.length() && _wgsl_is_word_char(ics[k]) {
      type_sb.write_char(ics[k])
      k += 1
    }
    if k < ics.length() && ics[k] == '<' {
      type_sb.write_char('<')
      k += 1
      while k < ics.length() && ics[k] != '>' {
        type_sb.write_char(ics[k])
        k += 1
      }
      if k < ics.length() {
        type_sb.write_char('>')
        k += 1
      }
    }
    let raw_type = type_sb.to_string()
    if raw_type == "" {
      j = k
      continue
    }
    let resolved = if raw_type.has_prefix("ptr") {
      "pointer"
    } else {
      let base = if raw_type.has_prefix("texture") {
        let rcs : Array[Char] = raw_type.iter().collect()
        let mut cut = rcs.length()
        let mut ci = 0
        while ci < rcs.length() {
          if rcs[ci] == '<' && cut == rcs.length() {
            cut = ci
          }
          ci += 1
        }
        let sb = StringBuilder()
        for ci2 in 0..<cut {
          sb.write_char(rcs[ci2])
        }
        sb.to_string()
      } else {
        raw_type
      }
      match _wgsl_parse_type_lib(base) {
        Some(mapped) => mapped
        None => "undefined"
      }
    }
    inputs.push(
      @core.JsValue::ArrV([
        @core.JsValue::StrV(resolved),
        @core.JsValue::StrV(input_name),
      ]),
    )
    j = k
  }
  let block_code = {
    let sb = StringBuilder()
    for k in i..<cs.length() {
      sb.write_char(cs[k])
    }
    sb.to_string()
  }
  let out_type = if full_output_type == "" { "void" } else { full_output_type }
  let mapped_output = match _wgsl_parse_type_lib(full_output_type) {
    Some(mapped) => mapped
    None => full_output_type
  }
  @core.JsValue::ArrV([
    @core.JsValue::StrV(mapped_output),
    @core.JsValue::ArrV(inputs),
    @core.JsValue::StrV(name),
    @core.JsValue::StrV(inputs_code),
    @core.JsValue::StrV(block_code),
    @core.JsValue::StrV(out_type),
  ])
}

///|
#cfg(target="native")
fn _wgsl_node_function_get(value : @core.JsValue, i : Int32) -> @core.JsValue {
  match value {
    @core.JsValue::ArrV(items) =>
      if i >= 0 && i < items.length() {
        items[i]
      } else {
        @core.JsValue::Undefined
      }
    _ => @core.JsValue::Undefined
  }
}

///|
#cfg(target="native")
fn _wgsl_node_function_length(value : @core.JsValue) -> Int32 {
  match value {
    @core.JsValue::ArrV(items) => items.length()
    _ => 0
  }
}

///|
#cfg(target="native")
fn _wgsl_node_function_trim(s : String) -> String {
  s.trim().to_owned()
}
