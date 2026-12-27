// 2975F89CBD28662DFA5DA6D958CBE343
public import Symbols
internal import RenderBox
internal import CoreUI
internal import AttributeGraph
internal import CoreGraphics

@available(iOS 17.0, macOS 14.0, tvOS 17.0, watchOS 10.0, visionOS 1.0, *)
extension View {
    @_alwaysEmitIntoClient nonisolated public func symbolEffect<T>(_ effect: T, options: SymbolEffectOptions = .default, isActive: Bool = true) -> some View where T : IndefiniteSymbolEffect, T : SymbolEffect {
        return modifier(_IndefiniteSymbolEffectModifier(effect: effect, options: options, isActive: isActive))
    }

    @_alwaysEmitIntoClient nonisolated public func symbolEffect<T, U>(_ effect: T, options: SymbolEffectOptions = .default, value: U) -> some View where T : DiscreteSymbolEffect, T : SymbolEffect, U : Equatable {
        return modifier(_DiscreteSymbolEffectModifier(effect: effect, options: options, value: value))
    }
}

@available(iOS 17.0, macOS 14.0, tvOS 17.0, watchOS 10.0, visionOS 1.0, *)
@frozen nonisolated public struct _IndefiniteSymbolEffectModifier : ViewModifier, _GraphInputsModifier, ~Sendable {
    @usableFromInline
    internal var config: SymbolEffectConfiguration

    @usableFromInline
    internal var options: SymbolEffectOptions

    @usableFromInline
    internal var isActive: Bool

    @_alwaysEmitIntoClient nonisolated internal init<T>(effect: T, options: SymbolEffectOptions, isActive: Bool) where T : IndefiniteSymbolEffect, T : SymbolEffect {
        self.config = effect.configuration
        self.options = options
        self.isActive = isActive
    }

    public static func _makeInputs(modifier: _GraphValue<Self>, inputs: inout _GraphInputs) {
        assertUnimplemented()
    }

    public typealias Body = Never
}

@available(iOS 17.0, macOS 14.0, tvOS 17.0, watchOS 10.0, visionOS 1.0, *)
@frozen nonisolated public struct _DiscreteSymbolEffectModifier<T> : ViewModifier, _GraphInputsModifier, ~Sendable where T : Equatable {
    @usableFromInline
    internal var config: SymbolEffectConfiguration

    @usableFromInline
    internal var options: SymbolEffectOptions

    @usableFromInline
    internal var value: T

    @_alwaysEmitIntoClient nonisolated internal init<U>(effect: U, options: SymbolEffectOptions, value: T) where U : DiscreteSymbolEffect, U : SymbolEffect {
        config = effect.configuration
        self.options = options
        self.value = value
    }

    public static func _makeInputs(modifier: _GraphValue<Self>, inputs: inout _GraphInputs) {
        assertUnimplemented()
    }

    public typealias Body = Never
}

@available(iOS 18.0, macOS 15.0, tvOS 18.0, watchOS 11.0, visionOS 2.0, *)
@frozen nonisolated public struct _ConditionalSymbolEffectModifier : ViewModifier, _GraphInputsModifier, ~Sendable {
    @usableFromInline
    internal var config: SymbolEffectConfiguration

    @usableFromInline
    internal var options: SymbolEffectOptions

    @usableFromInline
    internal var condition: Bool

    @_alwaysEmitIntoClient nonisolated internal init<U>(effect: U, options: SymbolEffectOptions, condition: Bool) where U : DiscreteSymbolEffect, U : SymbolEffect {
        config = effect.configuration
        self.options = options
        self.condition = condition
    }

    public static func _makeInputs(modifier: _GraphValue<Self>, inputs: inout _GraphInputs) {
        assertUnimplemented()
    }

    public typealias Body = Never
}

@available(iOS 17.0, macOS 14.0, tvOS 17.0, watchOS 10.0, visionOS 1.0, *)
extension Transition where Self == SymbolEffectTransition {
    @_alwaysEmitIntoClient @MainActor @preconcurrency public static func symbolEffect<T>(_ effect: T, options: SymbolEffectOptions = .default) -> SymbolEffectTransition where T : SymbolEffect, T : TransitionSymbolEffect {
        return SymbolEffectTransition(effect: effect, options: options)
    }

    @_alwaysEmitIntoClient @MainActor @preconcurrency public static var symbolEffect: SymbolEffectTransition {
        return symbolEffect(.automatic)
    }
}

@available(iOS 17.0, macOS 14.0, tvOS 17.0, watchOS 10.0, visionOS 1.0, *)
@frozen @MainActor @preconcurrency public struct SymbolEffectTransition : Transition, ~Sendable {
    @usableFromInline
    @MainActor @preconcurrency internal var config: SymbolEffectConfiguration

    @usableFromInline
    @MainActor @preconcurrency internal var options: SymbolEffectOptions

    @_alwaysEmitIntoClient @MainActor @preconcurrency public init<T>(effect: T, options: SymbolEffectOptions) where T : SymbolEffect, T : TransitionSymbolEffect {
        config = effect.configuration
        self.options = options
    }

    @MainActor @preconcurrency public func body(content: SymbolEffectTransition.Content, phase: TransitionPhase) -> some View {
        return __MSUI_UnimplementedView<Self>()
    }

    @MainActor @preconcurrency public static let properties: TransitionProperties = {
        assertUnimplemented()
    }()

    nonisolated public func _makeContentTransition(transition: inout _Transition_ContentTransition) {
        assertUnimplemented()
    }
}

@available(iOS 17.0, macOS 14.0, tvOS 17.0, watchOS 10.0, visionOS 1.0, *)
extension ContentTransition {
    public static func symbolEffect<T>(_ effect: T, options: SymbolEffectOptions = .default) -> ContentTransition where T : ContentTransitionSymbolEffect, T : SymbolEffect {
        assertUnimplemented()
    }

    @_alwaysEmitIntoClient public static var symbolEffect: ContentTransition {
        return symbolEffect(.automatic)
    }
}

@available(macOS 15.0, iOS 18.0, tvOS 18.0, watchOS 11.0, visionOS 2.0, *)
extension WiggleSymbolEffect {
    @_alwaysEmitIntoClient public func custom(angle: Angle) -> WiggleSymbolEffect {
        return custom(angle: angle.degrees)
    }
}

@available(iOS 17.0, macOS 14.0, tvOS 17.0, watchOS 10.0, *)
extension View {
    @_alwaysEmitIntoClient nonisolated public func symbolEffectsRemoved(_ isEnabled: Bool = true) -> some View {
        return modifier(_SymbolEffectsRemovedModifier(isEnabled: isEnabled))
    }
}

@available(iOS 17.0, macOS 14.0, tvOS 17.0, watchOS 10.0, *)
@frozen nonisolated public struct _SymbolEffectsRemovedModifier : ViewModifier, _GraphInputsModifier {
    @usableFromInline
    internal var isEnabled: Bool

    @_alwaysEmitIntoClient nonisolated internal init(isEnabled: Bool) {
        self.isEnabled = isEnabled
    }

    public static func _makeInputs(modifier: _GraphValue<Self>, inputs: inout _GraphInputs) {
        assertUnimplemented()
    }

    public typealias Body = Never
}

extension _SymbolEffectsRemovedModifier : Sendable {}

extension _SymbolEffectsRemovedModifier : BitwiseCopyable {}

struct _SymbolEffect {
    private var storage: _SymbolEffect.Storage
    private var options: _SymbolEffect.Options
}

extension _SymbolEffect {
    enum Storage {
        case pulse(_SymbolEffect.PulseConfiguration)
        case breathe(_SymbolEffect.BreatheConfiguration)
        case bounce(_SymbolEffect.BounceConfiguration)
        case wiggle(_SymbolEffect.WiggleConfiguration)
        case rotate(_SymbolEffect.RotateConfiguration)
        case variableColor(_SymbolEffect.VariableColorConfiguration)
        case scale(_SymbolEffect.ScaleConfiguration)
        case hidden(_SymbolEffect.HiddenConfiguration)
        case none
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
        fileprivate private(set) var level: RBSymbolScaleLevel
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
        private var identifier: Int // 0x0
        private var serial: Int // 0x8
        private var effect: _SymbolEffect // 0x10
    }
    
    struct Phase {
        fileprivate private(set) var added: [_SymbolEffect.Added] // 0x0
        fileprivate private(set) var scale: _SymbolEffect.ScaleConfiguration // 0x8
        private var scaleOptions: _SymbolEffect.Options // 0x10
        private(set) var hidden: _SymbolEffect.HiddenConfiguration // 0x24
        private var hiddenOptions: _SymbolEffect.Options // 0x2c
        fileprivate var isFirstUpdate: Bool // 0x3d
        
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
        private var identifier: Int
        private var serial: Int
        private var effect: _SymbolEffect.Storage
        private var animationID: UInt32
        private var priority: Float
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
    fileprivate func updateSymbolEffects(
        _ phase: inout _SymbolEffect.Phase,
        effects: [_SymbolEffect.Identified],
        transaction: Attribute<Transaction>,
        animationsDisabled: Bool
    ) {
        /*
         self -> x20 -> sp + 0xa0
         phase -> x0 -> x27
         effects -> x1 -> x20
         transaction -> w2 -> w21
         animationsDisabled -> w3 -> sp + 0xc0
         */
        // <+68>
        if phase.added.isEmpty {
            // <+144>
            if (phase.scale.level != .unknown0) || phase.hidden.isHidden || !effects.isEmpty {
                // <+84>
            } else {
                // <+6212>
                phase.isFirstUpdate = false
                return
            }
        } else {
            // <+84>
        }
        
        // <+84>
//        // sp + 0x2c
//        var disablesAnimations: Bool!
//        // x23
//        var animationListener: AnimationListener?
//        // sp + 0x90
//        var animationLogicalListener: AnimationListener?
//        
//        Graph.withoutUpdate {
//            // sp + 0x2c
//            let transaction = transaction.value
//            disablesAnimations = transaction.disablesAnimations
//            animationListener = transaction.animationListener
//            animationLogicalListener = transaction.animationLogicalListener
//        }
        
        // <+220>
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
