// 1E42BCA1B3AC632454FB5BE9F835FBCE
public import MySwiftUICore
public import Symbols
private import AttributeGraph

@available(iOS 17.0, macOS 14.0, tvOS 17.0, watchOS 10.0, *)
extension View {
    @_alwaysEmitIntoClient nonisolated public func symbolEffect<T>(_ effect: T, options: SymbolEffectOptions = .default, isActive: Bool = true) -> some View where T : IndefiniteSymbolEffect, T : SymbolEffect {
        return modifier(_IndefiniteSymbolEffectModifier(effect: effect, options: options, isActive: isActive))
    }

    @_alwaysEmitIntoClient nonisolated public func symbolEffect<T, U>(_ effect: T, options: SymbolEffectOptions = .default, value: U) -> some View where T : DiscreteSymbolEffect, T : SymbolEffect, U : Equatable {
        return modifier(_DiscreteSymbolEffectModifier(effect: effect, options: options, value: value))
    }
}

@available(iOS 17.0, macOS 14.0, tvOS 17.0, watchOS 10.0, *)
@frozen nonisolated public struct _IndefiniteSymbolEffectModifier : ViewModifier, _GraphInputsModifier {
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

@available(*, unavailable)
extension _IndefiniteSymbolEffectModifier : Sendable {}

@available(iOS 17.0, macOS 14.0, tvOS 17.0, watchOS 10.0, *)
@frozen nonisolated public struct _DiscreteSymbolEffectModifier<T> : ViewModifier, _GraphInputsModifier where T : Equatable {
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
        let environment = _DiscreteSymbolEffectModifier.EffectEnvironment(
            modifier: modifier.value,
            environment: inputs.environment,
            identifier: AGMakeUniqueID()
        )
        
        inputs.environment = Attribute(environment)
    }

    public typealias Body = Never
}

@available(*, unavailable)
extension _DiscreteSymbolEffectModifier : Sendable {}

extension _DiscreteSymbolEffectModifier : PrimitiveViewModifier {
}

extension _DiscreteSymbolEffectModifier {
    fileprivate struct EffectEnvironment : AsyncAttribute, Rule {
        @Attribute private(set) var modifier: _DiscreteSymbolEffectModifier<T>
        @Attribute private(set) var environment: EnvironmentValues
        let identifier: Int
        
        var value: EnvironmentValues {
            assertUnimplemented()
        }
    }
}

@available(iOS 18.0, macOS 15.0, tvOS 18.0, watchOS 11.0, visionOS 2.0, *)
@frozen nonisolated public struct _ConditionalSymbolEffectModifier : ViewModifier, _GraphInputsModifier {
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

@available(*, unavailable)
extension _ConditionalSymbolEffectModifier : Sendable {}

@available(iOS 17.0, macOS 14.0, tvOS 17.0, watchOS 10.0, *)
extension Transition where Self == SymbolEffectTransition {
    @_alwaysEmitIntoClient @MainActor @preconcurrency public static func symbolEffect<T>(_ effect: T, options: SymbolEffectOptions = .default) -> SymbolEffectTransition where T : SymbolEffect, T : TransitionSymbolEffect {
        return SymbolEffectTransition(effect: effect, options: options)
    }

    @_alwaysEmitIntoClient @MainActor @preconcurrency public static var symbolEffect: SymbolEffectTransition {
        return symbolEffect(.automatic)
    }
}

@available(iOS 17.0, macOS 14.0, tvOS 17.0, watchOS 10.0, *)
@frozen @MainActor @preconcurrency public struct SymbolEffectTransition : Transition {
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

    @MainActor @preconcurrency public func _makeContentTransition(transition: inout _Transition_ContentTransition) {
        assertUnimplemented()
    }
}

@available(*, unavailable)
extension SymbolEffectTransition : Sendable {}

@available(iOS 17.0, macOS 14.0, tvOS 17.0, watchOS 10.0, *)
extension ContentTransition {
    public static func symbolEffect<T>(_ effect: T, options: SymbolEffectOptions = .default) -> ContentTransition where T : ContentTransitionSymbolEffect, T : SymbolEffect {
        // <+392>
        guard let configuration_1 = _SymbolEffect.ReplaceConfiguration(effect.configuration, options: options) else {
            return .default
        }
        
        // <+504>
        var configuration_2 = _SymbolEffect.ReplaceConfiguration()
        configuration_2 = configuration_1
        return ContentTransition(storage: .symbolReplace(configuration_2))
    }

    @_alwaysEmitIntoClient public static var symbolEffect: ContentTransition {
        return symbolEffect(.automatic)
    }
}

extension WiggleSymbolEffect {
    @available(macOS 15.0, iOS 18.0, tvOS 18.0, watchOS 11.0, visionOS 2.0, *)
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

extension _SymbolEffect.ReplaceConfiguration {
    init?(_: SymbolEffectConfiguration, options: SymbolEffectOptions) {
        assertUnimplemented()
    }
}
