internal import AttributeGraph

@_typeEraser(DebugReplaceableView) @_typeEraser(AnyView) @preconcurrency @MainActor public protocol View {
    nonisolated static func _makeView(view: _GraphValue<Self>, inputs: _ViewInputs) -> _ViewOutputs
    
    nonisolated static func _makeViewList(view: _GraphValue<Self>, inputs: _ViewListInputs) -> _ViewListOutputs
    
    nonisolated static func _viewListCount(inputs: _ViewListCountInputs) -> Int?
    
    associatedtype Body : View
    
    @ViewBuilder @MainActor @preconcurrency var body: Self.Body { get }
} 

extension View {
    nonisolated public static func _makeView(view: _GraphValue<Self>, inputs: _ViewInputs) -> _ViewOutputs {
        return makeView(view: view, inputs: inputs)
    }
    
    nonisolated public static func _makeViewList(view: _GraphValue<Self>, inputs: _ViewListInputs) -> _ViewListOutputs {
        return makeViewList(view: view, inputs: inputs)
    }
    
    nonisolated public static func _viewListCount(inputs: _ViewListCountInputs) -> Int? {
        assertUnimplemented()
    }
}

extension Never : View {
    nonisolated public static func _viewListCount(inputs: _ViewListCountInputs) -> Int? {
        assertUnimplemented()
    }
}

extension View {
    nonisolated package func bodyError() -> Never {
        fatalError("body() should not be called on \(_typeName(Self.self, qualified: false)).")
    }
}

extension Optional : View where Wrapped : View {
    public typealias Body = Never
    
    nonisolated public static func _makeView(view: _GraphValue<Wrapped?>, inputs: _ViewInputs) -> _ViewOutputs {
        if isLinkedOnOrAfter(.v2) {
            // <+320>
            return self.makeImplicitRoot(view: view, inputs: inputs)
        } else {
            // <+144>
            let metadata = self.makeConditionalMetadata(ViewDescriptor.self)
            return self.makeDynamicView(metadata: metadata, view: view, inputs: inputs)
        }
    }
    
    nonisolated public static func _makeViewList(view: _GraphValue<Wrapped?>, inputs: _ViewListInputs) -> _ViewListOutputs {
        /*
         view -> w24
         inputs -> x21
         */
        // sp + 0x30
        let metadata = self.makeConditionalMetadata(ViewDescriptor.self)
        // sp + 0x10
        let copy_1 = metadata
        return self.makeDynamicViewList(metadata: copy_1, view: view, inputs: inputs)
    }
    
    nonisolated public static func _viewListCount(inputs: _ViewListCountInputs) -> Int? {
        assertUnimplemented()
    }
}

extension Optional : PrimitiveView where Wrapped : View {
}

extension Optional : DynamicView where Wrapped : View {
    static var canTransition: Bool {
        return true
    }
    
    func childInfo(metadata: ConditionalMetadata<ViewDescriptor>) -> (any Any.Type, UniqueID?) {
        return unsafe withUnsafePointer(to: self) { pointer in
            return unsafe metadata.childInfo(ptr: pointer, emptyType: EmptyView.self)
        }
    }
    
    func makeChildView(metadata: ConditionalMetadata<ViewDescriptor>, view: Attribute<Optional<Wrapped>>, inputs: _ViewInputs) -> _ViewOutputs {
        assertUnimplemented()
    }
    
    func makeChildViewList(metadata: ConditionalMetadata<ViewDescriptor>, view: Attribute<Optional<Wrapped>>, inputs: _ViewListInputs) -> _ViewListOutputs {
        return withUnsafePointer(to: self) { pointer in
            return unsafe metadata.makeViewList(ptr: pointer, view: view, inputs: inputs)
        }
    }
}

package struct __MSUI_UnimplementedView<T> : PrimitiveView {
    package nonisolated init() {
        assertUnimplemented()
    }
    
    package nonisolated static func _makeView(view: _GraphValue<__MSUI_UnimplementedView<T>>, inputs: _ViewInputs) -> _ViewOutputs {
        assertUnimplemented()
    }
    
    package nonisolated static func _makeViewList(view: _GraphValue<__MSUI_UnimplementedView<T>>, inputs: _ViewListInputs) -> _ViewListOutputs {
        assertUnimplemented()
    }
    
    package nonisolated static func _viewListCount(inputs: _ViewListCountInputs) -> Int? {
        assertUnimplemented()
    }
}
