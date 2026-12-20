public import Foundation

@available(iOS 26.0, macOS 26.0, tvOS 26.0, watchOS 26.0, visionOS 26.0, *)
public protocol AttributedTextFormattingDefinition<Scope> {
    associatedtype Body: AttributedTextFormattingDefinition
    associatedtype Scope: AttributeScope where Scope == Body.Scope
    
    @AttributedTextFormatting.DefinitionBuilder<Scope> var body: Body { get }
    static func _makeDefinition(_ inputs: AttributedTextFormatting._Inputs<Self>) -> AttributedTextFormatting._Outputs<Self>
}

@available(iOS 26.0, macOS 26.0, tvOS 26.0, watchOS 26.0, visionOS 26.0, *)
extension AttributedTextFormattingDefinition {
    public static func _makeDefinition(_ inputs: AttributedTextFormatting._Inputs<Self>) -> AttributedTextFormatting._Outputs<Self> {
        assertUnimplemented()
    }
}

@available(iOS 26.0, macOS 26.0, tvOS 26.0, watchOS 26.0, visionOS 26.0, *)
extension AttributedTextFormattingDefinition {
    public typealias ValueConstraint = AttributedTextFormatting.ValueConstraint
}

@available(iOS 26.0, macOS 26.0, tvOS 26.0, watchOS 26.0, visionOS 26.0, *)
extension AttributedTextFormattingDefinition {
    public func constrain(_ string: inout AttributedString) {
        assertUnimplemented()
    }
    
    public func constrain(_ container: inout AttributeContainer) {
        assertUnimplemented()
    }
}

extension AttributedTextFormattingDefinition {
    var constraints: AttributedTextFormatting.Constraints {
        assertUnimplemented()
    }
}
