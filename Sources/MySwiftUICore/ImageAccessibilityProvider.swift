package protocol ImageAccessibilityProvider {
    associatedtype Body : View
    static func makeView(resolved: Image.Resolved, configuration: AccessibilityImageConfiguration) -> Self.Body
}

package struct AccessibilityImageConfiguration {
    private var image: Image
    private var label: AccessibilityImageLabel?
    private var isDecorative: Bool
    private var isHidden: Bool
    
    init(image: Image, label: AccessibilityImageLabel?, isDecorative: Bool = false, isHidden: Bool = false) {
        self.image = image
        self.label = label
        self.isDecorative = isDecorative
        self.isHidden = isHidden
    }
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
    static func makeView(resolved: Image.Resolved, configuration: AccessibilityImageConfiguration) -> Image.Resolved {
        assertUnimplemented()
    }
}
