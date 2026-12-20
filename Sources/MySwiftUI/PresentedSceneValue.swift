// 16926B370582AC5E886A9B0FCFCEA0ED
internal import MySwiftUICore
private import AttributeGraph

extension View {
    @inline(always)
    func presentedSceneValue(_ value: AnyHashable?) -> some View {
        return modifier(PresentedSceneValueInputModifier(presentedValue: value))
    }
}

fileprivate struct PresentedSceneValueInputModifier : @MainActor ViewInputsModifier {
    // typealias Body = Never
    
    func body(content: Content) -> some View {
        __MSUI_UnimplementedView<Self>()
    }
    
    @safe nonisolated(unsafe) private(set) var presentedValue: AnyHashable?
    
    nonisolated static func _makeViewInputs(modifier: _GraphValue<PresentedSceneValueInputModifier>, inputs: inout _ViewInputs) {
        inputs[PresentedSceneValueInput.self] = OptionalAttribute(modifier.value[keyPath: \.presentedValue])
    }
}

fileprivate struct PresentedSceneValueInput : ViewInput {
    static var defaultValue: OptionalAttribute<AnyHashable?> {
        return OptionalAttribute()
    }
}
