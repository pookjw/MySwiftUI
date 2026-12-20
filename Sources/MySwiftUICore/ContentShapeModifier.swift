extension View {
    @inlinable nonisolated public func contentShape<S>(_ shape: S, eoFill: Bool = false) -> some View where S : Shape {
        modifier(_ContentShapeModifier(shape: shape, eoFill: eoFill))
    }
    
    @inlinable nonisolated public func contentShape<S>(_ kind: ContentShapeKinds, _ shape: S, eoFill: Bool = false) -> some View where S : Shape {
        modifier(_ContentShapeKindModifier(shape: shape, eoFill: eoFill, kind: kind))
    }
}

@frozen nonisolated public struct _ContentShapeModifier<ContentShape> : ViewModifier where ContentShape : Shape {
    public var shape: ContentShape
    
    public var eoFill: Bool
    
    @inlinable nonisolated public init(shape: ContentShape, eoFill: Bool = false) {
        self.shape = shape
        self.eoFill = eoFill
    }
    
    public static func _makeView(modifier: _GraphValue<Self>, inputs: _ViewInputs, body: @escaping (_Graph, _ViewInputs) -> _ViewOutputs) -> _ViewOutputs {
        assertUnimplemented()
    }
    
    public typealias Body = Never
}

@frozen nonisolated public struct _ContentShapeKindModifier<ContentShape> : ViewModifier where ContentShape : Shape {
    public var shape: ContentShape
    
    public var eoFill: Bool
    
    public var kind: ContentShapeKinds
    
    @inlinable nonisolated public init(shape: ContentShape, eoFill: Bool = false, kind: ContentShapeKinds) {
        self.shape = shape
        self.eoFill = eoFill
        self.kind = kind
    }
    
    public static func _makeView(modifier: _GraphValue<Self>, inputs: _ViewInputs, body: @escaping (_Graph, _ViewInputs) -> _ViewOutputs) -> _ViewOutputs {
        assertUnimplemented()
    }
    
    public typealias Body = Never
}
