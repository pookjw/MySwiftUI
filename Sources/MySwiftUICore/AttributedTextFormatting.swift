// 13929672A56C380084F6E9A3A9B17C64
public import Foundation

@available(iOS 26.0, macOS 26.0, tvOS 26.0, watchOS 26.0, visionOS 26.0, *)
public enum AttributedTextFormatting {
    struct Constraints : Collection, Hashable {
        private var orderedConstraints: [AnyAttributedTextValueConstraint]
        private var constraintIndicesByKey: [NSAttributedString.Key: RangeSet<AttributedTextFormatting.Constraints.Index>]
        
        init() {
            self.orderedConstraints = []
            self.constraintIndicesByKey = [:]
        }
        
        init<T : AttributedTextValueConstraint>(_: T) {
            assertUnimplemented()
        }
        
        init(_: NSAttributedString.Key, _: AnyAttributedTextValueConstraint) {
            assertUnimplemented()
        }
        
        var startIndex: AttributedTextFormatting.Constraints.Index {
            return AttributedTextFormatting.Constraints.Index(
                _orderedConstraintsIndex: self.orderedConstraints.startIndex
            )
        }
        
        var endIndex: AttributedTextFormatting.Constraints.Index {
            return AttributedTextFormatting.Constraints.Index(
                _orderedConstraintsIndex: self.orderedConstraints.endIndex
            )
        }
        
        func index(after i: AttributedTextFormatting.Constraints.Index) -> AttributedTextFormatting.Constraints.Index {
            return i.advanced(by: 1)
        }
        
        subscript(position: AttributedTextFormatting.Constraints.Index) -> AnyAttributedTextValueConstraint {
            assertUnimplemented()
        }
        
        subscript(key: NSAttributedString.Key) -> [AnyAttributedTextValueConstraint] {
            assertUnimplemented()
        }
        
        func constrain(_: inout AttributeContainer) -> AttributedString.AttributeDependencies {
            assertUnimplemented()
        }
        
        func constraints<T : AttributedStringKey>(for: T.Type, in: RangeSet<AttributedTextFormatting.Constraints.Index>) -> DiscontiguousSlice<AttributedTextFormatting.Constraints> {
            assertUnimplemented()
        }
        
        mutating func append(_: AttributedTextFormatting.Constraints) {
            assertUnimplemented()
        }
    }
}

@available(iOS 26.0, macOS 26.0, tvOS 26.0, watchOS 26.0, visionOS 26.0, *)
extension AttributedTextFormatting {
    public struct _Inputs<Definition> {
        private let operation: AttributedTextFormatting._Inputs<Definition>.Operation
    }
}

@available(iOS 26.0, macOS 26.0, tvOS 26.0, watchOS 26.0, visionOS 26.0, *)
extension AttributedTextFormatting {
    public struct _Outputs<Definition> {
        private let operation: AttributedTextFormatting._Outputs<Definition>.Operation
    }
}

@available(iOS 26.0, macOS 26.0, tvOS 26.0, watchOS 26.0, visionOS 26.0, *)
extension AttributedTextFormatting {
    @resultBuilder public struct DefinitionBuilder<Scope> {
        @_alwaysEmitIntoClient public static func buildExpression<D>(_ definition: D) -> D where D: AttributedTextFormattingDefinition, Scope == D.Scope {
            definition
        }
        
        @_alwaysEmitIntoClient public static func buildBlock<D>(_ definition: D) -> D where D: AttributedTextFormattingDefinition {
            definition
        }
        
        @_alwaysEmitIntoClient public static func buildBlock<S>() -> EmptyDefinition<S> where S: AttributeScope {
            .init()
        }
        
        @_alwaysEmitIntoClient public static func buildBlock<F, each D>(_ first: F, _ definition: repeat each D) -> TupleDefinition<F.Scope, F, repeat each D> where F: AttributedTextFormattingDefinition, repeat each D: AttributedTextFormattingDefinition {
            .init(definition: first, repeat each definition)
        }
        
        @_alwaysEmitIntoClient public static func buildLimitedAvailability<D>(_ definition: D) -> AnyDefinition<Scope> where D: AttributedTextFormattingDefinition, Scope == D.Scope {
            .init(definition)
        }
        
        @_alwaysEmitIntoClient public static func buildIf<D>(_ definition: D?) -> D? where D: AttributedTextFormattingDefinition, Scope == D.Scope {
            definition
        }
        
        @_alwaysEmitIntoClient public static func buildEither<T, F>(first: T) -> _ConditionalContent<T, F> where T: AttributedTextFormattingDefinition, F: AttributedTextFormattingDefinition, Scope == T.Scope, T.Scope == F.Scope {
            .init(storage: .trueContent(first))
        }
        
        @_alwaysEmitIntoClient public static func buildEither<T, F>(second: F) -> _ConditionalContent<T, F> where T: AttributedTextFormattingDefinition, F: AttributedTextFormattingDefinition, Scope == T.Scope, T.Scope == F.Scope {
            .init(storage: .falseContent(second))
        }
    }
}

@available(iOS 26.0, macOS 26.0, tvOS 26.0, watchOS 26.0, visionOS 26.0, *)
extension AttributedTextFormatting {
    public struct EmptyDefinition<Scope>: AttributedTextFormattingDefinition where Scope: AttributeScope {
        public init() {}
        
        public static func _makeDefinition(_ inputs: _Inputs<Self>) -> _Outputs<Self> {
            assertUnimplemented()
        }
        
        public var body: Self {
            self._body()
        }
        
        // TODO: Should be removed
        private func _body() -> Self {
            assertUnimplemented()
        }
    }
}

@available(iOS 26.0, macOS 26.0, tvOS 26.0, watchOS 26.0, visionOS 26.0, *)
extension AttributedTextFormatting {
    public struct AnyDefinition<Scope>: AttributedTextFormattingDefinition where Scope: AttributeScope {
        private let erased: any AttributedTextFormattingDefinition
        
        public init<D>(_ definition: D) where D: AttributedTextFormattingDefinition, Scope == D.Scope {
            self.erased = definition
        }
        
        public static func _makeDefinition(_ inputs: _Inputs<Self>) -> _Outputs<Self> {
            assertUnimplemented()
        }
        
        public var body: Self {
            self._body()
        }
        
        // TODO: Should be removed
        private func _body() -> Self {
            assertUnimplemented()
        }
    }
}

@available(iOS 26.0, macOS 26.0, tvOS 26.0, watchOS 26.0, visionOS 26.0, *)
extension AttributedTextFormatting {
    public struct TupleDefinition<Scope, each Definition>: AttributedTextFormattingDefinition where Scope: AttributeScope, repeat each Definition: AttributedTextFormattingDefinition {
        private let definition: (repeat each Definition)
        
        public init(definition: repeat each Definition) {
            self.definition = (repeat each definition)
        }
        
        public static func _makeDefinition(_ inputs: _Inputs<Self>) -> _Outputs<Self> {
            assertUnimplemented()
        }
        
        public var body: Self {
            self._body()
        }
        
        // TODO: Should be removed
        private func _body() -> Self {
            assertUnimplemented()
        }
    }
}

@available(iOS 26.0, macOS 26.0, tvOS 26.0, watchOS 26.0, visionOS 26.0, *)
extension AttributedTextFormatting {
    public struct ValueConstraint<Scope, AttributeKey>: AttributedTextValueConstraint where Scope: AttributeScope, AttributeKey: AttributedStringKey, AttributeKey.Value: Sendable {
        private let allowedValues: Set<AttributeKey.Value?>
        private let defaultValue: AttributeKey.Value?
        
        public init(for keyPath: KeyPath<Scope, AttributeKey>, values allowedValues: Set<AttributeKey.Value?>, default defaultValue: AttributeKey.Value?) {
            assertUnimplemented()
        }
        
        public init(for attribute: AttributeKey.Type, values allowedValues: Set<AttributeKey.Value?>, default defaultValue: AttributeKey.Value?) {
            assertUnimplemented()
        }
        
        public func constrain(_ container: inout Attributes) {
            assertUnimplemented()
        }
        
        public static func == (a: Self, b: Self) -> Bool {
            assertUnimplemented()
        }
        
        public func hash(into hasher: inout Hasher) {
            assertUnimplemented()
        }
        
        public var hashValue: Int {
            assertUnimplemented()
        }
    }
}

@available(iOS 26.0, macOS 26.0, tvOS 26.0, watchOS 26.0, visionOS 26.0, *)
extension AttributedTextFormatting {
    @dynamicMemberLookup public struct AttributeContainerProxy<Scope, Attribute>: Sendable where Scope: AttributeScope, Attribute: AttributedStringKey, Attribute.Value: Sendable {
        private var base: ConstraintAttributeContainerProxyBase
        
        public subscript<K>(key: K.Type) -> K.Value? where K: AttributedStringKey, K.Value: Sendable {
            mutating get {
                assertUnimplemented()
            }
        }
        
        public subscript<K>(dynamicMember keyPath: KeyPath<AttributeDynamicLookup, K>) -> K.Value? where K: AttributedStringKey, K.Value: Sendable {
            mutating get {
                assertUnimplemented()
            }
        }
        
        public subscript<K>(dynamicMember keyPath: KeyPath<Scope, K>) -> K.Value? where K: AttributedStringKey, K.Value: Sendable {
            mutating get {
                assertUnimplemented()
            }
        }
        
        public subscript(key: Attribute.Type) -> Attribute.Value? {
            get {
                assertUnimplemented()
            }
            set {
                assertUnimplemented()
            }
        }
        
        public subscript(dynamicMember keyPath: KeyPath<Scope, Attribute>) -> Attribute.Value? {
            get {
                assertUnimplemented()
            }
            set {
                assertUnimplemented()
            }
        }
        
        public subscript(dynamicMember keyPath: KeyPath<AttributeDynamicLookup, Attribute>) -> Attribute.Value? {
            get {
                assertUnimplemented()
            }
            set {
                assertUnimplemented()
            }
        }
        
        public subscript<S>(dynamicMember keyPath: KeyPath<Scope, S>) -> Scoped<S> where S: AttributeScope {
            get {
                assertUnimplemented()
            }
            set {
                assertUnimplemented()
            }
        }
        
        @_disfavoredOverload public subscript<S>(dynamicMember keyPath: KeyPath<AttributeScopes, S.Type>) -> Scoped<S> where S: AttributeScope {
            get {
                assertUnimplemented()
            }
            set {
                assertUnimplemented()
            }
        }
        
        public subscript<S>(scope: S.Type) -> Scoped<S> where S: AttributeScope {
            get {
                assertUnimplemented()
            }
            set {
                assertUnimplemented()
            }
        }
    }
}

extension AttributedTextFormatting.AttributeContainerProxy {
    @dynamicMemberLookup public struct Scoped<Subscope>: Sendable where Subscope: AttributeScope {
        private var base: AttributedTextFormatting.AttributeContainerProxy<Scope, Attribute>
        
        public subscript<K>(dynamicMember keyPath: KeyPath<Subscope, K>) -> K.Value? where K: AttributedStringKey, K.Value: Sendable {
            mutating get {
                assertUnimplemented()
            }
        }
        
        public subscript(dynamicMember keyPath: KeyPath<Subscope, Attribute>) -> Attribute.Value? {
            get {
                assertUnimplemented()
            }
            set {
                assertUnimplemented()
            }
        }
    }
}

extension AttributedTextFormatting.Constraints {
    struct Index : Hashable, Strideable {
        fileprivate let _orderedConstraintsIndex: Int
        
        static func < (lhs: Self, rhs: Self) -> Bool {
            return lhs._orderedConstraintsIndex < rhs._orderedConstraintsIndex
        }
        
        func distance(to other: AttributedTextFormatting.Constraints.Index) -> Int {
            return other._orderedConstraintsIndex - self._orderedConstraintsIndex
        }
        
        func advanced(by n: Int) -> AttributedTextFormatting.Constraints.Index {
            return AttributedTextFormatting.Constraints.Index(_orderedConstraintsIndex: self._orderedConstraintsIndex + n)
        }
    }
}

extension AttributedTextFormatting._Outputs {
    fileprivate enum Operation {
        case constraints(AttributedTextFormatting.Constraints)
    }
}

extension AttributedTextFormatting._Inputs {
    fileprivate enum Operation {
        case constraints(AttributedTextFormatting.Constraints)
    }
}

struct AnyAttributedTextValueConstraint : Hashable {
    static func == (lhs: AnyAttributedTextValueConstraint, rhs: AnyAttributedTextValueConstraint) -> Bool {
        return areEqual(lhs.constraint, rhs.constraint)
    }
    
    private let constraint: any AttributedTextValueConstraint
    
    func hash(into hasher: inout Hasher) {
        self.constraint.hash(into: &hasher)
    }
}

fileprivate struct ConstraintAttributeContainerProxyBase: @unchecked Sendable {
    private var container: AttributeContainer
    private var dependencies: AttributedString.AttributeDependencies
    private var constraints: DiscontiguousSlice<AttributedTextFormatting.Constraints>
}

@available(*, unavailable)
extension AttributedTextFormatting: Sendable {}

@available(*, unavailable)
extension AttributedTextFormatting._Inputs: Sendable {}

@available(*, unavailable)
extension AttributedTextFormatting._Outputs: Sendable {}

@available(*, unavailable)
extension AttributedTextFormatting.DefinitionBuilder: Sendable {}

@available(*, unavailable)
extension AttributedTextFormatting.EmptyDefinition: Sendable {}

@available(*, unavailable)
extension AttributedTextFormatting.AnyDefinition: Sendable {}

@available(*, unavailable)
extension AttributedTextFormatting.TupleDefinition: Sendable {}

@available(iOS 26.0, macOS 26.0, tvOS 26.0, watchOS 26.0, visionOS 26.0, *)
extension Optional: AttributedTextFormattingDefinition where Wrapped: AttributedTextFormattingDefinition {
    public typealias Scope = Wrapped.Scope
    
    public var body: some AttributedTextFormattingDefinition<Wrapped.Scope> {
        return { () -> AttributedTextFormatting.EmptyDefinition<Wrapped.Scope> in
            assertUnimplemented()
        }()
    }
}

@available(iOS 26.0, macOS 26.0, tvOS 26.0, watchOS 26.0, visionOS 26.0, *)
extension _ConditionalContent: AttributedTextFormattingDefinition where TrueContent: AttributedTextFormattingDefinition, FalseContent: AttributedTextFormattingDefinition, TrueContent.Scope == FalseContent.Scope {
    public typealias Scope = TrueContent.Scope
    
    @usableFromInline
    init(storage: Storage) {
        self.storage = storage
    }
    
    public static func _makeDefinition(_ inputs: AttributedTextFormatting._Inputs<Self>) -> AttributedTextFormatting._Outputs<Self> {
        assertUnimplemented()
    }
    
    public var body: Self {
        self._body()
    }
    
    // TODO: Should be removed
    private func _body() -> Self {
        assertUnimplemented()
    }
}
