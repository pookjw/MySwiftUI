// 2975F89CBD28662DFA5DA6D958CBE343
internal import RenderBox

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
        
        init() {
            self.speed = 1
            self.repeatCount = nil
            self.repeatDelay = nil
        }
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
        private var level: RBSymbolScaleLevel
        private var layered: Bool
        
        init() {
            self.level = .unknown0
            self.layered = true
        }
    }
    
    struct HiddenConfiguration {
        private var kind: _SymbolEffect.HiddenConfiguration.Kind // 0x0
        private var layered: Bool // 0x5
        private var isHidden: Bool // 0x6
        
        init() {
            self.kind = .appearDisappear([])
            self.layered = true
            self.isHidden = false
        }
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
        private var added: [_SymbolEffect.Added] // 0x0
        private var scale: _SymbolEffect.ScaleConfiguration // 0x8
        private var scaleOptions: _SymbolEffect.Options // 0x10
        private var hidden: _SymbolEffect.HiddenConfiguration // 0x24
        private var hiddenOptions: _SymbolEffect.Options // 0x2c
        private var isFirstUpdate: Bool // 0x3d
        
        init() {
            self.added = []
            self.scale = _SymbolEffect.ScaleConfiguration()
            self.scaleOptions = _SymbolEffect.Options()
            self.hidden = _SymbolEffect.HiddenConfiguration()
            self.hiddenOptions = _SymbolEffect.Options()
            self.isFirstUpdate = true
        }
    }
    
    fileprivate struct Added {
        // TODO
    }
}

extension _SymbolEffect.HiddenConfiguration {
    enum Kind {
        case appearDisappear(RBSymbolAnimationAppearDisappearFlags)
        case drawOnOff(RBSymbolAnimationDrawOnOffFlags)
    }
}
