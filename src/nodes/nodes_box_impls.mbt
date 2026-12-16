// Native identity boxing for nodes-package structs (see @core.jsbox_wrap_value).

///|
#cfg(target = "native")
let _bufferAttributeNode_box_store : Array[BufferAttributeNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for BufferAttributeNode with fn js_box(self : BufferAttributeNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_bufferAttributeNode_box_store, self, "BufferAttributeNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for BufferAttributeNode with fn js_unbox(v : @core.JsValue) -> BufferAttributeNode {
  @core.jsbox_unwrap_value(_bufferAttributeNode_box_store, v)
}

///|
#cfg(target = "native")
let _bufferNode_box_store : Array[BufferNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for BufferNode with fn js_box(self : BufferNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_bufferNode_box_store, self, "BufferNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for BufferNode with fn js_unbox(v : @core.JsValue) -> BufferNode {
  @core.jsbox_unwrap_value(_bufferNode_box_store, v)
}

///|
#cfg(target = "native")
let _builtinNode_box_store : Array[BuiltinNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for BuiltinNode with fn js_box(self : BuiltinNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_builtinNode_box_store, self, "BuiltinNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for BuiltinNode with fn js_unbox(v : @core.JsValue) -> BuiltinNode {
  @core.jsbox_unwrap_value(_builtinNode_box_store, v)
}

///|
#cfg(target = "native")
let _clippingNode_box_store : Array[ClippingNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for ClippingNode with fn js_box(self : ClippingNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_clippingNode_box_store, self, "ClippingNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for ClippingNode with fn js_unbox(v : @core.JsValue) -> ClippingNode {
  @core.jsbox_unwrap_value(_clippingNode_box_store, v)
}

///|
#cfg(target = "native")
let _cubeTextureNode_box_store : Array[CubeTextureNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for CubeTextureNode with fn js_box(self : CubeTextureNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_cubeTextureNode_box_store, self, "CubeTextureNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for CubeTextureNode with fn js_unbox(v : @core.JsValue) -> CubeTextureNode {
  @core.jsbox_unwrap_value(_cubeTextureNode_box_store, v)
}

///|
#cfg(target = "native")
let _previousInstanceMatrixNode_box_store : Array[PreviousInstanceMatrixNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for PreviousInstanceMatrixNode with fn js_box(self : PreviousInstanceMatrixNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_previousInstanceMatrixNode_box_store, self, "PreviousInstanceMatrixNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for PreviousInstanceMatrixNode with fn js_unbox(v : @core.JsValue) -> PreviousInstanceMatrixNode {
  @core.jsbox_unwrap_value(_previousInstanceMatrixNode_box_store, v)
}

///|
#cfg(target = "native")
let _materialNode_box_store : Array[MaterialNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for MaterialNode with fn js_box(self : MaterialNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_materialNode_box_store, self, "MaterialNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for MaterialNode with fn js_unbox(v : @core.JsValue) -> MaterialNode {
  @core.jsbox_unwrap_value(_materialNode_box_store, v)
}

///|
#cfg(target = "native")
let _materialReferenceNode_box_store : Array[MaterialReferenceNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for MaterialReferenceNode with fn js_box(self : MaterialReferenceNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_materialReferenceNode_box_store, self, "MaterialReferenceNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for MaterialReferenceNode with fn js_unbox(v : @core.JsValue) -> MaterialReferenceNode {
  @core.jsbox_unwrap_value(_materialReferenceNode_box_store, v)
}

///|
#cfg(target = "native")
let _modelNode_box_store : Array[ModelNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for ModelNode with fn js_box(self : ModelNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_modelNode_box_store, self, "ModelNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for ModelNode with fn js_unbox(v : @core.JsValue) -> ModelNode {
  @core.jsbox_unwrap_value(_modelNode_box_store, v)
}

///|
#cfg(target = "native")
let _object3DNode_box_store : Array[Object3DNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for Object3DNode with fn js_box(self : Object3DNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_object3DNode_box_store, self, "Object3DNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for Object3DNode with fn js_unbox(v : @core.JsValue) -> Object3DNode {
  @core.jsbox_unwrap_value(_object3DNode_box_store, v)
}

///|
#cfg(target = "native")
let _pointUVNode_box_store : Array[PointUVNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for PointUVNode with fn js_box(self : PointUVNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_pointUVNode_box_store, self, "PointUVNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for PointUVNode with fn js_unbox(v : @core.JsValue) -> PointUVNode {
  @core.jsbox_unwrap_value(_pointUVNode_box_store, v)
}

///|
#cfg(target = "native")
let _contextSetup_box_store : Array[ContextSetup] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for ContextSetup with fn js_box(self : ContextSetup) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_contextSetup_box_store, self, "ContextSetup")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for ContextSetup with fn js_unbox(v : @core.JsValue) -> ContextSetup {
  @core.jsbox_unwrap_value(_contextSetup_box_store, v)
}

///|
#cfg(target = "native")
let _referenceAttributeNode_box_store : Array[ReferenceAttributeNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for ReferenceAttributeNode with fn js_box(self : ReferenceAttributeNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_referenceAttributeNode_box_store, self, "ReferenceAttributeNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for ReferenceAttributeNode with fn js_unbox(v : @core.JsValue) -> ReferenceAttributeNode {
  @core.jsbox_unwrap_value(_referenceAttributeNode_box_store, v)
}

///|
#cfg(target = "native")
let _referenceBufferAttributeNode_box_store : Array[ReferenceBufferAttributeNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for ReferenceBufferAttributeNode with fn js_box(self : ReferenceBufferAttributeNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_referenceBufferAttributeNode_box_store, self, "ReferenceBufferAttributeNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for ReferenceBufferAttributeNode with fn js_unbox(v : @core.JsValue) -> ReferenceBufferAttributeNode {
  @core.jsbox_unwrap_value(_referenceBufferAttributeNode_box_store, v)
}

///|
#cfg(target = "native")
let _referenceBaseNode_box_store : Array[ReferenceBaseNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for ReferenceBaseNode with fn js_box(self : ReferenceBaseNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_referenceBaseNode_box_store, self, "ReferenceBaseNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for ReferenceBaseNode with fn js_unbox(v : @core.JsValue) -> ReferenceBaseNode {
  @core.jsbox_unwrap_value(_referenceBaseNode_box_store, v)
}

///|
#cfg(target = "native")
let _referenceElementNode_box_store : Array[ReferenceElementNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for ReferenceElementNode with fn js_box(self : ReferenceElementNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_referenceElementNode_box_store, self, "ReferenceElementNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for ReferenceElementNode with fn js_unbox(v : @core.JsValue) -> ReferenceElementNode {
  @core.jsbox_unwrap_value(_referenceElementNode_box_store, v)
}

///|
#cfg(target = "native")
let _referenceNode_box_store : Array[ReferenceNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for ReferenceNode with fn js_box(self : ReferenceNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_referenceNode_box_store, self, "ReferenceNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for ReferenceNode with fn js_unbox(v : @core.JsValue) -> ReferenceNode {
  @core.jsbox_unwrap_value(_referenceNode_box_store, v)
}

///|
#cfg(target = "native")
let _rendererReferenceNode_box_store : Array[RendererReferenceNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for RendererReferenceNode with fn js_box(self : RendererReferenceNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_rendererReferenceNode_box_store, self, "RendererReferenceNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for RendererReferenceNode with fn js_unbox(v : @core.JsValue) -> RendererReferenceNode {
  @core.jsbox_unwrap_value(_rendererReferenceNode_box_store, v)
}

///|
#cfg(target = "native")
let _storageBufferNode_box_store : Array[StorageBufferNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for StorageBufferNode with fn js_box(self : StorageBufferNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_storageBufferNode_box_store, self, "StorageBufferNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for StorageBufferNode with fn js_unbox(v : @core.JsValue) -> StorageBufferNode {
  @core.jsbox_unwrap_value(_storageBufferNode_box_store, v)
}

///|
#cfg(target = "native")
let _storageTexture3DNode_box_store : Array[StorageTexture3DNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for StorageTexture3DNode with fn js_box(self : StorageTexture3DNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_storageTexture3DNode_box_store, self, "StorageTexture3DNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for StorageTexture3DNode with fn js_unbox(v : @core.JsValue) -> StorageTexture3DNode {
  @core.jsbox_unwrap_value(_storageTexture3DNode_box_store, v)
}

///|
#cfg(target = "native")
let _storageTextureNode_box_store : Array[StorageTextureNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for StorageTextureNode with fn js_box(self : StorageTextureNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_storageTextureNode_box_store, self, "StorageTextureNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for StorageTextureNode with fn js_unbox(v : @core.JsValue) -> StorageTextureNode {
  @core.jsbox_unwrap_value(_storageTextureNode_box_store, v)
}

///|
#cfg(target = "native")
let _texture3DNode_box_store : Array[Texture3DNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for Texture3DNode with fn js_box(self : Texture3DNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_texture3DNode_box_store, self, "Texture3DNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for Texture3DNode with fn js_unbox(v : @core.JsValue) -> Texture3DNode {
  @core.jsbox_unwrap_value(_texture3DNode_box_store, v)
}

///|
#cfg(target = "native")
let _textureNode_box_store : Array[TextureNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for TextureNode with fn js_box(self : TextureNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_textureNode_box_store, self, "TextureNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for TextureNode with fn js_unbox(v : @core.JsValue) -> TextureNode {
  @core.jsbox_unwrap_value(_textureNode_box_store, v)
}

///|
#cfg(target = "native")
let _contextGetTextureLevel_box_store : Array[ContextGetTextureLevel] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for ContextGetTextureLevel with fn js_box(self : ContextGetTextureLevel) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_contextGetTextureLevel_box_store, self, "ContextGetTextureLevel")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for ContextGetTextureLevel with fn js_unbox(v : @core.JsValue) -> ContextGetTextureLevel {
  @core.jsbox_unwrap_value(_contextGetTextureLevel_box_store, v)
}

///|
#cfg(target = "native")
let _contextGetTextureGradient_box_store : Array[ContextGetTextureGradient] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for ContextGetTextureGradient with fn js_box(self : ContextGetTextureGradient) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_contextGetTextureGradient_box_store, self, "ContextGetTextureGradient")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for ContextGetTextureGradient with fn js_unbox(v : @core.JsValue) -> ContextGetTextureGradient {
  @core.jsbox_unwrap_value(_contextGetTextureGradient_box_store, v)
}

///|
#cfg(target = "native")
let _textureSizeNode_box_store : Array[TextureSizeNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for TextureSizeNode with fn js_box(self : TextureSizeNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_textureSizeNode_box_store, self, "TextureSizeNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for TextureSizeNode with fn js_unbox(v : @core.JsValue) -> TextureSizeNode {
  @core.jsbox_unwrap_value(_textureSizeNode_box_store, v)
}

///|
#cfg(target = "native")
let _uniformArrayElementNode_box_store : Array[UniformArrayElementNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for UniformArrayElementNode with fn js_box(self : UniformArrayElementNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_uniformArrayElementNode_box_store, self, "UniformArrayElementNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for UniformArrayElementNode with fn js_unbox(v : @core.JsValue) -> UniformArrayElementNode {
  @core.jsbox_unwrap_value(_uniformArrayElementNode_box_store, v)
}

///|
#cfg(target = "native")
let _uniformArrayNode_box_store : Array[UniformArrayNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for UniformArrayNode with fn js_box(self : UniformArrayNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_uniformArrayNode_box_store, self, "UniformArrayNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for UniformArrayNode with fn js_unbox(v : @core.JsValue) -> UniformArrayNode {
  @core.jsbox_unwrap_value(_uniformArrayNode_box_store, v)
}

///|
#cfg(target = "native")
let _userDataNode_box_store : Array[UserDataNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for UserDataNode with fn js_box(self : UserDataNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_userDataNode_box_store, self, "UserDataNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for UserDataNode with fn js_unbox(v : @core.JsValue) -> UserDataNode {
  @core.jsbox_unwrap_value(_userDataNode_box_store, v)
}

///|
#cfg(target = "native")
let _velocityNode_box_store : Array[VelocityNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for VelocityNode with fn js_box(self : VelocityNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_velocityNode_box_store, self, "VelocityNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for VelocityNode with fn js_unbox(v : @core.JsValue) -> VelocityNode {
  @core.jsbox_unwrap_value(_velocityNode_box_store, v)
}

///|
#cfg(target = "native")
let _vertexColorNode_box_store : Array[VertexColorNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for VertexColorNode with fn js_box(self : VertexColorNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_vertexColorNode_box_store, self, "VertexColorNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for VertexColorNode with fn js_unbox(v : @core.JsValue) -> VertexColorNode {
  @core.jsbox_unwrap_value(_vertexColorNode_box_store, v)
}

///|
#cfg(target = "native")
let _codeNode_box_store : Array[CodeNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for CodeNode with fn js_box(self : CodeNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_codeNode_box_store, self, "CodeNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for CodeNode with fn js_unbox(v : @core.JsValue) -> CodeNode {
  @core.jsbox_unwrap_value(_codeNode_box_store, v)
}

///|
#cfg(target = "native")
let _expressionNode_box_store : Array[ExpressionNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for ExpressionNode with fn js_box(self : ExpressionNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_expressionNode_box_store, self, "ExpressionNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for ExpressionNode with fn js_unbox(v : @core.JsValue) -> ExpressionNode {
  @core.jsbox_unwrap_value(_expressionNode_box_store, v)
}

///|
#cfg(target = "native")
let _functionCallNode_box_store : Array[FunctionCallNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for FunctionCallNode with fn js_box(self : FunctionCallNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_functionCallNode_box_store, self, "FunctionCallNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for FunctionCallNode with fn js_unbox(v : @core.JsValue) -> FunctionCallNode {
  @core.jsbox_unwrap_value(_functionCallNode_box_store, v)
}

///|
#cfg(target = "native")
let _functionNode_box_store : Array[FunctionNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for FunctionNode with fn js_box(self : FunctionNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_functionNode_box_store, self, "FunctionNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for FunctionNode with fn js_unbox(v : @core.JsValue) -> FunctionNode {
  @core.jsbox_unwrap_value(_functionNode_box_store, v)
}

///|
#cfg(target = "native")
let _animation_box_store : Array[Animation] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for Animation with fn js_box(self : Animation) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_animation_box_store, self, "Animation")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for Animation with fn js_unbox(v : @core.JsValue) -> Animation {
  @core.jsbox_unwrap_value(_animation_box_store, v)
}

///|
#cfg(target = "native")
let _attributeData_box_store : Array[AttributeData] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for AttributeData with fn js_box(self : AttributeData) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_attributeData_box_store, self, "AttributeData")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for AttributeData with fn js_unbox(v : @core.JsValue) -> AttributeData {
  @core.jsbox_unwrap_value(_attributeData_box_store, v)
}

///|
#cfg(target = "native")
let _attributes_box_store : Array[Attributes] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for Attributes with fn js_box(self : Attributes) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_attributes_box_store, self, "Attributes")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for Attributes with fn js_unbox(v : @core.JsValue) -> Attributes {
  @core.jsbox_unwrap_value(_attributes_box_store, v)
}

///|
#cfg(target = "native")
let _backend_box_store : Array[Backend] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for Backend with fn js_box(self : Backend) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_backend_box_store, self, "Backend")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for Backend with fn js_unbox(v : @core.JsValue) -> Backend {
  @core.jsbox_unwrap_value(_backend_box_store, v)
}

///|
#cfg(target = "native")
let _backgroundSceneData_box_store : Array[BackgroundSceneData] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for BackgroundSceneData with fn js_box(self : BackgroundSceneData) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_backgroundSceneData_box_store, self, "BackgroundSceneData")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for BackgroundSceneData with fn js_unbox(v : @core.JsValue) -> BackgroundSceneData {
  @core.jsbox_unwrap_value(_backgroundSceneData_box_store, v)
}

///|
#cfg(target = "native")
let _background_box_store : Array[Background] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for Background with fn js_box(self : Background) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_background_box_store, self, "Background")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for Background with fn js_unbox(v : @core.JsValue) -> Background {
  @core.jsbox_unwrap_value(_background_box_store, v)
}

///|
#cfg(target = "native")
let _bindGroup_box_store : Array[BindGroup] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for BindGroup with fn js_box(self : BindGroup) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_bindGroup_box_store, self, "BindGroup")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for BindGroup with fn js_unbox(v : @core.JsValue) -> BindGroup {
  @core.jsbox_unwrap_value(_bindGroup_box_store, v)
}

///|
#cfg(target = "native")
let _baseBinding_box_store : Array[BaseBinding] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for BaseBinding with fn js_box(self : BaseBinding) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_baseBinding_box_store, self, "BaseBinding")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for BaseBinding with fn js_unbox(v : @core.JsValue) -> BaseBinding {
  @core.jsbox_unwrap_value(_baseBinding_box_store, v)
}

///|
#cfg(target = "native")
let _binding_box_store : Array[Binding] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for Binding with fn js_box(self : Binding) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_binding_box_store, self, "Binding")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for Binding with fn js_unbox(v : @core.JsValue) -> Binding {
  @core.jsbox_unwrap_value(_binding_box_store, v)
}

///|
#cfg(target = "native")
let _bindingsRenderObjectData_box_store : Array[BindingsRenderObjectData] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for BindingsRenderObjectData with fn js_box(self : BindingsRenderObjectData) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_bindingsRenderObjectData_box_store, self, "BindingsRenderObjectData")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for BindingsRenderObjectData with fn js_unbox(v : @core.JsValue) -> BindingsRenderObjectData {
  @core.jsbox_unwrap_value(_bindingsRenderObjectData_box_store, v)
}

///|
#cfg(target = "native")
let _bindingsComputeData_box_store : Array[BindingsComputeData] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for BindingsComputeData with fn js_box(self : BindingsComputeData) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_bindingsComputeData_box_store, self, "BindingsComputeData")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for BindingsComputeData with fn js_unbox(v : @core.JsValue) -> BindingsComputeData {
  @core.jsbox_unwrap_value(_bindingsComputeData_box_store, v)
}

///|
#cfg(target = "native")
let _bindingsGroupData_box_store : Array[BindingsGroupData] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for BindingsGroupData with fn js_box(self : BindingsGroupData) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_bindingsGroupData_box_store, self, "BindingsGroupData")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for BindingsGroupData with fn js_unbox(v : @core.JsValue) -> BindingsGroupData {
  @core.jsbox_unwrap_value(_bindingsGroupData_box_store, v)
}

///|
#cfg(target = "native")
let _bindingsTextureData_box_store : Array[BindingsTextureData] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for BindingsTextureData with fn js_box(self : BindingsTextureData) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_bindingsTextureData_box_store, self, "BindingsTextureData")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for BindingsTextureData with fn js_unbox(v : @core.JsValue) -> BindingsTextureData {
  @core.jsbox_unwrap_value(_bindingsTextureData_box_store, v)
}

///|
#cfg(target = "native")
let _bindings_box_store : Array[Bindings] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for Bindings with fn js_box(self : Bindings) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_bindings_box_store, self, "Bindings")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for Bindings with fn js_unbox(v : @core.JsValue) -> Bindings {
  @core.jsbox_unwrap_value(_bindings_box_store, v)
}

///|
#cfg(target = "native")
let _blendMode_box_store : Array[BlendMode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for BlendMode with fn js_box(self : BlendMode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_blendMode_box_store, self, "BlendMode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for BlendMode with fn js_unbox(v : @core.JsValue) -> BlendMode {
  @core.jsbox_unwrap_value(_blendMode_box_store, v)
}

///|
#cfg(target = "native")
let _buffer_box_store : Array[Buffer] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for Buffer with fn js_box(self : Buffer) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_buffer_box_store, self, "Buffer")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for Buffer with fn js_unbox(v : @core.JsValue) -> Buffer {
  @core.jsbox_unwrap_value(_buffer_box_store, v)
}

///|
#cfg(target = "native")
let _canvasTarget_box_store : Array[CanvasTarget] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for CanvasTarget with fn js_box(self : CanvasTarget) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_canvasTarget_box_store, self, "CanvasTarget")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for CanvasTarget with fn js_unbox(v : @core.JsValue) -> CanvasTarget {
  @core.jsbox_unwrap_value(_canvasTarget_box_store, v)
}

///|
#cfg(target = "native")
let _clippingContext_box_store : Array[ClippingContext] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for ClippingContext with fn js_box(self : ClippingContext) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_clippingContext_box_store, self, "ClippingContext")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for ClippingContext with fn js_unbox(v : @core.JsValue) -> ClippingContext {
  @core.jsbox_unwrap_value(_clippingContext_box_store, v)
}

///|
#cfg(target = "native")
let _color4_box_store : Array[Color4] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for Color4 with fn js_box(self : Color4) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_color4_box_store, self, "Color4")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for Color4 with fn js_unbox(v : @core.JsValue) -> Color4 {
  @core.jsbox_unwrap_value(_color4_box_store, v)
}

///|
#cfg(target = "native")
let _cubeRenderTarget_box_store : Array[CubeRenderTarget] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for CubeRenderTarget with fn js_box(self : CubeRenderTarget) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_cubeRenderTarget_box_store, self, "CubeRenderTarget")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for CubeRenderTarget with fn js_unbox(v : @core.JsValue) -> CubeRenderTarget {
  @core.jsbox_unwrap_value(_cubeRenderTarget_box_store, v)
}

///|
#cfg(target = "native")
let _directRenderPipeline_box_store : Array[DirectRenderPipeline] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for DirectRenderPipeline with fn js_box(self : DirectRenderPipeline) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_directRenderPipeline_box_store, self, "DirectRenderPipeline")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for DirectRenderPipeline with fn js_unbox(v : @core.JsValue) -> DirectRenderPipeline {
  @core.jsbox_unwrap_value(_directRenderPipeline_box_store, v)
}

///|
#cfg(target = "native")
let _pMREMUniforms_box_store : Array[PMREMUniforms] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for PMREMUniforms with fn js_box(self : PMREMUniforms) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_pMREMUniforms_box_store, self, "PMREMUniforms")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for PMREMUniforms with fn js_unbox(v : @core.JsValue) -> PMREMUniforms {
  @core.jsbox_unwrap_value(_pMREMUniforms_box_store, v)
}

///|
#cfg(target = "native")
let _pMREMGenerator_box_store : Array[PMREMGenerator] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for PMREMGenerator with fn js_box(self : PMREMGenerator) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_pMREMGenerator_box_store, self, "PMREMGenerator")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for PMREMGenerator with fn js_unbox(v : @core.JsValue) -> PMREMGenerator {
  @core.jsbox_unwrap_value(_pMREMGenerator_box_store, v)
}

///|
#cfg(target = "native")
let _geometryData_box_store : Array[GeometryData] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for GeometryData with fn js_box(self : GeometryData) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_geometryData_box_store, self, "GeometryData")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for GeometryData with fn js_unbox(v : @core.JsValue) -> GeometryData {
  @core.jsbox_unwrap_value(_geometryData_box_store, v)
}

///|
#cfg(target = "native")
let _geometries_box_store : Array[Geometries] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for Geometries with fn js_box(self : Geometries) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_geometries_box_store, self, "Geometries")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for Geometries with fn js_unbox(v : @core.JsValue) -> Geometries {
  @core.jsbox_unwrap_value(_geometries_box_store, v)
}

///|
#cfg(target = "native")
let _infoRender_box_store : Array[InfoRender] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for InfoRender with fn js_box(self : InfoRender) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_infoRender_box_store, self, "InfoRender")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for InfoRender with fn js_unbox(v : @core.JsValue) -> InfoRender {
  @core.jsbox_unwrap_value(_infoRender_box_store, v)
}

///|
#cfg(target = "native")
let _infoCompute_box_store : Array[InfoCompute] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for InfoCompute with fn js_box(self : InfoCompute) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_infoCompute_box_store, self, "InfoCompute")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for InfoCompute with fn js_unbox(v : @core.JsValue) -> InfoCompute {
  @core.jsbox_unwrap_value(_infoCompute_box_store, v)
}

///|
#cfg(target = "native")
let _infoMemory_box_store : Array[InfoMemory] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for InfoMemory with fn js_box(self : InfoMemory) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_infoMemory_box_store, self, "InfoMemory")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for InfoMemory with fn js_unbox(v : @core.JsValue) -> InfoMemory {
  @core.jsbox_unwrap_value(_infoMemory_box_store, v)
}

///|
#cfg(target = "native")
let _info_box_store : Array[Info] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for Info with fn js_box(self : Info) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_info_box_store, self, "Info")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for Info with fn js_unbox(v : @core.JsValue) -> Info {
  @core.jsbox_unwrap_value(_info_box_store, v)
}

///|
#cfg(target = "native")
let _baseInspector_box_store : Array[BaseInspector] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for BaseInspector with fn js_box(self : BaseInspector) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_baseInspector_box_store, self, "BaseInspector")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for BaseInspector with fn js_unbox(v : @core.JsValue) -> BaseInspector {
  @core.jsbox_unwrap_value(_baseInspector_box_store, v)
}

///|
#cfg(target = "native")
let _inspectorBase_box_store : Array[InspectorBase] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for InspectorBase with fn js_box(self : InspectorBase) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_inspectorBase_box_store, self, "InspectorBase")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for InspectorBase with fn js_unbox(v : @core.JsValue) -> InspectorBase {
  @core.jsbox_unwrap_value(_inspectorBase_box_store, v)
}

///|
#cfg(target = "native")
let _lighting_box_store : Array[Lighting] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for Lighting with fn js_box(self : Lighting) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_lighting_box_store, self, "Lighting")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for Lighting with fn js_unbox(v : @core.JsValue) -> Lighting {
  @core.jsbox_unwrap_value(_lighting_box_store, v)
}

///|
#cfg(target = "native")
let _nodeTransform_box_store : Array[NodeTransform] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for NodeTransform with fn js_box(self : NodeTransform) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_nodeTransform_box_store, self, "NodeTransform")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for NodeTransform with fn js_unbox(v : @core.JsValue) -> NodeTransform {
  @core.jsbox_unwrap_value(_nodeTransform_box_store, v)
}

///|
#cfg(target = "native")
let _nodeBuilderState_box_store : Array[NodeBuilderState] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for NodeBuilderState with fn js_box(self : NodeBuilderState) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_nodeBuilderState_box_store, self, "NodeBuilderState")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for NodeBuilderState with fn js_unbox(v : @core.JsValue) -> NodeBuilderState {
  @core.jsbox_unwrap_value(_nodeBuilderState_box_store, v)
}

///|
#cfg(target = "native")
let _nodeLibrary_box_store : Array[NodeLibrary] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for NodeLibrary with fn js_box(self : NodeLibrary) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_nodeLibrary_box_store, self, "NodeLibrary")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for NodeLibrary with fn js_unbox(v : @core.JsValue) -> NodeLibrary {
  @core.jsbox_unwrap_value(_nodeLibrary_box_store, v)
}

///|
#cfg(target = "native")
let _nodeManagerRenderObjectData_box_store : Array[NodeManagerRenderObjectData] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for NodeManagerRenderObjectData with fn js_box(self : NodeManagerRenderObjectData) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_nodeManagerRenderObjectData_box_store, self, "NodeManagerRenderObjectData")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for NodeManagerRenderObjectData with fn js_unbox(v : @core.JsValue) -> NodeManagerRenderObjectData {
  @core.jsbox_unwrap_value(_nodeManagerRenderObjectData_box_store, v)
}

///|
#cfg(target = "native")
let _nodeManagerComputeData_box_store : Array[NodeManagerComputeData] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for NodeManagerComputeData with fn js_box(self : NodeManagerComputeData) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_nodeManagerComputeData_box_store, self, "NodeManagerComputeData")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for NodeManagerComputeData with fn js_unbox(v : @core.JsValue) -> NodeManagerComputeData {
  @core.jsbox_unwrap_value(_nodeManagerComputeData_box_store, v)
}

///|
#cfg(target = "native")
let _nodeManagerSceneData_box_store : Array[NodeManagerSceneData] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for NodeManagerSceneData with fn js_box(self : NodeManagerSceneData) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_nodeManagerSceneData_box_store, self, "NodeManagerSceneData")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for NodeManagerSceneData with fn js_unbox(v : @core.JsValue) -> NodeManagerSceneData {
  @core.jsbox_unwrap_value(_nodeManagerSceneData_box_store, v)
}

///|
#cfg(target = "native")
let _nodeManagerMaterialData_box_store : Array[NodeManagerMaterialData] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for NodeManagerMaterialData with fn js_box(self : NodeManagerMaterialData) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_nodeManagerMaterialData_box_store, self, "NodeManagerMaterialData")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for NodeManagerMaterialData with fn js_unbox(v : @core.JsValue) -> NodeManagerMaterialData {
  @core.jsbox_unwrap_value(_nodeManagerMaterialData_box_store, v)
}

///|
#cfg(target = "native")
let _nodeManager_box_store : Array[NodeManager] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for NodeManager with fn js_box(self : NodeManager) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_nodeManager_box_store, self, "NodeManager")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for NodeManager with fn js_unbox(v : @core.JsValue) -> NodeManager {
  @core.jsbox_unwrap_value(_nodeManager_box_store, v)
}

///|
#cfg(target = "native")
let _nodeSampledTexture_box_store : Array[NodeSampledTexture] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for NodeSampledTexture with fn js_box(self : NodeSampledTexture) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_nodeSampledTexture_box_store, self, "NodeSampledTexture")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for NodeSampledTexture with fn js_unbox(v : @core.JsValue) -> NodeSampledTexture {
  @core.jsbox_unwrap_value(_nodeSampledTexture_box_store, v)
}

///|
#cfg(target = "native")
let _nodeSampledCubeTexture_box_store : Array[NodeSampledCubeTexture] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for NodeSampledCubeTexture with fn js_box(self : NodeSampledCubeTexture) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_nodeSampledCubeTexture_box_store, self, "NodeSampledCubeTexture")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for NodeSampledCubeTexture with fn js_unbox(v : @core.JsValue) -> NodeSampledCubeTexture {
  @core.jsbox_unwrap_value(_nodeSampledCubeTexture_box_store, v)
}

///|
#cfg(target = "native")
let _nodeSampledTexture3D_box_store : Array[NodeSampledTexture3D] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for NodeSampledTexture3D with fn js_box(self : NodeSampledTexture3D) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_nodeSampledTexture3D_box_store, self, "NodeSampledTexture3D")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for NodeSampledTexture3D with fn js_unbox(v : @core.JsValue) -> NodeSampledTexture3D {
  @core.jsbox_unwrap_value(_nodeSampledTexture3D_box_store, v)
}

///|
#cfg(target = "native")
let _nodeSampler_box_store : Array[NodeSampler] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for NodeSampler with fn js_box(self : NodeSampler) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_nodeSampler_box_store, self, "NodeSampler")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for NodeSampler with fn js_unbox(v : @core.JsValue) -> NodeSampler {
  @core.jsbox_unwrap_value(_nodeSampler_box_store, v)
}

///|
#cfg(target = "native")
let _nodeStorageBuffer_box_store : Array[NodeStorageBuffer] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for NodeStorageBuffer with fn js_box(self : NodeStorageBuffer) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_nodeStorageBuffer_box_store, self, "NodeStorageBuffer")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for NodeStorageBuffer with fn js_unbox(v : @core.JsValue) -> NodeStorageBuffer {
  @core.jsbox_unwrap_value(_nodeStorageBuffer_box_store, v)
}

///|
#cfg(target = "native")
let _numberNodeUniform_box_store : Array[NumberNodeUniform] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for NumberNodeUniform with fn js_box(self : NumberNodeUniform) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_numberNodeUniform_box_store, self, "NumberNodeUniform")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for NumberNodeUniform with fn js_unbox(v : @core.JsValue) -> NumberNodeUniform {
  @core.jsbox_unwrap_value(_numberNodeUniform_box_store, v)
}

///|
#cfg(target = "native")
let _vector2NodeUniform_box_store : Array[Vector2NodeUniform] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for Vector2NodeUniform with fn js_box(self : Vector2NodeUniform) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_vector2NodeUniform_box_store, self, "Vector2NodeUniform")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for Vector2NodeUniform with fn js_unbox(v : @core.JsValue) -> Vector2NodeUniform {
  @core.jsbox_unwrap_value(_vector2NodeUniform_box_store, v)
}

///|
#cfg(target = "native")
let _vector3NodeUniform_box_store : Array[Vector3NodeUniform] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for Vector3NodeUniform with fn js_box(self : Vector3NodeUniform) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_vector3NodeUniform_box_store, self, "Vector3NodeUniform")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for Vector3NodeUniform with fn js_unbox(v : @core.JsValue) -> Vector3NodeUniform {
  @core.jsbox_unwrap_value(_vector3NodeUniform_box_store, v)
}

///|
#cfg(target = "native")
let _vector4NodeUniform_box_store : Array[Vector4NodeUniform] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for Vector4NodeUniform with fn js_box(self : Vector4NodeUniform) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_vector4NodeUniform_box_store, self, "Vector4NodeUniform")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for Vector4NodeUniform with fn js_unbox(v : @core.JsValue) -> Vector4NodeUniform {
  @core.jsbox_unwrap_value(_vector4NodeUniform_box_store, v)
}

///|
#cfg(target = "native")
let _colorNodeUniform_box_store : Array[ColorNodeUniform] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for ColorNodeUniform with fn js_box(self : ColorNodeUniform) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_colorNodeUniform_box_store, self, "ColorNodeUniform")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for ColorNodeUniform with fn js_unbox(v : @core.JsValue) -> ColorNodeUniform {
  @core.jsbox_unwrap_value(_colorNodeUniform_box_store, v)
}

///|
#cfg(target = "native")
let _matrix2NodeUniform_box_store : Array[Matrix2NodeUniform] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for Matrix2NodeUniform with fn js_box(self : Matrix2NodeUniform) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_matrix2NodeUniform_box_store, self, "Matrix2NodeUniform")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for Matrix2NodeUniform with fn js_unbox(v : @core.JsValue) -> Matrix2NodeUniform {
  @core.jsbox_unwrap_value(_matrix2NodeUniform_box_store, v)
}

///|
#cfg(target = "native")
let _matrix3NodeUniform_box_store : Array[Matrix3NodeUniform] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for Matrix3NodeUniform with fn js_box(self : Matrix3NodeUniform) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_matrix3NodeUniform_box_store, self, "Matrix3NodeUniform")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for Matrix3NodeUniform with fn js_unbox(v : @core.JsValue) -> Matrix3NodeUniform {
  @core.jsbox_unwrap_value(_matrix3NodeUniform_box_store, v)
}

///|
#cfg(target = "native")
let _matrix4NodeUniform_box_store : Array[Matrix4NodeUniform] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for Matrix4NodeUniform with fn js_box(self : Matrix4NodeUniform) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_matrix4NodeUniform_box_store, self, "Matrix4NodeUniform")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for Matrix4NodeUniform with fn js_unbox(v : @core.JsValue) -> Matrix4NodeUniform {
  @core.jsbox_unwrap_value(_matrix4NodeUniform_box_store, v)
}

///|
#cfg(target = "native")
let _nodeUniformBuffer_box_store : Array[NodeUniformBuffer] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for NodeUniformBuffer with fn js_box(self : NodeUniformBuffer) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_nodeUniformBuffer_box_store, self, "NodeUniformBuffer")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for NodeUniformBuffer with fn js_unbox(v : @core.JsValue) -> NodeUniformBuffer {
  @core.jsbox_unwrap_value(_nodeUniformBuffer_box_store, v)
}

///|
#cfg(target = "native")
let _nodeUniformsGroup_box_store : Array[NodeUniformsGroup] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for NodeUniformsGroup with fn js_box(self : NodeUniformsGroup) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_nodeUniformsGroup_box_store, self, "NodeUniformsGroup")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for NodeUniformsGroup with fn js_unbox(v : @core.JsValue) -> NodeUniformsGroup {
  @core.jsbox_unwrap_value(_nodeUniformsGroup_box_store, v)
}

///|
#cfg(target = "native")
let _pipeline_box_store : Array[Pipeline] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for Pipeline with fn js_box(self : Pipeline) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_pipeline_box_store, self, "Pipeline")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for Pipeline with fn js_unbox(v : @core.JsValue) -> Pipeline {
  @core.jsbox_unwrap_value(_pipeline_box_store, v)
}

///|
#cfg(target = "native")
let _pipelineData_box_store : Array[PipelineData] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for PipelineData with fn js_box(self : PipelineData) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_pipelineData_box_store, self, "PipelineData")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for PipelineData with fn js_unbox(v : @core.JsValue) -> PipelineData {
  @core.jsbox_unwrap_value(_pipelineData_box_store, v)
}

///|
#cfg(target = "native")
let _pipelinePrograms_box_store : Array[PipelinePrograms] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for PipelinePrograms with fn js_box(self : PipelinePrograms) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_pipelinePrograms_box_store, self, "PipelinePrograms")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for PipelinePrograms with fn js_unbox(v : @core.JsValue) -> PipelinePrograms {
  @core.jsbox_unwrap_value(_pipelinePrograms_box_store, v)
}

///|
#cfg(target = "native")
let _pipelines_box_store : Array[Pipelines] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for Pipelines with fn js_box(self : Pipelines) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_pipelines_box_store, self, "Pipelines")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for Pipelines with fn js_unbox(v : @core.JsValue) -> Pipelines {
  @core.jsbox_unwrap_value(_pipelines_box_store, v)
}

///|
#cfg(target = "native")
let _postProcessing_box_store : Array[PostProcessing] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for PostProcessing with fn js_box(self : PostProcessing) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_postProcessing_box_store, self, "PostProcessing")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for PostProcessing with fn js_unbox(v : @core.JsValue) -> PostProcessing {
  @core.jsbox_unwrap_value(_postProcessing_box_store, v)
}

///|
#cfg(target = "native")
let _programmableStage_box_store : Array[ProgrammableStage] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for ProgrammableStage with fn js_box(self : ProgrammableStage) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_programmableStage_box_store, self, "ProgrammableStage")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for ProgrammableStage with fn js_unbox(v : @core.JsValue) -> ProgrammableStage {
  @core.jsbox_unwrap_value(_programmableStage_box_store, v)
}

///|
#cfg(target = "native")
let _quadMesh_box_store : Array[QuadMesh] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for QuadMesh with fn js_box(self : QuadMesh) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_quadMesh_box_store, self, "QuadMesh")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for QuadMesh with fn js_unbox(v : @core.JsValue) -> QuadMesh {
  @core.jsbox_unwrap_value(_quadMesh_box_store, v)
}

///|
#cfg(target = "native")
let _readbackBuffer_box_store : Array[ReadbackBuffer] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for ReadbackBuffer with fn js_box(self : ReadbackBuffer) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_readbackBuffer_box_store, self, "ReadbackBuffer")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for ReadbackBuffer with fn js_unbox(v : @core.JsValue) -> ReadbackBuffer {
  @core.jsbox_unwrap_value(_readbackBuffer_box_store, v)
}

///|
#cfg(target = "native")
let _renderBundle_box_store : Array[RenderBundle] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for RenderBundle with fn js_box(self : RenderBundle) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_renderBundle_box_store, self, "RenderBundle")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for RenderBundle with fn js_unbox(v : @core.JsValue) -> RenderBundle {
  @core.jsbox_unwrap_value(_renderBundle_box_store, v)
}

///|
#cfg(target = "native")
let _renderBundles_box_store : Array[RenderBundles] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for RenderBundles with fn js_box(self : RenderBundles) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_renderBundles_box_store, self, "RenderBundles")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for RenderBundles with fn js_unbox(v : @core.JsValue) -> RenderBundles {
  @core.jsbox_unwrap_value(_renderBundles_box_store, v)
}

///|
#cfg(target = "native")
let _renderContextClearColor_box_store : Array[RenderContextClearColor] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for RenderContextClearColor with fn js_box(self : RenderContextClearColor) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_renderContextClearColor_box_store, self, "RenderContextClearColor")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for RenderContextClearColor with fn js_unbox(v : @core.JsValue) -> RenderContextClearColor {
  @core.jsbox_unwrap_value(_renderContextClearColor_box_store, v)
}

///|
#cfg(target = "native")
let _renderContext_box_store : Array[RenderContext] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for RenderContext with fn js_box(self : RenderContext) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_renderContext_box_store, self, "RenderContext")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for RenderContext with fn js_unbox(v : @core.JsValue) -> RenderContext {
  @core.jsbox_unwrap_value(_renderContext_box_store, v)
}

///|
#cfg(target = "native")
let _renderContexts_box_store : Array[RenderContexts] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for RenderContexts with fn js_box(self : RenderContexts) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_renderContexts_box_store, self, "RenderContexts")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for RenderContexts with fn js_unbox(v : @core.JsValue) -> RenderContexts {
  @core.jsbox_unwrap_value(_renderContexts_box_store, v)
}

///|
#cfg(target = "native")
let _renderItem_box_store : Array[RenderItem] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for RenderItem with fn js_box(self : RenderItem) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_renderItem_box_store, self, "RenderItem")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for RenderItem with fn js_unbox(v : @core.JsValue) -> RenderItem {
  @core.jsbox_unwrap_value(_renderItem_box_store, v)
}

///|
#cfg(target = "native")
let _renderList_box_store : Array[RenderList] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for RenderList with fn js_box(self : RenderList) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_renderList_box_store, self, "RenderList")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for RenderList with fn js_unbox(v : @core.JsValue) -> RenderList {
  @core.jsbox_unwrap_value(_renderList_box_store, v)
}

///|
#cfg(target = "native")
let _renderListBundle_box_store : Array[RenderListBundle] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for RenderListBundle with fn js_box(self : RenderListBundle) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_renderListBundle_box_store, self, "RenderListBundle")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for RenderListBundle with fn js_unbox(v : @core.JsValue) -> RenderListBundle {
  @core.jsbox_unwrap_value(_renderListBundle_box_store, v)
}

///|
#cfg(target = "native")
let _renderLists_box_store : Array[RenderLists] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for RenderLists with fn js_box(self : RenderLists) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_renderLists_box_store, self, "RenderLists")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for RenderLists with fn js_unbox(v : @core.JsValue) -> RenderLists {
  @core.jsbox_unwrap_value(_renderLists_box_store, v)
}

///|
#cfg(target = "native")
let _drawParameters_box_store : Array[DrawParameters] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for DrawParameters with fn js_box(self : DrawParameters) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_drawParameters_box_store, self, "DrawParameters")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for DrawParameters with fn js_unbox(v : @core.JsValue) -> DrawParameters {
  @core.jsbox_unwrap_value(_drawParameters_box_store, v)
}

///|
#cfg(target = "native")
let _renderObject_box_store : Array[RenderObject] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for RenderObject with fn js_box(self : RenderObject) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_renderObject_box_store, self, "RenderObject")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for RenderObject with fn js_unbox(v : @core.JsValue) -> RenderObject {
  @core.jsbox_unwrap_value(_renderObject_box_store, v)
}

///|
#cfg(target = "native")
let _renderObjects_box_store : Array[RenderObjects] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for RenderObjects with fn js_box(self : RenderObjects) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_renderObjects_box_store, self, "RenderObjects")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for RenderObjects with fn js_unbox(v : @core.JsValue) -> RenderObjects {
  @core.jsbox_unwrap_value(_renderObjects_box_store, v)
}

///|
#cfg(target = "native")
let _renderPipelineState_box_store : Array[RenderPipelineState] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for RenderPipelineState with fn js_box(self : RenderPipelineState) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_renderPipelineState_box_store, self, "RenderPipelineState")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for RenderPipelineState with fn js_unbox(v : @core.JsValue) -> RenderPipelineState {
  @core.jsbox_unwrap_value(_renderPipelineState_box_store, v)
}

///|
#cfg(target = "native")
let _renderPipelineContextData_box_store : Array[RenderPipelineContextData] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for RenderPipelineContextData with fn js_box(self : RenderPipelineContextData) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_renderPipelineContextData_box_store, self, "RenderPipelineContextData")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for RenderPipelineContextData with fn js_unbox(v : @core.JsValue) -> RenderPipelineContextData {
  @core.jsbox_unwrap_value(_renderPipelineContextData_box_store, v)
}

///|
#cfg(target = "native")
let _renderPipeline_box_store : Array[RenderPipeline] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for RenderPipeline with fn js_box(self : RenderPipeline) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_renderPipeline_box_store, self, "RenderPipeline")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for RenderPipeline with fn js_unbox(v : @core.JsValue) -> RenderPipeline {
  @core.jsbox_unwrap_value(_renderPipeline_box_store, v)
}

///|
#cfg(target = "native")
let _rendererDiagnostics_box_store : Array[RendererDiagnostics] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for RendererDiagnostics with fn js_box(self : RendererDiagnostics) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_rendererDiagnostics_box_store, self, "RendererDiagnostics")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for RendererDiagnostics with fn js_unbox(v : @core.JsValue) -> RendererDiagnostics {
  @core.jsbox_unwrap_value(_rendererDiagnostics_box_store, v)
}

///|
#cfg(target = "native")
let _rendererDebug_box_store : Array[RendererDebug] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for RendererDebug with fn js_box(self : RendererDebug) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_rendererDebug_box_store, self, "RendererDebug")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for RendererDebug with fn js_unbox(v : @core.JsValue) -> RendererDebug {
  @core.jsbox_unwrap_value(_rendererDebug_box_store, v)
}

///|
#cfg(target = "native")
let _rendererShadowMap_box_store : Array[RendererShadowMap] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for RendererShadowMap with fn js_box(self : RendererShadowMap) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_rendererShadowMap_box_store, self, "RendererShadowMap")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for RendererShadowMap with fn js_unbox(v : @core.JsValue) -> RendererShadowMap {
  @core.jsbox_unwrap_value(_rendererShadowMap_box_store, v)
}

///|
#cfg(target = "native")
let _renderObjectFunction_box_store : Array[RenderObjectFunction] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for RenderObjectFunction with fn js_box(self : RenderObjectFunction) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_renderObjectFunction_box_store, self, "RenderObjectFunction")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for RenderObjectFunction with fn js_unbox(v : @core.JsValue) -> RenderObjectFunction {
  @core.jsbox_unwrap_value(_renderObjectFunction_box_store, v)
}

///|
#cfg(target = "native")
let _compileObjectItem_box_store : Array[CompileObjectItem] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for CompileObjectItem with fn js_box(self : CompileObjectItem) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_compileObjectItem_box_store, self, "CompileObjectItem")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for CompileObjectItem with fn js_unbox(v : @core.JsValue) -> CompileObjectItem {
  @core.jsbox_unwrap_value(_compileObjectItem_box_store, v)
}

///|
#cfg(target = "native")
let _precompilationState_box_store : Array[PrecompilationState] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for PrecompilationState with fn js_box(self : PrecompilationState) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_precompilationState_box_store, self, "PrecompilationState")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for PrecompilationState with fn js_unbox(v : @core.JsValue) -> PrecompilationState {
  @core.jsbox_unwrap_value(_precompilationState_box_store, v)
}

///|
#cfg(target = "native")
let _rendererShadowNodes_box_store : Array[RendererShadowNodes] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for RendererShadowNodes with fn js_box(self : RendererShadowNodes) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_rendererShadowNodes_box_store, self, "RendererShadowNodes")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for RendererShadowNodes with fn js_unbox(v : @core.JsValue) -> RendererShadowNodes {
  @core.jsbox_unwrap_value(_rendererShadowNodes_box_store, v)
}

///|
#cfg(target = "native")
let _renderer_box_store : Array[Renderer] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for Renderer with fn js_box(self : Renderer) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_renderer_box_store, self, "Renderer")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for Renderer with fn js_unbox(v : @core.JsValue) -> Renderer {
  @core.jsbox_unwrap_value(_renderer_box_store, v)
}

///|
#cfg(target = "native")
let _rendererState_box_store : Array[RendererState] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for RendererState with fn js_box(self : RendererState) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_rendererState_box_store, self, "RendererState")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for RendererState with fn js_unbox(v : @core.JsValue) -> RendererState {
  @core.jsbox_unwrap_value(_rendererState_box_store, v)
}

///|
#cfg(target = "native")
let _sampledTexture_box_store : Array[SampledTexture] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for SampledTexture with fn js_box(self : SampledTexture) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_sampledTexture_box_store, self, "SampledTexture")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for SampledTexture with fn js_unbox(v : @core.JsValue) -> SampledTexture {
  @core.jsbox_unwrap_value(_sampledTexture_box_store, v)
}

///|
#cfg(target = "native")
let _sampledArrayTexture_box_store : Array[SampledArrayTexture] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for SampledArrayTexture with fn js_box(self : SampledArrayTexture) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_sampledArrayTexture_box_store, self, "SampledArrayTexture")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for SampledArrayTexture with fn js_unbox(v : @core.JsValue) -> SampledArrayTexture {
  @core.jsbox_unwrap_value(_sampledArrayTexture_box_store, v)
}

///|
#cfg(target = "native")
let _sampled3DTexture_box_store : Array[Sampled3DTexture] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for Sampled3DTexture with fn js_box(self : Sampled3DTexture) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_sampled3DTexture_box_store, self, "Sampled3DTexture")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for Sampled3DTexture with fn js_unbox(v : @core.JsValue) -> Sampled3DTexture {
  @core.jsbox_unwrap_value(_sampled3DTexture_box_store, v)
}

///|
#cfg(target = "native")
let _sampledCubeTexture_box_store : Array[SampledCubeTexture] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for SampledCubeTexture with fn js_box(self : SampledCubeTexture) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_sampledCubeTexture_box_store, self, "SampledCubeTexture")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for SampledCubeTexture with fn js_unbox(v : @core.JsValue) -> SampledCubeTexture {
  @core.jsbox_unwrap_value(_sampledCubeTexture_box_store, v)
}

///|
#cfg(target = "native")
let _sampler_box_store : Array[Sampler] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for Sampler with fn js_box(self : Sampler) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_sampler_box_store, self, "Sampler")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for Sampler with fn js_unbox(v : @core.JsValue) -> Sampler {
  @core.jsbox_unwrap_value(_sampler_box_store, v)
}

///|
#cfg(target = "native")
let _standardDrawingPipeline_box_store : Array[StandardDrawingPipeline] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for StandardDrawingPipeline with fn js_box(self : StandardDrawingPipeline) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_standardDrawingPipeline_box_store, self, "StandardDrawingPipeline")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for StandardDrawingPipeline with fn js_unbox(v : @core.JsValue) -> StandardDrawingPipeline {
  @core.jsbox_unwrap_value(_standardDrawingPipeline_box_store, v)
}

///|
#cfg(target = "native")
let _storageBuffer_box_store : Array[StorageBuffer] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for StorageBuffer with fn js_box(self : StorageBuffer) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_storageBuffer_box_store, self, "StorageBuffer")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for StorageBuffer with fn js_unbox(v : @core.JsValue) -> StorageBuffer {
  @core.jsbox_unwrap_value(_storageBuffer_box_store, v)
}

///|
#cfg(target = "native")
let _storageTexture_box_store : Array[StorageTexture] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for StorageTexture with fn js_box(self : StorageTexture) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_storageTexture_box_store, self, "StorageTexture")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for StorageTexture with fn js_unbox(v : @core.JsValue) -> StorageTexture {
  @core.jsbox_unwrap_value(_storageTexture_box_store, v)
}

///|
#cfg(target = "native")
let _textureSize_box_store : Array[TextureSize] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for TextureSize with fn js_box(self : TextureSize) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_textureSize_box_store, self, "TextureSize")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for TextureSize with fn js_unbox(v : @core.JsValue) -> TextureSize {
  @core.jsbox_unwrap_value(_textureSize_box_store, v)
}

///|
#cfg(target = "native")
let _textureOptions_box_store : Array[TextureOptions] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for TextureOptions with fn js_box(self : TextureOptions) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_textureOptions_box_store, self, "TextureOptions")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for TextureOptions with fn js_unbox(v : @core.JsValue) -> TextureOptions {
  @core.jsbox_unwrap_value(_textureOptions_box_store, v)
}

///|
#cfg(target = "native")
let _textureData_box_store : Array[TextureData] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for TextureData with fn js_box(self : TextureData) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_textureData_box_store, self, "TextureData")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for TextureData with fn js_unbox(v : @core.JsValue) -> TextureData {
  @core.jsbox_unwrap_value(_textureData_box_store, v)
}

///|
#cfg(target = "native")
let _renderTargetData_box_store : Array[RenderTargetData] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for RenderTargetData with fn js_box(self : RenderTargetData) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_renderTargetData_box_store, self, "RenderTargetData")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for RenderTargetData with fn js_unbox(v : @core.JsValue) -> RenderTargetData {
  @core.jsbox_unwrap_value(_renderTargetData_box_store, v)
}

///|
#cfg(target = "native")
let _textures_box_store : Array[Textures] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for Textures with fn js_box(self : Textures) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_textures_box_store, self, "Textures")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for Textures with fn js_unbox(v : @core.JsValue) -> Textures {
  @core.jsbox_unwrap_value(_textures_box_store, v)
}

///|
#cfg(target = "native")
let _timestampQueryPool_box_store : Array[TimestampQueryPool] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for TimestampQueryPool with fn js_box(self : TimestampQueryPool) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_timestampQueryPool_box_store, self, "TimestampQueryPool")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for TimestampQueryPool with fn js_unbox(v : @core.JsValue) -> TimestampQueryPool {
  @core.jsbox_unwrap_value(_timestampQueryPool_box_store, v)
}

///|
#cfg(target = "native")
let _baseUniform_box_store : Array[BaseUniform] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for BaseUniform with fn js_box(self : BaseUniform) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_baseUniform_box_store, self, "BaseUniform")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for BaseUniform with fn js_unbox(v : @core.JsValue) -> BaseUniform {
  @core.jsbox_unwrap_value(_baseUniform_box_store, v)
}

///|
#cfg(target = "native")
let _uniform_box_store : Array[Uniform] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for Uniform with fn js_box(self : Uniform) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_uniform_box_store, self, "Uniform")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for Uniform with fn js_unbox(v : @core.JsValue) -> Uniform {
  @core.jsbox_unwrap_value(_uniform_box_store, v)
}

///|
#cfg(target = "native")
let _numberUniform_box_store : Array[NumberUniform] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for NumberUniform with fn js_box(self : NumberUniform) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_numberUniform_box_store, self, "NumberUniform")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for NumberUniform with fn js_unbox(v : @core.JsValue) -> NumberUniform {
  @core.jsbox_unwrap_value(_numberUniform_box_store, v)
}

///|
#cfg(target = "native")
let _vector2Uniform_box_store : Array[Vector2Uniform] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for Vector2Uniform with fn js_box(self : Vector2Uniform) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_vector2Uniform_box_store, self, "Vector2Uniform")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for Vector2Uniform with fn js_unbox(v : @core.JsValue) -> Vector2Uniform {
  @core.jsbox_unwrap_value(_vector2Uniform_box_store, v)
}

///|
#cfg(target = "native")
let _vector3Uniform_box_store : Array[Vector3Uniform] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for Vector3Uniform with fn js_box(self : Vector3Uniform) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_vector3Uniform_box_store, self, "Vector3Uniform")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for Vector3Uniform with fn js_unbox(v : @core.JsValue) -> Vector3Uniform {
  @core.jsbox_unwrap_value(_vector3Uniform_box_store, v)
}

///|
#cfg(target = "native")
let _vector4Uniform_box_store : Array[Vector4Uniform] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for Vector4Uniform with fn js_box(self : Vector4Uniform) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_vector4Uniform_box_store, self, "Vector4Uniform")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for Vector4Uniform with fn js_unbox(v : @core.JsValue) -> Vector4Uniform {
  @core.jsbox_unwrap_value(_vector4Uniform_box_store, v)
}

///|
#cfg(target = "native")
let _colorUniform_box_store : Array[ColorUniform] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for ColorUniform with fn js_box(self : ColorUniform) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_colorUniform_box_store, self, "ColorUniform")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for ColorUniform with fn js_unbox(v : @core.JsValue) -> ColorUniform {
  @core.jsbox_unwrap_value(_colorUniform_box_store, v)
}

///|
#cfg(target = "native")
let _matrix2Uniform_box_store : Array[Matrix2Uniform] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for Matrix2Uniform with fn js_box(self : Matrix2Uniform) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_matrix2Uniform_box_store, self, "Matrix2Uniform")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for Matrix2Uniform with fn js_unbox(v : @core.JsValue) -> Matrix2Uniform {
  @core.jsbox_unwrap_value(_matrix2Uniform_box_store, v)
}

///|
#cfg(target = "native")
let _matrix3Uniform_box_store : Array[Matrix3Uniform] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for Matrix3Uniform with fn js_box(self : Matrix3Uniform) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_matrix3Uniform_box_store, self, "Matrix3Uniform")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for Matrix3Uniform with fn js_unbox(v : @core.JsValue) -> Matrix3Uniform {
  @core.jsbox_unwrap_value(_matrix3Uniform_box_store, v)
}

///|
#cfg(target = "native")
let _matrix4Uniform_box_store : Array[Matrix4Uniform] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for Matrix4Uniform with fn js_box(self : Matrix4Uniform) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_matrix4Uniform_box_store, self, "Matrix4Uniform")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for Matrix4Uniform with fn js_unbox(v : @core.JsValue) -> Matrix4Uniform {
  @core.jsbox_unwrap_value(_matrix4Uniform_box_store, v)
}

///|
#cfg(target = "native")
let _uniformBuffer_box_store : Array[UniformBuffer] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for UniformBuffer with fn js_box(self : UniformBuffer) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_uniformBuffer_box_store, self, "UniformBuffer")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for UniformBuffer with fn js_unbox(v : @core.JsValue) -> UniformBuffer {
  @core.jsbox_unwrap_value(_uniformBuffer_box_store, v)
}

///|
#cfg(target = "native")
let _uniformsGroup_box_store : Array[UniformsGroup] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for UniformsGroup with fn js_box(self : UniformsGroup) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_uniformsGroup_box_store, self, "UniformsGroup")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for UniformsGroup with fn js_unbox(v : @core.JsValue) -> UniformsGroup {
  @core.jsbox_unwrap_value(_uniformsGroup_box_store, v)
}

///|
#cfg(target = "native")
let _xRLayer_box_store : Array[XRLayer] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for XRLayer with fn js_box(self : XRLayer) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_xRLayer_box_store, self, "XRLayer")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for XRLayer with fn js_unbox(v : @core.JsValue) -> XRLayer {
  @core.jsbox_unwrap_value(_xRLayer_box_store, v)
}

///|
#cfg(target = "native")
let _xRManager_box_store : Array[XRManager] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for XRManager with fn js_box(self : XRManager) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_xRManager_box_store, self, "XRManager")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for XRManager with fn js_unbox(v : @core.JsValue) -> XRManager {
  @core.jsbox_unwrap_value(_xRManager_box_store, v)
}

///|
#cfg(target = "native")
let _renderTargetProps_box_store : Array[RenderTargetProps] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for RenderTargetProps with fn js_box(self : RenderTargetProps) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_renderTargetProps_box_store, self, "RenderTargetProps")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for RenderTargetProps with fn js_unbox(v : @core.JsValue) -> RenderTargetProps {
  @core.jsbox_unwrap_value(_renderTargetProps_box_store, v)
}

///|
#cfg(target = "native")
let _xRRenderTarget_box_store : Array[XRRenderTarget] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for XRRenderTarget with fn js_box(self : XRRenderTarget) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_xRRenderTarget_box_store, self, "XRRenderTarget")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for XRRenderTarget with fn js_unbox(v : @core.JsValue) -> XRRenderTarget {
  @core.jsbox_unwrap_value(_xRRenderTarget_box_store, v)
}

///|
#cfg(target = "native")
let _arrayNode_box_store : Array[ArrayNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for ArrayNode with fn js_box(self : ArrayNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_arrayNode_box_store, self, "ArrayNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for ArrayNode with fn js_unbox(v : @core.JsValue) -> ArrayNode {
  @core.jsbox_unwrap_value(_arrayNode_box_store, v)
}

///|
#cfg(target = "native")
let _assignNode_box_store : Array[AssignNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for AssignNode with fn js_box(self : AssignNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_assignNode_box_store, self, "AssignNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for AssignNode with fn js_unbox(v : @core.JsValue) -> AssignNode {
  @core.jsbox_unwrap_value(_assignNode_box_store, v)
}

///|
#cfg(target = "native")
let _attributeNode_box_store : Array[AttributeNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for AttributeNode with fn js_box(self : AttributeNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_attributeNode_box_store, self, "AttributeNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for AttributeNode with fn js_unbox(v : @core.JsValue) -> AttributeNode {
  @core.jsbox_unwrap_value(_attributeNode_box_store, v)
}

///|
#cfg(target = "native")
let _contextGetAttribute_box_store : Array[ContextGetAttribute] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for ContextGetAttribute with fn js_box(self : ContextGetAttribute) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_contextGetAttribute_box_store, self, "ContextGetAttribute")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for ContextGetAttribute with fn js_unbox(v : @core.JsValue) -> ContextGetAttribute {
  @core.jsbox_unwrap_value(_contextGetAttribute_box_store, v)
}

///|
#cfg(target = "native")
let _bypassNode_box_store : Array[BypassNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for BypassNode with fn js_box(self : BypassNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_bypassNode_box_store, self, "BypassNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for BypassNode with fn js_unbox(v : @core.JsValue) -> BypassNode {
  @core.jsbox_unwrap_value(_bypassNode_box_store, v)
}

///|
#cfg(target = "native")
let _constNode_box_store : Array[ConstNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for ConstNode with fn js_box(self : ConstNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_constNode_box_store, self, "ConstNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for ConstNode with fn js_unbox(v : @core.JsValue) -> ConstNode {
  @core.jsbox_unwrap_value(_constNode_box_store, v)
}

///|
#cfg(target = "native")
let _nodeShaderStage_box_store : Array[NodeShaderStage] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for NodeShaderStage with fn js_box(self : NodeShaderStage) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_nodeShaderStage_box_store, self, "NodeShaderStage")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for NodeShaderStage with fn js_unbox(v : @core.JsValue) -> NodeShaderStage {
  @core.jsbox_unwrap_value(_nodeShaderStage_box_store, v)
}

///|
#cfg(target = "native")
let _nodeUpdateType_box_store : Array[NodeUpdateType] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for NodeUpdateType with fn js_box(self : NodeUpdateType) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_nodeUpdateType_box_store, self, "NodeUpdateType")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for NodeUpdateType with fn js_unbox(v : @core.JsValue) -> NodeUpdateType {
  @core.jsbox_unwrap_value(_nodeUpdateType_box_store, v)
}

///|
#cfg(target = "native")
let _contextNode_box_store : Array[ContextNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for ContextNode with fn js_box(self : ContextNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_contextNode_box_store, self, "ContextNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for ContextNode with fn js_unbox(v : @core.JsValue) -> ContextNode {
  @core.jsbox_unwrap_value(_contextNode_box_store, v)
}

///|
#cfg(target = "native")
let _contextGetShadow_box_store : Array[ContextGetShadow] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for ContextGetShadow with fn js_box(self : ContextGetShadow) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_contextGetShadow_box_store, self, "ContextGetShadow")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for ContextGetShadow with fn js_unbox(v : @core.JsValue) -> ContextGetShadow {
  @core.jsbox_unwrap_value(_contextGetShadow_box_store, v)
}

///|
#cfg(target = "native")
let _contextGetLayer_box_store : Array[ContextGetLayer] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for ContextGetLayer with fn js_box(self : ContextGetLayer) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_contextGetLayer_box_store, self, "ContextGetLayer")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for ContextGetLayer with fn js_unbox(v : @core.JsValue) -> ContextGetLayer {
  @core.jsbox_unwrap_value(_contextGetLayer_box_store, v)
}

///|
#cfg(target = "native")
let _indexNode_box_store : Array[IndexNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for IndexNode with fn js_box(self : IndexNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_indexNode_box_store, self, "IndexNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for IndexNode with fn js_unbox(v : @core.JsValue) -> IndexNode {
  @core.jsbox_unwrap_value(_indexNode_box_store, v)
}

///|
#cfg(target = "native")
let _inputNode_box_store : Array[InputNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for InputNode with fn js_box(self : InputNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_inputNode_box_store, self, "InputNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for InputNode with fn js_unbox(v : @core.JsValue) -> InputNode {
  @core.jsbox_unwrap_value(_inputNode_box_store, v)
}

///|
#cfg(target = "native")
let _inspectorNode_box_store : Array[InspectorNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for InspectorNode with fn js_box(self : InspectorNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_inspectorNode_box_store, self, "InspectorNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for InspectorNode with fn js_unbox(v : @core.JsValue) -> InspectorNode {
  @core.jsbox_unwrap_value(_inspectorNode_box_store, v)
}

///|
#cfg(target = "native")
let _isolateNode_box_store : Array[IsolateNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for IsolateNode with fn js_box(self : IsolateNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_isolateNode_box_store, self, "IsolateNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for IsolateNode with fn js_unbox(v : @core.JsValue) -> IsolateNode {
  @core.jsbox_unwrap_value(_isolateNode_box_store, v)
}

///|
#cfg(target = "native")
let _baseLightingModel_box_store : Array[BaseLightingModel] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for BaseLightingModel with fn js_box(self : BaseLightingModel) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_baseLightingModel_box_store, self, "BaseLightingModel")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for BaseLightingModel with fn js_unbox(v : @core.JsValue) -> BaseLightingModel {
  @core.jsbox_unwrap_value(_baseLightingModel_box_store, v)
}

///|
#cfg(target = "native")
let _lightingModel_box_store : Array[LightingModel] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for LightingModel with fn js_box(self : LightingModel) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_lightingModel_box_store, self, "LightingModel")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for LightingModel with fn js_unbox(v : @core.JsValue) -> LightingModel {
  @core.jsbox_unwrap_value(_lightingModel_box_store, v)
}

///|
#cfg(target = "native")
let _mRTNode_box_store : Array[MRTNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for MRTNode with fn js_box(self : MRTNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_mRTNode_box_store, self, "MRTNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for MRTNode with fn js_unbox(v : @core.JsValue) -> MRTNode {
  @core.jsbox_unwrap_value(_mRTNode_box_store, v)
}

///|
#cfg(target = "native")
let _nodeChild_box_store : Array[NodeChild] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for NodeChild with fn js_box(self : NodeChild) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_nodeChild_box_store, self, "NodeChild")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for NodeChild with fn js_unbox(v : @core.JsValue) -> NodeChild {
  @core.jsbox_unwrap_value(_nodeChild_box_store, v)
}

///|
#cfg(target = "native")
let _node_box_store : Array[Node] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for Node with fn js_box(self : Node) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_node_box_store, self, "Node")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for Node with fn js_unbox(v : @core.JsValue) -> Node {
  @core.jsbox_unwrap_value(_node_box_store, v)
}

///|
#cfg(target = "native")
let _baseNode_box_store : Array[BaseNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for BaseNode with fn js_box(self : BaseNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_baseNode_box_store, self, "BaseNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for BaseNode with fn js_unbox(v : @core.JsValue) -> BaseNode {
  @core.jsbox_unwrap_value(_baseNode_box_store, v)
}

///|
#cfg(target = "native")
let _nodeSet_box_store : Array[NodeSet] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for NodeSet with fn js_box(self : NodeSet) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_nodeSet_box_store, self, "NodeSet")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for NodeSet with fn js_unbox(v : @core.JsValue) -> NodeSet {
  @core.jsbox_unwrap_value(_nodeSet_box_store, v)
}

///|
#cfg(target = "native")
let _nodeAttribute_box_store : Array[NodeAttribute] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for NodeAttribute with fn js_box(self : NodeAttribute) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_nodeAttribute_box_store, self, "NodeAttribute")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for NodeAttribute with fn js_unbox(v : @core.JsValue) -> NodeAttribute {
  @core.jsbox_unwrap_value(_nodeAttribute_box_store, v)
}

///|
#cfg(target = "native")
let _buildStages_box_store : Array[BuildStages] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for BuildStages with fn js_box(self : BuildStages) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_buildStages_box_store, self, "BuildStages")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for BuildStages with fn js_unbox(v : @core.JsValue) -> BuildStages {
  @core.jsbox_unwrap_value(_buildStages_box_store, v)
}

///|
#cfg(target = "native")
let _flowBlock_box_store : Array[FlowBlock] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for FlowBlock with fn js_box(self : FlowBlock) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_flowBlock_box_store, self, "FlowBlock")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for FlowBlock with fn js_unbox(v : @core.JsValue) -> FlowBlock {
  @core.jsbox_unwrap_value(_flowBlock_box_store, v)
}

///|
#cfg(target = "native")
let _nodeBlock_box_store : Array[NodeBlock] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for NodeBlock with fn js_box(self : NodeBlock) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_nodeBlock_box_store, self, "NodeBlock")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for NodeBlock with fn js_unbox(v : @core.JsValue) -> NodeBlock {
  @core.jsbox_unwrap_value(_nodeBlock_box_store, v)
}

///|
#cfg(target = "native")
let _flowData_box_store : Array[FlowData] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for FlowData with fn js_box(self : FlowData) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_flowData_box_store, self, "FlowData")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for FlowData with fn js_unbox(v : @core.JsValue) -> FlowData {
  @core.jsbox_unwrap_value(_flowData_box_store, v)
}

///|
#cfg(target = "native")
let _overrideCallback_box_store : Array[OverrideCallback] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for OverrideCallback with fn js_box(self : OverrideCallback) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_overrideCallback_box_store, self, "OverrideCallback")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for OverrideCallback with fn js_unbox(v : @core.JsValue) -> OverrideCallback {
  @core.jsbox_unwrap_value(_overrideCallback_box_store, v)
}

///|
#cfg(target = "native")
let _overrideNodes_box_store : Array[OverrideNodes] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for OverrideNodes with fn js_box(self : OverrideNodes) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_overrideNodes_box_store, self, "OverrideNodes")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for OverrideNodes with fn js_unbox(v : @core.JsValue) -> OverrideNodes {
  @core.jsbox_unwrap_value(_overrideNodes_box_store, v)
}

///|
#cfg(target = "native")
let _nodeContext_box_store : Array[NodeContext] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for NodeContext with fn js_box(self : NodeContext) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_nodeContext_box_store, self, "NodeContext")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for NodeContext with fn js_unbox(v : @core.JsValue) -> NodeContext {
  @core.jsbox_unwrap_value(_nodeContext_box_store, v)
}

///|
#cfg(target = "native")
let _nodeProperties_box_store : Array[NodeProperties] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for NodeProperties with fn js_box(self : NodeProperties) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_nodeProperties_box_store, self, "NodeProperties")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for NodeProperties with fn js_unbox(v : @core.JsValue) -> NodeProperties {
  @core.jsbox_unwrap_value(_nodeProperties_box_store, v)
}

///|
#cfg(target = "native")
let _nodeData_box_store : Array[NodeData] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for NodeData with fn js_box(self : NodeData) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_nodeData_box_store, self, "NodeData")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for NodeData with fn js_unbox(v : @core.JsValue) -> NodeData {
  @core.jsbox_unwrap_value(_nodeData_box_store, v)
}

///|
#cfg(target = "native")
let _baseNodeBuilder_box_store : Array[BaseNodeBuilder] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for BaseNodeBuilder with fn js_box(self : BaseNodeBuilder) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_baseNodeBuilder_box_store, self, "BaseNodeBuilder")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for BaseNodeBuilder with fn js_unbox(v : @core.JsValue) -> BaseNodeBuilder {
  @core.jsbox_unwrap_value(_baseNodeBuilder_box_store, v)
}

///|
#cfg(target = "native")
let _nodeBuilder_box_store : Array[NodeBuilder] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for NodeBuilder with fn js_box(self : NodeBuilder) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_nodeBuilder_box_store, self, "NodeBuilder")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for NodeBuilder with fn js_unbox(v : @core.JsValue) -> NodeBuilder {
  @core.jsbox_unwrap_value(_nodeBuilder_box_store, v)
}

///|
#cfg(target = "native")
let _renderTargetOptions_box_store : Array[RenderTargetOptions] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for RenderTargetOptions with fn js_box(self : RenderTargetOptions) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_renderTargetOptions_box_store, self, "RenderTargetOptions")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for RenderTargetOptions with fn js_unbox(v : @core.JsValue) -> RenderTargetOptions {
  @core.jsbox_unwrap_value(_renderTargetOptions_box_store, v)
}

///|
#cfg(target = "native")
let _nodeCache_box_store : Array[NodeCache] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for NodeCache with fn js_box(self : NodeCache) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_nodeCache_box_store, self, "NodeCache")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for NodeCache with fn js_unbox(v : @core.JsValue) -> NodeCache {
  @core.jsbox_unwrap_value(_nodeCache_box_store, v)
}

///|
#cfg(target = "native")
let _nodeCode_box_store : Array[NodeCode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for NodeCode with fn js_box(self : NodeCode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_nodeCode_box_store, self, "NodeCode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for NodeCode with fn js_unbox(v : @core.JsValue) -> NodeCode {
  @core.jsbox_unwrap_value(_nodeCode_box_store, v)
}

///|
#cfg(target = "native")
let _nodeFrameMaps_box_store : Array[NodeFrameMaps] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for NodeFrameMaps with fn js_box(self : NodeFrameMaps) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_nodeFrameMaps_box_store, self, "NodeFrameMaps")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for NodeFrameMaps with fn js_unbox(v : @core.JsValue) -> NodeFrameMaps {
  @core.jsbox_unwrap_value(_nodeFrameMaps_box_store, v)
}

///|
#cfg(target = "native")
let _nodeFrame_box_store : Array[NodeFrame] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for NodeFrame with fn js_box(self : NodeFrame) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_nodeFrame_box_store, self, "NodeFrame")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for NodeFrame with fn js_unbox(v : @core.JsValue) -> NodeFrame {
  @core.jsbox_unwrap_value(_nodeFrame_box_store, v)
}

///|
#cfg(target = "native")
let _nodeFunction_box_store : Array[NodeFunction] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for NodeFunction with fn js_box(self : NodeFunction) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_nodeFunction_box_store, self, "NodeFunction")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for NodeFunction with fn js_unbox(v : @core.JsValue) -> NodeFunction {
  @core.jsbox_unwrap_value(_nodeFunction_box_store, v)
}

///|
#cfg(target = "native")
let _nodeFunctionInput_box_store : Array[NodeFunctionInput] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for NodeFunctionInput with fn js_box(self : NodeFunctionInput) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_nodeFunctionInput_box_store, self, "NodeFunctionInput")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for NodeFunctionInput with fn js_unbox(v : @core.JsValue) -> NodeFunctionInput {
  @core.jsbox_unwrap_value(_nodeFunctionInput_box_store, v)
}

///|
#cfg(target = "native")
let _nodeParser_box_store : Array[NodeParser] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for NodeParser with fn js_box(self : NodeParser) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_nodeParser_box_store, self, "NodeParser")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for NodeParser with fn js_unbox(v : @core.JsValue) -> NodeParser {
  @core.jsbox_unwrap_value(_nodeParser_box_store, v)
}

///|
#cfg(target = "native")
let _nodeUniform_box_store : Array[NodeUniform] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for NodeUniform with fn js_box(self : NodeUniform) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_nodeUniform_box_store, self, "NodeUniform")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for NodeUniform with fn js_unbox(v : @core.JsValue) -> NodeUniform {
  @core.jsbox_unwrap_value(_nodeUniform_box_store, v)
}

///|
#cfg(target = "native")
let _nodeVar_box_store : Array[NodeVar] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for NodeVar with fn js_box(self : NodeVar) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_nodeVar_box_store, self, "NodeVar")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for NodeVar with fn js_unbox(v : @core.JsValue) -> NodeVar {
  @core.jsbox_unwrap_value(_nodeVar_box_store, v)
}

///|
#cfg(target = "native")
let _nodeVarying_box_store : Array[NodeVarying] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for NodeVarying with fn js_box(self : NodeVarying) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_nodeVarying_box_store, self, "NodeVarying")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for NodeVarying with fn js_unbox(v : @core.JsValue) -> NodeVarying {
  @core.jsbox_unwrap_value(_nodeVarying_box_store, v)
}

///|
#cfg(target = "native")
let _outputStructNode_box_store : Array[OutputStructNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for OutputStructNode with fn js_box(self : OutputStructNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_outputStructNode_box_store, self, "OutputStructNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for OutputStructNode with fn js_unbox(v : @core.JsValue) -> OutputStructNode {
  @core.jsbox_unwrap_value(_outputStructNode_box_store, v)
}

///|
#cfg(target = "native")
let _overrideContextNode_box_store : Array[OverrideContextNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for OverrideContextNode with fn js_box(self : OverrideContextNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_overrideContextNode_box_store, self, "OverrideContextNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for OverrideContextNode with fn js_unbox(v : @core.JsValue) -> OverrideContextNode {
  @core.jsbox_unwrap_value(_overrideContextNode_box_store, v)
}

///|
#cfg(target = "native")
let _parameterNode_box_store : Array[ParameterNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for ParameterNode with fn js_box(self : ParameterNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_parameterNode_box_store, self, "ParameterNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for ParameterNode with fn js_unbox(v : @core.JsValue) -> ParameterNode {
  @core.jsbox_unwrap_value(_parameterNode_box_store, v)
}

///|
#cfg(target = "native")
let _propertyNode_box_store : Array[PropertyNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for PropertyNode with fn js_box(self : PropertyNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_propertyNode_box_store, self, "PropertyNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for PropertyNode with fn js_unbox(v : @core.JsValue) -> PropertyNode {
  @core.jsbox_unwrap_value(_propertyNode_box_store, v)
}

///|
#cfg(target = "native")
let _stackNode_box_store : Array[StackNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for StackNode with fn js_box(self : StackNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_stackNode_box_store, self, "StackNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for StackNode with fn js_unbox(v : @core.JsValue) -> StackNode {
  @core.jsbox_unwrap_value(_stackNode_box_store, v)
}

///|
#cfg(target = "native")
let _stackFrame_box_store : Array[StackFrame] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for StackFrame with fn js_box(self : StackFrame) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_stackFrame_box_store, self, "StackFrame")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for StackFrame with fn js_unbox(v : @core.JsValue) -> StackFrame {
  @core.jsbox_unwrap_value(_stackFrame_box_store, v)
}

///|
#cfg(target = "native")
let _stackTrace_box_store : Array[StackTrace] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for StackTrace with fn js_box(self : StackTrace) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_stackTrace_box_store, self, "StackTrace")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for StackTrace with fn js_unbox(v : @core.JsValue) -> StackTrace {
  @core.jsbox_unwrap_value(_stackTrace_box_store, v)
}

///|
#cfg(target = "native")
let _structNode_box_store : Array[StructNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for StructNode with fn js_box(self : StructNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_structNode_box_store, self, "StructNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for StructNode with fn js_unbox(v : @core.JsValue) -> StructNode {
  @core.jsbox_unwrap_value(_structNode_box_store, v)
}

///|
#cfg(target = "native")
let _structFn_box_store : Array[StructFn] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for StructFn with fn js_box(self : StructFn) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_structFn_box_store, self, "StructFn")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for StructFn with fn js_unbox(v : @core.JsValue) -> StructFn {
  @core.jsbox_unwrap_value(_structFn_box_store, v)
}

///|
#cfg(target = "native")
let _structMember_box_store : Array[StructMember] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for StructMember with fn js_box(self : StructMember) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_structMember_box_store, self, "StructMember")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for StructMember with fn js_unbox(v : @core.JsValue) -> StructMember {
  @core.jsbox_unwrap_value(_structMember_box_store, v)
}

///|
#cfg(target = "native")
let _structType_box_store : Array[StructType] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for StructType with fn js_box(self : StructType) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_structType_box_store, self, "StructType")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for StructType with fn js_unbox(v : @core.JsValue) -> StructType {
  @core.jsbox_unwrap_value(_structType_box_store, v)
}

///|
#cfg(target = "native")
let _structTypeNode_box_store : Array[StructTypeNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for StructTypeNode with fn js_box(self : StructTypeNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_structTypeNode_box_store, self, "StructTypeNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for StructTypeNode with fn js_unbox(v : @core.JsValue) -> StructTypeNode {
  @core.jsbox_unwrap_value(_structTypeNode_box_store, v)
}

///|
#cfg(target = "native")
let _subBuildNode_box_store : Array[SubBuildNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for SubBuildNode with fn js_box(self : SubBuildNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_subBuildNode_box_store, self, "SubBuildNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for SubBuildNode with fn js_unbox(v : @core.JsValue) -> SubBuildNode {
  @core.jsbox_unwrap_value(_subBuildNode_box_store, v)
}

///|
#cfg(target = "native")
let _tempNode_box_store : Array[TempNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for TempNode with fn js_box(self : TempNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_tempNode_box_store, self, "TempNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for TempNode with fn js_unbox(v : @core.JsValue) -> TempNode {
  @core.jsbox_unwrap_value(_tempNode_box_store, v)
}

///|
#cfg(target = "native")
let _uniformGroupNode_box_store : Array[UniformGroupNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for UniformGroupNode with fn js_box(self : UniformGroupNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_uniformGroupNode_box_store, self, "UniformGroupNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for UniformGroupNode with fn js_unbox(v : @core.JsValue) -> UniformGroupNode {
  @core.jsbox_unwrap_value(_uniformGroupNode_box_store, v)
}

///|
#cfg(target = "native")
let _uniformNode_box_store : Array[UniformNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for UniformNode with fn js_box(self : UniformNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_uniformNode_box_store, self, "UniformNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for UniformNode with fn js_unbox(v : @core.JsValue) -> UniformNode {
  @core.jsbox_unwrap_value(_uniformNode_box_store, v)
}

///|
#cfg(target = "native")
let _varNode_box_store : Array[VarNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for VarNode with fn js_box(self : VarNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_varNode_box_store, self, "VarNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for VarNode with fn js_unbox(v : @core.JsValue) -> VarNode {
  @core.jsbox_unwrap_value(_varNode_box_store, v)
}

///|
#cfg(target = "native")
let _varyingNode_box_store : Array[VaryingNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for VaryingNode with fn js_box(self : VaryingNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_varyingNode_box_store, self, "VaryingNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for VaryingNode with fn js_unbox(v : @core.JsValue) -> VaryingNode {
  @core.jsbox_unwrap_value(_varyingNode_box_store, v)
}

///|
#cfg(target = "native")
let _bumpMapNode_box_store : Array[BumpMapNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for BumpMapNode with fn js_box(self : BumpMapNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_bumpMapNode_box_store, self, "BumpMapNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for BumpMapNode with fn js_unbox(v : @core.JsValue) -> BumpMapNode {
  @core.jsbox_unwrap_value(_bumpMapNode_box_store, v)
}

///|
#cfg(target = "native")
let _colorSpaceNode_box_store : Array[ColorSpaceNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for ColorSpaceNode with fn js_box(self : ColorSpaceNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_colorSpaceNode_box_store, self, "ColorSpaceNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for ColorSpaceNode with fn js_unbox(v : @core.JsValue) -> ColorSpaceNode {
  @core.jsbox_unwrap_value(_colorSpaceNode_box_store, v)
}

///|
#cfg(target = "native")
let _frontFacingNode_box_store : Array[FrontFacingNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for FrontFacingNode with fn js_box(self : FrontFacingNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_frontFacingNode_box_store, self, "FrontFacingNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for FrontFacingNode with fn js_unbox(v : @core.JsValue) -> FrontFacingNode {
  @core.jsbox_unwrap_value(_frontFacingNode_box_store, v)
}

///|
#cfg(target = "native")
let _normalMapNode_box_store : Array[NormalMapNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for NormalMapNode with fn js_box(self : NormalMapNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_normalMapNode_box_store, self, "NormalMapNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for NormalMapNode with fn js_unbox(v : @core.JsValue) -> NormalMapNode {
  @core.jsbox_unwrap_value(_normalMapNode_box_store, v)
}

///|
#cfg(target = "native")
let _passNodeOptions_box_store : Array[PassNodeOptions] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for PassNodeOptions with fn js_box(self : PassNodeOptions) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_passNodeOptions_box_store, self, "PassNodeOptions")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for PassNodeOptions with fn js_unbox(v : @core.JsValue) -> PassNodeOptions {
  @core.jsbox_unwrap_value(_passNodeOptions_box_store, v)
}

///|
#cfg(target = "native")
let _passTextureNode_box_store : Array[PassTextureNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for PassTextureNode with fn js_box(self : PassTextureNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_passTextureNode_box_store, self, "PassTextureNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for PassTextureNode with fn js_unbox(v : @core.JsValue) -> PassTextureNode {
  @core.jsbox_unwrap_value(_passTextureNode_box_store, v)
}

///|
#cfg(target = "native")
let _passMultipleTextureNode_box_store : Array[PassMultipleTextureNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for PassMultipleTextureNode with fn js_box(self : PassMultipleTextureNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_passMultipleTextureNode_box_store, self, "PassMultipleTextureNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for PassMultipleTextureNode with fn js_unbox(v : @core.JsValue) -> PassMultipleTextureNode {
  @core.jsbox_unwrap_value(_passMultipleTextureNode_box_store, v)
}

///|
#cfg(target = "native")
let _passNodeContextCache_box_store : Array[PassNodeContextCache] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for PassNodeContextCache with fn js_box(self : PassNodeContextCache) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_passNodeContextCache_box_store, self, "PassNodeContextCache")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for PassNodeContextCache with fn js_unbox(v : @core.JsValue) -> PassNodeContextCache {
  @core.jsbox_unwrap_value(_passNodeContextCache_box_store, v)
}

///|
#cfg(target = "native")
let _passNode_box_store : Array[PassNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for PassNode with fn js_box(self : PassNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_passNode_box_store, self, "PassNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for PassNode with fn js_unbox(v : @core.JsValue) -> PassNode {
  @core.jsbox_unwrap_value(_passNode_box_store, v)
}

///|
#cfg(target = "native")
let _renderOutputNode_box_store : Array[RenderOutputNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for RenderOutputNode with fn js_box(self : RenderOutputNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_renderOutputNode_box_store, self, "RenderOutputNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for RenderOutputNode with fn js_unbox(v : @core.JsValue) -> RenderOutputNode {
  @core.jsbox_unwrap_value(_renderOutputNode_box_store, v)
}

///|
#cfg(target = "native")
let _screenNode_box_store : Array[ScreenNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for ScreenNode with fn js_box(self : ScreenNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_screenNode_box_store, self, "ScreenNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for ScreenNode with fn js_unbox(v : @core.JsValue) -> ScreenNode {
  @core.jsbox_unwrap_value(_screenNode_box_store, v)
}

///|
#cfg(target = "native")
let _toneMappingNode_box_store : Array[ToneMappingNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for ToneMappingNode with fn js_box(self : ToneMappingNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_toneMappingNode_box_store, self, "ToneMappingNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for ToneMappingNode with fn js_unbox(v : @core.JsValue) -> ToneMappingNode {
  @core.jsbox_unwrap_value(_toneMappingNode_box_store, v)
}

///|
#cfg(target = "native")
let _toonOutlinePassNode_box_store : Array[ToonOutlinePassNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for ToonOutlinePassNode with fn js_box(self : ToonOutlinePassNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_toonOutlinePassNode_box_store, self, "ToonOutlinePassNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for ToonOutlinePassNode with fn js_unbox(v : @core.JsValue) -> ToonOutlinePassNode {
  @core.jsbox_unwrap_value(_toonOutlinePassNode_box_store, v)
}

///|
#cfg(target = "native")
let _viewportDepthNode_box_store : Array[ViewportDepthNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for ViewportDepthNode with fn js_box(self : ViewportDepthNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_viewportDepthNode_box_store, self, "ViewportDepthNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for ViewportDepthNode with fn js_unbox(v : @core.JsValue) -> ViewportDepthNode {
  @core.jsbox_unwrap_value(_viewportDepthNode_box_store, v)
}

///|
#cfg(target = "native")
let _viewportDepthTextureNode_box_store : Array[ViewportDepthTextureNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for ViewportDepthTextureNode with fn js_box(self : ViewportDepthTextureNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_viewportDepthTextureNode_box_store, self, "ViewportDepthTextureNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for ViewportDepthTextureNode with fn js_unbox(v : @core.JsValue) -> ViewportDepthTextureNode {
  @core.jsbox_unwrap_value(_viewportDepthTextureNode_box_store, v)
}

///|
#cfg(target = "native")
let _viewportSharedTextureNode_box_store : Array[ViewportSharedTextureNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for ViewportSharedTextureNode with fn js_box(self : ViewportSharedTextureNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_viewportSharedTextureNode_box_store, self, "ViewportSharedTextureNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for ViewportSharedTextureNode with fn js_unbox(v : @core.JsValue) -> ViewportSharedTextureNode {
  @core.jsbox_unwrap_value(_viewportSharedTextureNode_box_store, v)
}

///|
#cfg(target = "native")
let _viewportTextureNode_box_store : Array[ViewportTextureNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for ViewportTextureNode with fn js_box(self : ViewportTextureNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_viewportTextureNode_box_store, self, "ViewportTextureNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for ViewportTextureNode with fn js_unbox(v : @core.JsValue) -> ViewportTextureNode {
  @core.jsbox_unwrap_value(_viewportTextureNode_box_store, v)
}

///|
#cfg(target = "native")
let _contextGetViewZ_box_store : Array[ContextGetViewZ] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for ContextGetViewZ with fn js_box(self : ContextGetViewZ) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_contextGetViewZ_box_store, self, "ContextGetViewZ")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for ContextGetViewZ with fn js_unbox(v : @core.JsValue) -> ContextGetViewZ {
  @core.jsbox_unwrap_value(_contextGetViewZ_box_store, v)
}

///|
#cfg(target = "native")
let _basicLightingModel_box_store : Array[BasicLightingModel] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for BasicLightingModel with fn js_box(self : BasicLightingModel) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_basicLightingModel_box_store, self, "BasicLightingModel")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for BasicLightingModel with fn js_unbox(v : @core.JsValue) -> BasicLightingModel {
  @core.jsbox_unwrap_value(_basicLightingModel_box_store, v)
}

///|
#cfg(target = "native")
let _phongLightingModel_box_store : Array[PhongLightingModel] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for PhongLightingModel with fn js_box(self : PhongLightingModel) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_phongLightingModel_box_store, self, "PhongLightingModel")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for PhongLightingModel with fn js_unbox(v : @core.JsValue) -> PhongLightingModel {
  @core.jsbox_unwrap_value(_phongLightingModel_box_store, v)
}

///|
#cfg(target = "native")
let _physicalLightingModel_box_store : Array[PhysicalLightingModel] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for PhysicalLightingModel with fn js_box(self : PhysicalLightingModel) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_physicalLightingModel_box_store, self, "PhysicalLightingModel")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for PhysicalLightingModel with fn js_unbox(v : @core.JsValue) -> PhysicalLightingModel {
  @core.jsbox_unwrap_value(_physicalLightingModel_box_store, v)
}

///|
#cfg(target = "native")
let _shadowMaskModel_box_store : Array[ShadowMaskModel] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for ShadowMaskModel with fn js_box(self : ShadowMaskModel) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_shadowMaskModel_box_store, self, "ShadowMaskModel")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for ShadowMaskModel with fn js_unbox(v : @core.JsValue) -> ShadowMaskModel {
  @core.jsbox_unwrap_value(_shadowMaskModel_box_store, v)
}

///|
#cfg(target = "native")
let _toonLightingModel_box_store : Array[ToonLightingModel] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for ToonLightingModel with fn js_box(self : ToonLightingModel) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_toonLightingModel_box_store, self, "ToonLightingModel")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for ToonLightingModel with fn js_unbox(v : @core.JsValue) -> ToonLightingModel {
  @core.jsbox_unwrap_value(_toonLightingModel_box_store, v)
}

///|
#cfg(target = "native")
let _volumeMaterialProperties_box_store : Array[VolumeMaterialProperties] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for VolumeMaterialProperties with fn js_box(self : VolumeMaterialProperties) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_volumeMaterialProperties_box_store, self, "VolumeMaterialProperties")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for VolumeMaterialProperties with fn js_unbox(v : @core.JsValue) -> VolumeMaterialProperties {
  @core.jsbox_unwrap_value(_volumeMaterialProperties_box_store, v)
}

///|
#cfg(target = "native")
let _volumetricLightingModel_box_store : Array[VolumetricLightingModel] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for VolumetricLightingModel with fn js_box(self : VolumetricLightingModel) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_volumetricLightingModel_box_store, self, "VolumetricLightingModel")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for VolumetricLightingModel with fn js_unbox(v : @core.JsValue) -> VolumetricLightingModel {
  @core.jsbox_unwrap_value(_volumetricLightingModel_box_store, v)
}

///|
#cfg(target = "native")
let _rangeNode_box_store : Array[RangeNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for RangeNode with fn js_box(self : RangeNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_rangeNode_box_store, self, "RangeNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for RangeNode with fn js_unbox(v : @core.JsValue) -> RangeNode {
  @core.jsbox_unwrap_value(_rangeNode_box_store, v)
}

///|
#cfg(target = "native")
let _atomicFunctionNode_box_store : Array[AtomicFunctionNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for AtomicFunctionNode with fn js_box(self : AtomicFunctionNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_atomicFunctionNode_box_store, self, "AtomicFunctionNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for AtomicFunctionNode with fn js_unbox(v : @core.JsValue) -> AtomicFunctionNode {
  @core.jsbox_unwrap_value(_atomicFunctionNode_box_store, v)
}

///|
#cfg(target = "native")
let _barrierNode_box_store : Array[BarrierNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for BarrierNode with fn js_box(self : BarrierNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_barrierNode_box_store, self, "BarrierNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for BarrierNode with fn js_unbox(v : @core.JsValue) -> BarrierNode {
  @core.jsbox_unwrap_value(_barrierNode_box_store, v)
}

///|
#cfg(target = "native")
let _computeBuiltinNode_box_store : Array[ComputeBuiltinNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for ComputeBuiltinNode with fn js_box(self : ComputeBuiltinNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_computeBuiltinNode_box_store, self, "ComputeBuiltinNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for ComputeBuiltinNode with fn js_unbox(v : @core.JsValue) -> ComputeBuiltinNode {
  @core.jsbox_unwrap_value(_computeBuiltinNode_box_store, v)
}

///|
#cfg(target = "native")
let _computeNode_box_store : Array[ComputeNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for ComputeNode with fn js_box(self : ComputeNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_computeNode_box_store, self, "ComputeNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for ComputeNode with fn js_unbox(v : @core.JsValue) -> ComputeNode {
  @core.jsbox_unwrap_value(_computeNode_box_store, v)
}

///|
#cfg(target = "native")
let _subgroupFunctionNode_box_store : Array[SubgroupFunctionNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for SubgroupFunctionNode with fn js_box(self : SubgroupFunctionNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_subgroupFunctionNode_box_store, self, "SubgroupFunctionNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for SubgroupFunctionNode with fn js_unbox(v : @core.JsValue) -> SubgroupFunctionNode {
  @core.jsbox_unwrap_value(_subgroupFunctionNode_box_store, v)
}

///|
#cfg(target = "native")
let _workgroupInfoElementNode_box_store : Array[WorkgroupInfoElementNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for WorkgroupInfoElementNode with fn js_box(self : WorkgroupInfoElementNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_workgroupInfoElementNode_box_store, self, "WorkgroupInfoElementNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for WorkgroupInfoElementNode with fn js_unbox(v : @core.JsValue) -> WorkgroupInfoElementNode {
  @core.jsbox_unwrap_value(_workgroupInfoElementNode_box_store, v)
}

///|
#cfg(target = "native")
let _workgroupInfoNode_box_store : Array[WorkgroupInfoNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for WorkgroupInfoNode with fn js_box(self : WorkgroupInfoNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_workgroupInfoNode_box_store, self, "WorkgroupInfoNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for WorkgroupInfoNode with fn js_unbox(v : @core.JsValue) -> WorkgroupInfoNode {
  @core.jsbox_unwrap_value(_workgroupInfoNode_box_store, v)
}

///|
#cfg(target = "native")
let _ambientLightNode_box_store : Array[AmbientLightNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for AmbientLightNode with fn js_box(self : AmbientLightNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_ambientLightNode_box_store, self, "AmbientLightNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for AmbientLightNode with fn js_unbox(v : @core.JsValue) -> AmbientLightNode {
  @core.jsbox_unwrap_value(_ambientLightNode_box_store, v)
}

///|
#cfg(target = "native")
let _lightData_box_store : Array[LightData] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for LightData with fn js_box(self : LightData) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_lightData_box_store, self, "LightData")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for LightData with fn js_unbox(v : @core.JsValue) -> LightData {
  @core.jsbox_unwrap_value(_lightData_box_store, v)
}

///|
#cfg(target = "native")
let _analyticLightNode_box_store : Array[AnalyticLightNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for AnalyticLightNode with fn js_box(self : AnalyticLightNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_analyticLightNode_box_store, self, "AnalyticLightNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for AnalyticLightNode with fn js_unbox(v : @core.JsValue) -> AnalyticLightNode {
  @core.jsbox_unwrap_value(_analyticLightNode_box_store, v)
}

///|
#cfg(target = "native")
let _aONode_box_store : Array[AONode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for AONode with fn js_box(self : AONode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_aONode_box_store, self, "AONode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for AONode with fn js_unbox(v : @core.JsValue) -> AONode {
  @core.jsbox_unwrap_value(_aONode_box_store, v)
}

///|
#cfg(target = "native")
let _basicEnvironmentNode_box_store : Array[BasicEnvironmentNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for BasicEnvironmentNode with fn js_box(self : BasicEnvironmentNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_basicEnvironmentNode_box_store, self, "BasicEnvironmentNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for BasicEnvironmentNode with fn js_unbox(v : @core.JsValue) -> BasicEnvironmentNode {
  @core.jsbox_unwrap_value(_basicEnvironmentNode_box_store, v)
}

///|
#cfg(target = "native")
let _basicLightMapNode_box_store : Array[BasicLightMapNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for BasicLightMapNode with fn js_box(self : BasicLightMapNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_basicLightMapNode_box_store, self, "BasicLightMapNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for BasicLightMapNode with fn js_unbox(v : @core.JsValue) -> BasicLightMapNode {
  @core.jsbox_unwrap_value(_basicLightMapNode_box_store, v)
}

///|
#cfg(target = "native")
let _reflectedLight_box_store : Array[ReflectedLight] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for ReflectedLight with fn js_box(self : ReflectedLight) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_reflectedLight_box_store, self, "ReflectedLight")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for ReflectedLight with fn js_unbox(v : @core.JsValue) -> ReflectedLight {
  @core.jsbox_unwrap_value(_reflectedLight_box_store, v)
}

///|
#cfg(target = "native")
let _lightingContextNode_box_store : Array[LightingContextNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for LightingContextNode with fn js_box(self : LightingContextNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_lightingContextNode_box_store, self, "LightingContextNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for LightingContextNode with fn js_unbox(v : @core.JsValue) -> LightingContextNode {
  @core.jsbox_unwrap_value(_lightingContextNode_box_store, v)
}

///|
#cfg(target = "native")
let _directionalLightNode_box_store : Array[DirectionalLightNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for DirectionalLightNode with fn js_box(self : DirectionalLightNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_directionalLightNode_box_store, self, "DirectionalLightNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for DirectionalLightNode with fn js_unbox(v : @core.JsValue) -> DirectionalLightNode {
  @core.jsbox_unwrap_value(_directionalLightNode_box_store, v)
}

///|
#cfg(target = "native")
let _environmentNode_box_store : Array[EnvironmentNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for EnvironmentNode with fn js_box(self : EnvironmentNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_environmentNode_box_store, self, "EnvironmentNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for EnvironmentNode with fn js_unbox(v : @core.JsValue) -> EnvironmentNode {
  @core.jsbox_unwrap_value(_environmentNode_box_store, v)
}

///|
#cfg(target = "native")
let _hemisphereLightNode_box_store : Array[HemisphereLightNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for HemisphereLightNode with fn js_box(self : HemisphereLightNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_hemisphereLightNode_box_store, self, "HemisphereLightNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for HemisphereLightNode with fn js_unbox(v : @core.JsValue) -> HemisphereLightNode {
  @core.jsbox_unwrap_value(_hemisphereLightNode_box_store, v)
}

///|
#cfg(target = "native")
let _iESSpotLightNode_box_store : Array[IESSpotLightNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for IESSpotLightNode with fn js_box(self : IESSpotLightNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_iESSpotLightNode_box_store, self, "IESSpotLightNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for IESSpotLightNode with fn js_unbox(v : @core.JsValue) -> IESSpotLightNode {
  @core.jsbox_unwrap_value(_iESSpotLightNode_box_store, v)
}

///|
#cfg(target = "native")
let _irradianceNode_box_store : Array[IrradianceNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for IrradianceNode with fn js_box(self : IrradianceNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_irradianceNode_box_store, self, "IrradianceNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for IrradianceNode with fn js_unbox(v : @core.JsValue) -> IrradianceNode {
  @core.jsbox_unwrap_value(_irradianceNode_box_store, v)
}

///|
#cfg(target = "native")
let _lightProbeNode_box_store : Array[LightProbeNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for LightProbeNode with fn js_box(self : LightProbeNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_lightProbeNode_box_store, self, "LightProbeNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for LightProbeNode with fn js_unbox(v : @core.JsValue) -> LightProbeNode {
  @core.jsbox_unwrap_value(_lightProbeNode_box_store, v)
}

///|
#cfg(target = "native")
let _lightNodeClass_box_store : Array[LightNodeClass] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for LightNodeClass with fn js_box(self : LightNodeClass) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_lightNodeClass_box_store, self, "LightNodeClass")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for LightNodeClass with fn js_unbox(v : @core.JsValue) -> LightNodeClass {
  @core.jsbox_unwrap_value(_lightNodeClass_box_store, v)
}

///|
#cfg(target = "native")
let _lightsNode_box_store : Array[LightsNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for LightsNode with fn js_box(self : LightsNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_lightsNode_box_store, self, "LightsNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for LightsNode with fn js_unbox(v : @core.JsValue) -> LightsNode {
  @core.jsbox_unwrap_value(_lightsNode_box_store, v)
}

///|
#cfg(target = "native")
let _lightingNode_box_store : Array[LightingNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for LightingNode with fn js_box(self : LightingNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_lightingNode_box_store, self, "LightingNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for LightingNode with fn js_unbox(v : @core.JsValue) -> LightingNode {
  @core.jsbox_unwrap_value(_lightingNode_box_store, v)
}

///|
#cfg(target = "native")
let _pointLightNode_box_store : Array[PointLightNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for PointLightNode with fn js_box(self : PointLightNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_pointLightNode_box_store, self, "PointLightNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for PointLightNode with fn js_unbox(v : @core.JsValue) -> PointLightNode {
  @core.jsbox_unwrap_value(_pointLightNode_box_store, v)
}

///|
#cfg(target = "native")
let _pointShadowNode_box_store : Array[PointShadowNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for PointShadowNode with fn js_box(self : PointShadowNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_pointShadowNode_box_store, self, "PointShadowNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for PointShadowNode with fn js_unbox(v : @core.JsValue) -> PointShadowNode {
  @core.jsbox_unwrap_value(_pointShadowNode_box_store, v)
}

///|
#cfg(target = "native")
let _projectorLightNode_box_store : Array[ProjectorLightNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for ProjectorLightNode with fn js_box(self : ProjectorLightNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_projectorLightNode_box_store, self, "ProjectorLightNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for ProjectorLightNode with fn js_unbox(v : @core.JsValue) -> ProjectorLightNode {
  @core.jsbox_unwrap_value(_projectorLightNode_box_store, v)
}

///|
#cfg(target = "native")
let _rectAreaLightLtc_box_store : Array[RectAreaLightLtc] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for RectAreaLightLtc with fn js_box(self : RectAreaLightLtc) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_rectAreaLightLtc_box_store, self, "RectAreaLightLtc")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for RectAreaLightLtc with fn js_unbox(v : @core.JsValue) -> RectAreaLightLtc {
  @core.jsbox_unwrap_value(_rectAreaLightLtc_box_store, v)
}

///|
#cfg(target = "native")
let _rectAreaLightNode_box_store : Array[RectAreaLightNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for RectAreaLightNode with fn js_box(self : RectAreaLightNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_rectAreaLightNode_box_store, self, "RectAreaLightNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for RectAreaLightNode with fn js_unbox(v : @core.JsValue) -> RectAreaLightNode {
  @core.jsbox_unwrap_value(_rectAreaLightNode_box_store, v)
}

///|
#cfg(target = "native")
let _shadowBaseNode_box_store : Array[ShadowBaseNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for ShadowBaseNode with fn js_box(self : ShadowBaseNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_shadowBaseNode_box_store, self, "ShadowBaseNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for ShadowBaseNode with fn js_unbox(v : @core.JsValue) -> ShadowBaseNode {
  @core.jsbox_unwrap_value(_shadowBaseNode_box_store, v)
}

///|
#cfg(target = "native")
let _shadowFilterInputs_box_store : Array[ShadowFilterInputs] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for ShadowFilterInputs with fn js_box(self : ShadowFilterInputs) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_shadowFilterInputs_box_store, self, "ShadowFilterInputs")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for ShadowFilterInputs with fn js_unbox(v : @core.JsValue) -> ShadowFilterInputs {
  @core.jsbox_unwrap_value(_shadowFilterInputs_box_store, v)
}

///|
#cfg(target = "native")
let _shadowRenderTarget_box_store : Array[ShadowRenderTarget] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for ShadowRenderTarget with fn js_box(self : ShadowRenderTarget) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_shadowRenderTarget_box_store, self, "ShadowRenderTarget")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for ShadowRenderTarget with fn js_unbox(v : @core.JsValue) -> ShadowRenderTarget {
  @core.jsbox_unwrap_value(_shadowRenderTarget_box_store, v)
}

///|
#cfg(target = "native")
let _shadowNode_box_store : Array[ShadowNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for ShadowNode with fn js_box(self : ShadowNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_shadowNode_box_store, self, "ShadowNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for ShadowNode with fn js_unbox(v : @core.JsValue) -> ShadowNode {
  @core.jsbox_unwrap_value(_shadowNode_box_store, v)
}

///|
#cfg(target = "native")
let _spotLightNode_box_store : Array[SpotLightNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for SpotLightNode with fn js_box(self : SpotLightNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_spotLightNode_box_store, self, "SpotLightNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for SpotLightNode with fn js_unbox(v : @core.JsValue) -> SpotLightNode {
  @core.jsbox_unwrap_value(_spotLightNode_box_store, v)
}

///|
#cfg(target = "native")
let _line2NodeMaterial_box_store : Array[Line2NodeMaterial] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for Line2NodeMaterial with fn js_box(self : Line2NodeMaterial) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_line2NodeMaterial_box_store, self, "Line2NodeMaterial")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for Line2NodeMaterial with fn js_unbox(v : @core.JsValue) -> Line2NodeMaterial {
  @core.jsbox_unwrap_value(_line2NodeMaterial_box_store, v)
}

///|
#cfg(target = "native")
let _lineBasicNodeMaterial_box_store : Array[LineBasicNodeMaterial] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for LineBasicNodeMaterial with fn js_box(self : LineBasicNodeMaterial) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_lineBasicNodeMaterial_box_store, self, "LineBasicNodeMaterial")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for LineBasicNodeMaterial with fn js_unbox(v : @core.JsValue) -> LineBasicNodeMaterial {
  @core.jsbox_unwrap_value(_lineBasicNodeMaterial_box_store, v)
}

///|
#cfg(target = "native")
let _lineDashedNodeMaterial_box_store : Array[LineDashedNodeMaterial] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for LineDashedNodeMaterial with fn js_box(self : LineDashedNodeMaterial) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_lineDashedNodeMaterial_box_store, self, "LineDashedNodeMaterial")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for LineDashedNodeMaterial with fn js_unbox(v : @core.JsValue) -> LineDashedNodeMaterial {
  @core.jsbox_unwrap_value(_lineDashedNodeMaterial_box_store, v)
}

///|
#cfg(target = "native")
let _nodeMaterialObserver_box_store : Array[NodeMaterialObserver] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for NodeMaterialObserver with fn js_box(self : NodeMaterialObserver) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_nodeMaterialObserver_box_store, self, "NodeMaterialObserver")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for NodeMaterialObserver with fn js_unbox(v : @core.JsValue) -> NodeMaterialObserver {
  @core.jsbox_unwrap_value(_nodeMaterialObserver_box_store, v)
}

///|
#cfg(target = "native")
let _meshBasicNodeMaterial_box_store : Array[MeshBasicNodeMaterial] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for MeshBasicNodeMaterial with fn js_box(self : MeshBasicNodeMaterial) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_meshBasicNodeMaterial_box_store, self, "MeshBasicNodeMaterial")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for MeshBasicNodeMaterial with fn js_unbox(v : @core.JsValue) -> MeshBasicNodeMaterial {
  @core.jsbox_unwrap_value(_meshBasicNodeMaterial_box_store, v)
}

///|
#cfg(target = "native")
let _meshLambertNodeMaterial_box_store : Array[MeshLambertNodeMaterial] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for MeshLambertNodeMaterial with fn js_box(self : MeshLambertNodeMaterial) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_meshLambertNodeMaterial_box_store, self, "MeshLambertNodeMaterial")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for MeshLambertNodeMaterial with fn js_unbox(v : @core.JsValue) -> MeshLambertNodeMaterial {
  @core.jsbox_unwrap_value(_meshLambertNodeMaterial_box_store, v)
}

///|
#cfg(target = "native")
let _meshMatcapNodeMaterial_box_store : Array[MeshMatcapNodeMaterial] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for MeshMatcapNodeMaterial with fn js_box(self : MeshMatcapNodeMaterial) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_meshMatcapNodeMaterial_box_store, self, "MeshMatcapNodeMaterial")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for MeshMatcapNodeMaterial with fn js_unbox(v : @core.JsValue) -> MeshMatcapNodeMaterial {
  @core.jsbox_unwrap_value(_meshMatcapNodeMaterial_box_store, v)
}

///|
#cfg(target = "native")
let _meshNormalNodeMaterial_box_store : Array[MeshNormalNodeMaterial] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for MeshNormalNodeMaterial with fn js_box(self : MeshNormalNodeMaterial) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_meshNormalNodeMaterial_box_store, self, "MeshNormalNodeMaterial")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for MeshNormalNodeMaterial with fn js_unbox(v : @core.JsValue) -> MeshNormalNodeMaterial {
  @core.jsbox_unwrap_value(_meshNormalNodeMaterial_box_store, v)
}

///|
#cfg(target = "native")
let _meshPhongNodeMaterial_box_store : Array[MeshPhongNodeMaterial] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for MeshPhongNodeMaterial with fn js_box(self : MeshPhongNodeMaterial) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_meshPhongNodeMaterial_box_store, self, "MeshPhongNodeMaterial")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for MeshPhongNodeMaterial with fn js_unbox(v : @core.JsValue) -> MeshPhongNodeMaterial {
  @core.jsbox_unwrap_value(_meshPhongNodeMaterial_box_store, v)
}

///|
#cfg(target = "native")
let _meshPhysicalNodeMaterial_box_store : Array[MeshPhysicalNodeMaterial] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for MeshPhysicalNodeMaterial with fn js_box(self : MeshPhysicalNodeMaterial) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_meshPhysicalNodeMaterial_box_store, self, "MeshPhysicalNodeMaterial")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for MeshPhysicalNodeMaterial with fn js_unbox(v : @core.JsValue) -> MeshPhysicalNodeMaterial {
  @core.jsbox_unwrap_value(_meshPhysicalNodeMaterial_box_store, v)
}

///|
#cfg(target = "native")
let _sSSLightingModel_box_store : Array[SSSLightingModel] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for SSSLightingModel with fn js_box(self : SSSLightingModel) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_sSSLightingModel_box_store, self, "SSSLightingModel")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for SSSLightingModel with fn js_unbox(v : @core.JsValue) -> SSSLightingModel {
  @core.jsbox_unwrap_value(_sSSLightingModel_box_store, v)
}

///|
#cfg(target = "native")
let _meshSSSNodeMaterial_box_store : Array[MeshSSSNodeMaterial] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for MeshSSSNodeMaterial with fn js_box(self : MeshSSSNodeMaterial) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_meshSSSNodeMaterial_box_store, self, "MeshSSSNodeMaterial")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for MeshSSSNodeMaterial with fn js_unbox(v : @core.JsValue) -> MeshSSSNodeMaterial {
  @core.jsbox_unwrap_value(_meshSSSNodeMaterial_box_store, v)
}

///|
#cfg(target = "native")
let _meshStandardNodeMaterial_box_store : Array[MeshStandardNodeMaterial] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for MeshStandardNodeMaterial with fn js_box(self : MeshStandardNodeMaterial) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_meshStandardNodeMaterial_box_store, self, "MeshStandardNodeMaterial")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for MeshStandardNodeMaterial with fn js_unbox(v : @core.JsValue) -> MeshStandardNodeMaterial {
  @core.jsbox_unwrap_value(_meshStandardNodeMaterial_box_store, v)
}

///|
#cfg(target = "native")
let _meshToonNodeMaterial_box_store : Array[MeshToonNodeMaterial] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for MeshToonNodeMaterial with fn js_box(self : MeshToonNodeMaterial) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_meshToonNodeMaterial_box_store, self, "MeshToonNodeMaterial")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for MeshToonNodeMaterial with fn js_unbox(v : @core.JsValue) -> MeshToonNodeMaterial {
  @core.jsbox_unwrap_value(_meshToonNodeMaterial_box_store, v)
}

///|
#cfg(target = "native")
let _baseNodeMaterial_box_store : Array[BaseNodeMaterial] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for BaseNodeMaterial with fn js_box(self : BaseNodeMaterial) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_baseNodeMaterial_box_store, self, "BaseNodeMaterial")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for BaseNodeMaterial with fn js_unbox(v : @core.JsValue) -> BaseNodeMaterial {
  @core.jsbox_unwrap_value(_baseNodeMaterial_box_store, v)
}

///|
#cfg(target = "native")
let _contextGetOutput_box_store : Array[ContextGetOutput] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for ContextGetOutput with fn js_box(self : ContextGetOutput) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_contextGetOutput_box_store, self, "ContextGetOutput")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for ContextGetOutput with fn js_unbox(v : @core.JsValue) -> ContextGetOutput {
  @core.jsbox_unwrap_value(_contextGetOutput_box_store, v)
}

///|
#cfg(target = "native")
let _pointsNodeMaterial_box_store : Array[PointsNodeMaterial] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for PointsNodeMaterial with fn js_box(self : PointsNodeMaterial) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_pointsNodeMaterial_box_store, self, "PointsNodeMaterial")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for PointsNodeMaterial with fn js_unbox(v : @core.JsValue) -> PointsNodeMaterial {
  @core.jsbox_unwrap_value(_pointsNodeMaterial_box_store, v)
}

///|
#cfg(target = "native")
let _shadowNodeMaterial_box_store : Array[ShadowNodeMaterial] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for ShadowNodeMaterial with fn js_box(self : ShadowNodeMaterial) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_shadowNodeMaterial_box_store, self, "ShadowNodeMaterial")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for ShadowNodeMaterial with fn js_unbox(v : @core.JsValue) -> ShadowNodeMaterial {
  @core.jsbox_unwrap_value(_shadowNodeMaterial_box_store, v)
}

///|
#cfg(target = "native")
let _spriteNodeMaterial_box_store : Array[SpriteNodeMaterial] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for SpriteNodeMaterial with fn js_box(self : SpriteNodeMaterial) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_spriteNodeMaterial_box_store, self, "SpriteNodeMaterial")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for SpriteNodeMaterial with fn js_unbox(v : @core.JsValue) -> SpriteNodeMaterial {
  @core.jsbox_unwrap_value(_spriteNodeMaterial_box_store, v)
}

///|
#cfg(target = "native")
let _volumeNodeMaterial_box_store : Array[VolumeNodeMaterial] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for VolumeNodeMaterial with fn js_box(self : VolumeNodeMaterial) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_volumeNodeMaterial_box_store, self, "VolumeNodeMaterial")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for VolumeNodeMaterial with fn js_unbox(v : @core.JsValue) -> VolumeNodeMaterial {
  @core.jsbox_unwrap_value(_volumeNodeMaterial_box_store, v)
}

///|
#cfg(target = "native")
let _bitcastNode_box_store : Array[BitcastNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for BitcastNode with fn js_box(self : BitcastNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_bitcastNode_box_store, self, "BitcastNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for BitcastNode with fn js_unbox(v : @core.JsValue) -> BitcastNode {
  @core.jsbox_unwrap_value(_bitcastNode_box_store, v)
}

///|
#cfg(target = "native")
let _bitcountNode_box_store : Array[BitcountNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for BitcountNode with fn js_box(self : BitcountNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_bitcountNode_box_store, self, "BitcountNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for BitcountNode with fn js_unbox(v : @core.JsValue) -> BitcountNode {
  @core.jsbox_unwrap_value(_bitcountNode_box_store, v)
}

///|
#cfg(target = "native")
let _conditionalNode_box_store : Array[ConditionalNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for ConditionalNode with fn js_box(self : ConditionalNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_conditionalNode_box_store, self, "ConditionalNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for ConditionalNode with fn js_unbox(v : @core.JsValue) -> ConditionalNode {
  @core.jsbox_unwrap_value(_conditionalNode_box_store, v)
}

///|
#cfg(target = "native")
let _mathNode_box_store : Array[MathNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for MathNode with fn js_box(self : MathNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_mathNode_box_store, self, "MathNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for MathNode with fn js_unbox(v : @core.JsValue) -> MathNode {
  @core.jsbox_unwrap_value(_mathNode_box_store, v)
}

///|
#cfg(target = "native")
let _operatorNode_box_store : Array[OperatorNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for OperatorNode with fn js_box(self : OperatorNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_operatorNode_box_store, self, "OperatorNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for OperatorNode with fn js_unbox(v : @core.JsValue) -> OperatorNode {
  @core.jsbox_unwrap_value(_operatorNode_box_store, v)
}

///|
#cfg(target = "native")
let _packFloatNode_box_store : Array[PackFloatNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for PackFloatNode with fn js_box(self : PackFloatNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_packFloatNode_box_store, self, "PackFloatNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for PackFloatNode with fn js_unbox(v : @core.JsValue) -> PackFloatNode {
  @core.jsbox_unwrap_value(_packFloatNode_box_store, v)
}

///|
#cfg(target = "native")
let _packed4x8IntegerNode_box_store : Array[Packed4x8IntegerNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for Packed4x8IntegerNode with fn js_box(self : Packed4x8IntegerNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_packed4x8IntegerNode_box_store, self, "Packed4x8IntegerNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for Packed4x8IntegerNode with fn js_unbox(v : @core.JsValue) -> Packed4x8IntegerNode {
  @core.jsbox_unwrap_value(_packed4x8IntegerNode_box_store, v)
}

///|
#cfg(target = "native")
let _unpackFloatNode_box_store : Array[UnpackFloatNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for UnpackFloatNode with fn js_box(self : UnpackFloatNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_unpackFloatNode_box_store, self, "UnpackFloatNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for UnpackFloatNode with fn js_unbox(v : @core.JsValue) -> UnpackFloatNode {
  @core.jsbox_unwrap_value(_unpackFloatNode_box_store, v)
}

///|
#cfg(target = "native")
let _gLSLNodeFunction_box_store : Array[GLSLNodeFunction] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for GLSLNodeFunction with fn js_box(self : GLSLNodeFunction) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_gLSLNodeFunction_box_store, self, "GLSLNodeFunction")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for GLSLNodeFunction with fn js_unbox(v : @core.JsValue) -> GLSLNodeFunction {
  @core.jsbox_unwrap_value(_gLSLNodeFunction_box_store, v)
}

///|
#cfg(target = "native")
let _pMREMNode_box_store : Array[PMREMNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for PMREMNode with fn js_box(self : PMREMNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_pMREMNode_box_store, self, "PMREMNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for PMREMNode with fn js_unbox(v : @core.JsValue) -> PMREMNode {
  @core.jsbox_unwrap_value(_pMREMNode_box_store, v)
}

///|
#cfg(target = "native")
let _fnLayoutInput_box_store : Array[FnLayoutInput] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for FnLayoutInput with fn js_box(self : FnLayoutInput) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_fnLayoutInput_box_store, self, "FnLayoutInput")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for FnLayoutInput with fn js_unbox(v : @core.JsValue) -> FnLayoutInput {
  @core.jsbox_unwrap_value(_fnLayoutInput_box_store, v)
}

///|
#cfg(target = "native")
let _fnLayout_box_store : Array[FnLayout] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for FnLayout with fn js_box(self : FnLayout) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_fnLayout_box_store, self, "FnLayout")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for FnLayout with fn js_unbox(v : @core.JsValue) -> FnLayout {
  @core.jsbox_unwrap_value(_fnLayout_box_store, v)
}

///|
#cfg(target = "native")
let _shaderNodeInternal_box_store : Array[ShaderNodeInternal] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for ShaderNodeInternal with fn js_box(self : ShaderNodeInternal) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_shaderNodeInternal_box_store, self, "ShaderNodeInternal")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for ShaderNodeInternal with fn js_unbox(v : @core.JsValue) -> ShaderNodeInternal {
  @core.jsbox_unwrap_value(_shaderNodeInternal_box_store, v)
}

///|
#cfg(target = "native")
let _shaderCallNodeInternal_box_store : Array[ShaderCallNodeInternal] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for ShaderCallNodeInternal with fn js_box(self : ShaderCallNodeInternal) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_shaderCallNodeInternal_box_store, self, "ShaderCallNodeInternal")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for ShaderCallNodeInternal with fn js_unbox(v : @core.JsValue) -> ShaderCallNodeInternal {
  @core.jsbox_unwrap_value(_shaderCallNodeInternal_box_store, v)
}

///|
#cfg(target = "native")
let _fnNode_box_store : Array[FnNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for FnNode with fn js_box(self : FnNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_fnNode_box_store, self, "FnNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for FnNode with fn js_unbox(v : @core.JsValue) -> FnNode {
  @core.jsbox_unwrap_value(_fnNode_box_store, v)
}

///|
#cfg(target = "native")
let _shaderFn_box_store : Array[ShaderFn] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for ShaderFn with fn js_box(self : ShaderFn) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_shaderFn_box_store, self, "ShaderFn")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for ShaderFn with fn js_unbox(v : @core.JsValue) -> ShaderFn {
  @core.jsbox_unwrap_value(_shaderFn_box_store, v)
}

///|
#cfg(target = "native")
let _fnInputs_box_store : Array[FnInputs] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for FnInputs with fn js_box(self : FnInputs) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_fnInputs_box_store, self, "FnInputs")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for FnInputs with fn js_unbox(v : @core.JsValue) -> FnInputs {
  @core.jsbox_unwrap_value(_fnInputs_box_store, v)
}

///|
#cfg(target = "native")
let _arrayElementNode_box_store : Array[ArrayElementNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for ArrayElementNode with fn js_box(self : ArrayElementNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_arrayElementNode_box_store, self, "ArrayElementNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for ArrayElementNode with fn js_unbox(v : @core.JsValue) -> ArrayElementNode {
  @core.jsbox_unwrap_value(_arrayElementNode_box_store, v)
}

///|
#cfg(target = "native")
let _convertNode_box_store : Array[ConvertNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for ConvertNode with fn js_box(self : ConvertNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_convertNode_box_store, self, "ConvertNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for ConvertNode with fn js_unbox(v : @core.JsValue) -> ConvertNode {
  @core.jsbox_unwrap_value(_convertNode_box_store, v)
}

///|
#cfg(target = "native")
let _cubeMapNode_box_store : Array[CubeMapNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for CubeMapNode with fn js_box(self : CubeMapNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_cubeMapNode_box_store, self, "CubeMapNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for CubeMapNode with fn js_unbox(v : @core.JsValue) -> CubeMapNode {
  @core.jsbox_unwrap_value(_cubeMapNode_box_store, v)
}

///|
#cfg(target = "native")
let _debugNode_box_store : Array[DebugNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for DebugNode with fn js_box(self : DebugNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_debugNode_box_store, self, "DebugNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for DebugNode with fn js_unbox(v : @core.JsValue) -> DebugNode {
  @core.jsbox_unwrap_value(_debugNode_box_store, v)
}

///|
#cfg(target = "native")
let _eventNode_box_store : Array[EventNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for EventNode with fn js_box(self : EventNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_eventNode_box_store, self, "EventNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for EventNode with fn js_unbox(v : @core.JsValue) -> EventNode {
  @core.jsbox_unwrap_value(_eventNode_box_store, v)
}

///|
#cfg(target = "native")
let _flipNode_box_store : Array[FlipNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for FlipNode with fn js_box(self : FlipNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_flipNode_box_store, self, "FlipNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for FlipNode with fn js_unbox(v : @core.JsValue) -> FlipNode {
  @core.jsbox_unwrap_value(_flipNode_box_store, v)
}

///|
#cfg(target = "native")
let _functionOverloadingNode_box_store : Array[FunctionOverloadingNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for FunctionOverloadingNode with fn js_box(self : FunctionOverloadingNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_functionOverloadingNode_box_store, self, "FunctionOverloadingNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for FunctionOverloadingNode with fn js_unbox(v : @core.JsValue) -> FunctionOverloadingNode {
  @core.jsbox_unwrap_value(_functionOverloadingNode_box_store, v)
}

///|
#cfg(target = "native")
let _joinNode_box_store : Array[JoinNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for JoinNode with fn js_box(self : JoinNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_joinNode_box_store, self, "JoinNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for JoinNode with fn js_unbox(v : @core.JsValue) -> JoinNode {
  @core.jsbox_unwrap_value(_joinNode_box_store, v)
}

///|
#cfg(target = "native")
let _loopNode_box_store : Array[LoopNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for LoopNode with fn js_box(self : LoopNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_loopNode_box_store, self, "LoopNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for LoopNode with fn js_unbox(v : @core.JsValue) -> LoopNode {
  @core.jsbox_unwrap_value(_loopNode_box_store, v)
}

///|
#cfg(target = "native")
let _maxMipLevelNode_box_store : Array[MaxMipLevelNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for MaxMipLevelNode with fn js_box(self : MaxMipLevelNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_maxMipLevelNode_box_store, self, "MaxMipLevelNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for MaxMipLevelNode with fn js_unbox(v : @core.JsValue) -> MaxMipLevelNode {
  @core.jsbox_unwrap_value(_maxMipLevelNode_box_store, v)
}

///|
#cfg(target = "native")
let _memberNode_box_store : Array[MemberNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for MemberNode with fn js_box(self : MemberNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_memberNode_box_store, self, "MemberNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for MemberNode with fn js_unbox(v : @core.JsValue) -> MemberNode {
  @core.jsbox_unwrap_value(_memberNode_box_store, v)
}

///|
#cfg(target = "native")
let _reflectorNode_box_store : Array[ReflectorNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for ReflectorNode with fn js_box(self : ReflectorNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_reflectorNode_box_store, self, "ReflectorNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for ReflectorNode with fn js_unbox(v : @core.JsValue) -> ReflectorNode {
  @core.jsbox_unwrap_value(_reflectorNode_box_store, v)
}

///|
#cfg(target = "native")
let _reflectorBaseNode_box_store : Array[ReflectorBaseNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for ReflectorBaseNode with fn js_box(self : ReflectorBaseNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_reflectorBaseNode_box_store, self, "ReflectorBaseNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for ReflectorBaseNode with fn js_unbox(v : @core.JsValue) -> ReflectorBaseNode {
  @core.jsbox_unwrap_value(_reflectorBaseNode_box_store, v)
}

///|
#cfg(target = "native")
let _rotateNode_box_store : Array[RotateNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for RotateNode with fn js_box(self : RotateNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_rotateNode_box_store, self, "RotateNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for RotateNode with fn js_unbox(v : @core.JsValue) -> RotateNode {
  @core.jsbox_unwrap_value(_rotateNode_box_store, v)
}

///|
#cfg(target = "native")
let _rTTNode_box_store : Array[RTTNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for RTTNode with fn js_box(self : RTTNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_rTTNode_box_store, self, "RTTNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for RTTNode with fn js_unbox(v : @core.JsValue) -> RTTNode {
  @core.jsbox_unwrap_value(_rTTNode_box_store, v)
}

///|
#cfg(target = "native")
let _sampleNode_box_store : Array[SampleNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for SampleNode with fn js_box(self : SampleNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_sampleNode_box_store, self, "SampleNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for SampleNode with fn js_unbox(v : @core.JsValue) -> SampleNode {
  @core.jsbox_unwrap_value(_sampleNode_box_store, v)
}

///|
#cfg(target = "native")
let _setNode_box_store : Array[SetNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for SetNode with fn js_box(self : SetNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_setNode_box_store, self, "SetNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for SetNode with fn js_unbox(v : @core.JsValue) -> SetNode {
  @core.jsbox_unwrap_value(_setNode_box_store, v)
}

///|
#cfg(target = "native")
let _splitNode_box_store : Array[SplitNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for SplitNode with fn js_box(self : SplitNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_splitNode_box_store, self, "SplitNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for SplitNode with fn js_unbox(v : @core.JsValue) -> SplitNode {
  @core.jsbox_unwrap_value(_splitNode_box_store, v)
}

///|
#cfg(target = "native")
let _storageArrayElementNode_box_store : Array[StorageArrayElementNode] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for StorageArrayElementNode with fn js_box(self : StorageArrayElementNode) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_storageArrayElementNode_box_store, self, "StorageArrayElementNode")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for StorageArrayElementNode with fn js_unbox(v : @core.JsValue) -> StorageArrayElementNode {
  @core.jsbox_unwrap_value(_storageArrayElementNode_box_store, v)
}

///|
#cfg(target = "native")
let _contextGetUV_box_store : Array[ContextGetUV] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for ContextGetUV with fn js_box(self : ContextGetUV) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_contextGetUV_box_store, self, "ContextGetUV")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for ContextGetUV with fn js_unbox(v : @core.JsValue) -> ContextGetUV {
  @core.jsbox_unwrap_value(_contextGetUV_box_store, v)
}

///|
#cfg(target = "native")
impl @core.JsBox for ChainMapWeakMap with fn js_box(self : ChainMapWeakMap) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
impl @core.JsUnbox for ChainMapWeakMap with fn js_unbox(v : @core.JsValue) -> ChainMapWeakMap {
  { handle: v, }
}

///|
#cfg(target = "native")
pub impl @core.JsBox for ComputePipeline with fn js_box(self : ComputePipeline) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for ComputePipeline with fn js_unbox(v : @core.JsValue) -> ComputePipeline {
  { handle: v, }
}

///|
#cfg(target = "native")
pub impl @core.JsBox for GLSLNodeParser with fn js_box(self : GLSLNodeParser) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for GLSLNodeParser with fn js_unbox(v : @core.JsValue) -> GLSLNodeParser {
  { handle: v, }
}

///|
#cfg(target = "native")
pub impl @core.JsBox for IndirectStorageBufferAttribute with fn js_box(self : IndirectStorageBufferAttribute) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for IndirectStorageBufferAttribute with fn js_unbox(v : @core.JsValue) -> IndirectStorageBufferAttribute {
  { handle: v, }
}

///|
#cfg(target = "native")
impl @core.JsBox for RefSetHandle with fn js_box(self : RefSetHandle) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
impl @core.JsUnbox for RefSetHandle with fn js_unbox(v : @core.JsValue) -> RefSetHandle {
  { handle: v, }
}

///|
#cfg(target = "native")
pub impl @core.JsBox for RenderObjectPipeline with fn js_box(self : RenderObjectPipeline) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for RenderObjectPipeline with fn js_unbox(v : @core.JsValue) -> RenderObjectPipeline {
  { handle: v, }
}

///|
#cfg(target = "native")
pub impl @core.JsBox for StorageBufferAttribute with fn js_box(self : StorageBufferAttribute) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for StorageBufferAttribute with fn js_unbox(v : @core.JsValue) -> StorageBufferAttribute {
  { handle: v, }
}

///|
#cfg(target = "native")
pub impl @core.JsBox for StorageInstancedBufferAttribute with fn js_box(self : StorageInstancedBufferAttribute) -> @core.JsValue {
  self.handle
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for StorageInstancedBufferAttribute with fn js_unbox(v : @core.JsValue) -> StorageInstancedBufferAttribute {
  { handle: v, }
}
///|
#cfg(target = "native")
let _bufferAttributeValue_box_store : Array[BufferAttributeValue] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for BufferAttributeValue with fn js_box(self : BufferAttributeValue) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_bufferAttributeValue_box_store, self, "BufferAttributeValue")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for BufferAttributeValue with fn js_unbox(v : @core.JsValue) -> BufferAttributeValue {
  @core.jsbox_unwrap_value(_bufferAttributeValue_box_store, v)
}

///|
#cfg(target = "native")
let _referenceObject_box_store : Array[ReferenceObject] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for ReferenceObject with fn js_box(self : ReferenceObject) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_referenceObject_box_store, self, "ReferenceObject")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for ReferenceObject with fn js_unbox(v : @core.JsValue) -> ReferenceObject {
  @core.jsbox_unwrap_value(_referenceObject_box_store, v)
}

///|
#cfg(target = "native")
let _storageBufferType_box_store : Array[StorageBufferType] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for StorageBufferType with fn js_box(self : StorageBufferType) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_storageBufferType_box_store, self, "StorageBufferType")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for StorageBufferType with fn js_unbox(v : @core.JsValue) -> StorageBufferType {
  @core.jsbox_unwrap_value(_storageBufferType_box_store, v)
}

///|
#cfg(target = "native")
let _functionCallParameters_box_store : Array[FunctionCallParameters] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for FunctionCallParameters with fn js_box(self : FunctionCallParameters) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_functionCallParameters_box_store, self, "FunctionCallParameters")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for FunctionCallParameters with fn js_unbox(v : @core.JsValue) -> FunctionCallParameters {
  @core.jsbox_unwrap_value(_functionCallParameters_box_store, v)
}

///|
#cfg(target = "native")
let _attributeBuffer_box_store : Array[AttributeBuffer] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for AttributeBuffer with fn js_box(self : AttributeBuffer) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_attributeBuffer_box_store, self, "AttributeBuffer")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for AttributeBuffer with fn js_unbox(v : @core.JsValue) -> AttributeBuffer {
  @core.jsbox_unwrap_value(_attributeBuffer_box_store, v)
}

///|
#cfg(target = "native")
let _computeGroup_box_store : Array[ComputeGroup] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for ComputeGroup with fn js_box(self : ComputeGroup) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_computeGroup_box_store, self, "ComputeGroup")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for ComputeGroup with fn js_unbox(v : @core.JsValue) -> ComputeGroup {
  @core.jsbox_unwrap_value(_computeGroup_box_store, v)
}

///|
#cfg(target = "native")
let _textureCopyRegion_box_store : Array[TextureCopyRegion] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for TextureCopyRegion with fn js_box(self : TextureCopyRegion) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_textureCopyRegion_box_store, self, "TextureCopyRegion")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for TextureCopyRegion with fn js_unbox(v : @core.JsValue) -> TextureCopyRegion {
  @core.jsbox_unwrap_value(_textureCopyRegion_box_store, v)
}

///|
#cfg(target = "native")
let _textureCopyPosition_box_store : Array[TextureCopyPosition] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for TextureCopyPosition with fn js_box(self : TextureCopyPosition) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_textureCopyPosition_box_store, self, "TextureCopyPosition")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for TextureCopyPosition with fn js_unbox(v : @core.JsValue) -> TextureCopyPosition {
  @core.jsbox_unwrap_value(_textureCopyPosition_box_store, v)
}

///|
#cfg(target = "native")
let _framebufferSource_box_store : Array[FramebufferSource] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for FramebufferSource with fn js_box(self : FramebufferSource) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_framebufferSource_box_store, self, "FramebufferSource")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for FramebufferSource with fn js_unbox(v : @core.JsValue) -> FramebufferSource {
  @core.jsbox_unwrap_value(_framebufferSource_box_store, v)
}

///|
#cfg(target = "native")
let _attributeType_box_store : Array[AttributeType] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for AttributeType with fn js_box(self : AttributeType) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_attributeType_box_store, self, "AttributeType")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for AttributeType with fn js_unbox(v : @core.JsValue) -> AttributeType {
  @core.jsbox_unwrap_value(_attributeType_box_store, v)
}

///|
#cfg(target = "native")
let _nodeBuilderOwner_box_store : Array[NodeBuilderOwner] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for NodeBuilderOwner with fn js_box(self : NodeBuilderOwner) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_nodeBuilderOwner_box_store, self, "NodeBuilderOwner")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for NodeBuilderOwner with fn js_unbox(v : @core.JsValue) -> NodeBuilderOwner {
  @core.jsbox_unwrap_value(_nodeBuilderOwner_box_store, v)
}

///|
#cfg(target = "native")
let _pipelineKind_box_store : Array[PipelineKind] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for PipelineKind with fn js_box(self : PipelineKind) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_pipelineKind_box_store, self, "PipelineKind")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for PipelineKind with fn js_unbox(v : @core.JsValue) -> PipelineKind {
  @core.jsbox_unwrap_value(_pipelineKind_box_store, v)
}

///|
#cfg(target = "native")
let _materialPropertyValue_box_store : Array[MaterialPropertyValue] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for MaterialPropertyValue with fn js_box(self : MaterialPropertyValue) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_materialPropertyValue_box_store, self, "MaterialPropertyValue")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for MaterialPropertyValue with fn js_unbox(v : @core.JsValue) -> MaterialPropertyValue {
  @core.jsbox_unwrap_value(_materialPropertyValue_box_store, v)
}

///|
#cfg(target = "native")
let _handleObjectFunction_box_store : Array[HandleObjectFunction] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for HandleObjectFunction with fn js_box(self : HandleObjectFunction) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_handleObjectFunction_box_store, self, "HandleObjectFunction")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for HandleObjectFunction with fn js_unbox(v : @core.JsValue) -> HandleObjectFunction {
  @core.jsbox_unwrap_value(_handleObjectFunction_box_store, v)
}

///|
#cfg(target = "native")
let _compilationItem_box_store : Array[CompilationItem] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for CompilationItem with fn js_box(self : CompilationItem) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_compilationItem_box_store, self, "CompilationItem")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for CompilationItem with fn js_unbox(v : @core.JsValue) -> CompilationItem {
  @core.jsbox_unwrap_value(_compilationItem_box_store, v)
}

///|
#cfg(target = "native")
let _nodeChildIndex_box_store : Array[NodeChildIndex] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for NodeChildIndex with fn js_box(self : NodeChildIndex) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_nodeChildIndex_box_store, self, "NodeChildIndex")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for NodeChildIndex with fn js_unbox(v : @core.JsValue) -> NodeChildIndex {
  @core.jsbox_unwrap_value(_nodeChildIndex_box_store, v)
}

///|
#cfg(target = "native")
let _buildOutput_box_store : Array[BuildOutput] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for BuildOutput with fn js_box(self : BuildOutput) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_buildOutput_box_store, self, "BuildOutput")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for BuildOutput with fn js_unbox(v : @core.JsValue) -> BuildOutput {
  @core.jsbox_unwrap_value(_buildOutput_box_store, v)
}

///|
#cfg(target = "native")
let _buildResult_box_store : Array[BuildResult] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for BuildResult with fn js_box(self : BuildResult) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_buildResult_box_store, self, "BuildResult")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for BuildResult with fn js_unbox(v : @core.JsValue) -> BuildResult {
  @core.jsbox_unwrap_value(_buildResult_box_store, v)
}

///|
#cfg(target = "native")
let _nodeUpdateState_box_store : Array[NodeUpdateState] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for NodeUpdateState with fn js_box(self : NodeUpdateState) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_nodeUpdateState_box_store, self, "NodeUpdateState")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for NodeUpdateState with fn js_unbox(v : @core.JsValue) -> NodeUpdateState {
  @core.jsbox_unwrap_value(_nodeUpdateState_box_store, v)
}

///|
#cfg(target = "native")
let _nodeVariable_box_store : Array[NodeVariable] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for NodeVariable with fn js_box(self : NodeVariable) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_nodeVariable_box_store, self, "NodeVariable")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for NodeVariable with fn js_unbox(v : @core.JsValue) -> NodeVariable {
  @core.jsbox_unwrap_value(_nodeVariable_box_store, v)
}

///|
#cfg(target = "native")
let _contextValue_box_store : Array[ContextValue] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for ContextValue with fn js_box(self : ContextValue) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_contextValue_box_store, self, "ContextValue")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for ContextValue with fn js_unbox(v : @core.JsValue) -> ContextValue {
  @core.jsbox_unwrap_value(_contextValue_box_store, v)
}

///|
#cfg(target = "native")
let _nodePropertyValue_box_store : Array[NodePropertyValue] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for NodePropertyValue with fn js_box(self : NodePropertyValue) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_nodePropertyValue_box_store, self, "NodePropertyValue")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for NodePropertyValue with fn js_unbox(v : @core.JsValue) -> NodePropertyValue {
  @core.jsbox_unwrap_value(_nodePropertyValue_box_store, v)
}

///|
#cfg(target = "native")
let _builderObject_box_store : Array[BuilderObject] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for BuilderObject with fn js_box(self : BuilderObject) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_builderObject_box_store, self, "BuilderObject")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for BuilderObject with fn js_unbox(v : @core.JsValue) -> BuilderObject {
  @core.jsbox_unwrap_value(_builderObject_box_store, v)
}

///|
#cfg(target = "native")
let _computeDispatchSize_box_store : Array[ComputeDispatchSize] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for ComputeDispatchSize with fn js_box(self : ComputeDispatchSize) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_computeDispatchSize_box_store, self, "ComputeDispatchSize")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for ComputeDispatchSize with fn js_unbox(v : @core.JsValue) -> ComputeDispatchSize {
  @core.jsbox_unwrap_value(_computeDispatchSize_box_store, v)
}

///|
#cfg(target = "native")
let _fnLayoutArg_box_store : Array[FnLayoutArg] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for FnLayoutArg with fn js_box(self : FnLayoutArg) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_fnLayoutArg_box_store, self, "FnLayoutArg")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for FnLayoutArg with fn js_unbox(v : @core.JsValue) -> FnLayoutArg {
  @core.jsbox_unwrap_value(_fnLayoutArg_box_store, v)
}

///|
#cfg(target = "native")
let _tslValue_box_store : Array[TslValue] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for TslValue with fn js_box(self : TslValue) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_tslValue_box_store, self, "TslValue")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for TslValue with fn js_unbox(v : @core.JsValue) -> TslValue {
  @core.jsbox_unwrap_value(_tslValue_box_store, v)
}

///|
#cfg(target = "native")
let _eventCallback_box_store : Array[EventCallback] = []

///|
#cfg(target = "native")
pub impl @core.JsBox for EventCallback with fn js_box(self : EventCallback) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_eventCallback_box_store, self, "EventCallback")
}

///|
#cfg(target = "native")
pub impl @core.JsUnbox for EventCallback with fn js_unbox(v : @core.JsValue) -> EventCallback {
  @core.jsbox_unwrap_value(_eventCallback_box_store, v)
}
///|
#cfg(target = "native")
let _bufferAttributeNodeUnset_box_store : Array[BufferAttributeNodeUnset] = []

///|
#cfg(target = "native")
impl @core.JsBox for BufferAttributeNodeUnset with fn js_box(self : BufferAttributeNodeUnset) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_bufferAttributeNodeUnset_box_store, self, "BufferAttributeNodeUnset")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for BufferAttributeNodeUnset with fn js_unbox(v : @core.JsValue) -> BufferAttributeNodeUnset {
  @core.jsbox_unwrap_value(_bufferAttributeNodeUnset_box_store, v)
}

///|
#cfg(target = "native")
let _instancePrevious_box_store : Array[InstancePrevious] = []

///|
#cfg(target = "native")
impl @core.JsBox for InstancePrevious with fn js_box(self : InstancePrevious) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_instancePrevious_box_store, self, "InstancePrevious")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for InstancePrevious with fn js_unbox(v : @core.JsValue) -> InstancePrevious {
  @core.jsbox_unwrap_value(_instancePrevious_box_store, v)
}

///|
#cfg(target = "native")
let _lightsData_box_store : Array[LightsData] = []

///|
#cfg(target = "native")
impl @core.JsBox for LightsData with fn js_box(self : LightsData) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_lightsData_box_store, self, "LightsData")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for LightsData with fn js_unbox(v : @core.JsValue) -> LightsData {
  @core.jsbox_unwrap_value(_lightsData_box_store, v)
}

///|
#cfg(target = "native")
let _morphEntry_box_store : Array[MorphEntry] = []

///|
#cfg(target = "native")
impl @core.JsBox for MorphEntry with fn js_box(self : MorphEntry) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_morphEntry_box_store, self, "MorphEntry")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for MorphEntry with fn js_unbox(v : @core.JsValue) -> MorphEntry {
  @core.jsbox_unwrap_value(_morphEntry_box_store, v)
}

///|
#cfg(target = "native")
let _morphInfluencesData_box_store : Array[MorphInfluencesData] = []

///|
#cfg(target = "native")
impl @core.JsBox for MorphInfluencesData with fn js_box(self : MorphInfluencesData) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_morphInfluencesData_box_store, self, "MorphInfluencesData")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for MorphInfluencesData with fn js_unbox(v : @core.JsValue) -> MorphInfluencesData {
  @core.jsbox_unwrap_value(_morphInfluencesData_box_store, v)
}

///|
#cfg(target = "native")
let _referenceAttributeNodeUnset_box_store : Array[ReferenceAttributeNodeUnset] = []

///|
#cfg(target = "native")
impl @core.JsBox for ReferenceAttributeNodeUnset with fn js_box(self : ReferenceAttributeNodeUnset) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_referenceAttributeNodeUnset_box_store, self, "ReferenceAttributeNodeUnset")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for ReferenceAttributeNodeUnset with fn js_unbox(v : @core.JsValue) -> ReferenceAttributeNodeUnset {
  @core.jsbox_unwrap_value(_referenceAttributeNodeUnset_box_store, v)
}

///|
#cfg(target = "native")
let _textureNodeUnset_box_store : Array[TextureNodeUnset] = []

///|
#cfg(target = "native")
impl @core.JsBox for TextureNodeUnset with fn js_box(self : TextureNodeUnset) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_textureNodeUnset_box_store, self, "TextureNodeUnset")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for TextureNodeUnset with fn js_unbox(v : @core.JsValue) -> TextureNodeUnset {
  @core.jsbox_unwrap_value(_textureNodeUnset_box_store, v)
}

///|
#cfg(target = "native")
let _velocityData_box_store : Array[VelocityData] = []

///|
#cfg(target = "native")
impl @core.JsBox for VelocityData with fn js_box(self : VelocityData) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_velocityData_box_store, self, "VelocityData")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for VelocityData with fn js_unbox(v : @core.JsValue) -> VelocityData {
  @core.jsbox_unwrap_value(_velocityData_box_store, v)
}

///|
#cfg(target = "native")
let _wireframeAttribute_box_store : Array[WireframeAttribute] = []

///|
#cfg(target = "native")
impl @core.JsBox for WireframeAttribute with fn js_box(self : WireframeAttribute) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_wireframeAttribute_box_store, self, "WireframeAttribute")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for WireframeAttribute with fn js_unbox(v : @core.JsValue) -> WireframeAttribute {
  @core.jsbox_unwrap_value(_wireframeAttribute_box_store, v)
}

///|
#cfg(target = "native")
let _infoMemoryEntry_box_store : Array[InfoMemoryEntry] = []

///|
#cfg(target = "native")
impl @core.JsBox for InfoMemoryEntry with fn js_box(self : InfoMemoryEntry) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_infoMemoryEntry_box_store, self, "InfoMemoryEntry")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for InfoMemoryEntry with fn js_unbox(v : @core.JsValue) -> InfoMemoryEntry {
  @core.jsbox_unwrap_value(_infoMemoryEntry_box_store, v)
}

///|
#cfg(target = "native")
let _baseLighting_box_store : Array[BaseLighting] = []

///|
#cfg(target = "native")
impl @core.JsBox for BaseLighting with fn js_box(self : BaseLighting) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_baseLighting_box_store, self, "BaseLighting")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for BaseLighting with fn js_unbox(v : @core.JsValue) -> BaseLighting {
  @core.jsbox_unwrap_value(_baseLighting_box_store, v)
}

///|
#cfg(target = "native")
let _nodeManagerCallHash_box_store : Array[NodeManagerCallHash] = []

///|
#cfg(target = "native")
impl @core.JsBox for NodeManagerCallHash with fn js_box(self : NodeManagerCallHash) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_nodeManagerCallHash_box_store, self, "NodeManagerCallHash")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for NodeManagerCallHash with fn js_unbox(v : @core.JsValue) -> NodeManagerCallHash {
  @core.jsbox_unwrap_value(_nodeManagerCallHash_box_store, v)
}

///|
#cfg(target = "native")
let _nodeManagerGroupData_box_store : Array[NodeManagerGroupData] = []

///|
#cfg(target = "native")
impl @core.JsBox for NodeManagerGroupData with fn js_box(self : NodeManagerGroupData) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_nodeManagerGroupData_box_store, self, "NodeManagerGroupData")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for NodeManagerGroupData with fn js_unbox(v : @core.JsValue) -> NodeManagerGroupData {
  @core.jsbox_unwrap_value(_nodeManagerGroupData_box_store, v)
}

///|
#cfg(target = "native")
let _baseRenderPipeline_box_store : Array[BaseRenderPipeline] = []

///|
#cfg(target = "native")
impl @core.JsBox for BaseRenderPipeline with fn js_box(self : BaseRenderPipeline) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_baseRenderPipeline_box_store, self, "BaseRenderPipeline")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for BaseRenderPipeline with fn js_unbox(v : @core.JsValue) -> BaseRenderPipeline {
  @core.jsbox_unwrap_value(_baseRenderPipeline_box_store, v)
}

///|
#cfg(target = "native")
let _compileScheduler_box_store : Array[CompileScheduler] = []

///|
#cfg(target = "native")
impl @core.JsBox for CompileScheduler with fn js_box(self : CompileScheduler) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_compileScheduler_box_store, self, "CompileScheduler")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for CompileScheduler with fn js_unbox(v : @core.JsValue) -> CompileScheduler {
  @core.jsbox_unwrap_value(_compileScheduler_box_store, v)
}

///|
#cfg(target = "native")
let _rendererQuadData_box_store : Array[RendererQuadData] = []

///|
#cfg(target = "native")
impl @core.JsBox for RendererQuadData with fn js_box(self : RendererQuadData) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_rendererQuadData_box_store, self, "RendererQuadData")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for RendererQuadData with fn js_unbox(v : @core.JsValue) -> RendererQuadData {
  @core.jsbox_unwrap_value(_rendererQuadData_box_store, v)
}

///|
#cfg(target = "native")
let _rendererCompiling_box_store : Array[RendererCompiling] = []

///|
#cfg(target = "native")
impl @core.JsBox for RendererCompiling with fn js_box(self : RendererCompiling) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_rendererCompiling_box_store, self, "RendererCompiling")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for RendererCompiling with fn js_unbox(v : @core.JsValue) -> RendererCompiling {
  @core.jsbox_unwrap_value(_rendererCompiling_box_store, v)
}

///|
#cfg(target = "native")
let _foundationStubBackend_box_store : Array[FoundationStubBackend] = []

///|
#cfg(target = "native")
impl @core.JsBox for FoundationStubBackend with fn js_box(self : FoundationStubBackend) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_foundationStubBackend_box_store, self, "FoundationStubBackend")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for FoundationStubBackend with fn js_unbox(v : @core.JsValue) -> FoundationStubBackend {
  @core.jsbox_unwrap_value(_foundationStubBackend_box_store, v)
}

///|
#cfg(target = "native")
let _baseDrawingPipeline_box_store : Array[BaseDrawingPipeline] = []

///|
#cfg(target = "native")
impl @core.JsBox for BaseDrawingPipeline with fn js_box(self : BaseDrawingPipeline) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_baseDrawingPipeline_box_store, self, "BaseDrawingPipeline")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for BaseDrawingPipeline with fn js_unbox(v : @core.JsValue) -> BaseDrawingPipeline {
  @core.jsbox_unwrap_value(_baseDrawingPipeline_box_store, v)
}

///|
#cfg(target = "native")
let _baseTimestampQueryPool_box_store : Array[BaseTimestampQueryPool] = []

///|
#cfg(target = "native")
impl @core.JsBox for BaseTimestampQueryPool with fn js_box(self : BaseTimestampQueryPool) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_baseTimestampQueryPool_box_store, self, "BaseTimestampQueryPool")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for BaseTimestampQueryPool with fn js_unbox(v : @core.JsValue) -> BaseTimestampQueryPool {
  @core.jsbox_unwrap_value(_baseTimestampQueryPool_box_store, v)
}

///|
#cfg(target = "native")
let _xRCameraSettings_box_store : Array[XRCameraSettings] = []

///|
#cfg(target = "native")
impl @core.JsBox for XRCameraSettings with fn js_box(self : XRCameraSettings) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_xRCameraSettings_box_store, self, "XRCameraSettings")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for XRCameraSettings with fn js_unbox(v : @core.JsValue) -> XRCameraSettings {
  @core.jsbox_unwrap_value(_xRCameraSettings_box_store, v)
}

///|
#cfg(target = "native")
let _xRWebGPUViewData_box_store : Array[XRWebGPUViewData] = []

///|
#cfg(target = "native")
impl @core.JsBox for XRWebGPUViewData with fn js_box(self : XRWebGPUViewData) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_xRWebGPUViewData_box_store, self, "XRWebGPUViewData")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for XRWebGPUViewData with fn js_unbox(v : @core.JsValue) -> XRWebGPUViewData {
  @core.jsbox_unwrap_value(_xRWebGPUViewData_box_store, v)
}

///|
#cfg(target = "native")
let _attributeNodeUnset_box_store : Array[AttributeNodeUnset] = []

///|
#cfg(target = "native")
impl @core.JsBox for AttributeNodeUnset with fn js_box(self : AttributeNodeUnset) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_attributeNodeUnset_box_store, self, "AttributeNodeUnset")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for AttributeNodeUnset with fn js_unbox(v : @core.JsValue) -> AttributeNodeUnset {
  @core.jsbox_unwrap_value(_attributeNodeUnset_box_store, v)
}

///|
#cfg(target = "native")
let _inputNodeUnset_box_store : Array[InputNodeUnset] = []

///|
#cfg(target = "native")
impl @core.JsBox for InputNodeUnset with fn js_box(self : InputNodeUnset) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_inputNodeUnset_box_store, self, "InputNodeUnset")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for InputNodeUnset with fn js_unbox(v : @core.JsValue) -> InputNodeUnset {
  @core.jsbox_unwrap_value(_inputNodeUnset_box_store, v)
}

///|
#cfg(target = "native")
let _moduleNodeScope_box_store : Array[ModuleNodeScope] = []

///|
#cfg(target = "native")
impl @core.JsBox for ModuleNodeScope with fn js_box(self : ModuleNodeScope) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_moduleNodeScope_box_store, self, "ModuleNodeScope")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for ModuleNodeScope with fn js_unbox(v : @core.JsValue) -> ModuleNodeScope {
  @core.jsbox_unwrap_value(_moduleNodeScope_box_store, v)
}

///|
#cfg(target = "native")
let _passNodeUnset_box_store : Array[PassNodeUnset] = []

///|
#cfg(target = "native")
impl @core.JsBox for PassNodeUnset with fn js_box(self : PassNodeUnset) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_passNodeUnset_box_store, self, "PassNodeUnset")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for PassNodeUnset with fn js_unbox(v : @core.JsValue) -> PassNodeUnset {
  @core.jsbox_unwrap_value(_passNodeUnset_box_store, v)
}

///|
#cfg(target = "native")
let _viewportTextureNodeUnset_box_store : Array[ViewportTextureNodeUnset] = []

///|
#cfg(target = "native")
impl @core.JsBox for ViewportTextureNodeUnset with fn js_box(self : ViewportTextureNodeUnset) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_viewportTextureNodeUnset_box_store, self, "ViewportTextureNodeUnset")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for ViewportTextureNodeUnset with fn js_unbox(v : @core.JsValue) -> ViewportTextureNodeUnset {
  @core.jsbox_unwrap_value(_viewportTextureNodeUnset_box_store, v)
}

///|
#cfg(target = "native")
let _analyticLightNodeUnset_box_store : Array[AnalyticLightNodeUnset] = []

///|
#cfg(target = "native")
impl @core.JsBox for AnalyticLightNodeUnset with fn js_box(self : AnalyticLightNodeUnset) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_analyticLightNodeUnset_box_store, self, "AnalyticLightNodeUnset")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for AnalyticLightNodeUnset with fn js_unbox(v : @core.JsValue) -> AnalyticLightNodeUnset {
  @core.jsbox_unwrap_value(_analyticLightNodeUnset_box_store, v)
}

///|
#cfg(target = "native")
let _lightsNodeUnset_box_store : Array[LightsNodeUnset] = []

///|
#cfg(target = "native")
impl @core.JsBox for LightsNodeUnset with fn js_box(self : LightsNodeUnset) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_lightsNodeUnset_box_store, self, "LightsNodeUnset")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for LightsNodeUnset with fn js_unbox(v : @core.JsValue) -> LightsNodeUnset {
  @core.jsbox_unwrap_value(_lightsNodeUnset_box_store, v)
}

///|
#cfg(target = "native")
let _shadowPassMaterialClass_box_store : Array[ShadowPassMaterialClass] = []

///|
#cfg(target = "native")
impl @core.JsBox for ShadowPassMaterialClass with fn js_box(self : ShadowPassMaterialClass) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_shadowPassMaterialClass_box_store, self, "ShadowPassMaterialClass")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for ShadowPassMaterialClass with fn js_unbox(v : @core.JsValue) -> ShadowPassMaterialClass {
  @core.jsbox_unwrap_value(_shadowPassMaterialClass_box_store, v)
}

///|
#cfg(target = "native")
let _shadowBaseRenderObjectFunction_box_store : Array[ShadowBaseRenderObjectFunction] = []

///|
#cfg(target = "native")
impl @core.JsBox for ShadowBaseRenderObjectFunction with fn js_box(self : ShadowBaseRenderObjectFunction) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_shadowBaseRenderObjectFunction_box_store, self, "ShadowBaseRenderObjectFunction")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for ShadowBaseRenderObjectFunction with fn js_unbox(v : @core.JsValue) -> ShadowBaseRenderObjectFunction {
  @core.jsbox_unwrap_value(_shadowBaseRenderObjectFunction_box_store, v)
}

///|
#cfg(target = "native")
let _shadowFilterUniforms_box_store : Array[ShadowFilterUniforms] = []

///|
#cfg(target = "native")
impl @core.JsBox for ShadowFilterUniforms with fn js_box(self : ShadowFilterUniforms) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_shadowFilterUniforms_box_store, self, "ShadowFilterUniforms")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for ShadowFilterUniforms with fn js_unbox(v : @core.JsValue) -> ShadowFilterUniforms {
  @core.jsbox_unwrap_value(_shadowFilterUniforms_box_store, v)
}

///|
#cfg(target = "native")
let _shadowNodeUnset_box_store : Array[ShadowNodeUnset] = []

///|
#cfg(target = "native")
impl @core.JsBox for ShadowNodeUnset with fn js_box(self : ShadowNodeUnset) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_shadowNodeUnset_box_store, self, "ShadowNodeUnset")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for ShadowNodeUnset with fn js_unbox(v : @core.JsValue) -> ShadowNodeUnset {
  @core.jsbox_unwrap_value(_shadowNodeUnset_box_store, v)
}

///|
#cfg(target = "native")
let _shadowNodeVsmMaps_box_store : Array[ShadowNodeVsmMaps] = []

///|
#cfg(target = "native")
impl @core.JsBox for ShadowNodeVsmMaps with fn js_box(self : ShadowNodeVsmMaps) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_shadowNodeVsmMaps_box_store, self, "ShadowNodeVsmMaps")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for ShadowNodeVsmMaps with fn js_unbox(v : @core.JsValue) -> ShadowNodeVsmMaps {
  @core.jsbox_unwrap_value(_shadowNodeVsmMaps_box_store, v)
}

///|
#cfg(target = "native")
let _spotLightNodeUnset_box_store : Array[SpotLightNodeUnset] = []

///|
#cfg(target = "native")
impl @core.JsBox for SpotLightNodeUnset with fn js_box(self : SpotLightNodeUnset) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_spotLightNodeUnset_box_store, self, "SpotLightNodeUnset")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for SpotLightNodeUnset with fn js_unbox(v : @core.JsValue) -> SpotLightNodeUnset {
  @core.jsbox_unwrap_value(_spotLightNodeUnset_box_store, v)
}

///|
#cfg(target = "native")
let _observerTextureTransform_box_store : Array[ObserverTextureTransform] = []

///|
#cfg(target = "native")
impl @core.JsBox for ObserverTextureTransform with fn js_box(self : ObserverTextureTransform) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_observerTextureTransform_box_store, self, "ObserverTextureTransform")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for ObserverTextureTransform with fn js_unbox(v : @core.JsValue) -> ObserverTextureTransform {
  @core.jsbox_unwrap_value(_observerTextureTransform_box_store, v)
}

///|
#cfg(target = "native")
let _observerTextureValue_box_store : Array[ObserverTextureValue] = []

///|
#cfg(target = "native")
impl @core.JsBox for ObserverTextureValue with fn js_box(self : ObserverTextureValue) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_observerTextureValue_box_store, self, "ObserverTextureValue")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for ObserverTextureValue with fn js_unbox(v : @core.JsValue) -> ObserverTextureValue {
  @core.jsbox_unwrap_value(_observerTextureValue_box_store, v)
}

///|
#cfg(target = "native")
let _observerMaterialData_box_store : Array[ObserverMaterialData] = []

///|
#cfg(target = "native")
impl @core.JsBox for ObserverMaterialData with fn js_box(self : ObserverMaterialData) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_observerMaterialData_box_store, self, "ObserverMaterialData")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for ObserverMaterialData with fn js_unbox(v : @core.JsValue) -> ObserverMaterialData {
  @core.jsbox_unwrap_value(_observerMaterialData_box_store, v)
}

///|
#cfg(target = "native")
let _observerAttributeData_box_store : Array[ObserverAttributeData] = []

///|
#cfg(target = "native")
impl @core.JsBox for ObserverAttributeData with fn js_box(self : ObserverAttributeData) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_observerAttributeData_box_store, self, "ObserverAttributeData")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for ObserverAttributeData with fn js_unbox(v : @core.JsValue) -> ObserverAttributeData {
  @core.jsbox_unwrap_value(_observerAttributeData_box_store, v)
}

///|
#cfg(target = "native")
let _observerGeometryData_box_store : Array[ObserverGeometryData] = []

///|
#cfg(target = "native")
impl @core.JsBox for ObserverGeometryData with fn js_box(self : ObserverGeometryData) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_observerGeometryData_box_store, self, "ObserverGeometryData")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for ObserverGeometryData with fn js_unbox(v : @core.JsValue) -> ObserverGeometryData {
  @core.jsbox_unwrap_value(_observerGeometryData_box_store, v)
}

///|
#cfg(target = "native")
let _observerTextureData_box_store : Array[ObserverTextureData] = []

///|
#cfg(target = "native")
impl @core.JsBox for ObserverTextureData with fn js_box(self : ObserverTextureData) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_observerTextureData_box_store, self, "ObserverTextureData")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for ObserverTextureData with fn js_unbox(v : @core.JsValue) -> ObserverTextureData {
  @core.jsbox_unwrap_value(_observerTextureData_box_store, v)
}

///|
#cfg(target = "native")
let _observerOutputTargetData_box_store : Array[ObserverOutputTargetData] = []

///|
#cfg(target = "native")
impl @core.JsBox for ObserverOutputTargetData with fn js_box(self : ObserverOutputTargetData) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_observerOutputTargetData_box_store, self, "ObserverOutputTargetData")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for ObserverOutputTargetData with fn js_unbox(v : @core.JsValue) -> ObserverOutputTargetData {
  @core.jsbox_unwrap_value(_observerOutputTargetData_box_store, v)
}

///|
#cfg(target = "native")
let _observerLightData_box_store : Array[ObserverLightData] = []

///|
#cfg(target = "native")
impl @core.JsBox for ObserverLightData with fn js_box(self : ObserverLightData) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_observerLightData_box_store, self, "ObserverLightData")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for ObserverLightData with fn js_unbox(v : @core.JsValue) -> ObserverLightData {
  @core.jsbox_unwrap_value(_observerLightData_box_store, v)
}

///|
#cfg(target = "native")
let _observerLightsCache_box_store : Array[ObserverLightsCache] = []

///|
#cfg(target = "native")
impl @core.JsBox for ObserverLightsCache with fn js_box(self : ObserverLightsCache) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_observerLightsCache_box_store, self, "ObserverLightsCache")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for ObserverLightsCache with fn js_unbox(v : @core.JsValue) -> ObserverLightsCache {
  @core.jsbox_unwrap_value(_observerLightsCache_box_store, v)
}

///|
#cfg(target = "native")
let _observerRenderObjectData_box_store : Array[ObserverRenderObjectData] = []

///|
#cfg(target = "native")
impl @core.JsBox for ObserverRenderObjectData with fn js_box(self : ObserverRenderObjectData) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_observerRenderObjectData_box_store, self, "ObserverRenderObjectData")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for ObserverRenderObjectData with fn js_unbox(v : @core.JsValue) -> ObserverRenderObjectData {
  @core.jsbox_unwrap_value(_observerRenderObjectData_box_store, v)
}

///|
#cfg(target = "native")
let _tslConstCache_box_store : Array[TslConstCache] = []

///|
#cfg(target = "native")
impl @core.JsBox for TslConstCache with fn js_box(self : TslConstCache) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_tslConstCache_box_store, self, "TslConstCache")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for TslConstCache with fn js_unbox(v : @core.JsValue) -> TslConstCache {
  @core.jsbox_unwrap_value(_tslConstCache_box_store, v)
}

///|
#cfg(target = "native")
let _tslConstCaches_box_store : Array[TslConstCaches] = []

///|
#cfg(target = "native")
impl @core.JsBox for TslConstCaches with fn js_box(self : TslConstCaches) -> @core.JsValue {
  @core.jsbox_wrap_tagged(_tslConstCaches_box_store, self, "TslConstCaches")
}

///|
#cfg(target = "native")
impl @core.JsUnbox for TslConstCaches with fn js_unbox(v : @core.JsValue) -> TslConstCaches {
  @core.jsbox_unwrap_value(_tslConstCaches_box_store, v)
}


///|
#cfg(target = "native")
let _textures_tracked_box_store : Array[TexturesTracked] = []

///|
#cfg(target = "native")
impl @core.JsBox for TexturesTracked with fn js_box(
  self : TexturesTracked,
) -> @core.JsValue {
  @core.jsbox_wrap_value(_textures_tracked_box_store, self)
}

///|
#cfg(target = "native")
impl @core.JsUnbox for TexturesTracked with fn js_unbox(
  v : @core.JsValue,
) -> TexturesTracked {
  @core.jsbox_unwrap_value(_textures_tracked_box_store, v)
}


// JS-side identity boxing (JsValue::of/cast are unchecked on JS);
// required by the JsBox supertraits on the *Class traits.

///|
#cfg(target = "js")
pub impl @core.JsBox for BufferAttributeNode with fn js_box(self : BufferAttributeNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for BufferAttributeNode with fn js_unbox(v : @core.JsValue) -> BufferAttributeNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for BufferNode with fn js_box(self : BufferNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for BufferNode with fn js_unbox(v : @core.JsValue) -> BufferNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for BuiltinNode with fn js_box(self : BuiltinNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for BuiltinNode with fn js_unbox(v : @core.JsValue) -> BuiltinNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for ClippingNode with fn js_box(self : ClippingNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for ClippingNode with fn js_unbox(v : @core.JsValue) -> ClippingNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for CubeTextureNode with fn js_box(self : CubeTextureNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for CubeTextureNode with fn js_unbox(v : @core.JsValue) -> CubeTextureNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for PreviousInstanceMatrixNode with fn js_box(self : PreviousInstanceMatrixNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for PreviousInstanceMatrixNode with fn js_unbox(v : @core.JsValue) -> PreviousInstanceMatrixNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for MaterialNode with fn js_box(self : MaterialNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for MaterialNode with fn js_unbox(v : @core.JsValue) -> MaterialNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for MaterialReferenceNode with fn js_box(self : MaterialReferenceNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for MaterialReferenceNode with fn js_unbox(v : @core.JsValue) -> MaterialReferenceNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for ModelNode with fn js_box(self : ModelNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for ModelNode with fn js_unbox(v : @core.JsValue) -> ModelNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for Object3DNode with fn js_box(self : Object3DNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for Object3DNode with fn js_unbox(v : @core.JsValue) -> Object3DNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for PointUVNode with fn js_box(self : PointUVNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for PointUVNode with fn js_unbox(v : @core.JsValue) -> PointUVNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for ContextSetup with fn js_box(self : ContextSetup) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for ContextSetup with fn js_unbox(v : @core.JsValue) -> ContextSetup {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for ReferenceAttributeNode with fn js_box(self : ReferenceAttributeNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for ReferenceAttributeNode with fn js_unbox(v : @core.JsValue) -> ReferenceAttributeNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for ReferenceBufferAttributeNode with fn js_box(self : ReferenceBufferAttributeNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for ReferenceBufferAttributeNode with fn js_unbox(v : @core.JsValue) -> ReferenceBufferAttributeNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for ReferenceBaseNode with fn js_box(self : ReferenceBaseNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for ReferenceBaseNode with fn js_unbox(v : @core.JsValue) -> ReferenceBaseNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for ReferenceElementNode with fn js_box(self : ReferenceElementNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for ReferenceElementNode with fn js_unbox(v : @core.JsValue) -> ReferenceElementNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for ReferenceNode with fn js_box(self : ReferenceNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for ReferenceNode with fn js_unbox(v : @core.JsValue) -> ReferenceNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for RendererReferenceNode with fn js_box(self : RendererReferenceNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for RendererReferenceNode with fn js_unbox(v : @core.JsValue) -> RendererReferenceNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for StorageBufferNode with fn js_box(self : StorageBufferNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for StorageBufferNode with fn js_unbox(v : @core.JsValue) -> StorageBufferNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for StorageTexture3DNode with fn js_box(self : StorageTexture3DNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for StorageTexture3DNode with fn js_unbox(v : @core.JsValue) -> StorageTexture3DNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for StorageTextureNode with fn js_box(self : StorageTextureNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for StorageTextureNode with fn js_unbox(v : @core.JsValue) -> StorageTextureNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for Texture3DNode with fn js_box(self : Texture3DNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for Texture3DNode with fn js_unbox(v : @core.JsValue) -> Texture3DNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for TextureNode with fn js_box(self : TextureNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for TextureNode with fn js_unbox(v : @core.JsValue) -> TextureNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for ContextGetTextureLevel with fn js_box(self : ContextGetTextureLevel) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for ContextGetTextureLevel with fn js_unbox(v : @core.JsValue) -> ContextGetTextureLevel {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for ContextGetTextureGradient with fn js_box(self : ContextGetTextureGradient) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for ContextGetTextureGradient with fn js_unbox(v : @core.JsValue) -> ContextGetTextureGradient {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for TextureSizeNode with fn js_box(self : TextureSizeNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for TextureSizeNode with fn js_unbox(v : @core.JsValue) -> TextureSizeNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for UniformArrayElementNode with fn js_box(self : UniformArrayElementNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for UniformArrayElementNode with fn js_unbox(v : @core.JsValue) -> UniformArrayElementNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for UniformArrayNode with fn js_box(self : UniformArrayNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for UniformArrayNode with fn js_unbox(v : @core.JsValue) -> UniformArrayNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for UserDataNode with fn js_box(self : UserDataNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for UserDataNode with fn js_unbox(v : @core.JsValue) -> UserDataNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for VelocityNode with fn js_box(self : VelocityNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for VelocityNode with fn js_unbox(v : @core.JsValue) -> VelocityNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for VertexColorNode with fn js_box(self : VertexColorNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for VertexColorNode with fn js_unbox(v : @core.JsValue) -> VertexColorNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for CodeNode with fn js_box(self : CodeNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for CodeNode with fn js_unbox(v : @core.JsValue) -> CodeNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for ExpressionNode with fn js_box(self : ExpressionNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for ExpressionNode with fn js_unbox(v : @core.JsValue) -> ExpressionNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for FunctionCallNode with fn js_box(self : FunctionCallNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for FunctionCallNode with fn js_unbox(v : @core.JsValue) -> FunctionCallNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for FunctionNode with fn js_box(self : FunctionNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for FunctionNode with fn js_unbox(v : @core.JsValue) -> FunctionNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for Animation with fn js_box(self : Animation) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for Animation with fn js_unbox(v : @core.JsValue) -> Animation {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for AttributeData with fn js_box(self : AttributeData) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for AttributeData with fn js_unbox(v : @core.JsValue) -> AttributeData {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for Attributes with fn js_box(self : Attributes) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for Attributes with fn js_unbox(v : @core.JsValue) -> Attributes {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for Backend with fn js_box(self : Backend) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for Backend with fn js_unbox(v : @core.JsValue) -> Backend {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for BackgroundSceneData with fn js_box(self : BackgroundSceneData) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for BackgroundSceneData with fn js_unbox(v : @core.JsValue) -> BackgroundSceneData {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for Background with fn js_box(self : Background) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for Background with fn js_unbox(v : @core.JsValue) -> Background {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for BindGroup with fn js_box(self : BindGroup) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for BindGroup with fn js_unbox(v : @core.JsValue) -> BindGroup {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for BaseBinding with fn js_box(self : BaseBinding) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for BaseBinding with fn js_unbox(v : @core.JsValue) -> BaseBinding {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for Binding with fn js_box(self : Binding) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for Binding with fn js_unbox(v : @core.JsValue) -> Binding {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for BindingsRenderObjectData with fn js_box(self : BindingsRenderObjectData) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for BindingsRenderObjectData with fn js_unbox(v : @core.JsValue) -> BindingsRenderObjectData {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for BindingsComputeData with fn js_box(self : BindingsComputeData) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for BindingsComputeData with fn js_unbox(v : @core.JsValue) -> BindingsComputeData {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for BindingsGroupData with fn js_box(self : BindingsGroupData) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for BindingsGroupData with fn js_unbox(v : @core.JsValue) -> BindingsGroupData {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for BindingsTextureData with fn js_box(self : BindingsTextureData) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for BindingsTextureData with fn js_unbox(v : @core.JsValue) -> BindingsTextureData {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for Bindings with fn js_box(self : Bindings) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for Bindings with fn js_unbox(v : @core.JsValue) -> Bindings {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for BlendMode with fn js_box(self : BlendMode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for BlendMode with fn js_unbox(v : @core.JsValue) -> BlendMode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for Buffer with fn js_box(self : Buffer) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for Buffer with fn js_unbox(v : @core.JsValue) -> Buffer {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for CanvasTarget with fn js_box(self : CanvasTarget) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for CanvasTarget with fn js_unbox(v : @core.JsValue) -> CanvasTarget {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for ClippingContext with fn js_box(self : ClippingContext) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for ClippingContext with fn js_unbox(v : @core.JsValue) -> ClippingContext {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for Color4 with fn js_box(self : Color4) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for Color4 with fn js_unbox(v : @core.JsValue) -> Color4 {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for CubeRenderTarget with fn js_box(self : CubeRenderTarget) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for CubeRenderTarget with fn js_unbox(v : @core.JsValue) -> CubeRenderTarget {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for DirectRenderPipeline with fn js_box(self : DirectRenderPipeline) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for DirectRenderPipeline with fn js_unbox(v : @core.JsValue) -> DirectRenderPipeline {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for PMREMUniforms with fn js_box(self : PMREMUniforms) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for PMREMUniforms with fn js_unbox(v : @core.JsValue) -> PMREMUniforms {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for PMREMGenerator with fn js_box(self : PMREMGenerator) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for PMREMGenerator with fn js_unbox(v : @core.JsValue) -> PMREMGenerator {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for GeometryData with fn js_box(self : GeometryData) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for GeometryData with fn js_unbox(v : @core.JsValue) -> GeometryData {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for Geometries with fn js_box(self : Geometries) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for Geometries with fn js_unbox(v : @core.JsValue) -> Geometries {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for InfoRender with fn js_box(self : InfoRender) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for InfoRender with fn js_unbox(v : @core.JsValue) -> InfoRender {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for InfoCompute with fn js_box(self : InfoCompute) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for InfoCompute with fn js_unbox(v : @core.JsValue) -> InfoCompute {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for InfoMemory with fn js_box(self : InfoMemory) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for InfoMemory with fn js_unbox(v : @core.JsValue) -> InfoMemory {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for Info with fn js_box(self : Info) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for Info with fn js_unbox(v : @core.JsValue) -> Info {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for BaseInspector with fn js_box(self : BaseInspector) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for BaseInspector with fn js_unbox(v : @core.JsValue) -> BaseInspector {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for InspectorBase with fn js_box(self : InspectorBase) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for InspectorBase with fn js_unbox(v : @core.JsValue) -> InspectorBase {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for Lighting with fn js_box(self : Lighting) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for Lighting with fn js_unbox(v : @core.JsValue) -> Lighting {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for NodeTransform with fn js_box(self : NodeTransform) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for NodeTransform with fn js_unbox(v : @core.JsValue) -> NodeTransform {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for NodeBuilderState with fn js_box(self : NodeBuilderState) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for NodeBuilderState with fn js_unbox(v : @core.JsValue) -> NodeBuilderState {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for NodeLibrary with fn js_box(self : NodeLibrary) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for NodeLibrary with fn js_unbox(v : @core.JsValue) -> NodeLibrary {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for NodeManagerRenderObjectData with fn js_box(self : NodeManagerRenderObjectData) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for NodeManagerRenderObjectData with fn js_unbox(v : @core.JsValue) -> NodeManagerRenderObjectData {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for NodeManagerComputeData with fn js_box(self : NodeManagerComputeData) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for NodeManagerComputeData with fn js_unbox(v : @core.JsValue) -> NodeManagerComputeData {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for NodeManagerSceneData with fn js_box(self : NodeManagerSceneData) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for NodeManagerSceneData with fn js_unbox(v : @core.JsValue) -> NodeManagerSceneData {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for NodeManagerMaterialData with fn js_box(self : NodeManagerMaterialData) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for NodeManagerMaterialData with fn js_unbox(v : @core.JsValue) -> NodeManagerMaterialData {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for NodeManager with fn js_box(self : NodeManager) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for NodeManager with fn js_unbox(v : @core.JsValue) -> NodeManager {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for NodeSampledTexture with fn js_box(self : NodeSampledTexture) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for NodeSampledTexture with fn js_unbox(v : @core.JsValue) -> NodeSampledTexture {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for NodeSampledCubeTexture with fn js_box(self : NodeSampledCubeTexture) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for NodeSampledCubeTexture with fn js_unbox(v : @core.JsValue) -> NodeSampledCubeTexture {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for NodeSampledTexture3D with fn js_box(self : NodeSampledTexture3D) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for NodeSampledTexture3D with fn js_unbox(v : @core.JsValue) -> NodeSampledTexture3D {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for NodeSampler with fn js_box(self : NodeSampler) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for NodeSampler with fn js_unbox(v : @core.JsValue) -> NodeSampler {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for NodeStorageBuffer with fn js_box(self : NodeStorageBuffer) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for NodeStorageBuffer with fn js_unbox(v : @core.JsValue) -> NodeStorageBuffer {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for NumberNodeUniform with fn js_box(self : NumberNodeUniform) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for NumberNodeUniform with fn js_unbox(v : @core.JsValue) -> NumberNodeUniform {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for Vector2NodeUniform with fn js_box(self : Vector2NodeUniform) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for Vector2NodeUniform with fn js_unbox(v : @core.JsValue) -> Vector2NodeUniform {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for Vector3NodeUniform with fn js_box(self : Vector3NodeUniform) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for Vector3NodeUniform with fn js_unbox(v : @core.JsValue) -> Vector3NodeUniform {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for Vector4NodeUniform with fn js_box(self : Vector4NodeUniform) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for Vector4NodeUniform with fn js_unbox(v : @core.JsValue) -> Vector4NodeUniform {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for ColorNodeUniform with fn js_box(self : ColorNodeUniform) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for ColorNodeUniform with fn js_unbox(v : @core.JsValue) -> ColorNodeUniform {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for Matrix2NodeUniform with fn js_box(self : Matrix2NodeUniform) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for Matrix2NodeUniform with fn js_unbox(v : @core.JsValue) -> Matrix2NodeUniform {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for Matrix3NodeUniform with fn js_box(self : Matrix3NodeUniform) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for Matrix3NodeUniform with fn js_unbox(v : @core.JsValue) -> Matrix3NodeUniform {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for Matrix4NodeUniform with fn js_box(self : Matrix4NodeUniform) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for Matrix4NodeUniform with fn js_unbox(v : @core.JsValue) -> Matrix4NodeUniform {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for NodeUniformBuffer with fn js_box(self : NodeUniformBuffer) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for NodeUniformBuffer with fn js_unbox(v : @core.JsValue) -> NodeUniformBuffer {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for NodeUniformsGroup with fn js_box(self : NodeUniformsGroup) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for NodeUniformsGroup with fn js_unbox(v : @core.JsValue) -> NodeUniformsGroup {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for Pipeline with fn js_box(self : Pipeline) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for Pipeline with fn js_unbox(v : @core.JsValue) -> Pipeline {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for PipelineData with fn js_box(self : PipelineData) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for PipelineData with fn js_unbox(v : @core.JsValue) -> PipelineData {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for PipelinePrograms with fn js_box(self : PipelinePrograms) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for PipelinePrograms with fn js_unbox(v : @core.JsValue) -> PipelinePrograms {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for Pipelines with fn js_box(self : Pipelines) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for Pipelines with fn js_unbox(v : @core.JsValue) -> Pipelines {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for PostProcessing with fn js_box(self : PostProcessing) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for PostProcessing with fn js_unbox(v : @core.JsValue) -> PostProcessing {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for ProgrammableStage with fn js_box(self : ProgrammableStage) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for ProgrammableStage with fn js_unbox(v : @core.JsValue) -> ProgrammableStage {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for QuadMesh with fn js_box(self : QuadMesh) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for QuadMesh with fn js_unbox(v : @core.JsValue) -> QuadMesh {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for ReadbackBuffer with fn js_box(self : ReadbackBuffer) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for ReadbackBuffer with fn js_unbox(v : @core.JsValue) -> ReadbackBuffer {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for RenderBundle with fn js_box(self : RenderBundle) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for RenderBundle with fn js_unbox(v : @core.JsValue) -> RenderBundle {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for RenderBundles with fn js_box(self : RenderBundles) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for RenderBundles with fn js_unbox(v : @core.JsValue) -> RenderBundles {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for RenderContextClearColor with fn js_box(self : RenderContextClearColor) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for RenderContextClearColor with fn js_unbox(v : @core.JsValue) -> RenderContextClearColor {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for RenderContext with fn js_box(self : RenderContext) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for RenderContext with fn js_unbox(v : @core.JsValue) -> RenderContext {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for RenderContexts with fn js_box(self : RenderContexts) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for RenderContexts with fn js_unbox(v : @core.JsValue) -> RenderContexts {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for RenderItem with fn js_box(self : RenderItem) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for RenderItem with fn js_unbox(v : @core.JsValue) -> RenderItem {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for RenderList with fn js_box(self : RenderList) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for RenderList with fn js_unbox(v : @core.JsValue) -> RenderList {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for RenderListBundle with fn js_box(self : RenderListBundle) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for RenderListBundle with fn js_unbox(v : @core.JsValue) -> RenderListBundle {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for RenderLists with fn js_box(self : RenderLists) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for RenderLists with fn js_unbox(v : @core.JsValue) -> RenderLists {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for DrawParameters with fn js_box(self : DrawParameters) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for DrawParameters with fn js_unbox(v : @core.JsValue) -> DrawParameters {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for RenderObject with fn js_box(self : RenderObject) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for RenderObject with fn js_unbox(v : @core.JsValue) -> RenderObject {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for RenderObjects with fn js_box(self : RenderObjects) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for RenderObjects with fn js_unbox(v : @core.JsValue) -> RenderObjects {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for RenderPipelineState with fn js_box(self : RenderPipelineState) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for RenderPipelineState with fn js_unbox(v : @core.JsValue) -> RenderPipelineState {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for RenderPipelineContextData with fn js_box(self : RenderPipelineContextData) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for RenderPipelineContextData with fn js_unbox(v : @core.JsValue) -> RenderPipelineContextData {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for RenderPipeline with fn js_box(self : RenderPipeline) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for RenderPipeline with fn js_unbox(v : @core.JsValue) -> RenderPipeline {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for RendererDiagnostics with fn js_box(self : RendererDiagnostics) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for RendererDiagnostics with fn js_unbox(v : @core.JsValue) -> RendererDiagnostics {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for RendererDebug with fn js_box(self : RendererDebug) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for RendererDebug with fn js_unbox(v : @core.JsValue) -> RendererDebug {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for RendererShadowMap with fn js_box(self : RendererShadowMap) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for RendererShadowMap with fn js_unbox(v : @core.JsValue) -> RendererShadowMap {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for RenderObjectFunction with fn js_box(self : RenderObjectFunction) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for RenderObjectFunction with fn js_unbox(v : @core.JsValue) -> RenderObjectFunction {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for CompileObjectItem with fn js_box(self : CompileObjectItem) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for CompileObjectItem with fn js_unbox(v : @core.JsValue) -> CompileObjectItem {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for PrecompilationState with fn js_box(self : PrecompilationState) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for PrecompilationState with fn js_unbox(v : @core.JsValue) -> PrecompilationState {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for RendererShadowNodes with fn js_box(self : RendererShadowNodes) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for RendererShadowNodes with fn js_unbox(v : @core.JsValue) -> RendererShadowNodes {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for Renderer with fn js_box(self : Renderer) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for Renderer with fn js_unbox(v : @core.JsValue) -> Renderer {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for RendererState with fn js_box(self : RendererState) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for RendererState with fn js_unbox(v : @core.JsValue) -> RendererState {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for SampledTexture with fn js_box(self : SampledTexture) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for SampledTexture with fn js_unbox(v : @core.JsValue) -> SampledTexture {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for SampledArrayTexture with fn js_box(self : SampledArrayTexture) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for SampledArrayTexture with fn js_unbox(v : @core.JsValue) -> SampledArrayTexture {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for Sampled3DTexture with fn js_box(self : Sampled3DTexture) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for Sampled3DTexture with fn js_unbox(v : @core.JsValue) -> Sampled3DTexture {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for SampledCubeTexture with fn js_box(self : SampledCubeTexture) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for SampledCubeTexture with fn js_unbox(v : @core.JsValue) -> SampledCubeTexture {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for Sampler with fn js_box(self : Sampler) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for Sampler with fn js_unbox(v : @core.JsValue) -> Sampler {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for StandardDrawingPipeline with fn js_box(self : StandardDrawingPipeline) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for StandardDrawingPipeline with fn js_unbox(v : @core.JsValue) -> StandardDrawingPipeline {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for StorageBuffer with fn js_box(self : StorageBuffer) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for StorageBuffer with fn js_unbox(v : @core.JsValue) -> StorageBuffer {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for StorageTexture with fn js_box(self : StorageTexture) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for StorageTexture with fn js_unbox(v : @core.JsValue) -> StorageTexture {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for TextureSize with fn js_box(self : TextureSize) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for TextureSize with fn js_unbox(v : @core.JsValue) -> TextureSize {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for TextureOptions with fn js_box(self : TextureOptions) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for TextureOptions with fn js_unbox(v : @core.JsValue) -> TextureOptions {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for TextureData with fn js_box(self : TextureData) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for TextureData with fn js_unbox(v : @core.JsValue) -> TextureData {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for RenderTargetData with fn js_box(self : RenderTargetData) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for RenderTargetData with fn js_unbox(v : @core.JsValue) -> RenderTargetData {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for Textures with fn js_box(self : Textures) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for Textures with fn js_unbox(v : @core.JsValue) -> Textures {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for TimestampQueryPool with fn js_box(self : TimestampQueryPool) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for TimestampQueryPool with fn js_unbox(v : @core.JsValue) -> TimestampQueryPool {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for BaseUniform with fn js_box(self : BaseUniform) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for BaseUniform with fn js_unbox(v : @core.JsValue) -> BaseUniform {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for Uniform with fn js_box(self : Uniform) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for Uniform with fn js_unbox(v : @core.JsValue) -> Uniform {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for NumberUniform with fn js_box(self : NumberUniform) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for NumberUniform with fn js_unbox(v : @core.JsValue) -> NumberUniform {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for Vector2Uniform with fn js_box(self : Vector2Uniform) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for Vector2Uniform with fn js_unbox(v : @core.JsValue) -> Vector2Uniform {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for Vector3Uniform with fn js_box(self : Vector3Uniform) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for Vector3Uniform with fn js_unbox(v : @core.JsValue) -> Vector3Uniform {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for Vector4Uniform with fn js_box(self : Vector4Uniform) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for Vector4Uniform with fn js_unbox(v : @core.JsValue) -> Vector4Uniform {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for ColorUniform with fn js_box(self : ColorUniform) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for ColorUniform with fn js_unbox(v : @core.JsValue) -> ColorUniform {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for Matrix2Uniform with fn js_box(self : Matrix2Uniform) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for Matrix2Uniform with fn js_unbox(v : @core.JsValue) -> Matrix2Uniform {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for Matrix3Uniform with fn js_box(self : Matrix3Uniform) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for Matrix3Uniform with fn js_unbox(v : @core.JsValue) -> Matrix3Uniform {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for Matrix4Uniform with fn js_box(self : Matrix4Uniform) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for Matrix4Uniform with fn js_unbox(v : @core.JsValue) -> Matrix4Uniform {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for UniformBuffer with fn js_box(self : UniformBuffer) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for UniformBuffer with fn js_unbox(v : @core.JsValue) -> UniformBuffer {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for UniformsGroup with fn js_box(self : UniformsGroup) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for UniformsGroup with fn js_unbox(v : @core.JsValue) -> UniformsGroup {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for XRLayer with fn js_box(self : XRLayer) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for XRLayer with fn js_unbox(v : @core.JsValue) -> XRLayer {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for XRManager with fn js_box(self : XRManager) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for XRManager with fn js_unbox(v : @core.JsValue) -> XRManager {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for RenderTargetProps with fn js_box(self : RenderTargetProps) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for RenderTargetProps with fn js_unbox(v : @core.JsValue) -> RenderTargetProps {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for XRRenderTarget with fn js_box(self : XRRenderTarget) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for XRRenderTarget with fn js_unbox(v : @core.JsValue) -> XRRenderTarget {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for ArrayNode with fn js_box(self : ArrayNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for ArrayNode with fn js_unbox(v : @core.JsValue) -> ArrayNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for AssignNode with fn js_box(self : AssignNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for AssignNode with fn js_unbox(v : @core.JsValue) -> AssignNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for AttributeNode with fn js_box(self : AttributeNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for AttributeNode with fn js_unbox(v : @core.JsValue) -> AttributeNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for ContextGetAttribute with fn js_box(self : ContextGetAttribute) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for ContextGetAttribute with fn js_unbox(v : @core.JsValue) -> ContextGetAttribute {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for BypassNode with fn js_box(self : BypassNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for BypassNode with fn js_unbox(v : @core.JsValue) -> BypassNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for ConstNode with fn js_box(self : ConstNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for ConstNode with fn js_unbox(v : @core.JsValue) -> ConstNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for NodeShaderStage with fn js_box(self : NodeShaderStage) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for NodeShaderStage with fn js_unbox(v : @core.JsValue) -> NodeShaderStage {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for NodeUpdateType with fn js_box(self : NodeUpdateType) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for NodeUpdateType with fn js_unbox(v : @core.JsValue) -> NodeUpdateType {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for ContextNode with fn js_box(self : ContextNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for ContextNode with fn js_unbox(v : @core.JsValue) -> ContextNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for ContextGetShadow with fn js_box(self : ContextGetShadow) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for ContextGetShadow with fn js_unbox(v : @core.JsValue) -> ContextGetShadow {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for ContextGetLayer with fn js_box(self : ContextGetLayer) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for ContextGetLayer with fn js_unbox(v : @core.JsValue) -> ContextGetLayer {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for IndexNode with fn js_box(self : IndexNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for IndexNode with fn js_unbox(v : @core.JsValue) -> IndexNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for InputNode with fn js_box(self : InputNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for InputNode with fn js_unbox(v : @core.JsValue) -> InputNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for InspectorNode with fn js_box(self : InspectorNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for InspectorNode with fn js_unbox(v : @core.JsValue) -> InspectorNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for IsolateNode with fn js_box(self : IsolateNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for IsolateNode with fn js_unbox(v : @core.JsValue) -> IsolateNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for BaseLightingModel with fn js_box(self : BaseLightingModel) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for BaseLightingModel with fn js_unbox(v : @core.JsValue) -> BaseLightingModel {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for LightingModel with fn js_box(self : LightingModel) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for LightingModel with fn js_unbox(v : @core.JsValue) -> LightingModel {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for MRTNode with fn js_box(self : MRTNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for MRTNode with fn js_unbox(v : @core.JsValue) -> MRTNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for NodeChild with fn js_box(self : NodeChild) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for NodeChild with fn js_unbox(v : @core.JsValue) -> NodeChild {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for Node with fn js_box(self : Node) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for Node with fn js_unbox(v : @core.JsValue) -> Node {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for BaseNode with fn js_box(self : BaseNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for BaseNode with fn js_unbox(v : @core.JsValue) -> BaseNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for NodeSet with fn js_box(self : NodeSet) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for NodeSet with fn js_unbox(v : @core.JsValue) -> NodeSet {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for NodeAttribute with fn js_box(self : NodeAttribute) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for NodeAttribute with fn js_unbox(v : @core.JsValue) -> NodeAttribute {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for BuildStages with fn js_box(self : BuildStages) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for BuildStages with fn js_unbox(v : @core.JsValue) -> BuildStages {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for FlowBlock with fn js_box(self : FlowBlock) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for FlowBlock with fn js_unbox(v : @core.JsValue) -> FlowBlock {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for NodeBlock with fn js_box(self : NodeBlock) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for NodeBlock with fn js_unbox(v : @core.JsValue) -> NodeBlock {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for FlowData with fn js_box(self : FlowData) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for FlowData with fn js_unbox(v : @core.JsValue) -> FlowData {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for OverrideCallback with fn js_box(self : OverrideCallback) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for OverrideCallback with fn js_unbox(v : @core.JsValue) -> OverrideCallback {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for OverrideNodes with fn js_box(self : OverrideNodes) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for OverrideNodes with fn js_unbox(v : @core.JsValue) -> OverrideNodes {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for NodeContext with fn js_box(self : NodeContext) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for NodeContext with fn js_unbox(v : @core.JsValue) -> NodeContext {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for NodeProperties with fn js_box(self : NodeProperties) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for NodeProperties with fn js_unbox(v : @core.JsValue) -> NodeProperties {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for NodeData with fn js_box(self : NodeData) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for NodeData with fn js_unbox(v : @core.JsValue) -> NodeData {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for BaseNodeBuilder with fn js_box(self : BaseNodeBuilder) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for BaseNodeBuilder with fn js_unbox(v : @core.JsValue) -> BaseNodeBuilder {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for NodeBuilder with fn js_box(self : NodeBuilder) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for NodeBuilder with fn js_unbox(v : @core.JsValue) -> NodeBuilder {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for RenderTargetOptions with fn js_box(self : RenderTargetOptions) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for RenderTargetOptions with fn js_unbox(v : @core.JsValue) -> RenderTargetOptions {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for NodeCache with fn js_box(self : NodeCache) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for NodeCache with fn js_unbox(v : @core.JsValue) -> NodeCache {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for NodeCode with fn js_box(self : NodeCode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for NodeCode with fn js_unbox(v : @core.JsValue) -> NodeCode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for NodeFrameMaps with fn js_box(self : NodeFrameMaps) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for NodeFrameMaps with fn js_unbox(v : @core.JsValue) -> NodeFrameMaps {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for NodeFrame with fn js_box(self : NodeFrame) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for NodeFrame with fn js_unbox(v : @core.JsValue) -> NodeFrame {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for NodeFunction with fn js_box(self : NodeFunction) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for NodeFunction with fn js_unbox(v : @core.JsValue) -> NodeFunction {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for NodeFunctionInput with fn js_box(self : NodeFunctionInput) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for NodeFunctionInput with fn js_unbox(v : @core.JsValue) -> NodeFunctionInput {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for NodeParser with fn js_box(self : NodeParser) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for NodeParser with fn js_unbox(v : @core.JsValue) -> NodeParser {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for NodeUniform with fn js_box(self : NodeUniform) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for NodeUniform with fn js_unbox(v : @core.JsValue) -> NodeUniform {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for NodeVar with fn js_box(self : NodeVar) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for NodeVar with fn js_unbox(v : @core.JsValue) -> NodeVar {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for NodeVarying with fn js_box(self : NodeVarying) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for NodeVarying with fn js_unbox(v : @core.JsValue) -> NodeVarying {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for OutputStructNode with fn js_box(self : OutputStructNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for OutputStructNode with fn js_unbox(v : @core.JsValue) -> OutputStructNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for OverrideContextNode with fn js_box(self : OverrideContextNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for OverrideContextNode with fn js_unbox(v : @core.JsValue) -> OverrideContextNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for ParameterNode with fn js_box(self : ParameterNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for ParameterNode with fn js_unbox(v : @core.JsValue) -> ParameterNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for PropertyNode with fn js_box(self : PropertyNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for PropertyNode with fn js_unbox(v : @core.JsValue) -> PropertyNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for StackNode with fn js_box(self : StackNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for StackNode with fn js_unbox(v : @core.JsValue) -> StackNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for StackFrame with fn js_box(self : StackFrame) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for StackFrame with fn js_unbox(v : @core.JsValue) -> StackFrame {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for StackTrace with fn js_box(self : StackTrace) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for StackTrace with fn js_unbox(v : @core.JsValue) -> StackTrace {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for StructNode with fn js_box(self : StructNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for StructNode with fn js_unbox(v : @core.JsValue) -> StructNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for StructFn with fn js_box(self : StructFn) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for StructFn with fn js_unbox(v : @core.JsValue) -> StructFn {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for StructMember with fn js_box(self : StructMember) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for StructMember with fn js_unbox(v : @core.JsValue) -> StructMember {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for StructType with fn js_box(self : StructType) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for StructType with fn js_unbox(v : @core.JsValue) -> StructType {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for StructTypeNode with fn js_box(self : StructTypeNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for StructTypeNode with fn js_unbox(v : @core.JsValue) -> StructTypeNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for SubBuildNode with fn js_box(self : SubBuildNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for SubBuildNode with fn js_unbox(v : @core.JsValue) -> SubBuildNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for TempNode with fn js_box(self : TempNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for TempNode with fn js_unbox(v : @core.JsValue) -> TempNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for UniformGroupNode with fn js_box(self : UniformGroupNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for UniformGroupNode with fn js_unbox(v : @core.JsValue) -> UniformGroupNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for UniformNode with fn js_box(self : UniformNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for UniformNode with fn js_unbox(v : @core.JsValue) -> UniformNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for VarNode with fn js_box(self : VarNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for VarNode with fn js_unbox(v : @core.JsValue) -> VarNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for VaryingNode with fn js_box(self : VaryingNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for VaryingNode with fn js_unbox(v : @core.JsValue) -> VaryingNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for BumpMapNode with fn js_box(self : BumpMapNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for BumpMapNode with fn js_unbox(v : @core.JsValue) -> BumpMapNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for ColorSpaceNode with fn js_box(self : ColorSpaceNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for ColorSpaceNode with fn js_unbox(v : @core.JsValue) -> ColorSpaceNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for FrontFacingNode with fn js_box(self : FrontFacingNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for FrontFacingNode with fn js_unbox(v : @core.JsValue) -> FrontFacingNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for NormalMapNode with fn js_box(self : NormalMapNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for NormalMapNode with fn js_unbox(v : @core.JsValue) -> NormalMapNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for PassNodeOptions with fn js_box(self : PassNodeOptions) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for PassNodeOptions with fn js_unbox(v : @core.JsValue) -> PassNodeOptions {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for PassTextureNode with fn js_box(self : PassTextureNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for PassTextureNode with fn js_unbox(v : @core.JsValue) -> PassTextureNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for PassMultipleTextureNode with fn js_box(self : PassMultipleTextureNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for PassMultipleTextureNode with fn js_unbox(v : @core.JsValue) -> PassMultipleTextureNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for PassNodeContextCache with fn js_box(self : PassNodeContextCache) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for PassNodeContextCache with fn js_unbox(v : @core.JsValue) -> PassNodeContextCache {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for PassNode with fn js_box(self : PassNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for PassNode with fn js_unbox(v : @core.JsValue) -> PassNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for RenderOutputNode with fn js_box(self : RenderOutputNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for RenderOutputNode with fn js_unbox(v : @core.JsValue) -> RenderOutputNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for ScreenNode with fn js_box(self : ScreenNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for ScreenNode with fn js_unbox(v : @core.JsValue) -> ScreenNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for ToneMappingNode with fn js_box(self : ToneMappingNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for ToneMappingNode with fn js_unbox(v : @core.JsValue) -> ToneMappingNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for ToonOutlinePassNode with fn js_box(self : ToonOutlinePassNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for ToonOutlinePassNode with fn js_unbox(v : @core.JsValue) -> ToonOutlinePassNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for ViewportDepthNode with fn js_box(self : ViewportDepthNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for ViewportDepthNode with fn js_unbox(v : @core.JsValue) -> ViewportDepthNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for ViewportDepthTextureNode with fn js_box(self : ViewportDepthTextureNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for ViewportDepthTextureNode with fn js_unbox(v : @core.JsValue) -> ViewportDepthTextureNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for ViewportSharedTextureNode with fn js_box(self : ViewportSharedTextureNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for ViewportSharedTextureNode with fn js_unbox(v : @core.JsValue) -> ViewportSharedTextureNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for ViewportTextureNode with fn js_box(self : ViewportTextureNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for ViewportTextureNode with fn js_unbox(v : @core.JsValue) -> ViewportTextureNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for ContextGetViewZ with fn js_box(self : ContextGetViewZ) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for ContextGetViewZ with fn js_unbox(v : @core.JsValue) -> ContextGetViewZ {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for BasicLightingModel with fn js_box(self : BasicLightingModel) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for BasicLightingModel with fn js_unbox(v : @core.JsValue) -> BasicLightingModel {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for PhongLightingModel with fn js_box(self : PhongLightingModel) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for PhongLightingModel with fn js_unbox(v : @core.JsValue) -> PhongLightingModel {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for PhysicalLightingModel with fn js_box(self : PhysicalLightingModel) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for PhysicalLightingModel with fn js_unbox(v : @core.JsValue) -> PhysicalLightingModel {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for ShadowMaskModel with fn js_box(self : ShadowMaskModel) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for ShadowMaskModel with fn js_unbox(v : @core.JsValue) -> ShadowMaskModel {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for ToonLightingModel with fn js_box(self : ToonLightingModel) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for ToonLightingModel with fn js_unbox(v : @core.JsValue) -> ToonLightingModel {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for VolumeMaterialProperties with fn js_box(self : VolumeMaterialProperties) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for VolumeMaterialProperties with fn js_unbox(v : @core.JsValue) -> VolumeMaterialProperties {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for VolumetricLightingModel with fn js_box(self : VolumetricLightingModel) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for VolumetricLightingModel with fn js_unbox(v : @core.JsValue) -> VolumetricLightingModel {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for RangeNode with fn js_box(self : RangeNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for RangeNode with fn js_unbox(v : @core.JsValue) -> RangeNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for AtomicFunctionNode with fn js_box(self : AtomicFunctionNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for AtomicFunctionNode with fn js_unbox(v : @core.JsValue) -> AtomicFunctionNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for BarrierNode with fn js_box(self : BarrierNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for BarrierNode with fn js_unbox(v : @core.JsValue) -> BarrierNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for ComputeBuiltinNode with fn js_box(self : ComputeBuiltinNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for ComputeBuiltinNode with fn js_unbox(v : @core.JsValue) -> ComputeBuiltinNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for ComputeNode with fn js_box(self : ComputeNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for ComputeNode with fn js_unbox(v : @core.JsValue) -> ComputeNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for SubgroupFunctionNode with fn js_box(self : SubgroupFunctionNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for SubgroupFunctionNode with fn js_unbox(v : @core.JsValue) -> SubgroupFunctionNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for WorkgroupInfoElementNode with fn js_box(self : WorkgroupInfoElementNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for WorkgroupInfoElementNode with fn js_unbox(v : @core.JsValue) -> WorkgroupInfoElementNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for WorkgroupInfoNode with fn js_box(self : WorkgroupInfoNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for WorkgroupInfoNode with fn js_unbox(v : @core.JsValue) -> WorkgroupInfoNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for AmbientLightNode with fn js_box(self : AmbientLightNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for AmbientLightNode with fn js_unbox(v : @core.JsValue) -> AmbientLightNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for LightData with fn js_box(self : LightData) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for LightData with fn js_unbox(v : @core.JsValue) -> LightData {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for AnalyticLightNode with fn js_box(self : AnalyticLightNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for AnalyticLightNode with fn js_unbox(v : @core.JsValue) -> AnalyticLightNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for AONode with fn js_box(self : AONode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for AONode with fn js_unbox(v : @core.JsValue) -> AONode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for BasicEnvironmentNode with fn js_box(self : BasicEnvironmentNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for BasicEnvironmentNode with fn js_unbox(v : @core.JsValue) -> BasicEnvironmentNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for BasicLightMapNode with fn js_box(self : BasicLightMapNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for BasicLightMapNode with fn js_unbox(v : @core.JsValue) -> BasicLightMapNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for ReflectedLight with fn js_box(self : ReflectedLight) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for ReflectedLight with fn js_unbox(v : @core.JsValue) -> ReflectedLight {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for LightingContextNode with fn js_box(self : LightingContextNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for LightingContextNode with fn js_unbox(v : @core.JsValue) -> LightingContextNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for DirectionalLightNode with fn js_box(self : DirectionalLightNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for DirectionalLightNode with fn js_unbox(v : @core.JsValue) -> DirectionalLightNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for EnvironmentNode with fn js_box(self : EnvironmentNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for EnvironmentNode with fn js_unbox(v : @core.JsValue) -> EnvironmentNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for HemisphereLightNode with fn js_box(self : HemisphereLightNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for HemisphereLightNode with fn js_unbox(v : @core.JsValue) -> HemisphereLightNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for IESSpotLightNode with fn js_box(self : IESSpotLightNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for IESSpotLightNode with fn js_unbox(v : @core.JsValue) -> IESSpotLightNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for IrradianceNode with fn js_box(self : IrradianceNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for IrradianceNode with fn js_unbox(v : @core.JsValue) -> IrradianceNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for LightProbeNode with fn js_box(self : LightProbeNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for LightProbeNode with fn js_unbox(v : @core.JsValue) -> LightProbeNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for LightNodeClass with fn js_box(self : LightNodeClass) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for LightNodeClass with fn js_unbox(v : @core.JsValue) -> LightNodeClass {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for LightsNode with fn js_box(self : LightsNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for LightsNode with fn js_unbox(v : @core.JsValue) -> LightsNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for LightingNode with fn js_box(self : LightingNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for LightingNode with fn js_unbox(v : @core.JsValue) -> LightingNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for PointLightNode with fn js_box(self : PointLightNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for PointLightNode with fn js_unbox(v : @core.JsValue) -> PointLightNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for PointShadowNode with fn js_box(self : PointShadowNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for PointShadowNode with fn js_unbox(v : @core.JsValue) -> PointShadowNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for ProjectorLightNode with fn js_box(self : ProjectorLightNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for ProjectorLightNode with fn js_unbox(v : @core.JsValue) -> ProjectorLightNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for RectAreaLightLtc with fn js_box(self : RectAreaLightLtc) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for RectAreaLightLtc with fn js_unbox(v : @core.JsValue) -> RectAreaLightLtc {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for RectAreaLightNode with fn js_box(self : RectAreaLightNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for RectAreaLightNode with fn js_unbox(v : @core.JsValue) -> RectAreaLightNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for ShadowBaseNode with fn js_box(self : ShadowBaseNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for ShadowBaseNode with fn js_unbox(v : @core.JsValue) -> ShadowBaseNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for ShadowFilterInputs with fn js_box(self : ShadowFilterInputs) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for ShadowFilterInputs with fn js_unbox(v : @core.JsValue) -> ShadowFilterInputs {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for ShadowRenderTarget with fn js_box(self : ShadowRenderTarget) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for ShadowRenderTarget with fn js_unbox(v : @core.JsValue) -> ShadowRenderTarget {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for ShadowNode with fn js_box(self : ShadowNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for ShadowNode with fn js_unbox(v : @core.JsValue) -> ShadowNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for SpotLightNode with fn js_box(self : SpotLightNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for SpotLightNode with fn js_unbox(v : @core.JsValue) -> SpotLightNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for Line2NodeMaterial with fn js_box(self : Line2NodeMaterial) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for Line2NodeMaterial with fn js_unbox(v : @core.JsValue) -> Line2NodeMaterial {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for LineBasicNodeMaterial with fn js_box(self : LineBasicNodeMaterial) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for LineBasicNodeMaterial with fn js_unbox(v : @core.JsValue) -> LineBasicNodeMaterial {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for LineDashedNodeMaterial with fn js_box(self : LineDashedNodeMaterial) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for LineDashedNodeMaterial with fn js_unbox(v : @core.JsValue) -> LineDashedNodeMaterial {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for NodeMaterialObserver with fn js_box(self : NodeMaterialObserver) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for NodeMaterialObserver with fn js_unbox(v : @core.JsValue) -> NodeMaterialObserver {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for MeshBasicNodeMaterial with fn js_box(self : MeshBasicNodeMaterial) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for MeshBasicNodeMaterial with fn js_unbox(v : @core.JsValue) -> MeshBasicNodeMaterial {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for MeshLambertNodeMaterial with fn js_box(self : MeshLambertNodeMaterial) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for MeshLambertNodeMaterial with fn js_unbox(v : @core.JsValue) -> MeshLambertNodeMaterial {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for MeshMatcapNodeMaterial with fn js_box(self : MeshMatcapNodeMaterial) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for MeshMatcapNodeMaterial with fn js_unbox(v : @core.JsValue) -> MeshMatcapNodeMaterial {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for MeshNormalNodeMaterial with fn js_box(self : MeshNormalNodeMaterial) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for MeshNormalNodeMaterial with fn js_unbox(v : @core.JsValue) -> MeshNormalNodeMaterial {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for MeshPhongNodeMaterial with fn js_box(self : MeshPhongNodeMaterial) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for MeshPhongNodeMaterial with fn js_unbox(v : @core.JsValue) -> MeshPhongNodeMaterial {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for MeshPhysicalNodeMaterial with fn js_box(self : MeshPhysicalNodeMaterial) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for MeshPhysicalNodeMaterial with fn js_unbox(v : @core.JsValue) -> MeshPhysicalNodeMaterial {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for SSSLightingModel with fn js_box(self : SSSLightingModel) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for SSSLightingModel with fn js_unbox(v : @core.JsValue) -> SSSLightingModel {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for MeshSSSNodeMaterial with fn js_box(self : MeshSSSNodeMaterial) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for MeshSSSNodeMaterial with fn js_unbox(v : @core.JsValue) -> MeshSSSNodeMaterial {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for MeshStandardNodeMaterial with fn js_box(self : MeshStandardNodeMaterial) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for MeshStandardNodeMaterial with fn js_unbox(v : @core.JsValue) -> MeshStandardNodeMaterial {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for MeshToonNodeMaterial with fn js_box(self : MeshToonNodeMaterial) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for MeshToonNodeMaterial with fn js_unbox(v : @core.JsValue) -> MeshToonNodeMaterial {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for BaseNodeMaterial with fn js_box(self : BaseNodeMaterial) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for BaseNodeMaterial with fn js_unbox(v : @core.JsValue) -> BaseNodeMaterial {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for ContextGetOutput with fn js_box(self : ContextGetOutput) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for ContextGetOutput with fn js_unbox(v : @core.JsValue) -> ContextGetOutput {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for PointsNodeMaterial with fn js_box(self : PointsNodeMaterial) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for PointsNodeMaterial with fn js_unbox(v : @core.JsValue) -> PointsNodeMaterial {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for ShadowNodeMaterial with fn js_box(self : ShadowNodeMaterial) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for ShadowNodeMaterial with fn js_unbox(v : @core.JsValue) -> ShadowNodeMaterial {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for SpriteNodeMaterial with fn js_box(self : SpriteNodeMaterial) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for SpriteNodeMaterial with fn js_unbox(v : @core.JsValue) -> SpriteNodeMaterial {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for VolumeNodeMaterial with fn js_box(self : VolumeNodeMaterial) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for VolumeNodeMaterial with fn js_unbox(v : @core.JsValue) -> VolumeNodeMaterial {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for BitcastNode with fn js_box(self : BitcastNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for BitcastNode with fn js_unbox(v : @core.JsValue) -> BitcastNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for BitcountNode with fn js_box(self : BitcountNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for BitcountNode with fn js_unbox(v : @core.JsValue) -> BitcountNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for ConditionalNode with fn js_box(self : ConditionalNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for ConditionalNode with fn js_unbox(v : @core.JsValue) -> ConditionalNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for MathNode with fn js_box(self : MathNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for MathNode with fn js_unbox(v : @core.JsValue) -> MathNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for OperatorNode with fn js_box(self : OperatorNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for OperatorNode with fn js_unbox(v : @core.JsValue) -> OperatorNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for PackFloatNode with fn js_box(self : PackFloatNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for PackFloatNode with fn js_unbox(v : @core.JsValue) -> PackFloatNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for Packed4x8IntegerNode with fn js_box(self : Packed4x8IntegerNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for Packed4x8IntegerNode with fn js_unbox(v : @core.JsValue) -> Packed4x8IntegerNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for UnpackFloatNode with fn js_box(self : UnpackFloatNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for UnpackFloatNode with fn js_unbox(v : @core.JsValue) -> UnpackFloatNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for GLSLNodeFunction with fn js_box(self : GLSLNodeFunction) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for GLSLNodeFunction with fn js_unbox(v : @core.JsValue) -> GLSLNodeFunction {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for PMREMNode with fn js_box(self : PMREMNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for PMREMNode with fn js_unbox(v : @core.JsValue) -> PMREMNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for FnLayoutInput with fn js_box(self : FnLayoutInput) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for FnLayoutInput with fn js_unbox(v : @core.JsValue) -> FnLayoutInput {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for FnLayout with fn js_box(self : FnLayout) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for FnLayout with fn js_unbox(v : @core.JsValue) -> FnLayout {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for ShaderNodeInternal with fn js_box(self : ShaderNodeInternal) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for ShaderNodeInternal with fn js_unbox(v : @core.JsValue) -> ShaderNodeInternal {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for ShaderCallNodeInternal with fn js_box(self : ShaderCallNodeInternal) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for ShaderCallNodeInternal with fn js_unbox(v : @core.JsValue) -> ShaderCallNodeInternal {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for FnNode with fn js_box(self : FnNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for FnNode with fn js_unbox(v : @core.JsValue) -> FnNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for ShaderFn with fn js_box(self : ShaderFn) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for ShaderFn with fn js_unbox(v : @core.JsValue) -> ShaderFn {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for FnInputs with fn js_box(self : FnInputs) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for FnInputs with fn js_unbox(v : @core.JsValue) -> FnInputs {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for ArrayElementNode with fn js_box(self : ArrayElementNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for ArrayElementNode with fn js_unbox(v : @core.JsValue) -> ArrayElementNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for ConvertNode with fn js_box(self : ConvertNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for ConvertNode with fn js_unbox(v : @core.JsValue) -> ConvertNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for CubeMapNode with fn js_box(self : CubeMapNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for CubeMapNode with fn js_unbox(v : @core.JsValue) -> CubeMapNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for DebugNode with fn js_box(self : DebugNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for DebugNode with fn js_unbox(v : @core.JsValue) -> DebugNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for EventNode with fn js_box(self : EventNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for EventNode with fn js_unbox(v : @core.JsValue) -> EventNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for FlipNode with fn js_box(self : FlipNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for FlipNode with fn js_unbox(v : @core.JsValue) -> FlipNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for FunctionOverloadingNode with fn js_box(self : FunctionOverloadingNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for FunctionOverloadingNode with fn js_unbox(v : @core.JsValue) -> FunctionOverloadingNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for JoinNode with fn js_box(self : JoinNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for JoinNode with fn js_unbox(v : @core.JsValue) -> JoinNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for LoopNode with fn js_box(self : LoopNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for LoopNode with fn js_unbox(v : @core.JsValue) -> LoopNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for MaxMipLevelNode with fn js_box(self : MaxMipLevelNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for MaxMipLevelNode with fn js_unbox(v : @core.JsValue) -> MaxMipLevelNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for MemberNode with fn js_box(self : MemberNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for MemberNode with fn js_unbox(v : @core.JsValue) -> MemberNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for ReflectorNode with fn js_box(self : ReflectorNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for ReflectorNode with fn js_unbox(v : @core.JsValue) -> ReflectorNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for ReflectorBaseNode with fn js_box(self : ReflectorBaseNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for ReflectorBaseNode with fn js_unbox(v : @core.JsValue) -> ReflectorBaseNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for RotateNode with fn js_box(self : RotateNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for RotateNode with fn js_unbox(v : @core.JsValue) -> RotateNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for RTTNode with fn js_box(self : RTTNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for RTTNode with fn js_unbox(v : @core.JsValue) -> RTTNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for SampleNode with fn js_box(self : SampleNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for SampleNode with fn js_unbox(v : @core.JsValue) -> SampleNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for SetNode with fn js_box(self : SetNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for SetNode with fn js_unbox(v : @core.JsValue) -> SetNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for SplitNode with fn js_box(self : SplitNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for SplitNode with fn js_unbox(v : @core.JsValue) -> SplitNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for StorageArrayElementNode with fn js_box(self : StorageArrayElementNode) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for StorageArrayElementNode with fn js_unbox(v : @core.JsValue) -> StorageArrayElementNode {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for ContextGetUV with fn js_box(self : ContextGetUV) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for ContextGetUV with fn js_unbox(v : @core.JsValue) -> ContextGetUV {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for BufferAttributeValue with fn js_box(self : BufferAttributeValue) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for BufferAttributeValue with fn js_unbox(v : @core.JsValue) -> BufferAttributeValue {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for ReferenceObject with fn js_box(self : ReferenceObject) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for ReferenceObject with fn js_unbox(v : @core.JsValue) -> ReferenceObject {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for StorageBufferType with fn js_box(self : StorageBufferType) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for StorageBufferType with fn js_unbox(v : @core.JsValue) -> StorageBufferType {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for FunctionCallParameters with fn js_box(self : FunctionCallParameters) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for FunctionCallParameters with fn js_unbox(v : @core.JsValue) -> FunctionCallParameters {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for AttributeBuffer with fn js_box(self : AttributeBuffer) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for AttributeBuffer with fn js_unbox(v : @core.JsValue) -> AttributeBuffer {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for ComputeGroup with fn js_box(self : ComputeGroup) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for ComputeGroup with fn js_unbox(v : @core.JsValue) -> ComputeGroup {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for TextureCopyRegion with fn js_box(self : TextureCopyRegion) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for TextureCopyRegion with fn js_unbox(v : @core.JsValue) -> TextureCopyRegion {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for TextureCopyPosition with fn js_box(self : TextureCopyPosition) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for TextureCopyPosition with fn js_unbox(v : @core.JsValue) -> TextureCopyPosition {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for FramebufferSource with fn js_box(self : FramebufferSource) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for FramebufferSource with fn js_unbox(v : @core.JsValue) -> FramebufferSource {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for AttributeType with fn js_box(self : AttributeType) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for AttributeType with fn js_unbox(v : @core.JsValue) -> AttributeType {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for NodeBuilderOwner with fn js_box(self : NodeBuilderOwner) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for NodeBuilderOwner with fn js_unbox(v : @core.JsValue) -> NodeBuilderOwner {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for PipelineKind with fn js_box(self : PipelineKind) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for PipelineKind with fn js_unbox(v : @core.JsValue) -> PipelineKind {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for MaterialPropertyValue with fn js_box(self : MaterialPropertyValue) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for MaterialPropertyValue with fn js_unbox(v : @core.JsValue) -> MaterialPropertyValue {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for HandleObjectFunction with fn js_box(self : HandleObjectFunction) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for HandleObjectFunction with fn js_unbox(v : @core.JsValue) -> HandleObjectFunction {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for CompilationItem with fn js_box(self : CompilationItem) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for CompilationItem with fn js_unbox(v : @core.JsValue) -> CompilationItem {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for NodeChildIndex with fn js_box(self : NodeChildIndex) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for NodeChildIndex with fn js_unbox(v : @core.JsValue) -> NodeChildIndex {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for BuildOutput with fn js_box(self : BuildOutput) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for BuildOutput with fn js_unbox(v : @core.JsValue) -> BuildOutput {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for BuildResult with fn js_box(self : BuildResult) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for BuildResult with fn js_unbox(v : @core.JsValue) -> BuildResult {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for NodeUpdateState with fn js_box(self : NodeUpdateState) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for NodeUpdateState with fn js_unbox(v : @core.JsValue) -> NodeUpdateState {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for NodeVariable with fn js_box(self : NodeVariable) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for NodeVariable with fn js_unbox(v : @core.JsValue) -> NodeVariable {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for ContextValue with fn js_box(self : ContextValue) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for ContextValue with fn js_unbox(v : @core.JsValue) -> ContextValue {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for NodePropertyValue with fn js_box(self : NodePropertyValue) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for NodePropertyValue with fn js_unbox(v : @core.JsValue) -> NodePropertyValue {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for BuilderObject with fn js_box(self : BuilderObject) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for BuilderObject with fn js_unbox(v : @core.JsValue) -> BuilderObject {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for ComputeDispatchSize with fn js_box(self : ComputeDispatchSize) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for ComputeDispatchSize with fn js_unbox(v : @core.JsValue) -> ComputeDispatchSize {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for FnLayoutArg with fn js_box(self : FnLayoutArg) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for FnLayoutArg with fn js_unbox(v : @core.JsValue) -> FnLayoutArg {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for TslValue with fn js_box(self : TslValue) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for TslValue with fn js_unbox(v : @core.JsValue) -> TslValue {
  v.cast()
}

///|
#cfg(target = "js")
pub impl @core.JsBox for EventCallback with fn js_box(self : EventCallback) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
pub impl @core.JsUnbox for EventCallback with fn js_unbox(v : @core.JsValue) -> EventCallback {
  v.cast()
}

///|
#cfg(target = "js")
impl @core.JsBox for BufferAttributeNodeUnset with fn js_box(self : BufferAttributeNodeUnset) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for BufferAttributeNodeUnset with fn js_unbox(v : @core.JsValue) -> BufferAttributeNodeUnset {
  v.cast()
}

///|
#cfg(target = "js")
impl @core.JsBox for InstancePrevious with fn js_box(self : InstancePrevious) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for InstancePrevious with fn js_unbox(v : @core.JsValue) -> InstancePrevious {
  v.cast()
}

///|
#cfg(target = "js")
impl @core.JsBox for LightsData with fn js_box(self : LightsData) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for LightsData with fn js_unbox(v : @core.JsValue) -> LightsData {
  v.cast()
}

///|
#cfg(target = "js")
impl @core.JsBox for MorphEntry with fn js_box(self : MorphEntry) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for MorphEntry with fn js_unbox(v : @core.JsValue) -> MorphEntry {
  v.cast()
}

///|
#cfg(target = "js")
impl @core.JsBox for MorphInfluencesData with fn js_box(self : MorphInfluencesData) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for MorphInfluencesData with fn js_unbox(v : @core.JsValue) -> MorphInfluencesData {
  v.cast()
}

///|
#cfg(target = "js")
impl @core.JsBox for ReferenceAttributeNodeUnset with fn js_box(self : ReferenceAttributeNodeUnset) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for ReferenceAttributeNodeUnset with fn js_unbox(v : @core.JsValue) -> ReferenceAttributeNodeUnset {
  v.cast()
}

///|
#cfg(target = "js")
impl @core.JsBox for TextureNodeUnset with fn js_box(self : TextureNodeUnset) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for TextureNodeUnset with fn js_unbox(v : @core.JsValue) -> TextureNodeUnset {
  v.cast()
}

///|
#cfg(target = "js")
impl @core.JsBox for VelocityData with fn js_box(self : VelocityData) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for VelocityData with fn js_unbox(v : @core.JsValue) -> VelocityData {
  v.cast()
}

///|
#cfg(target = "js")
impl @core.JsBox for WireframeAttribute with fn js_box(self : WireframeAttribute) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for WireframeAttribute with fn js_unbox(v : @core.JsValue) -> WireframeAttribute {
  v.cast()
}

///|
#cfg(target = "js")
impl @core.JsBox for InfoMemoryEntry with fn js_box(self : InfoMemoryEntry) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for InfoMemoryEntry with fn js_unbox(v : @core.JsValue) -> InfoMemoryEntry {
  v.cast()
}

///|
#cfg(target = "js")
impl @core.JsBox for BaseLighting with fn js_box(self : BaseLighting) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for BaseLighting with fn js_unbox(v : @core.JsValue) -> BaseLighting {
  v.cast()
}

///|
#cfg(target = "js")
impl @core.JsBox for NodeManagerCallHash with fn js_box(self : NodeManagerCallHash) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for NodeManagerCallHash with fn js_unbox(v : @core.JsValue) -> NodeManagerCallHash {
  v.cast()
}

///|
#cfg(target = "js")
impl @core.JsBox for NodeManagerGroupData with fn js_box(self : NodeManagerGroupData) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for NodeManagerGroupData with fn js_unbox(v : @core.JsValue) -> NodeManagerGroupData {
  v.cast()
}

///|
#cfg(target = "js")
impl @core.JsBox for BaseRenderPipeline with fn js_box(self : BaseRenderPipeline) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for BaseRenderPipeline with fn js_unbox(v : @core.JsValue) -> BaseRenderPipeline {
  v.cast()
}

///|
#cfg(target = "js")
impl @core.JsBox for CompileScheduler with fn js_box(self : CompileScheduler) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for CompileScheduler with fn js_unbox(v : @core.JsValue) -> CompileScheduler {
  v.cast()
}

///|
#cfg(target = "js")
impl @core.JsBox for RendererQuadData with fn js_box(self : RendererQuadData) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for RendererQuadData with fn js_unbox(v : @core.JsValue) -> RendererQuadData {
  v.cast()
}

///|
#cfg(target = "js")
impl @core.JsBox for RendererCompiling with fn js_box(self : RendererCompiling) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for RendererCompiling with fn js_unbox(v : @core.JsValue) -> RendererCompiling {
  v.cast()
}

///|
#cfg(target = "js")
impl @core.JsBox for FoundationStubBackend with fn js_box(self : FoundationStubBackend) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for FoundationStubBackend with fn js_unbox(v : @core.JsValue) -> FoundationStubBackend {
  v.cast()
}

///|
#cfg(target = "js")
impl @core.JsBox for BaseDrawingPipeline with fn js_box(self : BaseDrawingPipeline) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for BaseDrawingPipeline with fn js_unbox(v : @core.JsValue) -> BaseDrawingPipeline {
  v.cast()
}

///|
#cfg(target = "js")
impl @core.JsBox for BaseTimestampQueryPool with fn js_box(self : BaseTimestampQueryPool) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for BaseTimestampQueryPool with fn js_unbox(v : @core.JsValue) -> BaseTimestampQueryPool {
  v.cast()
}

///|
#cfg(target = "js")
impl @core.JsBox for XRCameraSettings with fn js_box(self : XRCameraSettings) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for XRCameraSettings with fn js_unbox(v : @core.JsValue) -> XRCameraSettings {
  v.cast()
}

///|
#cfg(target = "js")
impl @core.JsBox for XRWebGPUViewData with fn js_box(self : XRWebGPUViewData) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for XRWebGPUViewData with fn js_unbox(v : @core.JsValue) -> XRWebGPUViewData {
  v.cast()
}

///|
#cfg(target = "js")
impl @core.JsBox for AttributeNodeUnset with fn js_box(self : AttributeNodeUnset) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for AttributeNodeUnset with fn js_unbox(v : @core.JsValue) -> AttributeNodeUnset {
  v.cast()
}

///|
#cfg(target = "js")
impl @core.JsBox for InputNodeUnset with fn js_box(self : InputNodeUnset) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for InputNodeUnset with fn js_unbox(v : @core.JsValue) -> InputNodeUnset {
  v.cast()
}

///|
#cfg(target = "js")
impl @core.JsBox for ModuleNodeScope with fn js_box(self : ModuleNodeScope) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for ModuleNodeScope with fn js_unbox(v : @core.JsValue) -> ModuleNodeScope {
  v.cast()
}

///|
#cfg(target = "js")
impl @core.JsBox for PassNodeUnset with fn js_box(self : PassNodeUnset) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for PassNodeUnset with fn js_unbox(v : @core.JsValue) -> PassNodeUnset {
  v.cast()
}

///|
#cfg(target = "js")
impl @core.JsBox for ViewportTextureNodeUnset with fn js_box(self : ViewportTextureNodeUnset) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for ViewportTextureNodeUnset with fn js_unbox(v : @core.JsValue) -> ViewportTextureNodeUnset {
  v.cast()
}

///|
#cfg(target = "js")
impl @core.JsBox for AnalyticLightNodeUnset with fn js_box(self : AnalyticLightNodeUnset) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for AnalyticLightNodeUnset with fn js_unbox(v : @core.JsValue) -> AnalyticLightNodeUnset {
  v.cast()
}

///|
#cfg(target = "js")
impl @core.JsBox for LightsNodeUnset with fn js_box(self : LightsNodeUnset) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for LightsNodeUnset with fn js_unbox(v : @core.JsValue) -> LightsNodeUnset {
  v.cast()
}

///|
#cfg(target = "js")
impl @core.JsBox for ShadowPassMaterialClass with fn js_box(self : ShadowPassMaterialClass) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for ShadowPassMaterialClass with fn js_unbox(v : @core.JsValue) -> ShadowPassMaterialClass {
  v.cast()
}

///|
#cfg(target = "js")
impl @core.JsBox for ShadowBaseRenderObjectFunction with fn js_box(self : ShadowBaseRenderObjectFunction) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for ShadowBaseRenderObjectFunction with fn js_unbox(v : @core.JsValue) -> ShadowBaseRenderObjectFunction {
  v.cast()
}

///|
#cfg(target = "js")
impl @core.JsBox for ShadowFilterUniforms with fn js_box(self : ShadowFilterUniforms) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for ShadowFilterUniforms with fn js_unbox(v : @core.JsValue) -> ShadowFilterUniforms {
  v.cast()
}

///|
#cfg(target = "js")
impl @core.JsBox for ShadowNodeUnset with fn js_box(self : ShadowNodeUnset) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for ShadowNodeUnset with fn js_unbox(v : @core.JsValue) -> ShadowNodeUnset {
  v.cast()
}

///|
#cfg(target = "js")
impl @core.JsBox for ShadowNodeVsmMaps with fn js_box(self : ShadowNodeVsmMaps) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for ShadowNodeVsmMaps with fn js_unbox(v : @core.JsValue) -> ShadowNodeVsmMaps {
  v.cast()
}

///|
#cfg(target = "js")
impl @core.JsBox for SpotLightNodeUnset with fn js_box(self : SpotLightNodeUnset) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for SpotLightNodeUnset with fn js_unbox(v : @core.JsValue) -> SpotLightNodeUnset {
  v.cast()
}

///|
#cfg(target = "js")
impl @core.JsBox for ObserverTextureTransform with fn js_box(self : ObserverTextureTransform) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for ObserverTextureTransform with fn js_unbox(v : @core.JsValue) -> ObserverTextureTransform {
  v.cast()
}

///|
#cfg(target = "js")
impl @core.JsBox for ObserverTextureValue with fn js_box(self : ObserverTextureValue) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for ObserverTextureValue with fn js_unbox(v : @core.JsValue) -> ObserverTextureValue {
  v.cast()
}

///|
#cfg(target = "js")
impl @core.JsBox for ObserverMaterialData with fn js_box(self : ObserverMaterialData) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for ObserverMaterialData with fn js_unbox(v : @core.JsValue) -> ObserverMaterialData {
  v.cast()
}

///|
#cfg(target = "js")
impl @core.JsBox for ObserverAttributeData with fn js_box(self : ObserverAttributeData) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for ObserverAttributeData with fn js_unbox(v : @core.JsValue) -> ObserverAttributeData {
  v.cast()
}

///|
#cfg(target = "js")
impl @core.JsBox for ObserverGeometryData with fn js_box(self : ObserverGeometryData) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for ObserverGeometryData with fn js_unbox(v : @core.JsValue) -> ObserverGeometryData {
  v.cast()
}

///|
#cfg(target = "js")
impl @core.JsBox for ObserverTextureData with fn js_box(self : ObserverTextureData) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for ObserverTextureData with fn js_unbox(v : @core.JsValue) -> ObserverTextureData {
  v.cast()
}

///|
#cfg(target = "js")
impl @core.JsBox for ObserverOutputTargetData with fn js_box(self : ObserverOutputTargetData) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for ObserverOutputTargetData with fn js_unbox(v : @core.JsValue) -> ObserverOutputTargetData {
  v.cast()
}

///|
#cfg(target = "js")
impl @core.JsBox for ObserverLightData with fn js_box(self : ObserverLightData) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for ObserverLightData with fn js_unbox(v : @core.JsValue) -> ObserverLightData {
  v.cast()
}

///|
#cfg(target = "js")
impl @core.JsBox for ObserverLightsCache with fn js_box(self : ObserverLightsCache) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for ObserverLightsCache with fn js_unbox(v : @core.JsValue) -> ObserverLightsCache {
  v.cast()
}

///|
#cfg(target = "js")
impl @core.JsBox for ObserverRenderObjectData with fn js_box(self : ObserverRenderObjectData) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for ObserverRenderObjectData with fn js_unbox(v : @core.JsValue) -> ObserverRenderObjectData {
  v.cast()
}

///|
#cfg(target = "js")
impl @core.JsBox for TslConstCache with fn js_box(self : TslConstCache) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for TslConstCache with fn js_unbox(v : @core.JsValue) -> TslConstCache {
  v.cast()
}

///|
#cfg(target = "js")
impl @core.JsBox for TslConstCaches with fn js_box(self : TslConstCaches) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for TslConstCaches with fn js_unbox(v : @core.JsValue) -> TslConstCaches {
  v.cast()
}

///|
#cfg(target = "js")
impl @core.JsBox for TexturesTracked with fn js_box(self : TexturesTracked) -> @core.JsValue {
  @core.JsValue::of(self)
}

///|
#cfg(target = "js")
impl @core.JsUnbox for TexturesTracked with fn js_unbox(v : @core.JsValue) -> TexturesTracked {
  v.cast()
}
