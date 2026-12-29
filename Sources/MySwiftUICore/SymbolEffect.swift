// 2975F89CBD28662DFA5DA6D958CBE343
package import RenderBox
internal import CoreUI
internal import AttributeGraph
internal import CoreGraphics

package struct _SymbolEffect {
    private(set) var storage: _SymbolEffect.Storage // 0x0
    fileprivate var options: _SymbolEffect.Options // 0x1c
}

extension _SymbolEffect {
    enum Storage : Equatable, ProtobufEncodableMessage, ProtobufDecodableMessage {
        static func == (lhs: _SymbolEffect.Storage, rhs: _SymbolEffect.Storage) -> Bool {
            assertUnimplemented()
        }
        
        case pulse(_SymbolEffect.PulseConfiguration)
        case breathe(_SymbolEffect.BreatheConfiguration)
        case bounce(_SymbolEffect.BounceConfiguration)
        case wiggle(_SymbolEffect.WiggleConfiguration)
        case rotate(_SymbolEffect.RotateConfiguration)
        case variableColor(_SymbolEffect.VariableColorConfiguration)
        case scale(_SymbolEffect.ScaleConfiguration)
        case hidden(_SymbolEffect.HiddenConfiguration)
        case none
        
        init(from decoder: inout ProtobufDecoder) throws {
            assertUnimplemented()
        }
        
        func encode(to encoder: inout ProtobufEncoder) throws {
            assertUnimplemented()
        }
        
        fileprivate var trigger: _SymbolEffect.Trigger? {
            get {
                switch self {
                case .pulse(let configuration):
                    return configuration.trigger
                case .breathe(let configuration):
                    return configuration.trigger
                case .bounce(let configuration):
                    return configuration.trigger
                case .wiggle(let configuration):
                    return configuration.trigger
                case .rotate(let configuration):
                    return configuration.trigger
                case .variableColor(let configuration):
                    return configuration.trigger
                case .scale(_):
                    return nil
                case .hidden(_):
                    return nil
                case .none:
                    return nil
                }
            }
            set {
                assertUnimplemented()
            }
        }
        
        fileprivate func matchesType(of: _SymbolEffect.Storage) -> Bool {
            assertUnimplemented()
        }
    }
    
    // nil -> 0xf000000000000006
    enum Trigger {
        case value(AnyEquatable)
        case condition(Bool)
        
        func activates(after: _SymbolEffect.Trigger?) -> Bool {
            assertUnimplemented()
        }
    }
    
    struct Options {
        fileprivate var speed: Float
        fileprivate var repeatCount: Float?
        fileprivate var repeatDelay: Float?
        
        init() {
            self.speed = 1
            self.repeatCount = nil
            self.repeatDelay = nil
        }
    }
    
    struct PulseConfiguration {
        fileprivate private(set) var trigger: _SymbolEffect.Trigger?
        private var layered: Bool
    }
    
    struct BreatheConfiguration {
        fileprivate private(set) var trigger: _SymbolEffect.Trigger?
        private var flags: RBSymbolAnimationBreatheFlags
        private var layered: Bool
    }
    
    struct BounceConfiguration {
        fileprivate private(set) var trigger: _SymbolEffect.Trigger?
        private var flags: RBSymbolAnimationBounceFlags
    }
    
    struct WiggleConfiguration {
        fileprivate private(set) var trigger: _SymbolEffect.Trigger? // 0x0
        private var angle: Angle? // 0x8
        private var flags: RBSymbolAnimationWiggleFlags // 0x14
        private var layered: Bool // 0x18
        private var appliesRTL: Bool // 0x19
    }
    
    struct RotateConfiguration {
        fileprivate private(set) var trigger: _SymbolEffect.Trigger?
        private var flags: RBSymbolAnimationRotateFlags
        private var layered: Bool
    }
    
    struct VariableColorConfiguration {
        fileprivate private(set) var trigger: _SymbolEffect.Trigger? // 0x0
        private var flags: RBSymbolAnimationVariableColorFlags // 0x8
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
    
    // $s7SwiftUI17ContentTransitionV12symbolEffect_7optionsACx_7Symbols06SymbolF7OptionsVtAF0cdiF0RzAF0iF0RzlFZ에서 Destructor를 생략하고 Copy하기애 BitwiseCopyable일 것
    package struct ReplaceConfiguration : BitwiseCopyable {
        package var flags: RBSymbolAnimationReplaceFlags
        package var layered: Bool
        package var speed: Float
        
        package init() {
            self.flags = []
            self.layered = true
            self.speed = 1
        }
    }
    
    struct Identified {
        fileprivate private(set) var identifier: Int // 0x0
        fileprivate private(set) var serial: Int // 0x8
        fileprivate var effect: _SymbolEffect // 0x10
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
        private(set) var identifier: Int
        private(set) var serial: Int
        var effect: _SymbolEffect.Storage
        fileprivate(set) var animationID: UInt32
        var priority: Float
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
        // sp + 0xe0
        let added = phase.added
        
        if added.isEmpty {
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
        // sp + 0x2c, x23, sp + 0x90
        let (disablesAnimations, animationListener, animationLogicalListener): (Bool, AnimationListener?, AnimationListener?) = Graph.withoutUpdate {
            // sp + 0x2c
            let transaction = transaction.value
            let disablesAnimations = transaction.disablesAnimations
            let animationListener = transaction.animationListener
            let animationLogicalListener = transaction.animationLogicalListener
            
            return (disablesAnimations, animationListener, animationLogicalListener)
        }
        
        // <+312>
        // inlined
        var x290xc8 = BitVector(count: added.count)
        
        // <+372>
        if !effects.isEmpty {
            // <+388>
            var sp0xb8 = added.count
            var s8: Float = 0
            var x25: [_SymbolEffect.Added] = []
            let s13: Float = 1
            
            effectLoop: for effect in effects {
                let trigger: _SymbolEffect.Trigger?
                switch effect.effect.storage {
                case .pulse(let configuration):
                    trigger = configuration.trigger
                    // <+776>
                case .breathe(let configuration):
                    trigger = configuration.trigger
                    // <+776>
                case .bounce(let configuration):
                    trigger = configuration.trigger
                    // <+776>
                case .wiggle(let configuration):
                    trigger = configuration.trigger
                    // <+776>
                case .rotate(let configuration):
                    trigger = configuration.trigger
                    // <+776>
                case .variableColor(let configuration):
                    trigger = configuration.trigger
                    // <+776>
                case .scale(_):
                    // <+696>
                    continue effectLoop
                case .hidden(_):
                    // <+504>
                    continue effectLoop
                case .none:
                    trigger = nil
                    // <+776>
                }
                
                // <+776>
                if let firstIndex = added.firstIndex(where: { $0.identifier == effect.identifier && $0.serial == effect.serial }) {
                    // <+888>
                    var addedElement = added[firstIndex]
                    x290xc8[firstIndex] = true
                    
                    // <+988>
                    sp0xb8 &-= 1
                    
                    if let trigger {
                        // <+1092>
                        if addedElement.effect.matchesType(of: effect.effect.storage) {
                            // <+1164>
                            let activated = trigger.activates(after: addedElement.effect.trigger)
                            
                            if activated {
                                if addedElement.animationID != 0 {
                                    self.cancelAnimation(withID: addedElement.animationID)
                                }
                                
                                // <+1524>
                                // <+1540>
                            } else {
                                // <+1080>
                                if addedElement.animationID != 0 {
                                    // <+1244>
                                    if !(addedElement.priority == s8) {
                                        addedElement.priority = s8
                                        self.setPriority(s8, ofAnimationWithID: addedElement.animationID)
                                    }
                                    
                                    // <+1272>
                                    s8 = s8 + s13
                                    
                                    // <+1276>
                                } else {
                                    // <+1276>
                                }
                                
                                // <+1276>
                                addedElement.effect.trigger = trigger
                                x25.append(addedElement)
                                // <+560>
                                continue effectLoop
                            }
                            
                            // <+1540>
                        } else {
                            // <+1228>
                            if addedElement.animationID != 0 {
                                // <+1244>
                                if !(addedElement.priority == s8) {
                                    addedElement.priority = s8
                                    self.setPriority(s8, ofAnimationWithID: addedElement.animationID)
                                }
                                
                                // <+1272>
                                s8 = s8 + s13
                                
                                // <+1276>
                            } else {
                                // <+1276>
                            }
                            
                            // <+1276>
                            addedElement.effect.trigger = trigger
                            x25.append(addedElement)
                            // <+560>
                            continue effectLoop
                        }
                        
                        // <+1540>
                    } else {
                        if effect.effect.storage == addedElement.effect {
                            // <+1080>
                            if addedElement.animationID != 0 {
                                // <+1244>
                                if !(addedElement.priority == s8) {
                                    addedElement.priority = s8
                                    self.setPriority(s8, ofAnimationWithID: addedElement.animationID)
                                }
                                
                                // <+1272>
                                s8 = s8 + s13
                                
                                // <+1276>
                            } else {
                                // <+1276>
                            }
                            
                            // <+1276>
                            addedElement.effect.trigger = trigger
                            x25.append(addedElement)
                            // <+560>
                            continue effectLoop
                        } else {
                            // <+1508>
                            if addedElement.animationID != 0 {
                                self.cancelAnimation(withID: addedElement.animationID)
                            }
                            
                            // <+1540>
                        }
                        
                        // <+1540>
                    }
                    
                    // <+1540>
                } else {
                    // <+1540>
                }
                
                // <+1540>
                var sp0x170 = _SymbolEffect.Added(
                    identifier: effect.identifier,
                    serial: effect.serial,
                    effect: effect.effect.storage,
                    animationID: 0,
                    priority: .nan
                )
                
                if animationsDisabled {
                    // <+3920>
                } else {
                    // <+1580>
                    let options: [RBSymbolAnimationOptionKey: Any]
                    let animationType: RBSymbolAnimationType
                    
                    if let trigger {
                        // <+1676>
                        assertUnimplemented()
                    } else {
                        // <+1616>
                        assertUnimplemented()
                    }
                    
                    let animationID = self.add(animationType, options: options)
                    if animationID == 0 {
                        // <+3892>
                        sp0x170.animationID = 0
                    } else {
                        if let animationListener {
                            animationListener.animationWasAdded()
                        }
                        
                        if let animationLogicalListener {
                            animationLogicalListener.animationWasAdded()
                        }
                        
                        sp0x170.animationID = animationID
                        sp0x170.priority = s8
                        s8 = s8 + s13
                    }
                    
                    // <+3912>
                }
                
                // <+3920>
                x25.append(sp0x170)
                // <+560>
                continue effectLoop
            }
            
            // <+4168>
            assertUnimplemented()
        } else {
            // <+4212>
            assertUnimplemented()
        }
        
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
