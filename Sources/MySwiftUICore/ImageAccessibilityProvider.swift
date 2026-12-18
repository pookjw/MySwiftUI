
package protocol ImageAccessibilityProvider {
    
}

extension _GraphInputs {
    var imageAccessibilityProvider: (any ImageAccessibilityProvider.Type) {
        get {
            return self[_GraphInputs.ImageAccessibilityProviderKey.self]
        }
        set {
            self[_GraphInputs.ImageAccessibilityProviderKey.self] = newValue
        }
    }
    
    fileprivate struct ImageAccessibilityProviderKey : GraphInput {
        @safe nonisolated(unsafe) static let defaultValue: (any ImageAccessibilityProvider.Type) = EmptyImageAccessibilityProvider.self
    }
}

struct EmptyImageAccessibilityProvider : ImageAccessibilityProvider {
    
}
