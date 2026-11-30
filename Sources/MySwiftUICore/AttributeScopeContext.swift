// F292DF68746B29BB2072B6FAA73BF5DC
private import Foundation

struct AttributeScopeContext {
    private var constraints: AttributedTextFormatting.Constraints
    private var scope: any AttributeScope.Type
    
    init() {
        assertUnimplemented()
    }
}

extension EnvironmentValues {
    var attributeScopeContext: AttributeScopeContext {
        get {
            return self[EnvironmentValues.__Key_attributeScopeContext.self]
        }
        set {
            self[EnvironmentValues.__Key_attributeScopeContext.self] = newValue
        }
    }
    
    // TODO: Entry Macro
    fileprivate struct __Key_attributeScopeContext : EnvironmentKey {
        static var defaultValue: AttributeScopeContext {
            return AttributeScopeContext()
        }
    }
}
