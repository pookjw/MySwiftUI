// F292DF68746B29BB2072B6FAA73BF5DC
internal import Foundation

struct AttributeScopeContext : Equatable {
    var constraints: AttributedTextFormatting.Constraints
    var scope: any AttributeScope.Type
    
    static func == (lhs: AttributeScopeContext, rhs: AttributeScopeContext) -> Bool {
        return lhs.scope == rhs.scope && lhs.constraints == rhs.constraints
    }
    
    init() {
        self.init(
            scope: AttributeScopes.MySwiftUIAttributes.self,
            constraints: AttributedTextFormatting.Constraints()
        )
    }
    
    init<T : AttributedTextFormattingDefinition>(_ definition: T) {
        self.init(scope: T.Scope.self, constraints: definition.constraints)
    }
    
    fileprivate init<T : AttributeScope>(scope: T.Type, constraints: AttributedTextFormatting.Constraints) {
        self.constraints = constraints
        self.scope = T.self
        
        Task.detached {
            // $s7SwiftUI21AttributeScopeContextV5scope11constraintsACxm_AA24AttributedTextFormattingO11ConstraintsVtc10Foundation0cD0Rzlu33_F292DF68746B29BB2072B6FAA73BF5DCLlfcyyYacfU_TY0_
            _ = T.keys
        }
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
