// 2975F89CBD28662DFA5DA6D958CBE343
internal import RenderBox
internal import CoreUI
internal import AttributeGraph
internal import CoreGraphics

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
        private(set) var isHidden: Bool // 0x6
        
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
        private(set) var hidden: _SymbolEffect.HiddenConfiguration // 0x24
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

struct ResolvedVectorGlyph : Equatable {
    let animator: RBSymbolAnimator // 0x0
    let layoutDirection: LayoutDirection // 0x8
    let location: Image.Location // 0x10
    var animatorVersion: UInt32 // 0x18
    var allowsContentTransitions: Bool // 0x1c
    var preservesVectorRepresentation: Bool // 0x1d
    let catalog: CUICatalog // 0x20
    
    static func == (lhs: ResolvedVectorGlyph, rhs: ResolvedVectorGlyph) -> Bool {
       assertUnimplemented()
    }

    init(
        glyph: CUINamedVectorGlyph,
        value: Float?,
        flipsRightToLeft: Bool,
        in context: ImageResolutionContext,
        at location: Image.Location,
        catalog: CUICatalog
    ) {
        let symbolAnimator: RBSymbolAnimator
        if let _symbolAnimator = context.symbolAnimator {
            symbolAnimator = _symbolAnimator
            self.animator = _symbolAnimator
            
            let variableValue: CGFloat
            if let value {
                variableValue = CGFloat(value)
            } else {
                variableValue = .infinity
            }
            
            self.allowsContentTransitions = context.willUpdateVectorGlyph(to: glyph, variableValue: variableValue)
        } else {
            symbolAnimator = RBSymbolAnimator()
            self.animator = symbolAnimator
            symbolAnimator.anchorPoint = .zero
            self.allowsContentTransitions = false
        }
        
        // <+352>
        symbolAnimator.glyph = glyph
        
        let variableValue: CGFloat
        if let value {
            variableValue = CGFloat(value)
        } else {
            variableValue = .infinity
        }
        
        symbolAnimator.variableValue = variableValue
        symbolAnimator.flipsRightToLeft = flipsRightToLeft
        context.updateSymbolAnimator(symbolAnimator)
        
        self.layoutDirection = context.environment.layoutDirection
        self.location = location
        self.catalog = catalog
        self.animatorVersion = symbolAnimator.version
        self.preservesVectorRepresentation = true
    }
    
    func isClear(styles: _ShapeStyle_Pack) -> Bool {
        if self.animator.styleMask & 0x1200 == 0 {
            return styles.isClear(name: .foreground)
        } else {
            return false
        }
    }
    
    var styleResolverMode: _ShapeStyle_ResolverMode {
        return _ShapeStyle_ResolverMode(rbSymbolStyleMask: self.animator.styleMask, location: self.location)
    }
    
    var glyph: CUINamedVectorGlyph? {
        return self.animator.glyph
    }
    
    var flipsRightToLeft: Bool {
        return self.animator.flipsRightToLeft
    }
    
    var value: Float? {
        let d0 = self.animator.variableValue
        let s1 = Float(d0)
        return d0.isFinite ? s1 : nil
    }
    
    var renderingMode: SymbolRenderingMode.Storage? {
        assertUnimplemented()
    }
    
    var resolvedRenderingMode: SymbolRenderingMode.Storage? {
        assertUnimplemented()
    }
    
    var alignmentRect: CGRect {
        return self.animator.alignmentRect
    }
    
    @inline(always) // 원래 없음
    mutating func updateSymbolEffects(_ phase: inout _SymbolEffect.Phase, effects: [_SymbolEffect.Identified], transaction: Attribute<Transaction>, animationsDisabled: Bool) {
        self.animator.updateSymbolEffects(&phase, effects: effects, transaction: transaction, animationsDisabled: animationsDisabled)
        self.animatorVersion = self.animator.version
        self.allowsContentTransitions = self.allowsContentTransitions && !phase.hidden.isHidden
    }
}

extension RBSymbolAnimator {
    fileprivate func updateSymbolEffects(_: inout _SymbolEffect.Phase, effects: [_SymbolEffect.Identified], transaction: Attribute<Transaction>, animationsDisabled: Bool) {
        assertUnimplemented()
    }
}

extension EnvironmentValues {
    var symbolEffects: [_SymbolEffect.Identified] {
        get {
            return self[EnvironmentValues.SymbolEffectsKey.self]
        }
        set {
            self[EnvironmentValues.SymbolEffectsKey.self] = newValue
        }
    }
    
    fileprivate struct SymbolEffectsKey : EnvironmentKey {
        static var defaultValue: [_SymbolEffect.Identified] {
            return []
        }
    }
}
