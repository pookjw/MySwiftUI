extension View {
    @inlinable nonisolated public func id<ID>(_ id: ID) -> some View where ID : Hashable {
        IDView(self, id: id)
    }
}

@usableFromInline
@frozen nonisolated package struct IDView<Content, ID> : View where Content : View, ID : Hashable {
    @usableFromInline
    internal var content: Content
    
    @usableFromInline
    internal var id: ID
    
    @inlinable nonisolated package init(_ content: Content, id: ID) {
        self.content = content
        self.id = id
    }
    
    @usableFromInline
    nonisolated package var body: Never {
        bodyError()
    }
    
    @usableFromInline
    package static func _makeView(view: _GraphValue<Self>, inputs: _ViewInputs) -> _ViewOutputs {
        assertUnimplemented()
    }
    
    @usableFromInline
    package static func _makeViewList(view: _GraphValue<Self>, inputs: _ViewListInputs) -> _ViewListOutputs {
        assertUnimplemented()
    }
}
