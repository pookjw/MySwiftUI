public import Foundation

public typealias ContentBuilder = ViewBuilder

extension View {
    nonisolated public func keyframeAnimator<Value>(initialValue: Value, trigger: some Equatable, @ContentBuilder content: @escaping @Sendable (PlaceholderContentView<Self>, Value) -> some View, @KeyframesBuilder<Value> keyframes: @escaping (Value) -> some Keyframes<Value>) -> some View {
        __MSUI_UnimplementedView<Self>()
    }
    
    nonisolated public func keyframeAnimator<Value>(initialValue: Value, repeating: Bool = true, @ContentBuilder content: @escaping @Sendable (PlaceholderContentView<Self>, Value) -> some View, @KeyframesBuilder<Value> keyframes: @escaping (Value) -> some Keyframes<Value>) -> some View {
        __MSUI_UnimplementedView<Self>()
    }
}

nonisolated public struct KeyframeAnimator<Value, KeyframePath, Content> : PrimitiveView where Value == KeyframePath.Value, KeyframePath : Keyframes, Content : View {
    nonisolated public init(initialValue: Value, trigger: some Equatable, @ContentBuilder content: @escaping (Value) -> Content, @KeyframesBuilder<Value> keyframes: @escaping (Value) -> KeyframePath) {
        assertUnimplemented()
    }
    
    nonisolated public init(initialValue: Value, repeating: Bool = true, @ContentBuilder content: @escaping (Value) -> Content, @KeyframesBuilder<Value> keyframes: @escaping (Value) -> KeyframePath) {
        assertUnimplemented()
    }
}

public struct KeyframeTimeline<Value> {
    public init(initialValue: Value, @KeyframesBuilder<Value> content: () -> some Keyframes<Value>) {
        assertUnimplemented()
    }
    
    public var duration: TimeInterval {
        assertUnimplemented()
    }
    
    public func value(time: Double) -> Value {
        assertUnimplemented()
    }
    
    public func value(progress: Double) -> Value {
        assertUnimplemented()
    }
}

public protocol Keyframes<Value> {
    associatedtype Value = Self.Body.Value
    
    associatedtype Body : Keyframes
    
    @KeyframesBuilder<Self.Value> var body: Self.Body { get }
    
    func _resolve(into resolved: inout _ResolvedKeyframes<Value>, initialValue: Value, initialVelocity: Value?)
}

extension Keyframes where Value == Body.Value {
    public func _resolve(into resolved: inout _ResolvedKeyframes<Value>, initialValue: Value, initialVelocity: Value?) {
        assertUnimplemented()
    }
}

extension Never : Keyframes {
    public func _resolve(into resolved: inout _ResolvedKeyframes<Never>, initialValue: Never, initialVelocity: Never?) {
        assertUnimplemented()
    }
}

public struct _ResolvedKeyframes<Value> {}

public protocol KeyframeTrackContent<Value> {
    associatedtype Value : Animatable = Self.Body.Value
    
    associatedtype Body : KeyframeTrackContent
    
    @KeyframeTrackContentBuilder<Self.Value> var body: Self.Body { get }
    
    func _resolve(into resolved: inout _ResolvedKeyframeTrackContent<Value>)
}

extension KeyframeTrackContent where Value == Body.Value {
    public func _resolve(into resolved: inout _ResolvedKeyframeTrackContent<Value>) {
        assertUnimplemented()
    }
}

public struct _ResolvedKeyframeTrackContent<Value> where Value : Animatable {}

public struct KeyframeTrack<Root, Value, Content> : Keyframes where Value == Content.Value, Content : KeyframeTrackContent {
    public init(@KeyframeTrackContentBuilder<Root> content: () -> Content) where Root == Value {
        assertUnimplemented()
    }
    
    public init(_ keyPath: WritableKeyPath<Root, Value>, @KeyframeTrackContentBuilder<Value> content: () -> Content) {
        assertUnimplemented()
    }
    
    public func _resolve(into resolved: inout _ResolvedKeyframes<Root>, initialValue: Root, initialVelocity: Root?) {
        assertUnimplemented()
    }
    
    public typealias Body = Never
    
    public var body: Never {
        return assertUnimplemented()
    }
}

public struct CubicKeyframe<Value> : KeyframeTrackContent where Value : Animatable {
    public init(_ to: Value, duration: TimeInterval, startVelocity: Value? = nil, endVelocity: Value? = nil) {
        assertUnimplemented()
    }
    
    public func _resolve(into resolved: inout _ResolvedKeyframeTrackContent<Value>) {
        assertUnimplemented()
    }
    
    public typealias Body = Self
    
    public var body: Self {
        return Self.unimplementedBody()
    }
}

public struct SpringKeyframe<Value> : KeyframeTrackContent where Value : Animatable {
    public init(_ to: Value, duration: TimeInterval? = nil, spring: Spring = Spring(), startVelocity: Value? = nil) {
        assertUnimplemented()
    }
    
    public func _resolve(into resolved: inout _ResolvedKeyframeTrackContent<Value>) {
        assertUnimplemented()
    }
    
    public typealias Body = Self
    
    public var body: Self {
        return Self.unimplementedBody()
    }
}

public struct LinearKeyframe<Value> : KeyframeTrackContent where Value : Animatable {
    public init(_ to: Value, duration: TimeInterval, timingCurve: UnitCurve = .linear) {
        assertUnimplemented()
    }
    
    public func _resolve(into resolved: inout _ResolvedKeyframeTrackContent<Value>) {
        assertUnimplemented()
    }
    
    public typealias Body = Self
    
    public var body: Self {
        return Self.unimplementedBody()
    }
}

public struct MoveKeyframe<Value> : KeyframeTrackContent where Value : Animatable {
    public init(_ to: Value) {
        assertUnimplemented()
    }
    
    public func _resolve(into resolved: inout _ResolvedKeyframeTrackContent<Value>) {
        assertUnimplemented()
    }
    
    public typealias Body = Self
    
    public var body: Self {
        return Self.unimplementedBody()
    }
}

@resultBuilder public struct KeyframesBuilder<Value> {
    public static func buildExpression<K>(_ expression: K) -> K where Value == K.Value, K : KeyframeTrackContent {
        assertUnimplemented()
    }
    
    public static func buildArray(_ components: [some KeyframeTrackContent<Value>]) -> some KeyframeTrackContent<Value> {
        return _emptyTrack(Value.self)
    }
    
    public static func buildEither<First, Second>(first component: First) -> KeyframeTrackContentBuilder<Value>.Conditional<Value, First, Second> where Value == First.Value, First : KeyframeTrackContent, Second : KeyframeTrackContent, First.Value == Second.Value {
        assertUnimplemented()
    }
    
    public static func buildEither<First, Second>(second component: Second) -> KeyframeTrackContentBuilder<Value>.Conditional<Value, First, Second> where Value == First.Value, First : KeyframeTrackContent, Second : KeyframeTrackContent, First.Value == Second.Value {
        assertUnimplemented()
    }
    
    public static func buildPartialBlock<K>(first: K) -> K where Value == K.Value, K : KeyframeTrackContent {
        assertUnimplemented()
    }
    
    public static func buildPartialBlock(accumulated: some KeyframeTrackContent<Value>, next: some KeyframeTrackContent<Value>) -> some KeyframeTrackContent<Value> {
        return _emptyTrack(Value.self)
    }
    
    public static func buildBlock() -> some KeyframeTrackContent<Value> where Value : Animatable {
        return _emptyTrack(Value.self)
    }
    
    public static func buildFinalResult<Content>(_ component: Content) -> KeyframeTrack<Value, Value, Content> where Value == Content.Value, Content : KeyframeTrackContent {
        assertUnimplemented()
    }
    
    public static func buildExpression<Content>(_ expression: Content) -> Content where Value == Content.Value, Content : Keyframes {
        assertUnimplemented()
    }
    
    public static func buildPartialBlock<Content>(first: Content) -> Content where Value == Content.Value, Content : Keyframes {
        assertUnimplemented()
    }
    
    public static func buildPartialBlock(accumulated: some Keyframes<Value>, next: some Keyframes<Value>) -> some Keyframes<Value> {
        return KeyframeTimelinePlaceholder<Value>()
    }
    
    public static func buildBlock() -> some Keyframes<Value> {
        return KeyframeTimelinePlaceholder<Value>()
    }
    
    public static func buildFinalResult<Content>(_ component: Content) -> Content where Value == Content.Value, Content : Keyframes {
        assertUnimplemented()
    }
}

@resultBuilder public struct KeyframeTrackContentBuilder<Value> where Value : Animatable {
    public static func buildExpression<K>(_ expression: K) -> K where Value == K.Value, K : KeyframeTrackContent {
        assertUnimplemented()
    }
    
    public static func buildArray(_ components: [some KeyframeTrackContent<Value>]) -> some KeyframeTrackContent<Value> {
        return _emptyTrack(Value.self)
    }
    
    public static func buildEither<First, Second>(first component: First) -> KeyframeTrackContentBuilder<Value>.Conditional<Value, First, Second> where Value == First.Value, First : KeyframeTrackContent, Second : KeyframeTrackContent, First.Value == Second.Value {
        assertUnimplemented()
    }
    
    public static func buildEither<First, Second>(second component: Second) -> KeyframeTrackContentBuilder<Value>.Conditional<Value, First, Second> where Value == First.Value, First : KeyframeTrackContent, Second : KeyframeTrackContent, First.Value == Second.Value {
        assertUnimplemented()
    }
    
    public static func buildPartialBlock<K>(first: K) -> K where Value == K.Value, K : KeyframeTrackContent {
        assertUnimplemented()
    }
    
    public static func buildPartialBlock(accumulated: some KeyframeTrackContent<Value>, next: some KeyframeTrackContent<Value>) -> some KeyframeTrackContent<Value> {
        return _emptyTrack(Value.self)
    }
    
    public static func buildBlock() -> some KeyframeTrackContent<Value> {
        return _emptyTrack(Value.self)
    }
}

extension KeyframeTrackContentBuilder {
    public struct Conditional<ConditionalValue, First, Second> : KeyframeTrackContent where ConditionalValue == First.Value, First : KeyframeTrackContent, Second : KeyframeTrackContent, First.Value == Second.Value {
        public typealias Value = ConditionalValue
        
        public typealias Body = Self
        
        public var body: Self {
            return Self.unimplementedBody()
        }
        
        public func _resolve(into resolved: inout _ResolvedKeyframeTrackContent<Value>) {
            assertUnimplemented()
        }
    }
}

extension KeyframeTrackContent {
    fileprivate static func unimplementedBody() -> Self {
        assertUnimplemented()
    }
}

private func _emptyTrack<Value: Animatable>(_ type: Value.Type) -> MoveKeyframe<Value> {
    assertUnimplemented()
}

private struct KeyframeTimelinePlaceholder<Value> : Keyframes {
    init() {
        assertUnimplemented()
    }
    
    var body: Never {
        return assertUnimplemented()
    }
    
    func _resolve(into resolved: inout _ResolvedKeyframes<Value>, initialValue: Value, initialVelocity: Value?) {
        assertUnimplemented()
    }
}
