// 2975F89CBD28662DFA5DA6D958CBE343
struct _SymbolEffect {
    // TODO
}

extension _SymbolEffect {
    enum Storage {
        // TODO
    }
    
    enum Trigger {
        // TODO
    }
    
    struct Options {
        private var speed: Float
        private var repeatCount: Float?
        private var repeatDelay: Float?
    }
    
    struct PulseConfiguration {
        private var trigger: _SymbolEffect.Trigger?
        private var layered: Bool
    }
    
    struct BreatheConfiguration {
        // TODO
    }
    
    struct BounceConfiguration {
        // TODO
    }
    
    struct WiggleConfiguration {
        // TODO
    }
    
    struct RotateConfiguration {
        // TODO
    }
    
    struct VariableColorConfiguration {
        // TODO
    }
    
    struct ScaleConfiguration {
        // TODO
    }
    
    struct HiddenConfiguration {
        // TODO
    }
    
    struct ReplaceConfiguration {
        //        private var flags: RBSymbolAnimationReplaceFlags
        private var layered: Bool
        private(set) var speed: Float
    }
    
    struct Identified {
        // TODO
    }
    
    struct Phase {
        private var added: [_SymbolEffect.Added]
        private var scale: _SymbolEffect.ScaleConfiguration
        private var scaleOptions: _SymbolEffect.Options
        private var hidden: _SymbolEffect.HiddenConfiguration
        private var hiddenOptions: _SymbolEffect.Options
        private var isFirstUpdate: Bool
        
        init() {
            assertUnimplemented()
        }
    }
    
    fileprivate struct Added {
        // TODO
    }
}

extension _SymbolEffect.HiddenConfiguration {
    enum Kind {
        // TODO
    }
}
