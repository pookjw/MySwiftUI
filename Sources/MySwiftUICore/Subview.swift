// AC3F3B54DEA93347066C3491F9AA3DD4
private import AttributeGraph

public protocol HasCustomIDRepresentation {
    func containsID<Selection>(_ selection: Selection) -> Bool where Selection : Hashable
}

@available(iOS 18.0, macOS 15.0, tvOS 18.0, watchOS 11.0, visionOS 2.0, *)
public struct Subview : View, Identifiable {
    @safe private nonisolated(unsafe) var base: _VariadicView_Children.Element
    
    public struct ID : Hashable {
        fileprivate let base: _ViewList_ID
    }
    
    init(_ base: _VariadicView_Children.Element) {
        self.base = base
    }
    
    public nonisolated var id: Subview.ID {
        return Subview.ID(
            base: _ViewList_ID(
                index: Int32(base.view.index),
                implicitID: base.view.id.implicitID,
                explicitIDs: base.view.id.explicitIDs
            )
        )
    }
    
    public var containerValues: ContainerValues {
        return ContainerValues(base: self.base.traits)
    }
    
    public func isSelected<Selection>(selection: Selection) -> Bool where Selection : Hashable {
        assertUnimplemented()
    }
    
    public func tagValue<Tag>(for key: Tag.Type) -> Tag? where Tag : Hashable {
        assertUnimplemented()
    }
    
    public subscript<Trait>(key: Trait.Type) -> Trait.Value where Trait : _ViewTraitKey {
        assertUnimplemented()
    }
    
    nonisolated public static func _makeView(view: _GraphValue<Subview>, inputs: _ViewInputs) -> _ViewOutputs {
        let value = view[{ .of(&$0.base) }]
        return _VariadicView_Children.Element.makeDebuggableView(view: value, inputs: inputs)
    }
    
    nonisolated public static func _makeViewList(view: _GraphValue<Subview>, inputs: _ViewListInputs) -> _ViewListOutputs {
        var copy = inputs
        let traits = view[{ .of(&$0.base.traits) }]
        let mergeTraits = MergeTraits(overrideTraits: traits.value, baseTraits: OptionalAttribute(copy.$traits))
        copy.$traits = Attribute(mergeTraits)
        return _ViewListOutputs.unaryViewList(view: view, inputs: copy)
    }
    
    @available(iOS 18.0, tvOS 18.0, watchOS 11.0, visionOS 2.0, macOS 15.0, *)
    public typealias Body = Never
}

@available(*, unavailable)
extension Subview : Sendable {}

@available(*, unavailable)
extension Subview.ID : Sendable {}

extension Subview.ID : HasCustomIDRepresentation {
    public func containsID<Selection>(_ selection: Selection) -> Bool where Selection : Hashable {
        assertUnimplemented()
    }
}

extension Subview : UnaryView, PrimitiveView {}

fileprivate struct MergeTraits : Rule {
    @Attribute var overrideTraits: ViewTraitCollection
    @OptionalAttribute var baseTraits: ViewTraitCollection?
    
    var value: ViewTraitCollection {
        assertUnimplemented()
    }
}
